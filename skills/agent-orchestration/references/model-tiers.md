# Applying the routing schema to other models

The skill routes by **tier**, not by vendor. `model-map.yaml` holds the tiers and, per provider, the model that fills each one. To run the schema somewhere other than Claude Code, fill in a provider block there and set `active` to it.

## What carries over

- The decision order: whether to orchestrate, plan the phases, pick who does each piece, pick the tier.
- Start one tier down and escalate on failure. Try lower effort before a bigger model. Switch models between tasks, not inside a conversation.
- Briefing, verification and handoff.
- The personas. Each file under `agents/` is a system prompt with a short header; the `personas` section of the map says which tier it runs on.

## What does not

- Model names, prices, and the effort levels in `SKILL.md`. They describe Claude models.
- `references/prompt-lines.md`. Those lines were tested on Claude models; treat them as starting points to test.
- The hook. It checks Claude Code's Agent tool. Another harness needs its own check that every worker launch names a model.

## Filling in a provider

1. **List the models the host serves**, with price, context window, and whether each supports tool calling.
2. **Place each on a tier by running your own tasks**, not by its name. Use a handful of real tasks per tier with a known right answer:
   - `mechanical`: extraction and search tasks. Pick the cheapest model that gets them right.
   - `everyday`: a multistep task with ten or more tool calls. Pick the cheapest model that finishes without losing the thread or malforming calls.
   - `hard`: the tasks the everyday model failed. Pick the model that fixes them.
   - `lead`: a planning task that must be split and delegated. Often the same model as `hard`.
3. **Find the effort control.** If the host exposes a reasoning or thinking setting, record its levels and a starting level per tier. If not, write `none`; the "lower effort first" rule then becomes "smaller model first".
4. **Record how the harness launches a worker on a different model.** If it cannot, the schema reduces to one model with phases and personas, which is still useful.
5. **Compare cost per completed task**, counting retries, before trusting the mapping.

## The DeepSeek stub

`deepseek-hosted` in the map is an unfilled example for a hosted DeepSeek 4.1 Flash deployment and its sibling models. Every id in it is a placeholder. Nothing here has been run against that model family.
