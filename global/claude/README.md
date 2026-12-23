# Claude Code on WSL

Use your WSL home for the personal Claude Code installation. Its `CLAUDE.md`
can route shared engineering work to `engineering-guidance`. Keep personal
overrides in the profile.

- Reuse the shared packages under `global/codex/skills/`. The existing WSL
  installation links them through `~/.agents/skills/`.
- The packages under `global/claude/skills/` add Claude-specific workflows.
  Review existing files and link each selected package into `~/.claude/skills/`.
  The `engineering-guidance` link in this tree resolves the router's
  reference to the existing shared package.
- For each app, use a project `CLAUDE.md` that imports `@AGENTS.md`.
  In that app's `.claude/skills/`, link the corresponding installed app
  skill. Use the app's current documents to qualify the skill's guidance.
  Preserve existing path-scoped Markdown rules and project-only boundaries.

- The local commit and edit checks (secret scan, dependency scan, post-edit
  lint, and the Windows bridge) are in [shift-left](../shift-left/README.md).

The ASD-STE100 package comes from [asd-ste100-skill](https://github.com/danyuchn/asd-ste100-skill/tree/c5026c9e262e62bf8c500a46a195a92b2469765f).
The plan-review pair and wizard come from [Matt Pocock's skills](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb).
Each package keeps its upstream license.
