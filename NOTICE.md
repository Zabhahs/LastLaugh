# Third-party notice

This repository is licensed under the MIT License in `LICENSE`. The notice below covers the parts adapted from another project.

`skills/seo/SKILL.md` is written for this repository. Its method draws on
[SEO-GEO-AEO-Skill](https://github.com/SNLabat/SEO-GEO-AEO-Skill) (no licence stated) and
[claude-seo](https://github.com/AgriciDaniel/claude-seo) (MIT). No file from either project is included
here; `skills/seo/fetch-upstream.sh` downloads claude-seo, with its own licence, onto the user's machine.

`skills/ux-ui/SKILL.md` is written for this repository. Its method draws on
[Hallmark](https://github.com/Nutlope/hallmark) (MIT) and
[anti-ui-slop](https://github.com/uizze/uizze/tree/main/skills/anti-ui-slop) (Apache-2.0, itself adapted from
Impeccable by Paul Bakaus). No file from either project is included here; `skills/ux-ui/fetch-upstream.sh`
downloads both, each with its own licence and notice files, onto the user's machine.

`skills/hardware-product/SKILL.md`, its `references/upstream-map.md` and the four persona files it adds
(`agents/mechanical-engineer.md`, `industrial-designer.md`, `cad-engineer.md`, `electronics-engineer.md`) are written
for this repository. They route to [mechanical-engineering-skills](https://github.com/BaratiLab/mechanical-engineering-skills)
(MIT), the `commercial-industrial-designer` skill in [domain-experts](https://github.com/wonsukchoi/domain-experts) (MIT) and the
Evaporion [mech-engineer](https://evaporion.com/research/mech-engineer-skill/) skill. No file from the first two is included
here; `skills/hardware-product/fetch-upstream.sh` downloads them, each with its own licence, onto the user's machine.

`skills/mech-engineer/` is the Evaporion mech-engineer skill, copyright Evaporion Technologies, Inc., included whole and
unmodified (archive sha256 `8e29e31db48f320dd86ac74589a98a12f7485daa67f2efa663447960cb520be2`; per-file checksums in
`skills/mech-engineer/SHA256SUMS`, the one file added). Its publisher describes it as an open source engineering tool and
offers it for download at the address above; the archive states no licence text, so it is NOT covered by this repository's
MIT licence and remains its publisher's work. It will be removed on the publisher's request. The
short skill descriptions in `upstream-map.md` are this repository's own summaries.

The seven original persona files in `agents/` and the phase, pattern and handoff structure in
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
