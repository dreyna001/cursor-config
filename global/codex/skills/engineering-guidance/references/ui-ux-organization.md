# UI/UX organization

For UI/UX work, start at the permanent local baseline:
`$HOME/.agents/ui-baseline/README.md` (Windows:
`%USERPROFILE%\.agents\ui-baseline\README.md`).
If absent, install the versioned `ui-baseline/` bundle from `cursor-config`;
the app's `docs/suite-ui-standard.md` release copy is the fallback. No GitHub
sign-in is required to read the installed reference. This is the single entry
point for shared rules, adaptation, visual examples, exceptions and validation.
For maintenance, preserve the current approved appearance. For an explicitly
requested redesign or selected visual reference, follow that reference for the
authorized visual scope; existing styles and older examples must not override it.
Preserve functionality, accessibility, permissions and workflow guards separately.
The baseline's **Design authority and redesign scope** section defines this distinction.

For a shared production rollout, follow the baseline's **Keeping one baseline**
procedure across the versioned standard, companion, all three apps (six frontends),
reference bundle and permanent local baseline. Report unverified scope or drift.
A scoped mockup or guidance-only change does not authorize a production rollout;
label its scope and retain the production baseline until that rollout is requested.

Use this reference for interface layout, navigation, content hierarchy, and editing-state decisions across UI stacks. Adapt it to the user's task, the product's established patterns, and the available screen space; it guides decisions without prescribing an app-specific flow or feature set.

For compact portals with multiple peer workspaces and no distinct home page, use
[small portal routing](small-portal-routing.md) for route, sign-in, and
remembered-destination decisions.

For suite workspace surfaces, follow **Workspace section surfaces** in
`~/.agents/ui-baseline/README.md`. For maintenance, preserve the established palette; use the
page canvas for nested ordinary sections and workspace tabs, and retain semantic
notice treatment and independent control or panel surfaces.

## Organize around the user's task

- Give the primary task a clear place and hierarchy. Keep closely related context, content, status, and actions together, and avoid repeating the same identity or instruction across neighboring regions.
- Give each explanation one place within a view. Do not repeat the same guidance across tooltips, hints, helper text, banners, and descriptions. Keep required instructions visible near the relevant action; put optional background in one contextual help control. Confirmations and validation messages should add information about the current action or state.
- Each input or required step should contribute directly to the user's outcome or a necessary quality decision. Reuse information already available; do not introduce duplicate entry or intermediate confirmations merely to make the interface appear structured.
- When simplifying an existing interface, account for its fields, actions, and prerequisites before moving them. Preserve functionality and validation or approval gates unless the user explicitly requests a behavior change.
- Keep one coherent navigation hierarchy. Use global navigation for app-wide destinations and workspace navigation for sections within the current task. Avoid multiple persistent rails that repeat destinations or compete for the same space.
- Keep persistent context compact: show the current object or system, its relevant status, and the action needed to orient the user. Put detailed profile, version, or update metadata in a suitable overview or detail area rather than repeating it in the persistent header.
- Share responsive sizing rules for panes with the same job, such as a list
  paired with an editor. Size each layout for the task. Keep prose and ordinary
  forms at readable widths, give wide tables and previews the room they need,
  and use equal columns for comparable material. Reflow related panes when their
  available space becomes too narrow. Keep navigation and actions reachable.
- Define the workspace surface edge separately from the inset for its content.
  Where the design calls for adjacent full-width surfaces, bring those surfaces
  and their dividers to the shell edge. Use a shared spacing token for equivalent
  heading, tab, toolbar, and pane-content starts. Give nested panels their own
  consistent inset relative to the panel edge. Use the product's approved scale.

## Repeatable UI review

- Start from the rendered app. Name the task, what already works, and the
  specific reading or interaction friction before simplifying. Reuse proven
  hierarchy, spacing, navigation, and accessible primitives. Remove repeated
  headings, deep card nesting, and visual framing when alignment, text roles,
  and dividers already express the structure.
- Bring related context into the working view when it saves a trip. Show only
  what helps the current decision and provide a direct route to the full record.
  Verify that context follows the selected record and revision. Keep details,
  previews, and navigation independently controllable where users need them
  together. Preserve focus return, permissions, and unsaved-change safeguards.
- Use the same review criteria across peer views. Compare matching task, data,
  role, state, and viewport in Playwright. Count clicks or view switches for the
  task when claiming less friction. Save the approved reference with the
  app-specific acceptance criteria. Test long names, missing values, empty
  filters, and representative large queues wherever they apply.
- For before-and-after screenshots, capture the running baseline and built
  candidate with the same record and state. Label proposed mockups explicitly.
  Use synthetic data and scripted responses when live services are outside the
  review scope. For annotated walkthroughs, keep an unmarked capture and use
  numbered callouts for where to look, what to do, and what changes next.
- Follow the product motion contract for timing, easing, and reduced motion.
  Keep keyboard focus and ready tab content immediate, and apply size changes
  directly when opening and closing work panes. Exercise rapid reversals,
  anchored popups, and reduced-motion changes without reload. Capture matched
  browser performance traces for reproducible stutter, delayed updates,
  repeated frame work, or a performance fix. Check long tasks, layout, paint,
  and frame gaps before changing motion properties or adding `will-change`.
- Keep the installed UI library when its primitives meet the observed need.
  Document gaps with browser evidence and weigh accessibility, maintenance,
  and bundle cost before adding a dependency. Turn recurring findings into
  narrowly scoped checks with an observable pass condition. Keep product
  values, copy, and approved design examples in the app record.

## Desktop browser QA

- Use existing Playwright checks and fixtures for affected routes, roles, and
  workflows. For a whole-app UI pass, cover each main screen and critical user
  journey in the requested scope. Use the central baseline's desktop viewport
  and native browser zoom matrix for applicable reflow and popup checks. Verify
  keyboard access, visible focus, control states, text and essential control
  contrast, and dismissal and focus return according to the component's guards.
- Exercise applicable empty, loading, error, and populated states. Include long
  labels, names and emails, missing avatars and null fields where the product
  supports them. Use representative large lists or queues, such as 1,000+ rows
  where realistic, and verify the applicable scrolling, filtering or paging flow.
- For suite text, badge or toolbar alignment, verify the applicable checks in
  **Typography, badges and compact controls**. Compare computed text roles
  through read/edit/loading transitions. Check long badge labels, toolbar
  wrapping and keyboard order, and the primary action in a short desktop
  window before and after loading.
- For shared insets, measure both the surface edge and the content start in
  the rendered browser. Compare equivalent landmarks at supported viewport
  widths and across supported sidebar states. Verify the accessible heading
  role and level alongside its visual treatment.
- Verify pane sizing with long content and contextual readers open. Check
  that ordinary text wraps without sideways scrolling. Keep intentional
  horizontal scrolling within wide tables, diagrams or other content that
  needs it.
- Exercise relevant delayed responses, mid-action failures, repeated submits,
  and retries. Verify accessible pending feedback for user-visible waits, stable
  control placement during loading, preserved input, and the expected number of
  requests and saved effects. Check when and where the error appears, whether it
  explains the failure and next action, and when it clears. Inspect page
  exceptions, console errors, and relevant request failures.
  Report unexpected diagnostics and verify the intended outcome of injected failures.
- For performance-sensitive journeys, run a controlled stress pass when relevant.
  Slow 3G and 4× CPU throttling are example settings where supported. Record the
  browser and throttle settings and check that controls, feedback, and recovery
  remain usable. Use deterministic request delays and failures for regression assertions.
- Check rendered copy and production-facing content. Replace vague claims with
  specific wording and remove accidental demo data. Use established design tokens
  for equivalent roles. Evaluate decorative effects within the approved visual scope.

## Informational hints

Informational field help, tooltips and info-icon hints must open on pointer hover
and keyboard focus without requiring a click. Keep the hint open while the pointer
is over its trigger or content. Support Escape dismissal, accessible tooltip
semantics and a described-by connection to the trigger; keep enlarged content
readable and inside the viewport. Verify pointer, keyboard and dismissal behavior
in the browser. Menus, action buttons and expandable guidance keep their existing
interactions; this rule applies to informational hints.

Where optional hints can be disabled, keep accessible names, essential
instructions and action menus available in both settings.

## Button-anchored action popups

For menus and small popups opened by action buttons, attach the visible popup
edge to the button. Use a consistent inline alignment for equivalent buttons.
When a bottom action bar has little room below it, attach the popup's bottom
edge to the button's top edge. Keep it in the viewport and scroll a long menu
internally. Position from the attached edge so the gap stays the same as
the menu grows or shrinks.

In Playwright, measure both edges for short and long menus. With the popup open,
verify desktop resize, native zoom, and the relevant scrolling panes. Check that
the popup follows its button, every enabled action stays reachable, the pointer
can cross into the popup, and Escape restores focus to the button. Preserve each
component's outside-click and pointer-dismissal behavior.

## Navigation flyouts

When compact navigation provides quick actions, anchor each flyout to the
content-facing edge of its rail. Keep it reachable as the pointer crosses from the
trigger to the menu. Align it to its trigger when space permits and shift it
along the edge to fit the viewport. Give users keyboard access to the same
actions, with Escape dismissal and focus return. Keep single-purpose toggles
as ordinary buttons. Apply this to supported actions in the current workflow.

## Keep data and hierarchy clear

- Give each editable value one canonical edit location. Other views can summarize it or link to that location, but should not invite duplicate entry of the same data.
- Preserve an established task or workflow order. Where no order is defined, group items by meaning and use natural ascending numeric order for numbered requirements or sections. Keep custom or unknown items stable instead of silently dropping or arbitrarily reshuffling them.
- Use concise summaries and progressive disclosure for detail. Keep blockers, unmet prerequisites, review decisions, validation errors, and required actions visible in the summary or clearly marked on the collapsed item; do not make the only signal depend on opening it.
- When a filename does not fit in a compact label, use a middle ellipsis. Keep its beginning, ending and extension visible, and keep the full name accessible and available in the opened picker or detail.
- Use a native heading at the level its visible role implies. If a tab already
  identifies its panel, add a separate heading only where it names a distinct
  subsection or decision.
- When users switch among peer details, use tabs or a stable context pane if
  repeated expansion would push the primary task down the page. Keep brief
  supporting details in place and preserve the selected record when switching.
- Make drill-down and return paths clear, preserve the selected item and pending edits, and use accessible disclosure controls with keyboard operation and an announced expanded state.
- Describe permissions using roles actually supported by the application. Avoid naming a role that users cannot hold; refer to the responsible team when an action belongs outside the application.
- Name metrics for what they measure. Draft-content completeness describes how much content is present; approval or review status describes a decision. Keep those concepts distinct and explain the basis of a metric when users need it to interpret the value.

## Preserve edits and make actions reachable

- Keep unsaved content visible in its canonical location and identify it as a draft or pending change where that helps users recognize its state.
- When an edit surface closes while changes remain dirty, keep the pending content visible and provide a clear Save action in the workspace. Guard navigation or dismissal that would discard edits with the product's established confirmation behavior.
- Show a repeated warning once when it describes the same cause. Keep separate blockers and distinct required actions visible even when they appear in the same region.
- Keep primary actions near the content they affect and outside nested scroll regions when practical. Avoid placing actions over content; if a layout must keep actions persistently available, ensure they do not obscure reading, focus, or pointer targets.

## Use scrolling deliberately

- Prefer one primary workspace scrollbar. Let long or expandable content extend that scroll area; avoid adding a second vertical scrollbar inside cards or sections. When a growing card pushes a directly related section below the visible work area, a bounded card scroll area can keep both reachable together. Keep its title visible, cap its height relative to the viewport, and preserve normal page scrolling.
- When many cards or sections stack vertically, bound the growing list region only when it would push closely related work out of reach; use a compact list cap and leave the rest of the page scrollable.
- For a selection pane that stacks with related work, use the compact card-list cap as a starting point. When it sits side-by-side and the wider layout benefits from showing more choices, it can grow up to the full document or section-browser cap.
- Choose scroll caps by context rather than applying one height everywhere. Use these as starting points, then adjust for content density, viewport height, and the nearby actions that need to stay visible: compact card lists around `min(24rem, 45dvh)`; large work panes around `min(38rem, 65dvh)`; full document or section browsers up to `min(48rem, 70dvh)`; menus and autocomplete results around `min(20rem, 50dvh)`; dialogs within `calc(100dvh - 2rem)`. Avoid fixed `vh` caps that can consume most of a short viewport.

## Shared UI change completion


For shared visual changes, verify computed form roles, semantic colors, keyboard
selection and control geometry against the applicable visual authority, including an explicitly selected redesign reference. A passing size-scale
check alone does not establish role parity. Preserve the recorded app exceptions.

Equivalent text roles must share the applicable design styling across independent apps.
Check placeholder color/opacity and ordinary label emphasis explicitly; browser
defaults are not a design token. Keep helper, status, metadata and action roles distinct.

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
