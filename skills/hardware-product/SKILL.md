---
name: hardware-product
description: Addon to agent-orchestration for physical-product work. Takes a PRD for a device to a concept design package (architecture, engineering calculations, industrial design, electronics, risk analysis, parametric CAD, BOM, spec) by routing each domain to a persona, a set of third-party engineering skills and a model tier. Use when asked to design, engineer, model or spec a physical product or mechanism with several agents.
---

# Hardware product addon

Runs under `agent-orchestration`: that skill decides whether to split the work and how to brief and verify. This file adds the domains, personas, skills and tiers for a physical product.

It is new and has been used on one project (a handheld medical-device concept). Its outputs are concept-stage: nothing an agent calculates or models replaces a bench test, a measured part or a licensed engineer's sign-off.

## The lead writes the architecture first

Parallel agents diverge unless they share numbers. Before any launch, the lead session writes one architecture file: coordinate system, envelope, what moves, the assumed dimensions of bought-in parts, and known conflicts with the PRD. Every brief points to it. Agents propose changes to it in their reports; only the lead edits it.

## Domains

| Domain | Persona | Tier | Skills to stack first |
|---|---|---|---|
| Mechanism and analysis: springs, screws, motors, fluid force, tolerance stacks, dynamics, FEA, thermal | `mechanical-engineer` | everyday (scripts are the check); hard if the mechanism is novel | `machine-element-sizing`, `tolerance-stackup`, `linkage-synthesis`, `quick-fea`, `thermal-fluids-calc`; Evaporion thermal and structural references |
| Form, ergonomics, materials, finish, process choice, DFM | `industrial-designer` | hard | `commercial-industrial-designer`, `material-selection`, `dfm-review`; Evaporion DFM reference |
| Parametric CAD, interference checks, STEP/STL export, renders | `cad-engineer` | hard | build123d; `parametric-part-cad`, `cadsmith-text-to-cad`, `sketch-to-cad`; Evaporion OpenSCAD route when OpenSCAD is asked for |
| Electronics, firmware states, power budget, wireless | `electronics-engineer` | everyday | none bundled |
| Risk: FMEA, hazards, review checklist | `mechanical-engineer` or none | everyday | `design-review-package` |
| Layout and sequencing of a novel mechanism: every part's extents in every state, and what holds each part at every step | `mechanical-engineer` | hard | `tolerance-stackup`, a scripted overlap check |
| Design review of the merged package | none: a fresh agent given the artifacts and the PRD, not the lead's conclusions | hard | `design-review-package`, `dfm-review`, `drawing-gdt-review` |
| BOM merge, spec assembly, PDF export | none | everyday; mechanical for pure table merging | `engineering-calc-report` |

`references/upstream-map.md` lists all 33 BaratiLab skills, the industrial designer skill and the three parts of the Evaporion skill, each with its use, persona and tier. Read it when the work falls outside the rows above (additive manufacturing, CFD, lattices, drawings, teardown).

## Phases

1. **Architecture** (lead, alone).
2. **Domain work in parallel**: mechanism, industrial design, electronics, risk and CAD all start from the architecture file. CAD keeps every dimension in one parameters file so later changes are edits, not rework.
3. **Reconcile** (lead): read each report's proposed changes, update the architecture, send the deltas to CAD.
4. **Review** by a fresh agent. Expect blockers on a novel mechanism: on first use the review found four.
5. **Layout and sequencing** when the review finds fit or sequence faults: one agent places every part in every state with a scripted overlap check and charts what holds each part at each step. CAD is then rebuilt from that list.
6. **Package**: BOM, spec, renders, export, and a short brief for the owner.

Start CAD's exterior early but hold its internals until the layout passes; on first use the internals were rebuilt twice.

## Fetching the third-party skills

None of them is included here. `fetch-upstream.sh` beside this file fetches each one whole and unmodified, pinned to the version this addon was written against, into `upstream/`: the BaratiLab repository (all 33 skills with their scripts, references, tests and examples), the domain-experts repository, and the Evaporion skill (checked against a recorded checksum). Because the originals are used as written, this addon removes nothing they do; it adds routing.

Read the script first: it downloads third-party code, and skills run with the agent's permissions, so read a skill before following it.

Two skills named when this addon was written are listed on mcpmarket.com, which refuses automated downloads: Product Engineer Agent and Parametric CAD & Mechanical Design. They have not been read, so no claim of matching them is made; `references/upstream-map.md` says what this addon does in their place.

## Rules that differ from software work

- An agent must mark every bought-in dimension, material property and price as measured, from a datasheet, or assumed.
- A calculation is reported with its script and inputs, so the next agent can re-run it.
- CAD is checked by measurement (bounding box, volume, interference between named parts), not by looking at a render.
- Regulated products: agents list the standards and hazards they know of and say that a regulatory professional decides.
