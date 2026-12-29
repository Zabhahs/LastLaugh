# Prompt lines

Current models follow instructions closely, and prompts written for earlier models are usually too prescriptive. Add a line only when the matching behavior shows up, one at a time, and check its cost.

## Remove first

- Lines asking the model to show, echo or explain its reasoning in the response. They invite a `reasoning_extraction` decline, and a flagged session can be moved to another model. Read the thinking summaries instead.
- Lines telling it to think less, "do not be lazy", "minimize tool calls", and other workarounds for older models.
- Token budgets written into the prompt, and hard style rules nobody needs any more.
- Lines that tell the model to delegate, if it starts more subagents than the work needs.
- Cautions that have piled up in memory, notes and instruction files whose reason no longer holds. Rewrite "never" rules to carry their scope and the exception.

## Stops early, or asks permission it doesn't need

System prompt, under a `# Finishing work` heading. Most useful for agentic work at `low` or `medium` effort. Costs about 30% more output tokens.

```
Please avoid stopping while you still owe work the user asked for. Be persistent and do not stop unless needed. While status notes are welcome, as is clarifying with the user on open decisions, carry on with work that does not depend on the user's answer without unnecessary stops. If you notice yourself inviting the user to redirect you or offering to wait, instead proceed on the next part of the task. You may meet ordinary obstacles like errors, timeouts, locked files, empty results or failing tools. Diagnose them first, and when they are not real blockers, work through them with the access you have (wait and retry, fix the request, use another tool or source) rather than stopping unnecessarily. If someone clearly decided something is a hard blocker, such as a file marked not to be touched, access that was intentionally withheld, or a safety guardrail, leave it alone, say plainly what you found, and look for another safe way to finish the task. Stopping before the task is complete is very rarely merited - as in when the task can't move forward without user input, or where the blocker is deliberate and should not be worked past. This does not override the need for confirmation on risky or destructive actions.
```

Keep a confirmation step for risky or irreversible actions.

## Adds to messy code instead of restructuring it

```
You are the owner and long-term maintainer of this codebase, and its design is up to you.
```

Uses about 1.7x the output tokens and makes changes nobody asked for, so review the diff. When the change should be as small as possible, use this instead:

```
Don't add features, refactor, or introduce abstractions beyond what the task requires.
```

## A low-effort coding worker reports "done" without running anything

```
When you change code that can be run, built, or type-checked, run a real check that exercises the change before reporting it done: the project's tests, type-checker, or build, or the changed command itself. A syntax-only check, or a check command that failed to start, does not count. Only if no real check can run here, say which one you did not run and why instead of reporting the change as done.
```

## Approvals

Name the exact action ("Yes, run the migration on the staging database"), not a bare "continue". Approval rules are applied as written, so say which actions they cover.

## Progress claims

```
Before reporting progress, audit each claim against a tool result from this session. If something is unverified, say so. If tests fail, say so with the output.
```

## Final reports

```
Write for an intelligent but low-context reader. The person reading has not seen your tool calls, your reasoning or the files you opened. Put the key points in the first few sentences. Use plain words and full sentences. Do not use a term or abbreviation that you made up during the work.
```

## Long, repetitive answers

The line every bundled persona carries. Add it to a plain agent's brief.

```
Speak in plain, direct English. Answer first. Use short sentences and everyday words. Say each thing once: no preamble, no recap, nothing your reader already knows. Stop when the point is made. A deliverable keeps the detail its job needs; cut everything else.
```
