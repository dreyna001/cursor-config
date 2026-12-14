# Suite UI release history

Historical context and qualification boundaries, separated from the active
[Suite Workspace UI Standard](suite-ui-standard.md). These records do not change
current requirements or establish current runtime coverage.

## Frontend count wording — 2026-12-14

Editorial correction. Incident Response retired its standalone deployment copies,
so the suite has three frontends, one per app. The standard and the shared
vocabulary no longer refer to six frontends or four Incident Response variants.
Requirements, runtime styles, shared sources and versions are unchanged; the
baseline version stays 1.18.0.

## Assistant thinking indicator — v1.18.0 — 2026-12-13

Makes the assistant thinking indicator the shared pending-answer style for every
suite assistant. The shared stylesheet adds the `workspace-thinking` roles, the
spark and shimmer keyframes and their motion tokens, with a static label under
reduced motion. Threat Hunt's New hunt chat and saved-results questions, ATO's
workspace assistant and assistant edits, and Incident Response's case assistant
use it; Incident Response's app-local thinking styles and unused typing-dots
component are removed. Status text, live announcements, request timing and
cancellation are unchanged. The same release records the dot-only status badge
rule already published in the standard. The component, foundation and frontend
stack contracts move to 1.18.0 with the baseline; this release does not change
shared component or foundation sources.

## Tab focus ring for keyboard use only — 2026-12-13

Shared `TabsTrigger` fix. Radix Tabs focuses a trigger from script on mouse down,
which Chromium shows as keyboard focus, so a mouse click left the focus ring on the
tab. The trigger now marks pointer focus and `suite-components.css` hides the ring
only in that state; keyboard focus, including arrow-key moves between tabs, still
shows the 2px ring. The component fixture test checks both. Default tab appearance
is unchanged; the baseline version stays 1.17.0.

## Suite check peer reporting — 2026-12-12

Check and documentation change only. The suite check scripts say when no peer
repository was compared, and `--require-peers` makes such a run fail. The
foundation check applies Incident Response's reviewed `native_validation_release`
to the frontend it lists, so the cross-repository run no longer reports its
recorded `zod/mini` validation module as drift. Incident Response adopts the shared
frontend stack contract's current Python target wording; its backend Python is
unchanged because the contract is not frontend-coupled. Runtime styles, shared
component and foundation sources, and dependency pins are unchanged; the baseline
version stays 1.17.0.

## Search dialog size — v1.17.0 — 2026-12-11

Adds a shared `search` dialog size for Go to and similar search-and-pick popouts,
based on ATO's Search workspace: 680px wide, anchored near the top, with a
`suite-dialog-results` list that fills the remaining viewport height. Threat Hunt
and ATO Go to adopt it, replacing app-local result heights. Existing `default` and
`wide` dialogs are unchanged.

## Node 26 LTS frontend stack — 2026-12-08

Moves Threat Hunt, ATO and Incident Response frontends and images to Node
26.14.0 and npm 12.2.3 with latest stable exact pins, including React 19.3.1,
React Router 8.5.3 and Zod 4.6.7. Each dependency resolves to one version
where upstream allows; remaining two-version cases are transitive (tslib,
lru-cache, dom-accessibility-api, @types/unist) or ATO's dev-only generator
copy of Zod 3. Incident Response keeps its reviewed `zod/mini` validation
module under the `native_validation_release` overlay because the shared module
exceeds its eager budget. Shared component source and runtime CSS declarations
are unchanged; budget gates are not changed.

## Button hierarchy — v1.16.2 — 2026-12-07

Defines one blue primary per decision, grey supporting actions and red
destructive actions. Threat Hunt adopts the rule through existing variants and
selection tokens. Shared component source and runtime CSS declarations are
unchanged.

## Icon roles and state visibility — v1.16.1 — 2026-12-05

Clarifies inherited icon colors, existing semantic token roles, documented brand
exceptions, and distinct accessible selection states. Reuses the existing
interaction and workflow verification checks. No component source, runtime CSS
declaration, or numeric palette changed.

## Editorial consolidation — 2026-12-04

Consolidated authority/preservation, text roles, shared-release steps and core
verification. Retained existing anchors, numeric specifications, exceptions and
workflow/browser gates. Reconciled the already-approved installed design-authority
qualification with the versioned standard. Runtime styles and dependency pins
are unchanged.

## Earlier release scope and reference pins

The versions below describe the shared release verified on **2026-10-24**.
Use the [stack contract](suite-frontend-stack.json) and the app's pinned
manifests for current versions and app-specific upgrade candidates.

- Node.js **24.22.1 LTS**, npm **11.19.1**; Node 26 is Current, not the selected LTS.
- React and React DOM **19.3.1**, with matching React 19 type packages.
- TypeScript **7.0.2**, Vite **8.3.5**, React Vite plugin **6.1.2**.
- Tailwind CSS and its Vite plugin **4.3.3**; Radix primitives at the exact
  component-specific versions in the contract; Lucide React **1.61.0**.
- React Router **8.5.0**, imported from `react-router` (or `react-router/dom`
  for DOM-specific APIs). The old `react-router-dom` compatibility package is
  not the current major and must not be used as the latest-version indicator.
- Vitest **5.0.5** and Playwright Test **1.64.1**. Where used, jsdom is **30.1.3**,
  Testing Library React **16.3.3**, and jest-dom **7.0.1**.

Release 1.10 scope: the ATO unsaved-draft footer and the four IR capacity popups.
Threat Hunt receives the synchronized baseline/rules and inactive shared CSS roles;
its runtime and workflows are outside this fix. Existing app exceptions, newer
styles and mobile behavior remain authoritative.

Version 1.9 remediation scope: ATO and all four Incident Response frontends implemented these fixes.
Threat Hunt received the synchronized standard and stylesheet only in version 1.9; its runtime
was explicitly excluded from that remediation. The reflow selector is opt-in and
does not change Threat Hunt. Its native-zoom and conversational-feedback alignment
is unverified for this release and must not be described as complete suite coverage.
Existing shared typography, palette, account, sidebar and motion rules remain intact.

## Preservation boundaries and shared palette

The latest approved implementation is the preservation baseline for this
reconciliation. An older HTML snapshot must never overwrite newer login,
account, typography, sidebar, color or accessibility work. Version 1.5 aligns the explicitly approved form-text roles and New Hunt
selection while retaining those implementations and their layout/behavior contracts.

- Preserve login routes, local/Entra authentication, identity claims and display
  fallbacks, account controls, session handling, sign-out and draft guards.
- Preserve the sidebar geometry, font family/roles, selection/hover/focus and
  account rules above. All six runtime stylesheets carry the same rules.
- Preserve the current dark screen palette: canvas #0D1117, raised surface
  #161B22, body #BBC6D3, heading #E6EDF3, muted text #8B949E, border #30363D,
  primary action #1F6FEB with white text, and link/focus #8CBCFF. Sidebar roles
  use their dedicated values above; do not replace them with old theme values.
- Map semantic roles, not raw variable names: `accent` can mean primary action
  in the HTML and hover fill in an app. Status colors retain domain meanings.
- Version 1.12 supersedes prior app-owned ordinary button/input/badge/dialog
  decoration with the approved shared component contract. Specialized layouts
  and the explicitly recorded native controls retain their documented scope.
- Login pages, editors, tables, dialogs, inspectors and reports retain their
  established layouts and interactions. App/document-specific typography and
  print/PDF rules remain explicit exceptions to ordinary screen text roles.

Further alignment outside the version 1.12 component scope requires rendered
evidence and an intentional contract update. Preserve specialized product roles.



## Reconciliation record — 2026-10-23

- The HTML embedded an older adaptation text while the installed adaptation
  guide and suite document had advanced independently. The versioned suite
  document now owns the rules; the HTML is generated with its text and backlink.
- Earlier ATO notes specified a 208px sidebar and Roboto Mono. The later approved
  256px sidebar and shared typography above take precedence for screen UI.
  Authored documents and exports retain their separate requirements.
- Old template navigation used 18px icons and different spacing/selection colors.
  The approved v1.3.0 sidebar/account rules above remain unchanged.
- Equivalent action primitives have some app-specific decoration. v1.4.0
  preserves their latest approved implementations instead of restoring older
  template values; future alignment must be supported by rendered evidence.
- Legacy claims that the HTML alone is the source of truth are superseded by
  the authority order above. Historical snapshots describe their original release.

## Form and palette alignment — 2026-10-23

The cross-app visual comparison found 12/13/14px form values and an unselected
New Hunt parent destination. Version 1.5 makes the form-value/label/compact-action
roles explicit, keeps the current layout and action density, and selects the
existing Hunts destination during creation. The already-matching page, surface,
heading and text palette now references the same shared tokens. Existing app
workflows, contextual surfaces, statuses, account and login behavior are preserved.

## Shared text-role alignment — 2026-10-23

Version 1.6 removes browser-default placeholder gray and aligns ordinary label
color/weight across the six independent frontends. It preserves text content,
control geometry, app workflows, identity handling and contextual status colors.
The ATO creation-page title noted in the follow-up audit is a separate unresolved
page-title mapping issue; this release does not silently redefine that role.

## Patch correction — v1.6.1

ATO’s creation page now uses its existing 28px page-title role instead of the
18px card-title role. This corrects the mapping only; no shared color, font,
spacing, layout, form behavior or other app presentation is changed.

## Interaction parity correction — v1.8.0

The October 24 broader audit reproduced IR dialog focus escape, incomplete
loading/error announcements, stale IR skeleton column labels/order, insufficient
neutral field-boundary contrast, missing IR bypass links and ATO standalone
page-state title mappings. Version 1.8 corrects those six gaps and adds the
interaction/accessibility check contract above. Existing layouts, authentication,
workflow guards, decorative palette and motion standards remain in place.

## Desktop accessibility correction — v1.9.0

The desktop-only follow-up reproduced obstructed 400% reflow, IR chat waiting/error
announcement gaps, missing reply-completion cues and ATO required-field semantics.
This release corrects them in the five in-scope frontends and makes their validation
explicit. Normal desktop layouts and all workflow/domain guards are preserved.

## Flat workspace sections — v1.15.0

ATO System Setup uses the existing page canvas for its nested section and section
tabs. The change removes only decorative section and tab fills and the section's
enclosing card outline. It preserves the palette, content gutters, spacing,
dividers, sticky tabs, controls, status colors and focus treatment. Flat notices
retain their semantic text and left status rule without an enclosing box. Other
suite surfaces remain unchanged unless they adopt this role for the same purpose;
independent panels, controls, dialogs and popups keep their established treatment.
