# Shift-left hooks

Local, deterministic checks that find problems before code leaves the workstation. There is no CI component: everything runs on the workstation.

| Check | When | Tool | Blocks |
|---|---|---|---|
| Secrets | `git commit` | TruffleHog (Truffle Security, US) | Possible secrets in the lines that the commit adds. A binary file has no line diff, so the full staged file is scanned. |
| Vulnerable dependencies | `git commit` that stages a dependency file | Grype (Anchore, US) | High or critical findings that are not in the `HEAD` version of the same file. |
| Syntax and lint | Each Claude file edit | Python `compile`, `node --check`, `bash -n`, JSON parse; project `ruff`, `eslint`, `tsc` when present | Claude receives the error and must fix it. |
| Rule and skill sync | Each Windows Claude session start | `sync_to_windows.sh` | Nothing. It copies the WSL rules, skills and bridge files to Windows. |

The WSL Claude profile and [global Codex instructions](../codex/global-instructions.md) both carry the shift-left rules. The Git hook applies to commits from either agent. Codex runs the affected syntax and lint checks as part of its verification. The plan-review workflow has [Claude](../claude/skills/grilling/SKILL.md) and [Codex](../codex/skills/grilling/SKILL.md) entrypoints.

## Network use

- TruffleHog runs with `--no-verification --no-update`. It makes no network calls.
- Grype uses a local database. The hook refreshes it at most once a day. If the refresh fails, the hook warns and scans with the existing database.

## Layout

| Path | Installed as | Purpose |
|---|---|---|
| `git-hooks/` | `~/.git-hooks` (symlink), WSL `core.hooksPath` | `pre-commit` runs `lib/shiftleft_precommit.py`, then the repo's own hook. The other hook names forward to the repo's own hooks. |
| `claude-hooks/post_edit_check.py` | `~/.claude/hooks/` (symlink) | WSL Claude `PostToolUse` hook. |
| `claude-hooks/sync_to_windows.sh` | `~/.claude/hooks/` (symlink) | Called by the Windows `SessionStart` hook. |
| `windows/wsl_bridge.py` | `%USERPROFILE%\.claude\hooks\` (copy) | Windows hooks for `\\wsl.localhost` repos. They run the WSL checks through `wsl.exe`. |
| `windows/git-hooks/` | `%USERPROFILE%\.git-hooks-wsl\` (copy), Windows `core.hooksPath` | Windows git on a WSL repo runs the WSL hook. Windows repos keep their normal behavior. |
| `tests/` | none | `test-wsl.sh`, `test-claude-live.sh`, `test-windows-shims.ps1`, `baseline-scan.sh`. |

Windows cannot link to WSL folders without admin rights, so the Windows files are copies. The sync script refreshes them when the source changes. Edit the source here, not the copies.

## Install

```sh
bash ~/cursor-config/global/shift-left/install.sh
```

The script installs the tools (checksums verified), creates the links and sets both `core.hooksPath` values. It does not edit `settings.json` or `CLAUDE.md`. It reports a `TODO` when one of these entries is missing:

- WSL `~/.claude/settings.json`: a `PostToolUse` hook (matcher `Edit|Write|MultiEdit|NotebookEdit`) with the command `python3 "$HOME/.claude/hooks/post_edit_check.py"`.
- Windows `%USERPROFILE%\.claude\settings.json`: a `SessionStart` hook with the command `python "C:/Users/<name>/.claude/hooks/wsl_bridge.py" sync`, and a `PostToolUse` hook with the same matcher and the command `python "C:/Users/<name>/.claude/hooks/wsl_bridge.py" post-edit`.
- Windows `%USERPROFILE%\.claude\CLAUDE.md`: a `<!-- BEGIN wsl-sync -->` line and a `<!-- END wsl-sync -->` line. The sync replaces the text between them with the WSL `CLAUDE.md`. An `@` import does not load in Windows Claude.

## Use

- Do not bypass the hook with `git commit --no-verify`.
- For a known fake value in a test fixture, add a `trufflehog:ignore` comment on that line.
- A repo that sets its own `core.hooksPath` (husky, the pre-commit framework) does not run these hooks.
- Commits from Windows git on WSL repos are slower, because each commit goes through `\\wsl.localhost` and `wsl.exe`.
- To update a tool, delete it from `~/.local/bin` and run `install.sh` again.
