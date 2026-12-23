# Plan: UX/UI and SEO addons for LastLaugh

## Blocked on
The `seo` and `ux-ui` skills are not on any Launchpad branch yet. Push them (whole folders, scripts included) and name the branch.

## Layout
One repository, one marketplace, three plugins.

- [MODIFY] `.claude-plugin/marketplace.json`: add `lastlaugh-ux-ui` (`./addons/ux-ui`) and `lastlaugh-seo` (`./addons/seo`) beside the core `lastlaugh` entry.
- [NEW] `addons/ux-ui/.claude-plugin/plugin.json`
- [NEW] `addons/ux-ui/skills/ux-ui/` : skill folder copied from Launchpad.
- [NEW] `addons/seo/.claude-plugin/plugin.json`
- [NEW] `addons/seo/skills/seo/` : skill folder copied from Launchpad (covers SEO, GEO and AEO).
- [MODIFY] `README.md`: addons section, install lines, layout tree.
- [MODIFY] `NOTICE.md`: only if the skills contain third-party material.
- [MODIFY] `.claude-plugin/plugin.json`: version bump to 1.1.0.

## Changes to the copied skills
- Remove Launchpad-specific content: paths, product names, `DESIGN.md` references, report locations.
- Replace hard-coded `.claude/skills/...` script paths with `${CLAUDE_PLUGIN_ROOT}` paths.
- Make `agent-orchestration` optional: each skill runs alone and names `lastlaugh:agent-orchestration` for the parallel-audit mode.
- Check anything bundled from other projects (the UI report mentions a Hallmark `sloplint` linter) for a license that allows redistribution. Anything that does not is referenced, not shipped.

## Checks
- `claude plugin validate` on the marketplace and each plugin.
- Run each bundled script once from the plugin path.
- Scan for private Launchpad or job-search content before commit. LastLaugh is public; Launchpad is private.

## Submission
- [NEW] `docs/submission.md`: listing text for the package (name, one-line and long description, categories, install commands, per-plugin summaries), reusable for both directories.
- I have not yet read either directory's submission requirements. I will read them before writing the listing; if the Agensi site is not reachable from this session, I will need its requirements pasted in.
- The submissions themselves are made by you, from your accounts.
