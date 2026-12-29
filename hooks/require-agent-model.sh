#!/usr/bin/env bash
# PreToolUse hook for the Agent tool. Blocks a subagent launch that
#   1. names no model (it would silently inherit the lead's), or
#   2. puts a subagent on the lead model (Fable plans; it does not execute).
# Exit 2 blocks the launch and returns stderr to Claude, which launches again.
# Set LASTLAUGH_ALLOW_LEAD_SUBAGENT=1 to turn off check 2.
input=$(cat)

# field <key>: print tool_input.<key>, or nothing. Uses the first JSON reader found.
field() {
  if command -v jq >/dev/null 2>&1; then
    jq -r --arg k "$1" '.tool_input[$k] // ""' <<<"$input"
  elif command -v python3 >/dev/null 2>&1; then
    python3 -c 'import json,sys; print((json.load(sys.stdin).get("tool_input") or {}).get(sys.argv[1]) or "")' "$1" <<<"$input"
  elif command -v node >/dev/null 2>&1; then
    node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>console.log((JSON.parse(s).tool_input||{})[process.argv[1]]||""))' "$1" <<<"$input"
  else
    return 1
  fi
}

block() { printf '%s\n' "$@" >&2; exit 2; }

model=$(field model) || { echo "require-agent-model: no jq, python3 or node found; launch not checked" >&2; exit 0; }
type=$(field subagent_type)

[ "$type" = "fork" ] && exit 0            # a fork always runs on the parent's model

# No model on the launch: take the one the agent's own definition sets.
if [ -z "$model" ] || [ "$model" = "inherit" ]; then
  model=""
  name="${type##*:}"                      # drop a "plugin:" prefix
  if [[ "$name" =~ ^[A-Za-z0-9_-]+$ ]]; then
    here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
    for def in "${CLAUDE_PROJECT_DIR:-.}/.claude/agents/$name.md" \
               "$HOME/.claude/agents/$name.md" \
               "$here/../agents/$name.md"; do
      [ -f "$def" ] || continue
      model=$(sed -n 's/^model:[[:space:]]*\([A-Za-z0-9._-]*\).*/\1/p' "$def" | head -n 1)
      break
    done
  fi
  [ "$model" = "inherit" ] && model=""
fi

[ -z "$model" ] && block \
  'Blocked: this subagent launch names no model. Set `model`:' \
  'haiku for mechanical, checkable work (search, extraction, fetching, running a command and reporting),' \
  'sonnet for everyday coding, drafting and research that weighs sources, opus for hard coding and verification.' \
  'For mechanical work prefer the bundled Haiku agents, which set their own model: web-researcher, scout, runner, clerk.' \
  'Then launch it again.'

case "$model" in
  *fable*)
    [ "${LASTLAUGH_ALLOW_LEAD_SUBAGENT:-}" = "1" ] || block \
      'Blocked: this launch puts a subagent on the lead model. Fable plans and decides; it does not execute.' \
      'Launch it on opus, or keep the task in the lead session.'
    ;;
esac
exit 0
