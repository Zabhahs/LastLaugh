---
name: agent-orchestration
description: Plan and run multi-step or cross-domain work with the cheapest model that does each piece well. Decides whether to orchestrate at all, splits work into phases, picks a persona agent per phase (startup-cto, growth-marketer, solo-founder, product-manager, content-strategist, devops-engineer, finance-lead), routes each task to Haiku, Sonnet, Opus or Fable at the right effort, briefs and verifies subagents, and hands context between phases. Use when asked to orchestrate, delegate, plan phased work, run a persona, choose which model or effort to use, set up advisor mode, or cut token cost on agent work.
---

# Agent orchestration

Three decisions, in this order: whether to split the work, who does each piece, and on which model.

Model facts here follow Anthropic's model-selection and cost guidance as of November 2026. Prices and rankings move; re-check before relying on a number.

## 1. Decide whether to orchestrate

Orchestration pays in one shape: **many independent pieces**, ideally more than fits one context (per-file, per-document, per-record work, parallel research, several domains at once). In Anthropic's measurements a frontier planner with cheaper workers then cost about half as much as the frontier model alone.

When the work is one chain of dependent steps, or fits in a single context, the plan, handoff and merge are overhead. One model at lower effort came out ahead in every such case measured. Run it in one session.

Judge cost per completed task, not per token. A cheap model that needs retries is not cheap.

## 2. Plan the work

State the objective, not the method:

```
Objective: what done looks like
Constraints: team, budget, deadline, things not to touch
Success criteria: how it will be checked
```

Break it into phases. Give each phase one persona (or none), the skills it needs, the model, and its output:

```
Phase 1: Technical foundation
  Persona: startup-cto        Model: opus
  Skills: whichever installed skills fit
  Output: architecture decision record, deployed skeleton
```

Four shapes cover most work:

| Pattern | Shape | Use for |
|---------|-------|---------|
| Solo sprint | One objective, persona changes per phase | MVPs, side projects, solo founders |
| Domain deep-dive | One persona, several skills stacked | Audits, architecture reviews, due diligence |
| Multi-agent handoff | Personas review each other's work, one decides | High-stakes decisions, launch readiness |
| Skill chain | No persona, skills in sequence | Repeatable pipelines and checklists |

## 3. Pick who does each piece

Personas are subagents with their own judgment and priorities. Launch one with the Agent tool by name; each sets its own model.

| Persona | Model | Use for |
|---------|-------|---------|
| `startup-cto` | Opus | Architecture, stack choice, technical due diligence |
| `finance-lead` | Opus | Runway, unit economics, pricing, fundraising models |
| `solo-founder` | Opus | Cross-domain trade-offs when one person does everything |
| `devops-engineer` | Sonnet | CI/CD, infrastructure, monitoring before launch |
| `product-manager` | Sonnet | Specs, prioritization, success metrics |
| `growth-marketer` | Sonnet | Launch sequence, channels, funnels on a small budget |
| `content-strategist` | Sonnet | Topic clusters, editorial plans, content audits |

Opus goes to the personas whose mistakes are expensive and hard to check: architecture that is costly to reverse, financial models, and trade-offs across several domains. The rest produce work that is quick to review and redo. The `model:` line in each file under `agents/` is what runs; edit it there. This table and `references/model-map.yaml` only index it.

Rules:

1. One persona per phase. Switch between phases; don't blend two voices in one prompt.
2. Personas are optional. Procedural work needs only skills.
3. Skills stack freely; load what the phase needs and nothing else.
4. The human decides. A plan is a proposal; any phase, persona or model choice can be overridden.

## 4. Route each task to a model

The table names Claude models. On any other model family, read `references/model-map.yaml` and use the model its active provider lists for the same tier (mechanical, everyday, hard, lead).

| Tier | Work | Model | Starting effort |
|------|------|-------|-----------------|
| mechanical | Search, listing, extraction, classification, fetching, running a command and reporting. High volume, checkable output. Not long agentic loops. | Haiku 5.5 (`haiku`) | default |
| everyday | Everyday coding, multistep tool use, drafting, ordinary research, most persona work | Sonnet 5.5 (`sonnet`) | `medium` for coding and tool use, `low` for content and extraction |
| hard | Hard coding and debugging, work where Sonnet fell short, verification of work that matters | Opus 5.5 (`opus`) | `medium`, `high` for hard cases |
| lead | Planning, orchestration, ambiguous judgment, the most demanding long-horizon reasoning | Fable 5.2 (`fable`), the lead session | `high`; lower for routine turns |

List prices per million tokens, input / output: Haiku 5.5 $0.10 / $0.50, Sonnet 5.5 $2 / $10, Opus 5.5 $4 / $20, Fable 5.2 $8 / $40.

- **Name the model on every subagent launch.** An unnamed subagent inherits the lead's model. The bundled hook blocks launches that name none.
- **Start one tier down and escalate on failure.** Where there is a check (tests, a rubric, a validator), run on the cheaper tier and re-run only the failures one tier up.
- **Try lower effort before a different model.** Effort is the first cost lever, the model the last.
- **Switch models between tasks, not inside a conversation.** A mid-conversation switch cold-starts the prompt cache. Route by launching a subagent on the right model.
- **Don't launch Fable subagents for execution.** Fable plans; if a subtask needs that level of judgment, bring it back to the lead.

Effort notes: Fable gets most of its gain by `high`; go to `xhigh` only where a gain is measured. Lower levels stop early more often on long tasks. From `medium` up, a prompt line telling the model to think less does nothing; lower the effort instead.

**Advisor mode** is the alternative wiring: a cheaper executor (Sonnet or Opus) runs the session and consults Fable on hard decisions (`/advisor fable`, or `advisorModel` in settings). It pays only when the executor actually consults, so try the executor at higher effort first.

## 5. Brief, verify, hand off

Brief a subagent like a peer who has seen none of the conversation:

- the goal and why it matters
- what is already ruled out
- the files or sources to read
- a narrow, explicit scope
- the form of the answer you want back (the conclusion, not file dumps), in plain words and as short as the content allows

Verify work that matters with a fresh subagent that gets the artifact and the spec, not your conclusion. Don't delegate what a handful of direct tool calls would do.

Between phases, pass context forward:

```
Phase [N] complete.
Decisions: [key decisions and why]
Artifacts: [files and docs created]
Open items: [what the next phase must resolve]
Switching to: [persona] on [model] with [skills]
```

## 6. Speak plainly

One rule for the lead and every subagent, in plans, briefs, handoffs and replies to the user:

```
Speak in plain, direct English. Answer first. Use short sentences and everyday words. Say each thing once: no preamble, no recap, nothing your reader already knows. Stop when the point is made. A deliverable keeps the detail its job needs; cut everything else.
```

Every bundled persona carries this line, because an agent file cannot include another file. Put it in the brief of a plain agent. When you change it, change it here and in each file under `agents/`.

The lead also reports a subagent's result as its conclusion, without repeating the report, and never lets two agents tell the user the same thing.

## References

- `references/prompt-lines.md` — prompt lines to remove from older prompts, and the lines to add when a model stops early, skips verification, or over-delegates. Read when writing or auditing a system prompt or agent file.
- `references/model-map.yaml` and `references/model-tiers.md` — the tier schema, the model that fills each tier per provider, and how to fill in a provider that is not Claude. Includes an unfilled stub for a hosted DeepSeek deployment. Read when the session runs on other models or the user asks to port the routing.
- `references/codex-tandem.md` — running GPT-5.6 Sol through Codex alone or under Fable. Read only if the user asks about Codex or Sol.

## Before you start

1. Is the work many independent pieces? If not, one session at lower effort.
2. Does each phase have an output and a way to check it?
3. Does every subagent launch name a model, one tier down where a check exists?
4. Is effort set to match the work?
