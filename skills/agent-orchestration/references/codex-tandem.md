# GPT-5.6 Sol (Codex), alone or under Fable

Not Anthropic guidance, and not re-verified. Check OpenAI's current docs and prices before relying on it.

GPT-5.6 Sol is close behind Fable for less (roughly $5 / $30 per million tokens against Fable 5.2's $8 / $40).

## Sol on its own

With no Claude Code subscription, use the Codex CLI directly:

```
codex exec -m gpt-5.6-sol "<the build task>"
```

Match effort to difficulty (medium or high for most work; skip the top `ultra` tier).

## Sol under Fable

With Claude Code and a ChatGPT plan (or OpenAI API key) and Node 18.18+, install OpenAI's plugin:

```
/plugin marketplace add openai/codex-plugin-cc
/plugin install codex@openai-codex
/reload-plugins
/codex:setup
```

Sign in with `!codex login`; usage counts against your Codex limits. Fable then delegates implementation to Claude subagents and to Sol through the plugin's `/codex:*` commands.
