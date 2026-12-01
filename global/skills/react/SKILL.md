---
name: react
description: "Create or review React components, hooks, UI states, Vite builds, Vitest tests, Playwright flows, and portal theming; not backend API implementation."
---
# React Skill

For workflow transitions, effect cleanup and optimistic updates, follow the conditional routes in [React state guidance](../cursor-rules/references/react.md).

For UI/UX work, start at the permanent local baseline:
`$HOME/.agents/ui-baseline/README.md` (Windows:
`%USERPROFILE%\.agents\ui-baseline\README.md`). On the current workstation,
open [Windows](C:/Users/Daniel.Reyna/.agents/ui-baseline/README.md) or
`$HOME/.agents/ui-baseline/README.md` (WSL).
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

Use when creating, editing, or reviewing React frontend code.

Follow these rules:

* Use functional components, hooks, and composition.
* Keep components small and focused.
* Separate UI, state, API calls, and business logic.
* Prefer derived state over unnecessary `useEffect`.
* Handle loading, error, empty, and success states.
* Use stable keys; never use array index when an ID exists.
* Keep forms accessible and predictable.
* Avoid unnecessary `useMemo`, `useCallback`, and abstraction.
* Do not introduce new UI/state libraries unless required.
* Keep frontend types aligned with backend API schemas.
* Remove dead code, unused imports, console logs, and duplicate logic.
* Prefer simple, readable, production-ready code.
* For layout, navigation, form-state, and scroll-area decisions, follow the shared [UI/UX organization](../cursor-rules/references/ui-ux-organization.md) guidance. In the ATO portal, use the matching `.portal-scroll-*` utilities in `portal/src/index.css` to implement its scroll-area recommendations.

## Component styling and visual systems

* For suite UI alignment, apply **Typography, badges and compact controls** in the permanent UI baseline. Compare computed text roles across read, edit and loading states. Keep the shared Badge primitive for status and revision labels. Fit search and filters by reflowing the toolbar and preserve focus and selection as its results scroll.
* Inspect the selected visual authority and current component behavior before styling. During maintenance, follow the existing design. During an authorized redesign, let the selected reference own colors, spacing, typography, layout and interaction states; remove conflicting legacy visual rules instead of layering them back in.
* Reuse accessible component behavior and the existing styling toolchain where they fit. Tokens and primitive skins may change for a redesign; a component library is not a requirement to preserve its default look. Map reference values into a coherent source of truth and avoid duplicate competing skins.
* Verify default, hover, focus, active/selected, text-selection, disabled, loading, success and error states against the chosen design. Inspect computed styles and CSS import order, not only screenshots at rest. Preserve readable contrast, visible focus and responsive behavior.
* Make local presentation changes locally. Change shared primitives or theme tokens only when the intended effect is shared across the app.
* For shared suite maintenance, follow **Workspace section surfaces** in `~/.agents/ui-baseline/README.md`. These are existing-design defaults, not limits on an authorized redesign.
* When the selected design uses expandable cards, keep them visually continuous: the trigger, single section title, status, and expanded content share one card outline. Avoid a separate bordered trigger followed by a second card that repeats the same title. When correcting one expandable section, check its sibling sections for the same pattern.

## Icons: Lucide React

* Preserve an application's established icon library. For apps already using Lucide, including the ATO portal, use `lucide-react` consistently; do not add a second icon library or replace it during unrelated UI work. Other existing icon systems do not need migration.
* Import named icons directly, for example `import { FileText, Sparkles } from "lucide-react"`. Keep icons bundled with the application; do not introduce an icon CDN, remote kit, icon font, or a dynamic whole-catalog lookup for a known icon.
* Preserve Lucide's outline style and default stroke width unless an existing local pattern calls for a change. Let icons inherit `currentColor`; use the application's semantic color utilities for intentional status/accent colors.
* Follow shared component sizing. The ATO portal's Button primitive sizes descendant SVGs to `size-4` (16 px), prevents shrinking, and supplies the icon/text gap; standalone help icons also use `size-4`, while primary navigation follows the central sidebar contract and domain-specific status icons retain their existing sizes. Inspect the shared primitive before overriding those styles.
* Hide decorative icons from assistive technology with `aria-hidden="true"`; let visible text name the action. Give icon-only buttons an accessible action name on the button, and preserve keyboard focus and tooltips where useful. Never communicate an essential state through the icon alone.
* Choose icons for the actual action and reuse the same meaning consistently. The ATO portal's document-generation and SSP Assistant actions reuse the shared `ssp-workspace/AiDocumentIcon.tsx`: `FileText` with a small `Sparkles` overlay, indicating AI document work. Its wrapper is `h-4 w-5`, with a `size-2.5!` overlay to override Button's descendant sizing. Generation progress uses `LoaderCircle` with `animate-spin`, and Stop uses `Square`; do not replace these during an unrelated change.
* Keep icon combinations local until actual reuse warrants sharing. Check the rendered composition at its real button size, including clipping, spacing, inherited color, and loading/disabled states; do not add a general icon framework for one combination.

## UI clarity and contextual help

* Make hierarchy and grouping visible: keep a value, its label, status, and help affordance visually together. Do not leave a help icon looking like an unrelated item in a neighboring row.
* Use direct labels that state what a value or status means. Prefer plain states such as “Not approved” over workflow jargon whose meaning is not obvious from the screen.
* Keep essential instructions visible near the field or action. Use a tooltip or small help popover for secondary explanation, definitions, provenance, or details that users may need occasionally; do not hide required steps only in a tooltip.
* Anchor contextual help to the specific label or control it explains, using the app's established tooltip or popover primitive. Give its trigger an accessible name, support keyboard and touch without relying on hover, preserve visible focus, and ensure the content stays readable on narrow screens and near viewport edges.
* When help explains a title or metric, place its trigger inline with that title or label, not beside the value it describes. Match the surrounding title-row pattern.
* Tailor help content to the user's likely decision: define the current value; include possible values with short meanings when they help compare or choose; explain status/provenance and the next step when relevant. Combine these only as needed, and avoid dumping unrelated or exhaustive options into every tooltip.
* Explain values concretely: say what the value represents and, when useful, what changes it. Avoid repeating the label or using vague copy such as “more information.”
* Before finishing a UI change, inspect the rendered layout at the relevant screen size and verify that labels, help, status, and actions remain associated and readable.

### Navigation rails and adjustable panes

* Distinguish fixed navigation from adjustable work panes. A compact, fixed navigation rail does not need a resize handle; keep it fixed when that best protects the main workspace from losing width. Do not make navigation resizable by default.
* When users can resize a pane that takes space from the main work area, provide a visible handle and practical minimum and maximum widths so users can reclaim content space without losing access to the pane's purpose.
* For adjustable panes, keep labels and utility actions anchored to stable padding during resizing. Size compact controls to their contents when stretching or centering them would cause unnecessary movement. Keep navigation starts stable when headers wrap; if truncation is appropriate, preserve the full accessible label.
* Support pointer dragging and keyboard resizing with an accessible separator, announced current/minimum/maximum widths, and enforced bounds. Preserve the main content's ability to shrink or scroll without overlap.
* Persist a user's width only when the pane is intentionally adjustable and persistence matches the application's behavior. Match the product's existing visual system; examples may guide spacing and interaction without becoming styling references.

## Security boundaries

When touching authentication, API credentials, browser persistence, uploads/previews or untrusted content rendering, read [application security](../cursor-rules/references/security.md) and the matching framework reference it routes to. Preserve the selected auth SDK and approved serving architecture. Layout-only changes do not require an audit or production retrofit.

## Tool references

- When building or deploying a Vite app, read [Vite production practices](references/vite-production.md).
- When adding or maintaining Vitest unit/component tests, read [Vitest practices](references/vitest-production.md).
- When adding or maintaining Playwright browser tests, read [Playwright practices](references/playwright-production.md).

## Performance guidance

For frontend performance changes, read [frontend performance](../cursor-rules/references/reliability-and-performance.md#frontend-performance), including third-party loading, bundle size, and skeleton states.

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

## Reviewing an existing frontend foundation

When the user requests standardization or architecture review, preservation of
an existing stack is not evidence that it is the best choice. Compare current
implementations with credible alternatives against the actual workflows,
security boundaries, complexity, performance evidence and migration cost.
Record the decision, uncertainty and conditions that would justify revisiting it.
Do not infer quality from one app's incumbent implementation or from popularity.
For the workspace suite, follow the permanent UI/UX baseline's **Foundation
decision review** and shared-foundation contract. Keep apps independently
buildable; cross-repository comparisons are development checks only.
Use the existing source-driven, maintainability, reliability/performance and
testing guidance for relevant concerns; do not create parallel policy skills.
