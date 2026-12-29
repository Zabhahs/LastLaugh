# Mechanical engineering practice

How the lead and the personas use the mechanical skills on a physical product. Written from the second and third revisions of the first project, where a design that passed its own checks did not work as solid parts. Concept-stage method: a passing check list is not a tested device.

## 1. The lead does not answer engineering questions

When the owner asks an engineering question (can this part go, which material, why is there a delay, is a spring better than a motor), the lead dispatches it. The lead's own answer is a guess with authority attached, and on first use it was wrong in both directions.

- Route to the persona and skills in the `SKILL.md` domain table. Quote the owner's question verbatim in the brief.
- The agent reads the skill files named in the brief before it works (for mechanism, structure, thermal and DFM questions: `skills/mech-engineer/SKILL.md` and the reference that fits, usually `references/dfm-and-structural.md`), does all arithmetic in scripts kept beside the report, and opens every component fact it cites.
- The lead reports the result and labels anything not studied as unstudied.
- Follow-up questions go to the running agent, not to a new answer from the lead.

A brief that hands over the lead's expected answer gets it back confirmed. State the question and the constraints; leave the conclusion out.

## 2. Lay out in 3D from the start

A 2D layout lets a part be drawn in two positions that no single rigid body can occupy. On first use a firing latch passed as two drawings and failed as one part, with 23 failures at the first solid build.

- The solid model is the layout. No separate 2D layout stage for a mechanism.
- Every moving part is one rigid body. States are rigid transforms of that body, never a redrawn shape.
- Build the hardest motion first (the one the last revision failed on), measure, then add the rest. Renders come last.

## 3. Derive the checks before trusting them

Checks that accumulate with the model drift toward what the model already does. Derive the list independently, twice, and merge.

| Derivation | Persona | Works from | Yields |
|---|---|---|---|
| Bottom up | `mechanical-engineer` | Function tree over one use cycle, then every interface, by class: geometry, interference, clearance after tolerance, kinematics, forces, strength, wear, thermal, manufacture, sensing, human factors, fluid path, failure states | Checks with method and limit |
| Top down | fresh agent, systems and safety brief | Hazards, every requirement, regulatory inputs; a single-fault and power-loss matrix over every instant of use | Verification items by method and stage |

Rules for both:
- Neither reads the existing check list until its last step, then reports what is missing, what has no basis, and which existing checks can pass while the function fails.
- Every check states what is measured, the method, the limit and the source of the limit. A limit with no source is listed as "not decided" and is never invented.
- Each check is marked: decided by the model, by a calculation outside it, or only by a bench test.

A third agent merges the two into one plan with gates (close the 3D design, build the rig, order custom parts, handling study, anything involving people), keeping both source IDs, and lists disagreements as resolved with a reason or open. It does not average limits.

Expect the gap to be large. On first use 158 of 256 derived mechanism checks were missing from a list with 114 passes, and 54 existing limits had no source.

## 4. The builder does not write the audit

| Role | Persona | Writes | Never writes |
|---|---|---|---|
| Model builder | `cad-engineer` or `mechanical-engineer` | The model, its own measuring scripts for iteration | The audit or any limit |
| Audit writer | `design-auditor` | The audit, limits file, mutation tests, adapter | The model |

Audit rules:
- No limit is relaxed or removed to make the model pass. A superseded check is recorded as superseded.
- Results are PASS, FAIL, NOT DECIDED (limit has no source) or NOT RUN (the model lacks the part or state). Neither of the last two counts as a pass.
- Motion is sampled at a step smaller than the gap being checked, and the check asserts it. On first use strokes were sampled every 2 mm against 0.15 mm gaps.
- No check compares the model with its own drawing or parameters.
- Tolerances and friction ranges live in one file; its hash is printed in the report.
- Each check reports how many states and pairs it covered.
- Each check has a seeded fault. A check that does not fail when the model is deliberately broken is reported as broken.
- The audit reaches the model through one adapter file, so renames in the model change one file.

## 5. Count parts from a clean sheet

Trimming an existing design keeps most of it: on first use a part-reduction study starting from the old model went from 139 parts to 112. Each earlier addition had answered one requirement or one review finding, and nothing was removed to pay for it.

- Give the owner the inventory in plain terms: parts, moving parts, springs, sensors, fasteners.
- For a new revision, build from the requirements. Every spring, moving part and sensor is traced in the README to the one requirement or safety function that cannot be met without it. What cannot be traced is deleted.
- Report the floor: the smallest count the requirements allow, and which requirement each remaining cluster of parts pays for, so the owner can trade a requirement for parts.
- Bring each such trade to the owner one at a time, in plain language, with the part cost.

## 6. Size the part before choosing the material

A high contact stress is often a small contact face, not a large load. A material study that treats geometry as fixed will recommend an expensive grade.

- Ask for the cheapest material that passes with the geometry resized within the space available: wider face, larger pin, thicker arm, shorter span.
- Use stock hardened pins and wire at loaded contacts; mould or print the rest.
- Report where the saving really is (processing, not raw material) and what stays unverified (chemical resistance, creep, drop shock).

## 7. Design for the first build

- If the first build is a printed works-like prototype, design for the print process from the start: process per part, print orientation, clearances, stock metal at pivots, one export per part, a build sheet with part numbers.
- Design around stock thread leads, springs and motors. Check that a named stock part exists with the assumed dimension before the mechanism depends on it.
- State what the prototype can and cannot show. Nothing is tested on a person or animal without ethics and regulator approval.

## 8. Running it

- Start work that needs no model (briefs, studies, check derivation, the audit harness, the video or document pipeline) while the model is built.
- One agent per set of files. Send owner decisions to the running agent as they arrive; do not restart it.
- Ask for a first report as soon as the mechanism works, before polish, so a dead end is found early.
- An orchestrator persona that cannot launch agents becomes the lead engineer for documents; the lead session launches the parallel work.
