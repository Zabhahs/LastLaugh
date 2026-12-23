# Third-party notice

This repository is licensed under the MIT License in `LICENSE`. The notice below covers the parts adapted from another project.

The seven persona files in `agents/` and the phase, pattern and handoff structure in
`skills/agent-orchestration/SKILL.md` are adapted from
[alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills)
(`agents/personas/` and `orchestration/ORCHESTRATION.md`, commit `40b19f35`), used under the MIT License below.

Changes to the personas: `name` set to the file's slug, `emoji` and `vibe` fields removed, a `model`
added, and cross-references to agents not included here removed from the descriptions.

MIT License

Copyright (c) 2025 Alireza Rezvani

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

---

## UX/UI addon (`addons/ux-ui/`)

`addons/ux-ui/skills/ux-ui/SKILL.md` is original to this repository (MIT, `LICENSE`). It is synthesized
and reworded from the two packages below, which are bundled beside it without modification. Each keeps
its own license and notice files, and those files govern its folder.

**Hallmark** — `addons/ux-ui/skills/ux-ui/hallmark/`
Source: [Nutlope/hallmark](https://github.com/Nutlope/hallmark), `skills/hallmark/`, v2.0.0, commit `04977e15f3dfd6ee4b74c887dac3eb52665d6c92`.
License: MIT. The copyright notice and license text are in `hallmark/LICENSE`.

**anti-ui-slop** — `addons/ux-ui/skills/ux-ui/anti-ui-slop/`
Source: [uizze/uizze](https://github.com/uizze/uizze), `skills/anti-ui-slop/`, v1.4.0, commit `f313e5720d0f1c439f1733d66d48a5f71c6100c8`.
License: Apache-2.0, in `anti-ui-slop/LICENSE`. Its `NOTICE`, `MODIFICATIONS.md` and `MANIFEST.json` are kept
as shipped; they record that the package adapts Impeccable (Copyright 2025 Paul Bakaus, Apache-2.0) and
includes iOS guidance derived from ehmo's `platform-design-skills` (MIT). No file in the folder was changed here.

The licenses cover the code and text only. They grant no rights to either project's name or branding, or to
UIZZE's hosted service and reference library, which has its own terms.
