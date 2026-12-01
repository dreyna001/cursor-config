---
name: investigation-desk-ui
description: "Adapt the Enterprise Workspace visual template to an application's actual workflows. Use only when the user explicitly invokes $investigation-desk-ui or names this skill; never auto-select it for ordinary UI work."
---

# Enterprise Workspace UI

For UI/UX work, start at the `$HOME/.agents/ui-baseline/README.md` (permanent local UI/UX baseline)
(if unavailable, use the app's `docs/suite-ui-standard.md` release copy; no GitHub sign-in is required). It is the single
entry point for shared rules, visual examples, product exceptions and verification.
For maintenance, preserve the current approved appearance. For an explicitly
requested redesign or selected visual reference, follow that reference for the
authorized visual scope; existing styles and older examples must not override it.
Preserve functionality, accessibility, permissions and workflow guards separately.
The baseline's **Design authority and redesign scope** section defines this distinction.

This opt-in skill applies the user's preferred visual reference with application-
specific judgment. Read the [visual adaptation contract](references/visual-adaptation.md)
and inspect the ATO workspace example linked from the installed baseline when
working on shared suite patterns.
The skill remains explicit-only. Shared UI guidance can express a visual preference
without implicitly invoking this workflow.

## Source of truth

Use the visual reference explicitly selected for the task. For equivalent new
UI and alignment work in the suite, default to ATO's released SSP workspace and
the baseline's **ATO reference patterns**. Inspect the equivalent ATO screen
when available and use the baseline's ATO workspace example as a companion.
The user selected source-inspector **B**: compact fields/context and an explicit
Open source action. B is a preferred component pattern, not the name of an entire
application or a prohibition on document viewing.

The central UI/UX baseline owns shared rules. Use the October Threat Hunting
mockup only when the task selects it or calls for a Threat Hunting-specific
illustration. Preserve font and icon notices when copying assets. Application
requirements own behavior and backend capabilities.

## Adapt, preserve and verify

- Confirm the target repository, scope and requested output. Inspect real screens,
  workflows, shared components, theme and API capabilities before changing them.
- Strongly prefer the reference's visual language for new UI or an authorized
  redesign. Explicit branding/theme decisions take precedence; local fixes stay
  local. Keep one navigation hierarchy, compact context and clear next actions.
- Organize around the destination's tasks. Use readable tables and precise source
  access where they help; retain document viewers, long editors, structured pickers,
  review/diff desks, bulk actions and upload lifecycle when required. The template
  is not a checklist of allowed features or a mandate for one fixed layout.
- Preserve permissions, approvals, canonical content, pending edits, bounded reads,
  exact citations, original files and full exports. Missing data stays unknown.
- Keep the established frontend stack and accessible primitives unless a migration
  is separately requested. Translate tokens and component states; do not blindly
  import global CSS or replace an icon/component library to mimic the HTML runtime.
- Explain material deviations briefly in terms of user benefit. Make routine
  adaptations directly; ask only for unresolved scope/behavior decisions.
- Verify relevant desktop flows: select, inspect, filter/page, follow citations,
  return with context/edits, save/finalize/export and handle errors. Keep heavy raw
  detail lazy. Verify browser/PDF citation parity when applicable; state real limits.

## Domain context

**ATO:** controls, implementation statements, evidence, SSP sections, owners,
review/change decisions and pinned profile/version requirements. Keep essential
system/boundary setup and authoring/approval workflows.

**Incident response:** cases, recorded facts, events/artifacts, ownership,
response decisions and handoff. Preserve action/response approval boundaries.

**Threat hunting/triage:** questions, approved scope, retained results, uncertainty
and source-linked conclusions. Preserve execution and evidence boundaries.

Do not copy domain terminology, sample data, unsupported risk/compliance scores or
fake service behavior merely because the visual example contains it. Use the
[handoff prompt](references/handoff.md) when delegating to another agent.

## Shared UI change completion

For a shared production rollout, follow the baseline's **Keeping one baseline**
procedure across the versioned standard, companion, all three apps (six frontends),
reference bundle and permanent local baseline. Report unverified scope or drift.
A scoped mockup or guidance-only change does not authorize a production rollout;
label its scope and retain the production baseline until that rollout is requested.

For shared UI work, complete the central baseline's **Interaction and accessibility**
checks and its role/state coverage record. Exercise keyboard focus and bypass,
modal/popup semantics, disabled/readonly/validation, loading/error announcements,
loading-to-content consistency, field-boundary contrast, and scrolling/enlarged
content in the affected apps. Preserve app-specific guards. Preserve layouts outside the authorized redesign scope. Record
actual browser/route/state evidence and any unverified areas; source parity alone
is not interaction or accessibility sign-off.

For desktop zoom and assistant-feedback work, follow the central baseline's
**Desktop zoom and conversational feedback** section. Verify actual browser zoom
separately from root-font resizing, preserve the requested desktop/mobile scope,
and test waiting/error/completion announcements, required states and guarded flows.
Distinguish accessibility-tree evidence from actual screen-reader speech; record
excluded apps and unavailable checks rather than claiming whole-suite coverage.

For every UI/UX change, use Playwright to verify the affected surface and follow the central baseline's **Workflow and popup regression coverage**.
Verify every dialog's accessible name, all constrained desktop confirmation actions,
popup viewport fit, and relevant delayed/failed-request, retry, duplicate-submit and
unsaved-navigation paths. Preserve each app's guards and desktop/mobile scope;
record actual browser/role/state evidence and synthetic-versus-live test boundaries.

On native Windows, resolve `$HOME/.agents/ui-baseline/` as `%USERPROFILE%\.agents\ui-baseline\`.
