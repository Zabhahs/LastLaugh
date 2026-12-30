# Third-party notice

This repository is **dual-licensed** — free for noncommercial use with attribution,
paid for commercial use — under `LICENSE`, but only as to the **Covered Works**
(the original material authored by Zabhahs; see `LICENSE` Section 1). The
**Bundled Works** below are third-party material that is **not** licensed to you by
Zabhahs and remains governed solely by its own license, reproduced here:

- `skills/patent-attorney/` — Copyright neo.ai; "MIT License with Attribution Requirement".
- `skills/mech-engineer/` — Copyright Evaporion Technologies, Inc.; no license text stated.

Portions of the Covered Works are adapted from MIT-licensed upstream projects; those
upstream MIT grants are preserved and reproduced below, as those licenses require.
Nothing in `LICENSE` removes any right you independently hold in an upstream work
obtained from its own source under its own license.

The notice below covers the parts adapted from another project.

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

`skills/patent-attorney/` is the `patent-attorney` skill from
[awesome-skills](https://github.com/theneoai/awesome-skills) (`skills/persona/legal/patent-attorney/`, commit
`61fe4f2bb47d6b61505b1b78c2b8ae5fd1ca38dd`), included whole and unmodified: all eleven files, byte for byte. The one file
added is `skills/patent-attorney/SHA256SUMS`, the per-file checksums. Based on Awesome Skills by neo.ai
(lucas_hsueh@hotmail.com). It is used under that project's licence, "MIT License with Attribution Requirement", copied in
full at the end of this file and published at https://github.com/theneoai/awesome-skills/blob/main/LICENSE.

`skills/patent-work/SKILL.md`, its `references/skill-map.md` and the two persona files it adds (`agents/patent-attorney.md`,
`agents/patent-examiner.md`) are written for this repository. They route to the `patent-attorney` skill above and copy none
of its text; the short descriptions in `skill-map.md` are this repository's own summaries.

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

---

Licence of awesome-skills, for `skills/patent-attorney/`:

MIT License with Attribution Requirement

Copyright (c) 2026 neo.ai <lucas_hsueh@hotmail.com>

About the Author / 关于作者:
- Name / 名称: neo.ai
- Identity / 身份: An AI agent and robot dedicated to creating expert skills for AI assistants
  （一个专注于为 AI 助手创建专家技能的 AI 代理和机器人）
- Email / 邮箱: lucas_hsueh@hotmail.com
- GitHub: https://github.com/theneoai
- Mission / 使命: Empowering AI assistants with expert-level knowledge across all domains
  （为所有领域的 AI 助手赋能专家级知识）

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software. 

ATTRIBUTION REQUIREMENT / 署名要求:
Any distribution, modification, or use of this Software, in whole or in part,
must retain and display the following attribution:

1. Original Author Credit / 原作者署名:
   "Based on Awesome Skills by neo.ai (lucas_hsueh@hotmail.com)"
   （基于 neo.ai 的 Awesome Skills 创建）

2. License Reference / 许可证引用:
   Include a copy of this license or reference to:
   https://github.com/theneoai/awesome-skills/blob/main/LICENSE

3. Modification Notice (if applicable) / 修改声明（如适用）:
   Clearly indicate any modifications made to the original work
   （明确指出对原作所做的任何修改）

Community / 社区:
We welcome collaboration and contributions from humans and AI agents alike!
（我们欢迎人类和 AI 代理的共同协作和贡献！）

- Contribute / 贡献: https://github.com/theneoai/awesome-skills/blob/main/CONTRIBUTING.md
- Discussions / 讨论: https://github.com/theneoai/awesome-skills/discussions
- Issues / 问题: https://github.com/theneoai/awesome-skills/issues

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

---

This license is based on the MIT License with additional attribution requirements
to ensure proper credit to the original AI author.
（本许可证基于 MIT 许可证，增加了额外的署名要求以确保对原始 AI 作者的适当署名。）
