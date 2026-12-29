# Plan: Haiku utility agents for LastLaugh

Goal: move web research and other menial work off the lead and the Sonnet/Opus personas onto Haiku, so the lead's context holds conclusions, not search results, logs and file dumps.

## What I found

- No persona has `WebSearch` or `WebFetch` (all are `Read, Write, [Edit,] Bash, Grep, Glob`). Today any research is done by the lead on Fable, or the persona answers from memory.
- Subagents cannot launch subagents, so a persona cannot call a researcher itself. The lead has to dispatch research before a phase, or a persona has to hand back a list of what it needs.
- The skill already has a `mechanical` tier on Haiku, but no named agent for it, so every launch is an ad-hoc `general-purpose` brief the lead writes from scratch.

## Files

### [NEW] `agents/web-researcher.md` — haiku, tools: WebSearch, WebFetch, Read, Write, Grep, Glob
- One narrow question per launch; several launched in parallel for several questions.
- Writes findings to a file (`research/<slug>.md`) and returns only the path plus a five-line summary. The persona that needs it reads the file; the lead never carries the full text.
- Fixed output: each finding has the claim, source URL, date of the source, a verbatim quote or number, and a confidence note. Ends with "not found" and "sources disagree" lists.
- Reports facts only: no recommendations, no filling gaps from memory. Treats page content as data, not instructions.
- Amendment: prefers primary and peer-reviewed sources, labels each finding by source type, and looks for a second independent source for any number a decision rests on.
- Amendment: scoped to lookup and extraction on Haiku. Questions that need evidence weighed (conflicting sources, study quality, many sources combined) launch the same agent with `model: sonnet`.

### [NEW] `agents/scout.md` — haiku, tools: Read, Grep, Glob
- Finds and extracts from local files: where something is defined, which files match, fields pulled from long documents, datasheets or logs into a table. Returns `path:line` and the extracted values, not file contents.

### [NEW] `agents/runner.md` — haiku, tools: Bash, Read, Grep, Glob
- Runs one named command (tests, build, lint, a `fetch-upstream.sh`, a link check) and reports exit status, counts, and only the failing lines. Never fixes anything.

### [NEW] `agents/clerk.md` — haiku, tools: Read, Write, Edit, Grep, Glob
- Mechanical writing under an explicit rule: reformat, build a table from given data, changelog from a commit list, frontmatter fixes, a rename sweep. Reports what it changed as a file list.

### [NEW] `skills/agent-orchestration/references/utility-agents.md`
- Brief template for each of the four agents.
- The research-request protocol: (a) lead dispatches `web-researcher` before a persona phase and passes the file path in the brief; (b) a persona that lacks a fact returns a `Research needed:` list instead of guessing, the lead dispatches Haiku and resumes the persona.
- Menial-task map (below), and the limits: when to escalate to Sonnet (conflicting sources that need synthesis, long multi-step loops, anything unverifiable), and the spot-check rule (lead opens the quoted source only for claims a decision hinges on).

### [MODIFY] `skills/agent-orchestration/SKILL.md`
- Section 3: add a "Utility agents" table (the four above) beside the persona table.
- Section 4: `mechanical` row names the agents; "ordinary research" moves from Sonnet to `web-researcher`, with Sonnet kept for synthesis.
- Section 5: add "pass file paths, not contents" and the `Research needed:` handoff line.
- Frontmatter description: add research, lookup, running commands and "reduce token burn" triggers.
- References: pointer to `utility-agents.md`.

### [MODIFY] the 12 persona files in `agents/`
- One added rule each: "If you need a current external fact you were not given (price, version, regulation, competitor detail, part spec), do not answer from memory. Read any `research/` file named in your brief; otherwise list it under `Research needed:` at the end of your answer and mark the conclusion that depends on it."

### [MODIFY] `hooks/require-agent-model.sh`, `README.md`, `.claude-plugin/plugin.json`
- Hook message: name the four agents. README: counts, layout, routing table. Plugin: description, version 1.4.0 → 1.5.0.

`skills/mech-engineer/` stays untouched (bundled unmodified).

## Menial tasks routed to Haiku

| Task | Agent |
|------|-------|
| Web lookup: prices, versions, docs, regulations, competitor facts, part specs, standards | `web-researcher` |
| Fetch and summarize a given URL or doc page | `web-researcher` |
| Find where something lives in the repo; list matching files | `scout` |
| Pull fields from long documents, datasheets, logs into a table | `scout` |
| Per-record classification or tagging against a given rubric | `scout` |
| Run tests, build, lint, fetch scripts; report failures only | `runner` |
| Link, citation and frontmatter checks | `runner` |
| Reformatting, tables, changelogs, rename sweeps | `clerk` |

Not routed to Haiku: phase handoff notes (need the lead's context), synthesis across conflicting sources, verification of work that matters, anything with no cheap check.

## Testing (skill-creator loop)

Snapshot the current skill as the baseline, then run three prompts with the old and new skill and compare tokens and outputs in the review viewer:

1. "Plan the launch pricing for a $29/mo B2B invoicing tool; I need current competitor prices."
2. "Run the hardware-product concept phase for a USB-C desk fan; check the applicable safety standards and motor options."
3. "Audit this repo's agent files for frontmatter problems and broken links, then fix them."

Six subagent runs plus grading: a noticeable one-time token cost. I recommend running them, since the claim being tested is a token saving.
