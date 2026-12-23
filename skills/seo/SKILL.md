---
name: seo
description: SEO, GEO and AEO — audit, plan and fix search visibility for a website (the project's own pages by default) across traditional search (Google, Bing), generative engines (AI Overviews, ChatGPT Search, Perplexity, Gemini) and answer engines (featured snippets, People Also Ask, voice). One workflow synthesized from SEO-GEO-AEO-Skill and claude-seo — pick a mode, gather evidence at the tier the machine supports, score three dimensions, report with evidence, fix through the project's normal gates — with subagent and model routing that follows the agent-orchestration skill. Use for a site or page audit, technical SEO, schema / JSON-LD, sitemap and robots, metadata, Core Web Vitals, E-E-A-T and content quality, AI-search or llms.txt readiness, topic clusters, content briefs, an SEO plan, or when someone says "SEO", "GEO", "AEO", "why isn't this ranking" or "AI search". Not for the visual design of a page.
---

# SEO / GEO / AEO

One workflow from two sources. **SEO-GEO-AEO-Skill** supplies the shape of an audit that needs no tooling: confirm the scope, crawl before concluding, score three dimensions, hand over one prioritized report. **claude-seo** supplies the depth: thirty task playbooks, twenty specialist briefs, reference thresholds and a set of deterministic scripts. This file decides the mode, the evidence tier, the rules and the routing; the `claude-seo/` folder beside it, once fetched (§ 8), is loaded only when a step needs it.

Three dimensions, always named separately:

- **SEO**: can a search engine crawl, index, understand and rank the page.
- **GEO**: will a generative engine retrieve the page and cite it in a synthesized answer.
- **AEO**: can an engine lift one direct answer out of the page (snippet, People Also Ask, voice).

The user's request and the project's own documents outrank this skill.

## 1. Pick the mode

| Mode | When | Leads | Output |
|---|---|---|---|
| **Quick audit** (the default for "check my SEO") | A site or URL, no depth named | § 5, one session | Three scores, top priorities, in chat; a report file only if asked |
| **Full audit** | "Full", "comprehensive", pre-launch, or the owner picks it | § 5 with the § 7 fan-out; `claude-seo/skills/seo-audit/SKILL.md` for depth | Dated report file (§ 6) |
| **One topic** | Schema, sitemap, technical, content, images, hreflang, GEO, agent readiness, backlinks, local, SXO, drift | The matching playbook in § 8, one session | Findings and the fix, scoped to the topic |
| **Plan** | Strategy, topic clusters, content briefs, programmatic or comparison pages | `seo-plan`, `seo-cluster`, `seo-content-brief` under a persona (§ 7) | A plan document, not page edits |
| **Fix** | Apply findings to this codebase | § 4 and the project's gates | A diff; page work goes through the project's UI review |

Scope question: SEO-GEO-AEO-Skill asks "quick or full?" before every audit. Here, infer it from the request and say which was chosen in one line. Ask only when the answer would change the cost materially (a full audit of a large third-party site), once, as a question that stands alone: what it is, why it matters, the options and a recommendation.

## 2. Read the product first

When the site is the project's own, the source is better evidence than a fetch. Read it, and cite `file:line`:

1. Whatever controls indexing: `robots.txt` or its generator, the sitemap, any `X-Robots-Tag` header rule, and `noindex` meta. Find out whether the site is closed to search on purpose (pre-launch, staging, a preview host). Check what production actually serves before trusting the source, since the two can differ until a deploy. Opening a closed site or a new page to search is the owner's product decision, never a fix applied in passing.
2. The root layout or template and its metadata, then the public pages. Signed-in, auth and API routes should stay out of the index.
3. What does not exist yet: check for a sitemap, share images, per-page metadata, JSON-LD and `llms.txt` before recommending or dismissing them.
4. The product's own documents (spec, requirements, README) for what it is and who it is for; keyword and intent judgments start there, not from guesses.
5. The page itself, rendered, when it can be run (a dev server or the deployed URL).

Recommend fixes in the framework's own mechanism, not `<head>` edits or plugins. In Next.js App Router that is the `metadata` export or `generateMetadata`, `app/sitemap.ts`, `app/robots.ts`, `opengraph-image`, and a JSON-LD `<script type="application/ld+json">` rendered by a server component.

For someone else's site, skip to § 3.

## 3. Evidence tiers

Use the lowest tier that answers the question, and say in the report which tier each finding came from.

| Tier | What | Available here | Good for |
|---|---|---|---|
| **A. Fetch and read** | A page fetch, the built-in browser for rendered DOM, WebSearch, the source code | Always | Titles, meta, headings, canonicals, robots, sitemap, schema present or absent, content, E-E-A-T, snippet structure |
| **B. Scripts** | `claude-seo/scripts/` through its launcher (§ 8): bounded crawler, 49 deterministic on-page checks, TLS and header check, rendered fetch, schema validation, drift baselines | After the fetch and setup steps in § 8; needs Python 3.11 to 3.14 | Whole-site crawls, repeatable counts, drift |
| **C. Credentialed or paid** | Search Console, GA4, CrUX and PageSpeed keys, Bing Webmaster, DataForSEO, PostHog | Only if the owner has connected them | Field Core Web Vitals, real queries and traffic, indexation status, backlinks, rank data |

Rules for the tiers:

- A tier that is not available is named as not available, with the tool that would answer (for example PageSpeed Insights for Core Web Vitals). Never estimate its numbers.
- Tier B setup creates a virtual environment and downloads packages and a Chromium build. Run it only when the owner asks for it. Never fall back to a global `pip` or `npm install -g`.
- Tier C needs keys and, for DataForSEO, money. Each is the owner's decision; put it as a standalone question with what it is, what it costs, and what it would add.

## 4. The floor

Binds every mode.

1. **Look before saying "missing".** A page, schema type or section is absent only after the nav, footer, sitemap and the fetched pages were checked. If it exists elsewhere on the site, evaluate it there.
2. **Every finding carries its evidence**: the URL or `file:line`, and the observed text or value. A finding that could be pasted into any site's report is cut.
3. **Nothing invented.** No rating, review count, price, author, credential, statistic or testimonial goes into JSON-LD or copy unless the product supplied it. Unconfirmed items go in a `TO CONFIRM` list for the owner. E-E-A-T advice never overrides it.
4. **No guessed measurements.** Core Web Vitals, backlinks, rankings and traffic come from a tool run in this session or are listed as not assessed.
5. **Nothing leaves the machine without a yes.** No push, no IndexNow or Indexing API submission, no Search Console change, no CMS publish, no paid API call until the owner approves that specific action.
6. **Credential stores are off limits.** Never read or edit `~/.config/claude-seo/`, `$CLAUDE_SEO_PROFILE_DIR` or any `.shopify-env`. claude-seo enforces this with a hook that is not wired in here (§ 8), so the rule stands in for it.
7. **Crawl only what was asked for**, respecting `robots.txt`, within the bounded defaults (100 pages unless a higher number is named).
8. **SEO does not outrank the page.** Copy changes keep the product's voice; no keyword stuffing, no FAQ block that exists only for schema, no hidden text. Any change to a rendered page passes the project's own UI review.
9. **Calibrate.** A site in good shape is told so. Do not manufacture problems to fill a matrix.

## 5. The audit

**Collect.** Start from the given URL (or § 2 for this codebase). Fetch `robots.txt` and the sitemap alongside it. From the nav, footer and sitemap, build the page map, then fetch the pages that carry signal: about or team, product or services, proof (case studies, work), blog index and a few individual posts, contact, FAQ. Quick: the homepage and up to six pages. Full: every content page, skipping legal pages, login, thank-you pages and deep pagination. A page that fails to load is noted and the audit continues.

**Assess.** The short list per dimension; the playbooks in § 8 hold the long ones.

- **SEO, technical**: title (present, about 50 to 60 characters, unique), meta description, one H1 and a logical heading order, clean URL, canonical, robots meta and accidental `noindex`, viewport, image alt text, internal links with descriptive anchors, Open Graph and Twitter cards, sitemap coverage, HTTPS, rendering that does not depend on client JavaScript for main content.
- **SEO, content and structure**: depth against the page's job, a clear primary topic, visible dates where freshness matters, scannability, JSON-LD present, valid and of the right type.
- **GEO**: who is behind the site (named people, credentials, about page, contact), Organization schema and `sameAs` links, a consistent entity name, specific citable facts, a claim stated plainly near the top, sources cited, an original point of view, AI crawlers not blocked by accident, passages that stand alone when quoted. `llms.txt` is optional and Google Search ignores it; report it as present or absent, not as a defect.
- **AEO**: a question-phrased heading followed by a direct answer of roughly 40 to 60 words, an "X is ..." definition of the core topic, lists and tables an engine can lift, FAQ or HowTo markup only where the page really has that content, conversational long-tail questions covered.

**Score.** Each dimension 1 to 10: 1 to 3 invisible or penalized, 4 to 5 below average, 6 to 7 sound with specific gaps, 8 to 9 strong, 10 exemplary. A full audit that ran Tier B adds claude-seo's weighted 0 to 100 Health Score, using the table in `claude-seo/skills/seo-audit/SKILL.md`; without Tier B, do not produce that number.

**Synthesize.** Before bucketing, walk claude-seo's four phases (perceive, analyze, validate, act; `claude-seo/skills/seo/references/thinking-framework.md`): what was observed, what connects, what would falsify the finding, what to do. Then sort into Critical, High, Medium and Quick win, each with effort, expected effect, and how to verify it after the fix.

**In chat**, keep it short: pages reviewed, the three scores with a status, the top three priorities named specifically, the biggest strength. Detail goes in the report.

## 6. The report

A full audit is saved as `docs/reports/YYYY-MM-DD-seo-audit.md`, or wherever the project keeps reports: it names the previous SEO audit, if one exists, and lists what changed since. Sections, in order: summary and scores; pages audited (URL, type, note); SEO, GEO and AEO findings as signal, finding, status, evidence; priority matrix (priority, issue, dimension, effort, effect, how to verify); what is working; not assessed and which tool would assess it; `TO CONFIRM`.

Word or PDF output only when asked, through the session's document skills. SEO-GEO-AEO-Skill's report design (cover page, colour-coded score tables) is a usable layout for that; drop its attribution footer and its hard-coded session paths. claude-seo's `google_report.py` produces PDF, HTML and XLSX from an `audit-data.json` at Tier B.

## 7. Orchestration

This skill is a skill chain under `agent-orchestration`: tiers as that skill defines them, the lead session owning judgment.

- **A quick audit, one page or one topic is one session.** It is a chain of dependent steps; splitting it is overhead.
- **A full audit is many independent pieces**, and that is when to fan out. The lead does § 2 and the collect step once, saves the fetched pages to one folder (`<domain>-audit/raw/` in the scratchpad, as claude-seo's Stage 0 does), and every worker reads that folder instead of fetching again.
- **A plan takes a persona, one per phase**: `content-strategist` for topic clusters, briefs and the editorial system; `growth-marketer` when the question is whether organic search is the right channel and in what order; `startup-cto` only when a finding needs an architecture change (rendering strategy, routing). Audits and fixes need no persona.

| Piece | Tier | Model on the launch |
|---|---|---|
| Fetch and list: page map, sitemap and robots contents, schema types per page, title and meta table, running a Tier B script and reporting its output | mechanical | `haiku` |
| One specialist over the shared corpus: technical, content, schema, sitemap, performance, GEO, agent readiness, SXO, cluster, backlinks | everyday | `sonnet`, effort `medium` (`low` for content extraction) |
| Check the Critical findings and any JSON-LD or metadata fix before it is applied; a specialist whose output failed its check twice | hard | `opus` |
| Mode, scores, synthesis, priorities, what to ask the owner | lead | stays with the lead session; never a Fable subagent |

- **claude-seo's twenty agents are not registered as agent types here.** Launch a `general-purpose` agent with the model named, and make its brief: read `<this skill's folder>/claude-seo/agents/<name>.md` as your role and `<this skill's folder>/claude-seo/skills/<name>/SKILL.md` as your method, then § 4 of this file verbatim, the corpus folder, and the form of the answer (findings with evidence, as `findings/<name>.md`). Their files set `model: sonnet`, which matches the table; the model on the launch is what counts.
- **Name the model on every Agent launch**; the model-check hook blocks one that does not. The evidence rule is the check, so start a tier down and re-run only the failures a tier up.
- **Skip a specialist the site does not need**: local and maps without a physical business, e-commerce without products, hreflang with one language, drift without a baseline, anything that needs a tier that is not available.
- **Between phases**, pass the handoff block from `agent-orchestration` § 5.

## 8. The upstream package

`claude-seo` is not shipped in this repository. Fetch it once, pinned to the commit this skill was written against, into the folder beside this file:

```bash
bash "<this skill's folder>/fetch-upstream.sh"
```

The script clones [claude-seo](https://github.com/AgriciDaniel/claude-seo) at commit `f599db7` (3.0.0, MIT) into `claude-seo/` and removes its `CLAUDE.md` and `AGENTS.md`, which would otherwise load as project instructions. Read it before running it; it downloads third-party code. Without the fetch, § 1 to § 6 still work at Tier A, and the playbooks and scripts below are unavailable. Load a file from the package only when the step needs it.

- **Playbooks** in `claude-seo/skills/<name>/SKILL.md`: `seo-audit`, `seo-page`, `seo-technical`, `seo-content`, `seo-content-brief`, `seo-schema`, `seo-sitemap`, `seo-images`, `seo-geo`, `seo-agentic`, `seo-plan`, `seo-cluster`, `seo-sxo`, `seo-programmatic`, `seo-competitor-pages`, `seo-hreflang`, `seo-backlinks`, `seo-drift`, `seo-local`, `seo-maps`, `seo-ecommerce`, `seo-google`, `seo-publish`, `seo-flow`. Its `/seo <command>` maps to the playbook of the same name. Thresholds and rubrics are in `claude-seo/skills/seo/references/` (Core Web Vitals, E-E-A-T, schema types, quality gates).
- **Paths.** Its files write `${CLAUDE_PLUGIN_ROOT}`; here that means the fetched `claude-seo` folder.
- **Scripts** (Tier B), from a shell:
  ```bash
  export CLAUDE_PLUGIN_ROOT="<this skill's folder>/claude-seo"
  export CLAUDE_SEO_DATA_DIR="<a git-ignored folder in the project, e.g. .claude/seo-runtime>"
  # export CLAUDE_SEO_PYTHON=<path to python>     # only if Python is not on PATH
  "$CLAUDE_PLUGIN_ROOT/scripts/claude-seo" doctor --json      # readiness, changes nothing
  "$CLAUDE_PLUGIN_ROOT/scripts/claude-seo" setup              # only when the owner asks
  "$CLAUDE_PLUGIN_ROOT/scripts/claude-seo" run page_checks.py --help
  ```
  The data folder holds the virtual environment and a Chromium build; keep it out of git. Always go through the launcher, never a bare `python`.
- **Its hooks are not wired in.** They guard MCP servers (DataForSEO, PostHog) and would run a Python check on every file read and edit. If one of those servers is connected, wire its `hooks/pretool-guard.py` for those matchers first; its cost gate is the point.
- **Where it and this file differ, this file wins**: it writes audit folders into the working directory (use a scratch folder and § 6); it offers a PDF after every command (only when asked); it assumes its agents are registered (§ 7); it mirrors skills for paid extensions (Tier C).
- It sends no project data anywhere on its own. Tier B scripts fetch the audited site; the Google, Bing, DataForSEO and Common Crawl clients call out only when their command is run.
- To update, change the commit in `fetch-upstream.sh`, fetch again and re-read this file against the new version; do not edit the fetched files.

## Sources

This file is synthesized and reworded from [SEO-GEO-AEO-Skill](https://github.com/SNLabat/SEO-GEO-AEO-Skill) 1.0.0 (no licence stated, commit `a2c8769`; its audit method is restated in § 5 and § 6 and none of its files are included) and [claude-seo](https://github.com/AgriciDaniel/claude-seo) 3.0.0 (MIT, AgriciDaniel and contributors, commit `f599db7`; fetched, not included). Orchestration terms follow `agent-orchestration` in this repository.
