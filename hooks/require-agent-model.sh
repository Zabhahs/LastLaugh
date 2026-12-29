#!/usr/bin/env bash
# PreToolUse hook for the Agent tool: every subagent launch must name a model.
# Exit 2 blocks the launch and returns the message below to Claude, which
# then launches again with a model.
command -v jq >/dev/null 2>&1 || exit 0   # no jq: don't block work

input=$(cat)
model=$(jq -r '.tool_input.model // ""' <<<"$input")
type=$(jq -r '.tool_input.subagent_type // ""' <<<"$input")

[ -n "$model" ] && exit 0
[ "$type" = "fork" ] && exit 0            # a fork always runs on the parent's model

# An agent whose definition sets a model (the bundled personas do) passes.
name="${type##*:}"                        # drop a "plugin:" prefix
if [[ "$name" =~ ^[A-Za-z0-9_-]+$ ]]; then
  here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
  for def in "${CLAUDE_PROJECT_DIR:-.}/.claude/agents/$name.md" \
             "$HOME/.claude/agents/$name.md" \
             "$here/../agents/$name.md"; do
    [ -f "$def" ] && grep -qE '^model:[[:space:]]*[A-Za-z]' "$def" && exit 0
  done
fi

cat >&2 <<'MSG'
Blocked: this subagent launch names no model. Set `model`:
haiku for mechanical, checkable work (search, extraction, fetching, running a command and reporting),
sonnet for everyday coding, drafting and research that weighs sources, opus for hard coding and verification.
For mechanical work prefer the bundled Haiku agents, which set their own model: web-researcher, scout, runner, clerk.
Then launch it again.
MSG
exit 2
