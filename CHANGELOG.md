# Changelog

Every release of the LastLaugh plugin, newest first. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the versions follow [Semantic Versioning](https://semver.org/). The newest entry must match `version` in `.claude-plugin/plugin.json`; `scripts/check.py` enforces it.

## [1.7.0] - 2026-12-29

### Added
- A plain-speech rule for the lead and every agent: answer first, short plain sentences, say each thing once.
- One format for every agent file, described in `references/agent-format.md`.
- A plan file as the shared state of an orchestration, and a one-writer-per-file rule for parallel agents.
- Routing of software-building work to the skills of the separately installed `ponytail` plugin, each on a model tier.
- `scripts/check.py` and a CI workflow that run it on every push and pull request.
- This changelog.

### Changed
- All 18 agents rewritten to the one format. The three longest personas went from about 180 lines to about 90 with their content kept.
- The seven business personas now have the `Edit` tool.
- The model hook also blocks a launch on the lead model or on `inherit`, and reads its input with `jq`, `python3` or `node`, whichever is present.
- Model table updated to Sonnet 5.6 and Opus 5.6.
- `seo`, `ux-ui`, `hardware-product` and `patent-work` point to `agent-orchestration` for rules they used to repeat.

### Fixed
- `model-map.yaml` now lists `design-auditor` and the four utility agents.
- The phase example in the skill showed `startup-cto` on Sonnet; its file says Opus.
- `finance-lead` used a colour Claude Code does not support.

### Removed
- The "Learning & Memory" sections of three personas. A subagent starts each launch with no memory.

## [1.6.0] - 2026-12-29

### Added
- Four Haiku utility agents: `web-researcher`, `scout`, `runner` and `clerk`.
- A research handoff: personas return a `Research needed:` list instead of answering external facts from memory.

## [1.5.0] - 2026-12-29

### Added
- The `patent-work` addon with the `patent-attorney` and `patent-examiner` personas.
- The `patent-attorney` skill from awesome-skills, bundled unmodified.

## [1.4.0] - 2026-12-29

### Added
- The `design-auditor` persona and the mechanical engineering practice reference.
- The Evaporion `mech-engineer` skill, bundled unmodified.

## [1.3.0] - 2026-12-28

### Added
- The `hardware-product` addon with four engineering personas.

## [1.2.1] - 2026-12-22

### Fixed
- `ux-ui`: restored features lost from Hallmark and anti-ui-slop.

## [1.2.0] - 2026-12-22

### Added
- The `ux-ui` addon.

## [1.1.0] - 2026-12-22

### Added
- The `seo` addon.

## [1.0.0] - 2026-12-19

### Added
- The `agent-orchestration` skill, seven personas and the model-routing hook.
