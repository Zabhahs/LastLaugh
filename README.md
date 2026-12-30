# LastLaugh

Agent orchestration for Claude Code, in one package:

- **One skill**, `agent-orchestration`: decides whether work should be split at all, plans it in phases, picks a persona per phase, routes each task to the cheapest model that does it well, and covers briefing, verification and handoff.
- **Seven persona subagents**: `startup-cto`, `finance-lead` and `solo-founder` on Opus, where mistakes are expensive and hard to check; `devops-engineer`, `product-manager`, `growth-marketer` and `content-strategist` on Sonnet. The `hardware-product` addon adds five more: `industrial-designer`, `cad-engineer` and `design-auditor` on Opus, `mechanical-engineer` and `electronics-engineer` on Sonnet. The `patent-work` addon adds two on Opus: `patent-attorney` and `patent-examiner`.
- **Four Haiku utility agents** that keep menial work out of the lead's context: `web-researcher` (sourced web lookups written to a file, primary and peer-reviewed sources first), `scout` (find and extract from local files), `runner` (run a command, report failures only) and `clerk` (rule-based edits). Apart from the two patent personas, the personas have no web tools, so research reaches them as a file path in their brief; a persona that lacks a fact returns a `Research needed:` list instead of answering from memory.
- **One hook** that blocks any subagent launch that names no model, so a subagent never silently inherits the lead session's model.

## Install as a plugin

```
/plugin marketplace add Zabhahs/LastLaugh
/plugin install lastlaugh@lastlaugh
```

The skill is then `lastlaugh:agent-orchestration`, and the personas are available to the Agent tool.

## Install by copying

Into a project (`.claude/`) or your user folder (`~/.claude/`):

```
cp -r skills/agent-orchestration  <target>/skills/
cp agents/*.md                    <target>/agents/
```

For the hook, copy `hooks/require-agent-model.sh` to `<target>/hooks/` and add this to `<target>/settings.json`:

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Agent|Task",
        "hooks": [
          { "type": "command", "command": "bash \"$CLAUDE_PROJECT_DIR/.claude/hooks/require-agent-model.sh\"" }
        ]
      }
    ]
  }
}
```

## Addon: `seo`

An optional second skill that runs under `agent-orchestration`: SEO, GEO (AI search) and AEO (answer engines) audits, plans and fixes for a website, with each piece of a full audit routed to a model tier. It installs with the plugin as `lastlaugh:seo`, or copy it:

```
cp -r skills/seo  <target>/skills/
```

It works as it is for fetch-and-read audits. Its deeper playbooks and scripts come from [claude-seo](https://github.com/AgriciDaniel/claude-seo) (MIT), which is not included here. Fetch it once, pinned to a known commit, into the skill's folder:

```
bash <target>/skills/seo/fetch-upstream.sh
```

That script downloads third-party code, so read it first. The scripts need Python 3.11 to 3.14. The addon is new and has been used on one site.

## Addon: `ux-ui`

An optional skill for designing, building, redesigning, reviewing and finishing web UI: a mode table, a ten-item floor of bans, a short design contract, the states every screen and control needs, and a finish gate that ends in a critique by a fresh subagent. Multi-screen work is routed on the `agent-orchestration` tiers. It installs with the plugin as `lastlaugh:ux-ui`, or copy it:

```
cp -r skills/ux-ui  <target>/skills/
```

It works as it is: the rules and the finish counts are in the skill. Its linters, themes and deeper playbooks come from [Hallmark](https://github.com/Nutlope/hallmark) (MIT) and [anti-ui-slop](https://github.com/uizze/uizze/tree/main/skills/anti-ui-slop) (Apache-2.0), which are not included here. Fetch both once, pinned to known commits, into the skill's folder:

```
bash <target>/skills/ux-ui/fetch-upstream.sh
```

That script downloads third-party code, so read it first. The linters need Node 18 or later; Hallmark's screenshot checks also need `puppeteer-core` and Chrome. The addon is new and has been used on one project.

## Addon: `hardware-product`

An optional skill for taking a physical product from a PRD to a concept design package: architecture, engineering calculations, industrial design, electronics, risk analysis, parametric CAD, parts list and spec. It routes each domain to one of five added personas, a set of third-party engineering skills and a model tier. It installs with the plugin as `lastlaugh:hardware-product`, or copy it:

```
cp -r skills/hardware-product  <target>/skills/
cp agents/{mechanical-engineer,industrial-designer,cad-engineer,electronics-engineer,design-auditor}.md  <target>/agents/
```

The routing and phases are in the skill. The engineering skills it routes to are not included here: [mechanical-engineering-skills](https://github.com/BaratiLab/mechanical-engineering-skills) (MIT, 33 skills), the `commercial-industrial-designer` skill from [domain-experts](https://github.com/wonsukchoi/domain-experts), and the Evaporion [mech-engineer](https://evaporion.com/research/mech-engineer-skill/) skill. Fetch all three once, whole and pinned, into the skill's folder:

```
bash <target>/skills/hardware-product/fetch-upstream.sh
```

The Evaporion `mech-engineer` skill is bundled unmodified at `skills/mech-engineer/` and installs as `lastlaugh:mech-engineer`; see `NOTICE.md` for its terms. The script downloads the other third-party code, so read it first. The originals are used unmodified, so nothing they do is removed; `references/upstream-map.md` lists every one with its use, persona and tier. Two further skills listed on mcpmarket.com are not fetched, because that site refuses automated downloads. The CAD route needs Python with `build123d`; each fetched skill states its own needs. The addon has been used on one project across three revisions; `references/mech-practice.md` holds the mechanical engineering method that came out of it (dispatching engineering questions, 3D-native layout, independently derived checks, an audit the builder does not write, clean-sheet part counts). Its output is concept-stage and replaces no bench test or licensed engineer.

## Addon: `patent-work`

An optional skill for patent work under `agent-orchestration`: invention capture, patentability and prior art, claims and specification, independent examination, office-action responses, freedom-to-operate and portfolio review. It routes each piece to one of two added personas (`patent-attorney` drafts, `patent-examiner` checks a draft it did not write; both on Opus) or to a plain agent, with a model tier and the files of the bundled `patent-attorney` skill, and lists the checks a draft must pass before it is handed over. It installs with the plugin as `lastlaugh:patent-work`, or copy it:

```
cp -r skills/patent-work skills/patent-attorney  <target>/skills/
cp agents/{patent-attorney,patent-examiner}.md   <target>/agents/
```

The legal method is the `patent-attorney` skill from [awesome-skills](https://github.com/theneoai/awesome-skills) by neo.ai, bundled whole and unmodified at `skills/patent-attorney/` (it installs as `lastlaugh:patent-attorney`), so it does everything the original does and still works by itself. Run `sha256sum -c SHA256SUMS` in its folder to confirm the copy matches the original. Its `SKILL.md` links eight reference files under names that do not exist upstream either; `skills/patent-work/references/skill-map.md` gives the real file for each.

The addon has been used on one project: three US provisional applications drafted, examined and packaged in one session. Its output is a draft and no substitute for a registered patent attorney or agent. See `NOTICE.md` for the skill's licence and attribution.

## Model routing in brief

| Work | Model |
|------|-------|
| Mechanical, checkable: web lookups, search, extraction, fetching, running a command, rule-based edits | Haiku, through the utility agents |
| Everyday coding, drafting, research that weighs sources, most personas | Sonnet |
| Hard coding, verification of work that matters, high-stakes personas | Opus |
| Planning, orchestration, ambiguous judgment | Fable, as the lead session |

The skill has the full table, effort levels, and when not to orchestrate.

## Other models

The routing is defined by tier (mechanical, everyday, hard, lead), not by vendor. `skills/agent-orchestration/references/model-map.yaml` maps each tier to a model per provider: the Anthropic block is filled in, and there is an unfilled stub for a hosted DeepSeek deployment to copy. `model-tiers.md` beside it explains how to fill one in. It is a stub: nothing loads the map automatically, and no non-Claude mapping has been tested.

## Notes

- The hook reads its input with `jq`, `python3` or `node`, whichever it finds first. With none of them, launches are allowed.
- The hook also blocks a subagent launched on the lead model (Fable). Set `LASTLAUGH_ALLOW_LEAD_SUBAGENT=1` to allow it.
- The hook applies to every subagent launch wherever the plugin is enabled. Forks, and agents whose definition sets a model, pass.
- Model names and prices in the skill follow Anthropic's guidance as of December 2026. Re-check them over time.
- Software building (engineering, code review, testing, security) is not in this suite. The skill routes it to the skills of [ponytail](https://github.com/DietrichGebert/ponytail) (MIT), a separate plugin you install yourself: `/plugin marketplace add DietrichGebert/ponytail`, then `/plugin install ponytail@ponytail`. None of its files is included here.
- Every agent file follows one format, in `skills/agent-orchestration/references/agent-format.md`. Run `python3 scripts/check.py` (needs PyYAML) after changing an agent, the model map or the hook; CI runs it on every pull request.
- Releases are listed in `CHANGELOG.md`.

## Layout

```
.claude-plugin/   plugin and marketplace manifests
skills/agent-orchestration/
  SKILL.md
  references/utility-agents.md
  references/agent-format.md
  references/prompt-lines.md
  references/model-map.yaml
  references/model-tiers.md
  references/codex-tandem.md
skills/seo/       the seo addon: SKILL.md and fetch-upstream.sh
skills/ux-ui/     the ux-ui addon: SKILL.md and fetch-upstream.sh
skills/hardware-product/  the hardware addon: SKILL.md, references/upstream-map.md, fetch-upstream.sh
skills/patent-work/       the patent addon: SKILL.md and references/skill-map.md
skills/patent-attorney/  the patent-attorney skill from awesome-skills, unmodified, plus SHA256SUMS
agents/           the seven personas, four Haiku utility agents, plus five personas for the hardware addon and two for the patent addon
hooks/            hooks.json and the model check
scripts/check.py  consistency checks for agents, the model map, manifests and the hook
.github/          the CI workflow that runs the checks
CHANGELOG.md      every release, newest first
LICENSE           dual license (noncommercial-free / commercial-paid) for the original work
COMMERCIAL-LICENSE.md  when you need a paid license and how to request one
NOTICE.md         attribution and license for adapted and bundled material
```

## License

**Dual-licensed.** The original work in this repository (the "Covered Works") is
**free for noncommercial use with attribution** and **paid for commercial use**.
See `LICENSE`; the noncommercial tier uses the [PolyForm Noncommercial 1.0.0](https://polyformproject.org/licenses/noncommercial/1.0.0) terms.

- **Attribution (required, both tiers):** any copy, deployment, derivative, or output must visibly display
  `Built with LastLaugh — Copyright (c) 2026 Zabhahs — https://github.com/Zabhahs/LastLaugh`.
- **Commercial use** (for-profit business, monetized product/service, or model training) requires a paid license — see `COMMERCIAL-LICENSE.md`.
- **No repackaging** of the Covered Works as a competing skill/plugin/template without a written license.
- **"LastLaugh"** is a trademark; the license grants no trademark rights beyond attribution and nominative reference.

This dual license applies **only** to the Covered Works. The bundled third-party
skills (`skills/patent-attorney/`, `skills/mech-engineer/`) remain under their own
licenses in `NOTICE.md`, and are not relicensed here.

The personas and the phase structure are adapted from [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills) (MIT). Its copyright notice and license text are kept in `NOTICE.md`, as that license requires.

The `seo` addon is synthesized from [SEO-GEO-AEO-Skill](https://github.com/SNLabat/SEO-GEO-AEO-Skill) and [claude-seo](https://github.com/AgriciDaniel/claude-seo). Neither project's files are included in this repository.

The `ux-ui` addon is synthesized from [Hallmark](https://github.com/Nutlope/hallmark) and [anti-ui-slop](https://github.com/uizze/uizze/tree/main/skills/anti-ui-slop). Neither project's files are included in this repository either.

The `hardware-product` addon routes to [mechanical-engineering-skills](https://github.com/BaratiLab/mechanical-engineering-skills), [domain-experts](https://github.com/wonsukchoi/domain-experts) and the Evaporion mech-engineer skill. None of their files is included in this repository.

The `patent-attorney` skill is from [awesome-skills](https://github.com/theneoai/awesome-skills) by neo.ai and is included unmodified under that project's licence; see `NOTICE.md`.
