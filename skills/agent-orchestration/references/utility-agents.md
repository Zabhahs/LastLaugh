# Utility agents

Four Haiku agents take the work that fills a context without needing judgment: web lookups, finding things in files, running commands, rule-based edits. The point is twofold. Haiku costs a small fraction of the lead's price per token, and the search results, logs and file contents stay in the utility agent's context, so the lead and the personas keep theirs for the decision.

## What goes where

| Task | Agent |
|------|-------|
| Web lookup: prices, versions, documentation, regulations, standards, competitor facts, part specs, what a study found | `web-researcher` |
| Fetch a given URL and pull out named facts | `web-researcher` |
| Find where something is defined or used; list files that match | `scout` |
| Pull fields from long documents, datasheets or logs into a table | `scout` |
| Tag or classify records against a rubric you supply | `scout` |
| Run tests, a build, a linter, a fetch or setup script; report failures only | `runner` |
| Link, citation and frontmatter checks | `runner` |
| Reformat, build a table from data, changelog from commits, rename sweep, frontmatter fixes | `clerk` |

Keep on the lead or a higher tier:

- Phase handoff notes. They need the lead's context, which a fresh agent does not have.
- Synthesis across sources that disagree, or judging how good a study is. Launch `web-researcher` with `model: sonnet` (see below).
- Verification of work that matters. That is the hard tier.
- Anything with no cheap way to check the result.
- Anything two or three direct tool calls would do. A launch has overhead of its own.

## Research for personas

A subagent cannot launch another subagent, and only the two patent personas have web tools. Research for the others therefore goes through the lead, in one of two ways.

The patent personas (`patent-attorney`, `patent-examiner`) do their own prior-art searching under their own confidentiality rules. Do not route that to `web-researcher`, and never put draft or claim text in a research brief: a search query is a disclosure to an outside service.

**Before the phase.** When planning a phase, list the current external facts the persona will need. Launch one `web-researcher` per question, in parallel, each writing to its own file under `research/`. Put the file paths in the persona's brief. The persona reads the files; the lead carries only the five-line summaries.

**After the phase.** Each persona is told not to answer current external facts from memory. If it lacks one, it finishes what it can and ends with:

```
Research needed:
- <question> — needed for <which conclusion>
```

Launch `web-researcher` for each item, then resume the persona (SendMessage to the same agent, so it keeps its context) with the file paths. Do not relay the findings in your own words: pass the path.

## Haiku or Sonnet for research

`web-researcher` runs on Haiku by default. That fits a narrow, checkable lookup: one question, an answer that exists on a page, a quote that proves it.

Launch it with `model: sonnet` when the question needs judgment about evidence:

- sources are known or found to disagree and someone has to weigh them
- the answer depends on how good the studies are (sample, method, who funded it)
- more than a handful of sources have to be combined into one picture
- the primary text is paywalled and the answer has to be pieced together from previews, test reports and guidance, as with most safety standards. In a test on fan safety standards, Haiku correctly reported the clause values as not found, while Sonnet recovered them from standard previews and published test reports.
- a first Haiku pass came back with "sources disagree" on the point that matters

Split a broad question into narrow ones first. Five Haiku lookups in parallel usually beat one long Sonnet search, and a long open-ended loop is where Haiku does worst.

## Checking what comes back

Haiku can misread a page. The output forms make checking cheap:

- `web-researcher` gives a URL and a verbatim quote per finding. For a claim a decision rests on, open that one URL and confirm the quote. Skip this for background facts.
- Prefer findings marked primary or peer-reviewed. Treat `vendor claim` and `anecdote` as unconfirmed, and `single source` numbers as provisional.
- `scout` gives `path:line`. Open the line if the answer is surprising.
- `runner` gives the exact command and exit status. "Did not run" is not a pass.
- `clerk` gives a file list. Read the diff.

If a utility agent's answer fails its check, re-run that one task a tier up instead of correcting it by hand in the lead.

## Briefs

Keep briefs short and specific. Each agent already knows its output form.

```
web-researcher
Question: <one question, with the region, date range or product tier that matters>
Needed for: <the decision it feeds, in a line>
Already known: <what not to re-find>
Write to: research/<topic>.md
```

```
scout
Find: <what to locate or extract; for extraction, the exact field names>
Where: <folders or file patterns>
Return: <locations | a table with these columns | a count>
```

```
runner
Run: <the command, or the check to perform>
In: <directory>
Report: <anything beyond the default, e.g. timings>
```

```
clerk
Rule: <the change, in one sentence, with one before/after example>
Files: <paths or patterns>
Leave alone: <anything nearby that must not change>
```
