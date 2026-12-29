---
name: patent-work
description: Addon to agent-orchestration for patent work. Routes each piece of a patent job (invention capture, patentability and prior art, claim and specification drafting, independent examination, office-action responses, freedom-to-operate, portfolio and due-diligence review) to a persona, the bundled patent-attorney skill and a model tier, with the checks that make a draft worth filing. Use when asked to draft, review, validate or package a patent application with several agents, to run a patent attorney council or swarm, or to use the patent-attorney skill under orchestration.
---

# Patent work addon

Runs under `agent-orchestration`: that skill decides whether to split the work and how to brief and verify. This file adds the pieces, personas, skill files and tiers for patent work.

The legal method is the `patent-attorney` skill from awesome-skills, bundled whole and unmodified at `skills/patent-attorney/` (it installs as `lastlaugh:patent-attorney`). This addon removes nothing from it and changes none of its files; it adds routing. A single question (one claim to read, one deadline to explain) needs no orchestration: load `patent-attorney` and answer. A small job that is one chain of steps (one short application, nothing to read but the owner's description) needs two launches and no more: `patent-attorney` to screen and draft, then a fresh `patent-examiner`. Use the full phases when there are several inventions, a codebase to read or several search angles.

It has been used on one project: three US provisional applications for a software product, drafted, examined and packaged in one session. What agents write is a draft. It is not legal advice, and a registered patent attorney or agent decides what is filed; that skill's disclaimers apply to every output.

## The lead writes the invention record first

Parallel agents drift unless they share facts. Before any launch, the lead session writes one record file and every brief points to it:

- what the invention does, in the inventor's own words, and what the inventor says is new
- the source to read (code paths, design documents) and the commit or date it was read at
- every public disclosure, sale, offer or release, with dates, and the filing deadline they set
- inventors, applicant and who else might own it (employer, contractor, funder); mark each as stated by the owner or verified
- what must stay out of every output: trade secrets, credentials, personal data, third-party names
- jurisdiction and filing type asked for

Agents propose changes to the record in their reports; only the lead edits it. A fact the owner has not confirmed is written as unconfirmed, never filled in.

## Pieces

| Piece | Persona | Tier | Read from `patent-attorney` first |
|---|---|---|---|
| Invention capture from code or documents: what is done, step by step, with file references | none | everyday | `references/overview.md` |
| Patentability screen: inventive concept, § 101, claim scope, filing route | `patent-attorney` | hard | `references/workflow.md` (Phase 1), `references/standards.md`, `references/toolkit.md` |
| Prior-art search and claim charts | none | everyday; one agent per search angle | `references/toolkit.md`, `references/standards.md` |
| Claims and specification | `patent-attorney` | hard | `SKILL.md` (pitfalls), `references/standards.md`, `references/pitfalls.md` |
| Drawings and figure descriptions | none | everyday | none; follow the office's drawing rules |
| Council on one open question (add an embodiment, split or merge applications, state or withhold a detail) | `patent-attorney`, three launches with different briefs | everyday: name `model: sonnet` on the launch to override the persona's Opus; leave it on Opus if the answer is costly to reverse | `references/philosophy.md`, `references/risks.md` |
| Examination of a finished draft by an agent that did not write it | `patent-examiner` | hard | `references/pitfalls.md` (quality checklist at 10.4), `references/standards.md`, `references/risks.md` |
| Office-action response | `patent-attorney` | hard | `references/workflow.md` (Phase 2), `references/standards.md` |
| Freedom-to-operate, validity or invalidity, portfolio review, IP due diligence | `patent-attorney`; `patent-examiner` to attack the conclusion | hard | `references/toolkit.md`, `references/standards.md`, `references/overview.md` |
| Anything else the skill covers: licensing and FRAND, litigation and IPR support, PCT, EPO and national-phase strategy, continuation and foreign-filing plans, statutory deadlines | `patent-attorney`; `patent-examiner` to attack a conclusion the owner will act on | hard | `SKILL.md`, `references/overview.md`, `references/standards.md`, `references/toolkit.md` |
| Sweep of a codebase for further inventions | none, one agent per area | everyday | `references/overview.md`, `references/workflow.md` (Phase 1) |
| Forms, fee table, checklist, PDF build and its checks | none | everyday; mechanical for pure table work | none |

The skill's own `SKILL.md` links its references under other file names (for example `references/8-standard-workflow.md`). Those names do not exist, and the checklist it points to at `references/standards.md` § 7.10 is in `references/pitfalls.md` at 10.4. The real files are the nine in `references/skill-map.md` beside this file. Give agents the real names.

How an agent loads the skill: with the Skill tool, `patent-attorney` (or `lastlaugh:patent-attorney` when installed as a plugin). Without it, the lead puts the folder's full path in the brief and the agent reads `SKILL.md` and the references named for its piece.

## Phases

1. **Record** (lead, alone). Stop here and ask the owner if a disclosure date, an inventor or an ownership fact is missing; a wrong one cannot be repaired after filing.
2. **Capture and search in parallel**: capture agents read the source, if there is one; prior-art agents search from the record, one per angle. Then one `patent-attorney` launch writes the patentability screen from the record, the capture and the search results.
3. **Decide** (lead): which inventions go ahead, in how many applications, and what each independent claim must cover. Put open questions to a council; the lead decides, and the owner decides anything that changes cost, deadline or what is disclosed.
4. **Draft**: one `patent-attorney` launch per application. Drawings can run beside it once the figure list is fixed.
5. **Examine**: one `patent-examiner` launch per application, given the draft and the record, not the drafter's reasoning. Expect defects on a first draft: on first use each examination found 13 to 21.
6. **Repair and re-check**: changes to claims or to what the specification discloses go back to `patent-attorney` with the examiner's list; mechanical fixes (numbering, references, typos, figure labels) go to an everyday-tier agent. Changed claims are then re-read by a `patent-examiner` launch, not only run through the build.
7. **Package**: specification and drawings as PDFs, cover-sheet and fee notes, a filing checklist, the patentability memo and the examination report. Tell the owner what was and was not checked.

## Checks that make a draft worth filing

- **Support**: every claim element is described in the specification, with the paragraph named. An element with no paragraph is a defect, not a style note.
- **The source agrees**: where the invention is software, the examiner runs the worked examples against the real code and reports any that differ. A draft that describes what the product does not do is corrected or the difference is disclosed to the owner.
- **Consistency by script**: paragraph numbering, claim dependencies, figure numbers against their descriptions, reference numerals, abstract length, leftover placeholders. No script is bundled: the packaging agent writes one for the document's format and keeps it beside the build. Run it on every build; a build with problems is not handed over.
- **Nothing private in the filing**: search the built PDFs for the record's stay-out list (trade secrets, internal names, vendor names, addresses not meant for the form).
- **Prior art is honest about its reach**: a search states which databases were opened and which only gave excerpts. "Nothing found" from excerpts is reported as that.
- **Law is cited with its source**: a case or rule quoted from memory is marked unverified until someone opens it.
- **The examiner does not grade its own repairs**: the launch that found the defects may re-read repairs someone else made. If an examiner made repairs itself, a fresh `patent-examiner` launch re-reads them.

## Rules that differ from software work

- Dates are facts with legal effect. No agent guesses a disclosure date, a filing date or a priority date; it quotes the record or asks. A deadline may be computed from confirmed dates with the skill's deadline table: show the rule and the arithmetic, and mark it for a practitioner to verify.
- Inventorship and ownership are never inferred from commit history or file authorship. The owner states them.
- Drafts of unfiled applications are confidential. Keep them out of public repositories, public deployments, logs and prompts sent to outside services, and say so in every brief. A prior-art search is an outside service: search with general technical terms only, never with claim text, draft text or anything on the record's stay-out list, and get the owner's go-ahead in the record before the first search.
- A trade secret that the claims do not need stays out of the specification. When in doubt the council weighs enablement against secrecy and the owner decides.
- Every output carries the limits: draft only, not legal advice, illustrative prior art, a registered practitioner decides.
