# WSL Codex operations

Read only the section relevant to the task.

## Maintain WSL Codex configuration

The configuration repository packages separate instructions for Codex and Cursor. WSL Codex uses
global/codex/global-instructions.md through $CODEX_HOME/AGENTS.md (default ~/.codex/AGENTS.md).
Codex does not load Cursor's .mdc files. The managed Codex skills live under global/codex/skills
and install into ~/.agents/skills.

After changing WSL Codex guidance, run python3 codex/global_setup.py plan, then
python3 codex/global_setup.py sync --apply and python3 codex/global_setup.py verify --runtime.
Confirm the install plan preserves unrelated skills and instructions. Apply the WSL profile
only. Preserve the independently maintained non-Linux instructions.

## Local UI baseline

Use the app's release copy if the permanent WSL baseline is unavailable. For
installation or repair of the permanent copy, follow the versioned
[UI baseline and its Keeping one baseline procedure](../../../../../ui-baseline/README.md#keeping-one-baseline).
The local copy and app release copy are readable without GitHub sign-in.
Honor the authorized installation scope because the workstation can share the
same physical baseline between Windows and WSL.

## Dependency and runtime upgrades

- When upgrading a library, package, or runtime, review the official release notes or upstream changes from the current version through the target version. In the handoff, tell the user which changes the project could benefit from using and why. Distinguish benefits the upgrade provides automatically from changes that need adoption, and say when no project-relevant adoption opportunities were found.
- Upgrade to the latest stable release and keep one resolved version of each dependency across a project or shared suite, unless a project pin or documented compatibility contract requires otherwise. When an upstream package forces an older nested copy, keep the second version and record the reason. Check the lockfile for remaining duplicates after the upgrade.
- When moving a container image to a new runtime base, check the tools the base bundles against the project's declared ranges. For example, a Node image can bundle an npm major older than the `engines` range. Install the declared version explicitly in that case. Recheck exact OS package pins, because distributions remove superseded revisions. Rebuild the image as part of verification.

## Codex model and subagent routing

- Use the user- or session-selected primary model and reasoning level. When no preference is set and model controls allow, use `gpt-6.2-sol` with `high` reasoning. The orchestrator can complete short or sequential tasks directly. For delegated work, it sets scope, reconciles findings, and runs final verification.
- Delegate concrete, independent work when parallelism, separate context, or independent review is likely to improve speed or quality. Use `gpt-6.2-sol` with `high` reasoning for implementation, debugging, and review. Coordinate shared-file edits, keep assignments bounded, and do not recursively delegate from an assigned subagent.
- Use the `narrow` role or select `gpt-6-luna` with `high` reasoning for bounded tasks with clear acceptance checks, including scans, inventories, and mechanical edits. Request `xhigh` explicitly for a bounded task that needs to trace several interacting paths.
- Use the `escalation` role or select `gpt-6.2-astra` with `high` reasoning for difficult cross-system issues, after two distinct, evidence-based approaches fail, or when the same blocker repeats. Include the objective, file ownership, current state, attempted approaches and errors, and useful next steps in the handoff.
- Respect the configured runtime and report model, reasoning, or subagent availability mismatches rather than silently changing the requested setup.

## AI COE checkout and cache hygiene

- Keep one checkout per product under ~/ai-coe-projects. Use worktrees only while a branch is active, then remove them.
- Do not add a second clone under `C:\Users\Daniel.Reyna\ai-coe-projects` or `/mnt/c/Users/Daniel.Reyna/ai-coe-projects`.
- When a worktree's branch is no longer active, remove it only after the post-merge worktree cleanup checks pass.

### Development run cleanup

- Give each build, test, or qualification run its own scratch directory and resource names. Put setup and teardown in the existing runner. Register cleanup as resources are created and run it on success and failure, with cancellation cleanup where the runner supports it.
- Before handing off a completed run or merged feature, execute teardown and remove its disposable reports, screenshots, traces, logs, test databases, containers, volumes, VM disks, and incomplete downloads. Include run-owned Python environments, frontend dependencies and build outputs, browser downloads, and caches that can be recreated with a pinned project command. Delete source archives only after verifying their contents against Git. Retain active environments, shared resources, required evidence, and unique release artifacts.
- Use Git and pinned setup for local recovery. Create or retain ad hoc local rollback snapshots only when explicitly requested or required by documented rollout or data-protection guidance. Protect live data, credentials, Terraform state, lockfiles, and Codex recovery snapshots. Follow the existing tool-cache and worktree procedures for shared resources.
- Verify that the run's cleanup targets are gone. Retry safe cleanup failures and report what remains and why. Record measured space reclaimed and report Linux free space separately from C: free space.

## Waiting for long-running commands

- For noninteractive commands expected to take a minute or longer, prefer blocking waits of 60-300 seconds, using 300000 ms for known multi-minute work when the tool supports it. Let completion return early.
- Respect the configured code-mode `default_exec_yield_time_ms`. Avoid overriding it with short yields for long-running work. Nested command tools have separate limits, so request their longest suitable supported wait as well.
- When a command returns a running session or cell ID, use its native wait/poll tool with a long wait. After an unchanged result, increase the wait toward 300 seconds. Avoid repeated one-second polling, short sleeps, or immediate status checks.
- In Claude Code, foreground `sleep` is blocked and code-mode yields do not apply. Start long work with Bash `run_in_background` and wait for its completion notification. To wait on a condition, run a background `until <condition>; do sleep 10; done` loop with an iteration cap, or use Monitor. Never emulate sleep with busy reads or spin loops such as `read -t N < /dev/zero`, `timeout N cat /dev/zero`, or tight `while` checks; they consume a full CPU core for the entire wait.
- Use shorter waits when interactive input, a concrete diagnostic need, a time-sensitive event, or the user's requested update cadence requires them. Honor tool limits and cancellation. A wait expiring while work remains active is a reason to continue waiting, not to restart or duplicate the command.
- During extended monitoring, report meaningful progress, completion, failures, or required user action. Avoid repetitive updates when the state is unchanged.
