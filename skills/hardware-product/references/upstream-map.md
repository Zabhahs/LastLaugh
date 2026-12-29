# Upstream map

Every third-party skill this addon routes to, what it is for, who runs it and on which tier. The originals are fetched whole and unmodified by `../fetch-upstream.sh` and used as written: this file only routes to them, so nothing an original does is removed. Paths are relative to `skills/hardware-product/`.

## BaratiLab mechanical-engineering-skills (33 skills, MIT)

Each lives at `upstream/mechanical-engineering-skills/skills/<name>/` with its own `SKILL.md`, and where the original has them, `scripts/`, `references/`, `tests/` and `examples/`. Read the skill's own `SKILL.md` and scripts before running; their Python needs are stated there.

### Design and CAD

| Skill | Use it for | Persona | Tier |
|---|---|---|---|
| `cadsmith-text-to-cad` | Words to a CadQuery model checked by exact geometry measurement and a three-view review; STEP/STL | cad-engineer | hard |
| `query2cad-freecad` | Words to a FreeCAD macro with automatic error repair and a visual self-check | cad-engineer | everyday |
| `parametric-part-cad` | Part description to a parametric CadQuery script, STEP, STL, preview image and mass report | cad-engineer | everyday |
| `sketch-to-cad` | Hand sketch, photo or video frames to a dimensioned CAD model | cad-engineer | hard |
| `drawing-gdt-review` | Audit a drawing for missing dimensions, over- or under-constraint and GD&T errors | mechanical-engineer | hard |
| `linkage-synthesis` | Target motion path to a four- or six-bar linkage, checked kinematically | mechanical-engineer | everyday |
| `machine-element-sizing` | Bolts, shafts, bearings, springs, welds and gears, with the work shown and safety factors | mechanical-engineer | everyday |
| `llm-mechanical-designer` | Truss design loop: propose, evaluate by exact FEM, rank | mechanical-engineer | everyday |
| `rocketsmith` | Hobby high-power rocket: stability, fins, flight prediction, printable parts | mechanical-engineer | everyday |
| `mechanical-teardown` | Reverse-engineer an existing product as an engineering system | mechanical-engineer | everyday |

### Analysis and simulation

| Skill | Use it for | Persona | Tier |
|---|---|---|---|
| `quick-fea` | Linear-static and modal FEA on a STEP part: stress, deflection, natural frequencies | mechanical-engineer | everyday |
| `stress-field-surrogate` | Fast 2D von Mises stress fields from geometry, supports and loads | mechanical-engineer | everyday |
| `cfd-simulation-setup` | Set up, run, diagnose and report OpenFOAM cases | mechanical-engineer | hard |
| `thermal-fluids-calc` | Pressure drop, pump head, heat exchangers, fins, fluid properties | mechanical-engineer | everyday |
| `tolerance-stackup` | Worst-case, RSS and Monte Carlo stack-ups with ranked contributors | mechanical-engineer | everyday |
| `equation-discovery` | Find interpretable equations in engineering data | mechanical-engineer | hard |
| `lattice-inverse-design` | Printable lattice unit cells for a target stiffness | mechanical-engineer | hard |

### Materials, manufacturing review and documents

| Skill | Use it for | Persona | Tier |
|---|---|---|---|
| `material-selection` | Ashby-method selection: index, screen, rank, justify | industrial-designer | everyday |
| `dfm-review` | DFM and assembly review for machining, sheet metal, moulding, casting and printing | industrial-designer | hard |
| `design-review-package` | Requirements matrix, design FMEA, costed BOM, review checklist | none (fresh reviewer) | hard |
| `engineering-calc-report` | Turn calculations into a formal, checkable report | mechanical-engineer | everyday |
| `mechanics-visuals` | Mohr's circle, shear and moment diagrams, S-N curves, free-body diagrams | none | mechanical |
| `worked-problem-generator` | Textbook-style problems with solutions | none | everyday |

### Additive manufacturing

| Skill | Use it for | Persona | Tier |
|---|---|---|---|
| `agentscad-fdm-dfam` | Design-for-additive changes to an existing STEP part for FDM | cad-engineer | hard |
| `image2gcode` | Photo or sketch of a 2D/2.5D part straight to FDM G-code | cad-engineer | everyday |
| `llm-3d-print-monitor` | Watch and correct an FDM print layer by layer through Klipper | none | everyday |
| `sls-process-optimization` | Tune polymer SLS parameters batch by batch | mechanical-engineer | everyday |
| `am-alloy-screening` | Screen alloys for laser powder bed fusion printability | mechanical-engineer | everyday |
| `am-literature-rag` | Answer additive questions from the user's own papers with page citations | none | everyday |
| `lpbf-defect-prediction` | Predict keyholing, lack of fusion or balling from process parameters | mechanical-engineer | everyday |
| `lpbf-superres` | Sharpen low-cost build-plate images | none | everyday |
| `meltpool-geometry` | Predict melt-pool size and mode | mechanical-engineer | everyday |
| `thermal-porosity` | Predict layer-wise porosity from thermal images | mechanical-engineer | everyday |

## wonsukchoi/domain-experts

| Skill | Use it for | Persona | Tier |
|---|---|---|---|
| `commercial-industrial-designer` at `upstream/domain-experts/roles/commercial-industrial-designer/` (SKILL.md plus references: artifacts, red flags, vocabulary) | Form, ergonomics by percentile, process choice by break-even volume, material trade-offs, prototype sequencing, DFM sign-off | industrial-designer | hard |

The repository holds many other role skills. Only this one is routed here; the rest are fetched with it and can be used directly.

## Evaporion mech-engineer

Bundled in this repository at `skills/mech-engineer/` (SKILL.md plus five references, unmodified). It works in OpenSCAD with BOSL2 and needs the `openscad` command, and FreeCAD's Python for STEP export.

| Part of the skill | Use it for | Persona | Tier |
|---|---|---|---|
| Parametric CAD: SKILL.md, `bosl2-cheatsheet.md`, `cli-reference.md`, `step-pipeline.md` | OpenSCAD parts and assemblies, gears, threads, fasteners; STL, DXF, PNG and STEP export | cad-engineer | everyday |
| `thermal-design.md` | Heat sinks, cooling channels, thermal resistance, expansion allowance, vents and fan mounts | mechanical-engineer | everyday |
| `dfm-and-structural.md` | Ribs and bosses, snap-fits with strain check, press-fits, springs, DFM rules for FDM, SLA, CNC, sheet metal and moulding, section properties, beam deflection, tolerance stack-up | industrial-designer or mechanical-engineer | everyday |

## Not fetched: the two mcpmarket.com skills

mcpmarket.com answers automated downloads with a bot check, so the originals have not been read and this addon cannot claim to match them. What their listings say they do, and what this addon does in its place:

| Listed skill | Listed function | Here | Verified against the original |
|---|---|---|---|
| Product Engineer Agent | PRD to spec with several agents: BOM, 3D renders, PDF specification export | The phases in `SKILL.md`: parallel domain agents, merged BOM, renders from the CAD, spec and brief exported to PDF | No |
| Parametric CAD & Mechanical Design | build123d geometry, assembly mate validation, STEP, STL and 3MF export | `cad-engineer` persona on build123d with a parameters module, interference and clearance checks between named parts, STEP and mesh export. 3MF export and joint-based mate checks are available in build123d but have not been exercised here | No |

To use the originals, download them by hand from their mcpmarket pages into `upstream/` and read them first.
