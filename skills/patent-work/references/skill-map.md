# Map of the patent-attorney skill

Every file of `skills/patent-attorney/`, what it holds, and when an agent should read it. Nothing here replaces a file; it says where to look. The first column is the name `SKILL.md` links to, which does not exist; the second is the real file.

| Linked as | Real file | Holds | Read when |
|---|---|---|---|
| (the skill itself) | `SKILL.md` | System prompt, operating principles, mandatory disclaimers, decision gates, pitfalls (§ 10), integration with other skills (§ 11), scope and limits (§ 12) | Always, first |
| `references/2-what-this-skill-does.md` | `references/overview.md` | What the skill does | Capture, sweeps, deciding whether a request is in scope |
| `references/3-risk-disclaimer.md` | `references/risks.md` | Risk disclaimer and risk table | Council, examination, any output the owner will act on |
| `references/4-core-philosophy.md` | `references/philosophy.md` | Core philosophy | Council, strategy questions |
| `references/6-professional-toolkit.md` | `references/toolkit.md` | Professional toolkit | Patentability screen, prior-art search, freedom-to-operate, portfolio work |
| `references/7-standards-reference.md` | `references/standards.md` | § 101 eligibility framework, claim strength matrix, key statutory deadlines. `SKILL.md` says a checklist is here at § 7.10; it is not | Drafting, examination, any statutory test |
| `references/8-standard-workflow.md` | `references/workflow.md` | Phase 1 patentability assessment, Phase 2 office-action response | Patentability screen, office actions |
| `references/9-scenario-examples.md` | `references/scenarios.md` | Four generic consultation templates (initial consultation, problem resolution, strategic planning, quality review). No patent-specific method | When shaping a reply to the owner; not for drafting or analysis |
| `references/20-case-studies.md` | `references/cases.md` | Two short generic case notes | Rarely; it holds no patent detail |
| (not linked) | `references/pitfalls.md` | Prosecution and drafting pitfalls, and the quality checklist at 10.4 | Examination, drafting |
| (not linked) | `EVALUATION_REPORT.md` | The publisher's evaluation of the skill | Never needed for the work |

The skill names five other skills it works with (`legal-counsel`, `cto`, `financial-analyst`, `strategy-consultant`, `investment-analyst`). They are not bundled. Under this plugin the nearest personas are `startup-cto` for the technical deep-dive before strategy and `finance-lead` for portfolio value; trademark, copyright and trade-secret questions go to the owner's counsel.
