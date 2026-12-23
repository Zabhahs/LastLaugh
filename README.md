# LastLaugh

Agent orchestration for Claude Code, in one package:

- **One skill**, `agent-orchestration`: decides whether work should be split at all, plans it in phases, picks a persona per phase, routes each task to the cheapest model that does it well, and covers briefing, verification and handoff.
- **Seven persona subagents**: `startup-cto`, `finance-lead` and `solo-founder` on Opus, where mistakes are expensive and hard to check; `devops-engineer`, `product-manager`, `growth-marketer` and `content-strategist` on Sonnet.
- **One hook** that blocks any subagent launch that names no model, so a subagent never silently inherits the lead session's model.

## Install as a plugin

```
/plugin marketplace add Zabhahs/LastLaugh
/plugin install lastlaugh@lastlaugh
```

The skill is then `lastlaugh:agent-orchestration`, and the personas are available to the Agent tool.

## Addons

Addons are separate plugins in the same marketplace. Each runs on its own and uses `agent-orchestration` for model routing when the core plugin is installed too.

### UX/UI

```
/plugin install lastlaugh-ux-ui@lastlaugh
```

One skill, `lastlaugh-ux-ui:ux-ui`, for designing, building, redesigning, reviewing and finishing web UI. It is synthesized from [Hallmark](https://github.com/Nutlope/hallmark) and [anti-ui-slop](https://github.com/uizze/uizze/tree/main/skills/anti-ui-slop):

- a mode table that says which source leads (changes to an existing screen reuse the project's own system; new pages and named redesigns follow Hallmark);
- a ten-item floor of bans, a short design contract, the states every screen and control needs, and a finish gate that ends in a critique by a fresh subagent;
- routing for multi-screen work on the `agent-orchestration` tiers.

Both upstream packages are bundled unmodified under `addons/ux-ui/skills/ux-ui/`, with their linters (`hallmark/scripts/sloplint.mjs`, `anti-ui-slop/scripts/count-finish.mjs`). The linters need Node 18 or later; Hallmark's screenshot checks also need `puppeteer-core` and Chrome. To install by copying, copy `addons/ux-ui/skills/ux-ui` into `<target>/skills/`.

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

## Model routing in brief

| Work | Model |
|------|-------|
| Mechanical, checkable: search, extraction, fetching, running a command | Haiku |
| Everyday coding, drafting, research, most personas | Sonnet |
| Hard coding, verification of work that matters, high-stakes personas | Opus |
| Planning, orchestration, ambiguous judgment | Fable, as the lead session |

The skill has the full table, effort levels, and when not to orchestrate.

## Other models

The routing is defined by tier (mechanical, everyday, hard, lead), not by vendor. `skills/agent-orchestration/references/model-map.yaml` maps each tier to a model per provider: the Anthropic block is filled in, and there is an unfilled stub for a hosted DeepSeek deployment to copy. `model-tiers.md` beside it explains how to fill one in. It is a stub: nothing loads the map automatically, and no non-Claude mapping has been tested.

## Notes

- The hook needs `jq`. Without it, launches are allowed.
- The hook applies to every subagent launch wherever the plugin is enabled. Forks, and agents whose definition sets a model, pass.
- Model names and prices in the skill follow Anthropic's guidance as of November 2026. Re-check them over time.

## Layout

```
.claude-plugin/   plugin and marketplace manifests
skills/agent-orchestration/
  SKILL.md
  references/prompt-lines.md
  references/model-map.yaml
  references/model-tiers.md
  references/codex-tandem.md
agents/           the seven personas
hooks/            hooks.json and the model check
addons/ux-ui/     the UX/UI addon plugin
  .claude-plugin/plugin.json
  skills/ux-ui/SKILL.md
  skills/ux-ui/hallmark/       Hallmark, unmodified (MIT)
  skills/ux-ui/anti-ui-slop/   anti-ui-slop, unmodified (Apache-2.0)
LICENSE           MIT license for this repository
NOTICE.md         attribution and license for adapted material
```

## License

MIT. See `LICENSE`.

The personas and the phase structure are adapted from [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills), also MIT. Its copyright notice and license text are kept in `NOTICE.md`, as that license requires.

The UX/UI addon bundles two third-party packages under their own licenses, not this repository's: Hallmark (MIT) and anti-ui-slop (Apache-2.0, with its own third-party notices). Each folder keeps its license and notice files; `NOTICE.md` lists them.
