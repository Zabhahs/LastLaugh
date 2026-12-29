#!/usr/bin/env python3
"""Consistency checks for the LastLaugh suite. Run from anywhere: python3 scripts/check.py

Checks that
  - every agent follows references/agent-format.md and carries the plain-speech line,
  - model-map.yaml lists every agent on the tier its model maps to,
  - the manifests parse and the changelog's newest version is the plugin's,
  - every skill's name matches its folder,
  - the model hook allows and blocks what it should.
Needs PyYAML. Exits 1 and lists every problem if any check fails.
"""
import json
import os
import re
import subprocess
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
SKILL = ROOT / "skills/agent-orchestration/SKILL.md"
MODEL_MAP = ROOT / "skills/agent-orchestration/references/model-map.yaml"
HOOK = ROOT / "hooks/require-agent-model.sh"

HEADINGS = ["Principles", "Rules", "Scope", "Workflows", "Output", "Done when"]
REQUIRED_HEADINGS = {"Rules", "Output"}
REQUIRED_KEYS = {"name", "description", "tools", "model"}
COLORS = {"red", "blue", "green", "yellow", "purple", "orange", "pink", "cyan"}

problems = []


def fail(where, message):
    problems.append(f"{where}: {message}")


def split_frontmatter(path):
    text = path.read_text(encoding="utf-8")
    match = re.match(r"---\n(.*?)\n---\n(.*)", text, re.S)
    if not match:
        fail(path.relative_to(ROOT), "no frontmatter")
        return {}, text
    # Claude Code reads frontmatter as plain `key: value` lines; a description may hold a colon.
    meta = dict(re.findall(r"^([A-Za-z-]+):[ \t]*(.*)$", match.group(1), re.M))
    return meta, match.group(2)


def speech_line():
    """The canonical plain-speech line: the code block under § 6 of the skill."""
    text = SKILL.read_text(encoding="utf-8")
    match = re.search(r"## 6\. Speak plainly.*?```\n(.*?)\n```", text, re.S)
    if not match:
        fail(SKILL.relative_to(ROOT), "no plain-speech code block under § 6")
        return None
    return match.group(1).strip()


def check_agents(model_map):
    speech = speech_line()
    alias_tier = {m["alias"]: tier for tier, m in model_map["providers"]["anthropic"]["models"].items()}
    listed = model_map["personas"]
    names = set()

    for path in sorted((ROOT / "agents").glob("*.md")):
        where = path.relative_to(ROOT)
        meta, body = split_frontmatter(path)
        name = path.stem
        names.add(name)

        missing = REQUIRED_KEYS - meta.keys()
        if missing:
            fail(where, f"frontmatter lacks {sorted(missing)}")
        if meta.get("name") != name:
            fail(where, f"name is {meta.get('name')!r}, file is {name!r}")
        if "color" in meta and meta["color"] not in COLORS:
            fail(where, f"color {meta['color']!r} is not one of {sorted(COLORS)}")

        prose = re.sub(r"```.*?```", "", body, flags=re.S)  # headings inside code blocks are templates
        if re.search(r"^# ", prose, re.M):
            fail(where, "has a '#' title; the format has none")
        found = re.findall(r"^## (.+)$", prose, re.M)
        unknown = [h for h in found if h not in HEADINGS]
        if unknown:
            fail(where, f"unknown headings {unknown}")
        known = [h for h in found if h in HEADINGS]
        if known != sorted(set(known), key=HEADINGS.index):
            fail(where, f"headings out of order or repeated: {known}")
        if REQUIRED_HEADINGS - set(found):
            fail(where, f"lacks headings {sorted(REQUIRED_HEADINGS - set(found))}")

        output = re.search(r"^## Output\n(.*?)(?=^## |\Z)", body, re.M | re.S)
        if speech and output and not output.group(1).lstrip().startswith(f"- {speech}"):
            fail(where, "first bullet of '## Output' is not the plain-speech line from SKILL.md § 6")

        tier = alias_tier.get(meta.get("model"))
        if tier is None:
            fail(where, f"model {meta.get('model')!r} is not one of {sorted(alias_tier)}")
        elif name not in listed:
            fail(where, "not listed under personas in model-map.yaml")
        elif listed[name] != tier:
            fail(where, f"model-map.yaml says {listed[name]}, model {meta['model']} is {tier}")

    for extra in sorted(set(listed) - names):
        fail(MODEL_MAP.relative_to(ROOT), f"lists {extra!r}, which has no file under agents/")


def check_skills():
    for path in sorted((ROOT / "skills").glob("*/SKILL.md")):
        meta, _ = split_frontmatter(path)
        if meta.get("name") != path.parent.name:
            fail(path.relative_to(ROOT), f"name is {meta.get('name')!r}, folder is {path.parent.name!r}")
        if not meta.get("description"):
            fail(path.relative_to(ROOT), "no description")


def check_manifests():
    loaded = {}
    for rel in (".claude-plugin/plugin.json", ".claude-plugin/marketplace.json", "hooks/hooks.json"):
        try:
            loaded[rel] = json.loads((ROOT / rel).read_text(encoding="utf-8"))
        except (OSError, ValueError) as error:
            fail(rel, f"does not parse: {error}")
    version = loaded.get(".claude-plugin/plugin.json", {}).get("version")
    changelog = (ROOT / "CHANGELOG.md").read_text(encoding="utf-8")
    newest = re.search(r"^## \[(\d+\.\d+\.\d+)\]", changelog, re.M)
    if not newest:
        fail("CHANGELOG.md", "no version heading like '## [1.2.3]'")
    elif newest.group(1) != version:
        fail("CHANGELOG.md", f"newest entry is {newest.group(1)}, plugin.json is {version}")


def check_hook():
    cases = [  # (tool_input, expected exit status, what it shows)
        ({"subagent_type": "general-purpose", "model": "sonnet"}, 0, "a named model passes"),
        ({"subagent_type": "general-purpose"}, 2, "no model is blocked"),
        ({"subagent_type": "general-purpose", "model": "inherit"}, 2, "inherit is blocked"),
        ({"subagent_type": "general-purpose", "model": "fable"}, 2, "the lead model is blocked"),
        ({"subagent_type": "fork"}, 0, "a fork passes"),
        ({"subagent_type": "scout"}, 0, "a bundled agent passes on its own model"),
        ({"subagent_type": "lastlaugh:startup-cto"}, 0, "a plugin-prefixed bundled agent passes"),
        ({"subagent_type": "scout", "prompt": 'say "model": "x"'}, 0, "quotes in a prompt do not confuse it"),
    ]
    env = {k: v for k, v in os.environ.items() if k != "LASTLAUGH_ALLOW_LEAD_SUBAGENT"}
    env["CLAUDE_PROJECT_DIR"] = "/nonexistent"
    for tool_input, expected, what in cases:
        payload = json.dumps({"tool_name": "Agent", "tool_input": tool_input})
        result = subprocess.run(["bash", str(HOOK)], input=payload, capture_output=True, text=True, env=env)
        if result.returncode != expected:
            fail("hooks/require-agent-model.sh", f"{what}: exit {result.returncode}, expected {expected}")


def main():
    model_map = yaml.safe_load(MODEL_MAP.read_text(encoding="utf-8"))
    check_agents(model_map)
    check_skills()
    check_manifests()
    check_hook()
    if problems:
        print(f"{len(problems)} problem(s):")
        for problem in problems:
            print(f"  {problem}")
        return 1
    print("All checks passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
