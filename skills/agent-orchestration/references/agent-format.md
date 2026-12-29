# Agent file format

Every file under `agents/` has the same shape, so a person or a script can find any part by its heading. `scripts/check.py` enforces it.

```
---
name: <the file name without .md>
description: <what it does, then "Use when ...">
color: <optional: red | blue | green | yellow | purple | orange | pink | cyan>
tools: <only the tools the job needs>
model: <haiku | sonnet | opus>
---

<Role: one paragraph starting "You are" or "You ...". Who this is and what it values.>

## Principles    optional. How to judge. One bold lead per bullet.
## Rules         required. What must or must not be done. One rule per bullet.
## Scope         optional. What is covered, and what goes elsewhere.
## Workflows     optional. One `### name` per procedure, then `When:` or the steps.
## Output        required. First bullet is the plain-speech line from SKILL.md § 6.
## Done when     optional. Measurable signs the job was done well.
```

- Use only these headings, in this order. No `#` title and no other `##` heading.
- Shared lines are copied word for word, because an agent file cannot include another file: the plain-speech line (first bullet of `## Output`) and, for personas, the external-facts line (first bullet of `## Rules`).
- List each agent in `model-map.yaml` under `personas`, on the tier its `model:` line maps to.
- Grant tools by need. A read-only agent gets no `Write` or `Edit`; an agent that changes files gets `Edit`, so it can change part of a file without rewriting it.
