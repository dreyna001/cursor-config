# Suite Workspace UI Standard

> **Permanent local guidance edition · v1.18.0 · 2026-12-14**
>
> Start here on Windows: `C:\Users\Daniel.Reyna\.agents\ui-baseline\README.md`.
> WSL opens the same files through `/home/dreyna/.agents/ui-baseline/README.md`.
> This folder is outside project checkouts and temporary worktrees. No GitHub sign-in
> is needed to read this baseline, its visual companion or the linked core references.
>
> [Alignment analysis and verification](verification.md) ·
> [Offline visual companion](visual-reference.html) ·
> [Versioned suite standard](references/ai-enabled-threathunting/docs/suite-ui-standard.md) ·
> [Release provenance and checksums](manifest.json)
>
> This is the local reading edition of the published standard, with local navigation.
> Shared-rule changes still belong in the versioned suite release. When an app has a
> newer approved release, compare its changes before refreshing this folder; never
> downgrade newer login, account, sidebar, typography, color, layout or workflow work.

Version: **1.18.0** (2026-12-13). Shared assistant thinking indicator. Shared by ATO Workspace, Threat Hunt Workspace,
and Incident Response Workspace (one frontend for each app).
Editorial consolidation: **2026-12-04**; icon and selection-state guidance: **2026-12-05**;
frontend count: **2026-12-14**.

[Offline visual companion](visual-reference.html) · [Verification record](verification.md)

## Start here: the UI/UX index

This page is the central entry point for **all UI/UX work**. UI-related skills,
rules, templates and repository instructions must send readers here first.
The linked supporting material keeps its narrower purpose; it is not a second
source of shared rules.

- [Authority and scope](#authority-and-scope): precedence and preservation of
  each app's intended behavior, layouts, features and newer approved work.
- [Shared components and drift prevention](#shared-components-and-drift-prevention): canonical source, approved variants and automated parity gates.
- [Button hierarchy](#button-hierarchy): primary, secondary and destructive action roles.
- [Shared frontend foundations](#shared-frontend-foundations-and-independent-deployment): routing, transport, state, forms, validation and standalone builds.
- [Frontend stack and Python compatibility](#frontend-stack-and-python-compatibility): current pins, toolchain alignment and documented holds.
- [Visual adaptation](#visual-adaptation): how to use the common design language
  without importing prototype behavior or replacing an established stack.
- [Workspace section surfaces](#workspace-section-surfaces): flat nested sections,
  notices and tabs while preserving the shared palette.
- [ATO reference patterns](#ato-reference-patterns): shared defaults for object
  headers, access and workflow states, and recovery near the task.
- [Interaction and accessibility](#interaction-and-accessibility): keyboard,
  dialogs, feedback states, control contrast and scrolling checks.
- [Icon roles and state visibility](#icon-roles-and-state-visibility): inherited
  semantic colors, visible selection and accessible state exposure.
- [Workflow and popup regression coverage](#workflow-and-popup-regression-coverage): failure paths, dialog names and constrained desktop actions.
- [Desktop zoom and conversational feedback](#desktop-zoom-and-conversational-feedback): native zoom, reflow, reply announcements and required states.
- [Motion and reduced motion](#motion-and-reduced-motion): timings, feedback roles, popup scope and validation.
- [Navigation](#navigation), [sidebar states](#sidebar-navigation-states),
  [typography](#typography), [account presentation](#shared-sidebar-account-and-text-roles)
  and [sidebar geometry](#shared-sidebar-geometry-and-interaction): normative shared rules.
- [Preservation and palette](#preservation-boundaries-and-shared-palette): the
  current login, account, typography, color and component boundaries.
- [Vocabulary and object model](references/ai-enabled-threathunting/docs/suite-vocabulary-and-object-model.md): shared
  names and the distinctions between app-specific states and domain objects.
- Local terminology exceptions are recorded in each app repository.
- [ATO theme mapping](https://github.com/dreyna001/ai-enabled-ato/blob/main/brand/README.md#application-styling):
  product-specific token meanings and preservation boundaries, not another palette specification.
- [Hunt report guidance](references/ai-enabled-threathunting/docs/threat-hunt-reporting-guidance.md):
  report content and export-specific requirements; do not replace them with screen UI rules.
- [Canonical screen stylesheet](references/ai-enabled-threathunting/frontend/src/suite-workspace.css)
  and [source consistency check](references/ai-enabled-threathunting/scripts/check_suite_ui.py):
  implementation and release checks for this contract.
- [Maintenance and verification](#keeping-one-baseline): release copies,
  generated templates, browser checks and local/CI qualification boundaries.

## Skill and rule routing

React, Development Stack, Self-explanatory UI, Engineering Guidance/Codex Rules,
Investigation Desk UI and each app's `AGENTS.md` route here first. Their narrower
implementation/testing guidance remains applicable; it does not define a parallel
palette, typography scale or sidebar. The Enterprise Workspace adaptation guide
is a compatibility pointer here.

Installed skills live at `$HOME/.agents/skills/<skill-name>/SKILL.md` (Windows:
`%USERPROFILE%/.agents/skills/`); global entrypoints are `$CODEX_HOME/AGENTS.md`
and Cursor's `react` / `ui-ux-organization` rules. Read the destination app's
instructions for scope. This baseline grants no security, workflow, storage or
deployment authority.

## Authority and scope

This is the **single authoritative UI/UX baseline**. Its canonical source is
[this file in Threat Hunt](references/ai-enabled-threathunting/docs/suite-ui-standard.md);
ATO and Incident Response carry identical release mirrors. Use the app's
checked-out release, not a mixture of branches or template versions.

Order of precedence:

1. Explicit user/customer requirements, including a selected redesign reference,
   and the destination's intended behavior, permissions, accessibility and domain meaning.
2. This baseline for equivalent shared UI roles.
3. The generated HTML companion as illustration, then app theme notes and general
   skills as supporting guidance. Samples and prototype interactions are not features.

Shared appearance does not require identical pages, navigation, compositions,
table density, inspectors or workflow order. Equivalent ordinary controls use
shared components. The application and shared stylesheet maintain the visual
implementation; the adaptation guide and skills route here.

### Preservation contract

Preserve features, event handlers, evidence and precise citations, paging, identity
claims and fallbacks, local/Entra authentication, sessions, account/sign-out controls,
permissions, draft/review/navigation guards, validation, backend/storage contracts,
and complete export content. Preserve layouts and appearance outside an authorized
redesign. Never invent scores, health checks, identities or service capabilities
to match a sample. A visual mismatch does not authorize behavior or deployment changes.

Logo artwork, authored document typography and print/PDF sizing retain their own
contracts. Document customer branding, accessibility/localization needs, measured
workflow exceptions and specialized controls alongside this baseline. Newer approved
work takes precedence over older snapshots; preserve dated prototypes as history.

## Design authority and redesign scope

Explicit user direction controls the authorized visual scope. These rules guide
design work; they do not freeze an existing appearance or require a particular
layout, palette, component skin or historical template.

- **Maintenance:** preserve the current approved appearance and use the released
  baseline as the default when no redesign is requested.
- **Authorized redesign:** the user's selected reference owns typography, colors,
  spacing, density, borders, geometry, layout and interaction states within scope.
  Its age or origin does not disqualify it when the user explicitly selects it.
  Existing theme rules, component defaults and older guidance must not override it.
  Reuse accessible component behavior and installed styling libraries where they
  fit; replace conflicting skins and audit the final CSS cascade.
- **Behavior:** apply the [preservation contract](#preservation-contract) unless
  a behavior change is separately authorized. Layout and styling are not workflow
  guards. Resolve concrete accessibility conflicts with the smallest documented
  adaptation, without retaining unrelated old styling.
- **Verification:** compare equivalent routes, data, states and viewports,
  including hover, keyboard focus, active/selected, native text selection,
  disabled, loading, validation and error states. Record rendered evidence and
  source/import checks. A static screenshot or source parity alone is insufficient.
- **Scope:** a mockup or guidance amendment does not authorize production edits
  across the three frontends. Label the selected reference and unimplemented scope.
  Complete an approved shared production rollout using **Keeping one baseline**.

This section qualifies all preservation, palette, layout and template defaults
below and in the archived production references. It does not change backend
contracts or remove interaction, accessibility or release-verification checks.

## Visual adaptation

Use the [authority and preservation contract](#authority-and-scope). Source-inspector pattern B means
compact source fields, visible citation/context, optional technical detail and
an Open source action. It is one reusable pattern, not a mandatory page layout.
Retain document/PDF/image viewers, long editors, comparison desks, structured
pickers, bulk actions and upload progress wherever the app needs them.

Use the shared suite React/Radix component source and the destination's established
Tailwind and icon integration.
Translate semantic roles between existing application components deliberately. Scope screen CSS; do not
paste prototype print rules over application exports. Keep genuine loading/error states. The [suite vocabulary](references/ai-enabled-threathunting/docs/suite-vocabulary-and-object-model.md) owns
terminology and domain distinctions; wording skills support that contract.

## Suite terminology for UI copy

Before editing UI copy in Threat Hunting, ATO, or Incident Response, read the
repository's copy of the [Suite Vocabulary and Object Model](references/ai-enabled-threathunting/docs/suite-vocabulary-and-object-model.md).
Use the agreed workspace and assistant names, preserve domain distinctions and
existing API and storage contracts, and run
`python3 scripts/check_suite_terminology.py` from the affected repository.
Keep shared definitions at the same version and content across all three
repositories. Record product-specific terminology and exceptions in the
affected repository's terminology audit or documentation index.

## ATO reference patterns

Use ATO's SSP workspace as the design reference when comparing equivalent
workspace behaviors across the suite. Apply these defaults to new work and scoped
alignment reviews. Keep Threat Hunting's investigation views, timeline and source
inspector, and Incident Response's case queue, case detail and case-scoped
assistant where those layouts support their workflows.

- **Lead with the object.** Use the current object's name as the page title when
  a view is scoped to one system, hunt, report or case. Put identifiers, type and
  secondary metadata in supporting text when they help identify the object.
  Use spacing, aligned headings and dividers to organize ordinary detail
  sections on the workspace canvas. Use distinct surfaces for independent tools,
  popups and notices that need visual separation.
- **Give access, status and actions distinct roles.** When edit access can vary
  on the visible object, put a small **Can edit** or **Read-only** badge beside
  its title. Use text for the distinction and keep the object name in the title.
  Show saved document or workflow state separately, such as **SSP status: Ready
  for review**. Reserve action labels for controls with real outcomes. Use
  **Save draft**, **Review report**, and **Finalize report** where those
  actions exist, and name the affected object when the scope is unclear.
- **Keep results and recovery near the task.** Put results immediately below
  their filters in the same reading order. Expanded neighboring inspectors
  should leave the results anchored near those filters. Distinguish an empty
  collection, zero matches, a pending request and a failed request. Offer the
  supported next action near the state, such as **Upload evidence** for an
  authorized editor, **Clear filters** for an empty result set or **Retry
  loading assessment** for a failed load. Preserve entered filters or drafts
  through retries as the workflow allows. Restore focus to the affected control
  or region if an action removes its trigger.

For a desktop alignment review, check an editable and a read-only equivalent
where available, one saved workflow state, an empty result or recoverable error,
and a long selection in any adjacent inspector. Verify that interactive controls
have accessible names and state feedback. Record roles, routes, states, and
workflow-specific differences using the interaction and workflow checks below.

### Typography, badges and compact controls

- **Keep text roles stable across states.** Use the shared font, size, weight
  and semantic color tokens for the same text role in read, edit and loading
  views. Use the [typography role table](#typography), including subsection,
  read-only metadata and editable field-label roles. Verify computed styles when switching states.
  Preserve the space used by persistent labels and actions during loading.
- **Use the dot style for every status and revision badge.** Render a small
  semantic-color dot followed by the label in the same semantic color, with no
  fill, border, padding box or pill shape. Do not use the tinted/bordered pill
  badge in any app. Use the typography table and dot geometry below. Allow long
  labels to wrap. Keep status text and semantic color legible on hover and focus.
  Navigation counters, action buttons and documented native or domain-specific
  exceptions keep their own component roles.
- **Make toolbars compact through layout.** Put related search, filters and
  counts on one row when they fit. Wrap or stack related groups as the pane
  narrows, keeping the visual order and keyboard order aligned. For a long
  queue with its own results scroll area, keep filters above the scrolling
  rows and the selected row reachable. When using scroll fades, show them
  only where more results exist and keep focus and the last row visible.
- **Keep headings readable on their own.** Attach optional help to a specific
  metric, source or control when it explains something the visible text leaves
  open. Keep essential instructions visible and headings free of repeated help.
- **Verify short desktop windows.** Check primary-action visibility, content
  overflow and reachable controls in loading and ready states. Reflow or reduce
  decorative spacing before making text smaller. The ATO sign-in page is an
  example of height-aware layout; reuse the principle within the authorized
  scope and preserve each app's sign-in behavior.

## Workspace section surfaces

Use the page canvas as the default background for sections inside a workspace.
Build hierarchy with spacing, alignment, headings and dividers before adding a
surface fill or outline. Do not put an ordinary section inside a second filled
card when its parent already establishes the workspace context. In ATO, opt into
this treatment with `.workspace-flat-section`; keep its content, padding, grid,
section spacing and existing dividers intact while removing only the section's
raised fill, enclosing border and rounded card outline.

Keep notices on the same canvas unless their meaning calls for a semantic
treatment. A flat resolution notice may use `.workspace-flat-notice` to remove
its enclosing fill and outline while retaining its existing semantic text color
and left status rule. This role does not alter warning or success meaning.

Workspace tabs sit directly on the surrounding canvas. Use a transparent tab
strip and transparent selected and hover backgrounds; show selection with the
existing underline and text treatment. Sticky tabs remain sticky, using the page
canvas surface so content does not show through them. Preserve visible keyboard
focus. These rules apply to workspace section navigation; they do not restyle
dialogs, popovers, menus, form controls, status badges, or genuinely independent
cards. Existing page, raised, control, border, text and semantic status colors
stay unchanged. A surface fill must cover its intended container evenly; never
let a section or tab fill stop partway across its container.

## Shared components and drift prevention

The approved component contract applies across **all three frontends**.
The canonical source is Hunt's `frontend/src/components/ui/`; the same files and
`src/lib/utils.ts` are mirrored byte-for-byte into ATO and Incident Response.
The checked [component contract](references/ai-enabled-threathunting/docs/suite-component-contract.json) records the file
hashes. These files are one suite release, not three independently evolving forks.

- **Buttons:** IR's 37px default height and 6px radius, ATO's blue-tinted secondary
  hover, soft red destructive treatment, consistent visible keyboard focus.
- **Fields:** ATO's 36px default height, 6px radius, opaque page background and
  common high-contrast border; ordinary values are 14px. Native-select and popup
  select triggers use the same field geometry. Keep native input semantics.
- **Badges:** dot style only: a 5px semantic-color dot plus 12px label text in
  the same semantic color, with no background, border or pill. The tinted/bordered
  pill family is retired for status and revision badges; never rely on color alone.
- **Confirmation dialogs:** IR's 520px maximum width and 8px radius, shared Radix
  focus containment/restoration, accessible title/description, Cancel-first focus,
  busy dismissal/duplicate-submit protection and inline actionable failures.
  Existing larger inspectors keep their documented wide layout and callbacks.
- **Dialog sizes:** `default` (520px) for confirmations; `wide` (680px) for forms
  and inspectors; `search` for search-and-pick popouts such as Go to. `search`
  uses ATO's Search workspace width (680px), sits `max(16px, 8dvh)` from the top so
  the search field stays put while results change, and gives the results list
  (`suite-dialog-results`) the remaining viewport height with its own scrolling.
  Use `search` for new pickers instead of sizing a dialog in app CSS.
- These dimensions describe the default at a 16px root. Text and primary field/
  button heights scale with enlarged text. Explicit compact/icon/composer and
  wrapping layouts use the same shared implementation; they are not permission
  to create an app-specific visual fork.

The shared source set also includes the existing card, label, separator,
skeleton, tabs, select and account primitives. Product layouts may supply width,
placement and wrapping. Normal component appearance belongs to the shared CSS.
`suite-components.css` makes equivalent controls render consistently under the
ordinary Tailwind setup and Hunt's prefixed Tailwind/legacy CSS context.

Use the shared primitives for new ordinary controls. The reviewed native-control
inventory in each app's `suite-component-exceptions.json` preserves specialized
navigation/record selectors, anchored non-modal context popups, native file and
checkbox inputs, code editors, single-border assistant composers and app-specific login presentation. These are
explicit scope exceptions, not three alternative implementations of generic fields.
Do not mass-convert specialized controls or change their guards to satisfy a hash.

Follow [Keeping one baseline](#keeping-one-baseline) for canonical edits,
byte-for-byte copies, contracts and peer checks. New/changed native controls and
app-local `.suite-button`/field/badge/dialog overrides fail the component gate.
Never change expected hashes merely to accept divergence. Shared-file Git
attributes enforce LF on Windows/Linux.

Run `npm run test:components` in each frontend. The identical
`playwright.components.config.ts` starts a dedicated Vite fixture server to load
`/e2e/fixtures/suite-components.html` in its actual CSS context. The component
tests are explicitly enabled by this configuration and stay skipped in ordinary
product journeys, whose server may serve only compiled assets. Compare
the computed-style attachments within each browser engine across all three builds.
The approved per-engine computed styles are also checked inside every frontend's
component test, so an app-local generic CSS rule cannot quietly change a control
while its shared source still matches. Update these expectations only after an
approved visual change is verified across the suite.
The fixture verifies hover/focus, disabled/readonly/invalid/required fields,
dialog naming/focus/restoration, delayed failure/retry, duplicate submissions,
constrained desktop fit, popup keyboard behavior, tabs and reduced motion.
It uses simulated requests; also run the actual app workflow/role coverage below.
Fixtures are test assets, not product routes or a production component explorer.
Record actual browser, role, route and state results with the applicable release
acceptance, including whether the evidence is synthetic or live.

Shared component source parity does **not** prove every product screen looks or behaves identically. The shared foundation contract below now owns routing, transport, state, form and validation parity, with domain-specific adapters preserving each product's semantics.

### Button hierarchy

Use **one obvious blue primary action per decision**. A form, dialog, or
related group of actions should have at most one filled primary button, for
the next action that advances that task. Change the primary as the workflow
changes, and leave it out when there is no primary next step.

- **Blue** (`default`) advances the current decision, such as Save, Approve or
  Run. Keep alternative actions in the same decision secondary.
- **Grey** (`outline` or `secondary`) supports the primary, opens options,
  navigates, or dismisses without loss. A control that only opens a destructive
  confirmation may be grey, as in ATO access rows. Its committing action is red.
- **Red** (`destructive`) commits destructive actions such as deleting saved
  work, discarding unsaved edits, revoking access or stopping an in-flight run.
  Use it for the explicit destructive action in a confirmation, with a grey
  safe exit. Keep existing confirmation and permission requirements.

Blue text links, focus indicators, and selected states are not primary buttons.
Use selection styling and accessible state for toggles and choices. Disabled
buttons retain their semantic variant. Verify the hierarchy in the browser as
the decision changes, including edit, review, error and confirmation states.

## Shared frontend foundations and independent deployment

Routing, HTTP transport, state conventions, forms and validation share one contract across all three frontends. The canonical source is Hunt's
`frontend/src/lib/suite/`; each other frontend contains the **same source bytes**
inside its own repository. The [foundation contract](references/ai-enabled-threathunting/docs/suite-foundation-contract.json)
records their hashes and the shared verification assets.

**Each app builds and deploys independently.** There are no cross-repository
imports, linked packages, shared runtime servers, or sibling-checkout build
requirements. ATO needs only the ATO repository; Hunt needs only Hunt; each IR
variant remains a standalone build within the IR repository. Peer checkouts are
optional inputs to development-time drift checks, never application dependencies.

- **Routing:** React Router at the [contract pin](references/ai-enabled-threathunting/docs/suite-frontend-stack.json) through the shared `routing.tsx` entrypoint and
  BrowserRouter in all three apps. Route tables, allowlists, authentication redirects,
  draft/review permission decisions and recovery destinations remain app-owned.
  Hunt's event-driven navigation adapter now feeds this same browser engine and
  preserves citation history state. Its pre-router Back/Forward guard restores
  rejected history before a dirty editor can unmount. ATO's earlier capture guard
  and save/continue logic remain intact. Back, Forward, deep links and rejected
  navigation require real-browser tests; matching route source alone is inadequate.
- **HTTP:** native Fetch through shared `fetchResponse`, `requestScope`, `ApiError`
  and `readJson`. One cancellation/error model, deadline cleanup, validated JSON
  decoding and **no automatic mutation retry**. App adapters supply endpoints,
  identity headers, CSRF, error-body interpretation and domain response parsers.
  The default deadline is 30 seconds across preparation, headers and response body.
  IR chat and long mutations explicitly allow 220 seconds; signed uploads and
  downloads allow 120 seconds. Hunt reads now use 30 seconds and mutations use
  220 seconds. ATO SSP non-streaming reads use 30 seconds and mutations 220 seconds.
  Only ATO generation streaming opts out, retaining its explicit heartbeat/idle
  timeout and caller cancellation. No nested default may shorten an override.
  Abort cancels browser transport/body reads; it does not prove server work stopped.
  Preserve uncertain-write reconciliation and never automatically replay a mutation. Signed object
  storage requests must never receive portal bearer tokens or CSRF headers.
- **State:** React local state for component/route ownership and React Context for
  state shared by descendants. Shared `createStateScope` provides memory-only
  provider state with reactive subscriptions and an explicit restoration-only
  snapshot accessor. IR queue draft persistence uses the snapshot accessor so
  typing does not broadcast updates through the authenticated tree.
  `useFormState` is the controlled
  draft-state entrypoint. Derived values remain derived. Server data stays owned by
  its existing request/polling controller; there is no suite-wide persisted server
  cache. No Redux, Zustand, or query-cache package is required. Do not move private
  case data into global storage. Existing authenticated lifetimes, polling,
  cancellation, stale-response checks and Hunt's explicitly scoped tab drafts stay
  app-owned. The shared latest-read controller cancels superseded ATO session
  reads and Hunt queue reads; stale responses cannot overwrite newer state.
  IR filter changes reset pagination before requesting data, so an old cursor
  cannot trigger a redundant request. Contexts representing workflow callbacks are domain adapters, not
  alternative global-state frameworks.
- **Forms:** all native form surfaces render the same `SuiteForm`, retaining their
  exact DOM, classes, labels, focus order and browser validation. It suppresses
  duplicate pending async submissions and respects `aria-busy`. Existing handlers
  still own field values, save/reconcile behavior, busy/error announcements and
  reset decisions. Return async work to the form and handle failures visibly; a
  timeout must not discard the draft or automatically repeat an accepted write.
- **Validation:** Zod at the [applicable contract pin/hold](references/ai-enabled-threathunting/docs/suite-frontend-stack.json) through the shared validation
  entrypoint, with `parseWithSchema` and `validateFields`. Native required/type/
  length constraints remain. Domain schemas and generated API contracts differ
  because the products have different data; retain their meanings, refinements,
  evidence preservation and rejection paths. Backend validation remains
  authoritative. Generated browser modules contain schemas only, excluding unused Zodios/Axios
  clients. Keep the checked-in schemas-only template in `generate:api`.
  Apply the generated-client hold below where required; it is independent of Python.

`suite-foundation-adapters.json` in each repository records the intentional product
boundaries. Equivalent generic mechanisms must not fork. Follow
[Keeping one baseline](#keeping-one-baseline); the UI gate includes foundation checks. It rejects changed shared bytes, direct
Fetch/form/router/validation bypasses and file-linked deployment dependencies.
Adding a state, form, query or HTTP framework requires a recorded decision and
an update to the reviewed-package contract; it is not a silent app-local choice.
Run `npm run test:foundation` in each frontend for its own standalone fixture;
then run the product workflow and component checks. Record actual browser, role,
route and state results with the applicable release acceptance, including
whether the evidence is synthetic or live.


### Fast feedback and release qualification

During implementation, run the local source gate and focused unit/browser tests
for the changed boundary. Use the installed Node/browser caches and the dedicated
`test:foundation` / `test:components` commands; freeze application files during a
browser qualification run so hot reload does not contaminate the result. Run the
complete affected three-frontend matrix once the shared candidate is stable, and
repeat affected checks only after a relevant change or unresolved failure. Do
not shorten the final release matrix by hiding failures or dropping required
roles/states.

Responsiveness comparisons require the same compiled production serving mode,
browser/viewport, data, workload and stated cold/warm cache conditions. A Vite
source fixture is appropriate for component behavior; its startup or test runtime
is not a production responsiveness benchmark. Report build time, harness time,
network/server latency and interaction/render latency separately. The current qualification reports anonymous cold-start JavaScript payloads
separately from behavior, request counts and render counts. It does not equate
smaller assets with lower end-to-end workflow latency.

### Production bundle budgets

Run `npm run build` then `npm run check:performance` in each frontend. The local
checker reads Vite's production manifest, counts each eager JavaScript asset once
(including preloaded dependencies), excludes truly dynamic imports from that
eager count, and separately bounds total JavaScript across all routes. Limits in
`suite-performance-contract.json` use the measured 1.14 candidate with explicit
headroom; they are payload limits, not latency guarantees. Update limits only
with reviewed before/after network and bundle evidence, never merely to silence
a failure. Also inspect actual browser requests: authentication or initial route
logic can load dynamic chunks before the first usable screen.

ATO page splitting must retain the eagerly registered agency-settings history
guard. Hunt lazy renderer boundaries must leave the shell, drafts and workflow
guards mounted. Delay a hidden panel until its first use, then retain it when
visited so drafts survive. Keep shared data helpers separate from renderer
modules so a static helper import cannot defeat the intended code split. New asynchronous screens need accessible loading and recoverable
errors. Keep per-app identity, permissions, revisions and deploy independence.

## Foundation decision review

See the [foundation contract](references/ai-enabled-threathunting/docs/suite-foundation-contract.json) for current requirements.

An aligned implementation is a reviewed default, not proof of optimality. When
asked to standardize, review or materially replace a foundation, compare the
current implementations with a credible alternative before selecting a winner.
Routine fixes do not reopen the whole stack.

Record the requirement, concrete failure or cost, considered alternatives,
security/workflow constraints, migration cost, measured evidence and reversal
condition. Name evidence that is missing. Prefer a narrow experiment when the
choice depends on performance or operator behavior. Do not assume the newest
package, smallest dependency count, most popular library, or one app's existing
implementation is inherently better.

For these frontends, use the following questions:

- Would React Router data APIs remove duplicated loading/navigation machinery,
  and can they preserve every dirty-draft and authentication transition? Keep
  the current declarative engine until those benefits justify a tested migration.
- Does a query library reduce duplicated server-state lifecycle code enough to
  justify explicit authenticated cache keys, logout invalidation, refresh policy,
  cancellation and mutation-reconciliation rules? Never introduce a global cache
  merely to make all apps list the same dependency.
- Do complex forms need field arrays, granular subscriptions or extensive shared
  validation that a form library demonstrably simplifies? Compare equivalent
  typing/rendering and error/focus behavior before replacing working native forms.
- Does the HTTP layer bound the actual operation being discussed: connection,
  headers, body, stream idle time or server-side work? Cancelling a browser request
  does not establish that a mutation was cancelled. Preserve uncertain-write
  reconciliation and signed-upload credential boundaries.
- Does a wrapper own useful common behavior or a stable boundary? Avoid adding
  aliases, settings or indirection solely to make different business flows look
  identical in source. Product schemas, permissions and workflows are allowed to
  differ; equivalent generic behavior needs parity tests.

Use the existing React, Development Stack, Source-Driven Development,
Maintainability/Architecture, Reliability/Performance and Correctness/Testing
guidance together. These cover the work; a new suite-specific skill for each
library would duplicate policy. Keep selections here, exact pins/holds in the stack
contract and lockfiles, method guidance in existing skills and enforcement in executable gates.
If a future repeated workflow is genuinely missing, add a focused skill only for
that gap and link it from this entry point.


## Frontend stack and Python compatibility

ATO, Threat Hunt and Incident Response share the toolchain contract. The exact, offline-checkable pins are
in [the frontend stack contract](references/ai-enabled-threathunting/docs/suite-frontend-stack.json). The contract and
the package manifests/lockfiles are released together. A newest-version lookup
does not by itself qualify a release; upgrades must pass the checks below.

Use exact direct dependency pins, committed npm lockfiles, the same Node major,
and the existing independently deployable builds. Do not create cross-repository
runtime imports or install product-specific libraries where they have no use.
All common packages that are present must match the contract. Run
`python3 scripts/check_frontend_stack.py --installed` in each repository;
`check_suite_ui.py` also checks declared and locked versions.

Stack alignment preserves product behavior, security and layout. Tailwind may
coexist with the approved custom CSS; Hunt excludes Tailwind Preflight and prefixes
its utility layer to prevent new global resets. All three frontends mount the same React Router browser engine through the shared foundation entrypoint. Hunt retains its event-driven navigation adapter, route allowlist and workflow callbacks around that engine.
Use Radix primitives for equivalent interactions while keeping the documented
native dialogs, layout density, exports and customer identity providers intact.

### Python is a separate compatibility axis

Each backend follows its declared and qualified Python runtime. Browser
libraries execute in JavaScript, and Vite/TypeScript execute under Node.
Qualify frontend versions on their own runtime and review any generator or
packaging dependency on Python explicitly.
Node build stages and Python service stages remain separate. Do not change a
backend runtime or cloud deployment merely to satisfy a frontend version target.

A real coupling can exist in API/schema generation, Python browser-test bindings,
offline installers, build scripts, native wheels, or hosting packages. Record the
exact package, affected app/variant, tested version, concrete failing boundary,
temporary pin, and removal condition. If a Python upgrade resolves that boundary,
make the frontend recheck a named acceptance item of that app's Python migration.
Recheck required SDKs, schema/client generation, browser tests and packaged static
assets when either runtime changes. Use the target runtime's actual dependency
declarations and qualification evidence rather than inferring status from a label.

### Current compatibility hold

**Zod 3.25.76** is retained in ATO and the Incident Response clients using
`openapi-zod-client` / `@zodios/core`. The latest Zod is **4.6.7**, but the installed
Zodios client declares `zod: ^3.x` and the generated schemas use that contract.
This hold is independent of Python. Remove it when the client generation/runtime
chain supports Zod 4 and schema, authorization/error, and generated-client tests
pass. Do not use forced or legacy peer-dependency resolution to hide the mismatch.
MSAL is product-specific; its selected common version is **5.26.0** wherever used.

### Upgrade and evaluation acceptance

- Verify stable publisher releases and their Node/browser/peer requirements;
  inspect installed packages and caches before downloading. Do not select canary,
  beta, RC or experimental APIs simply to obtain a larger version number.
- Update manifests, locks, Node selectors, build images, generated clients where
  applicable, the contract, release mirrors, companion and permanent baseline.
  Record exceptions with an objective exit condition; do not silently fork pins.
- Require type checks, production builds and relevant unit tests for all three
  frontends. Browser checks must include the central interaction/accessibility,
  popup/workflow, desktop zoom and reduced-motion requirements. Keep tests that
  detect real regressions; update only stale API usage, ambiguous locators and
  invalid timing assumptions. Preserve assertions of actual user outcomes.
- Compare frontend performance using equivalent production builds, data volumes,
  browser engines, viewport and cache policy. Record visible-content and paint
  timing separately from automation dispatch/waiting and backend/model latency.
- Isolated synthetic browser tests may use two workers after state independence
  is verified. Keep real shared-state/provider workflows serialized until isolated.
  Run a focused feedback lane and a broader release lane; never drop required
  browser, zoom or guarded-flow coverage to make the result faster.
- Record actual engine versions, routes, roles, states, skips and unavailable
  checks. Native browser zoom is not font resizing; accessibility-tree assertions
  are not screen-reader speech. Source/lock parity is not runtime qualification.

Publisher references: [Node releases](https://nodejs.org/en/about/previous-releases),
[React versions](https://react.dev/versions), [Vite releases](https://vite.dev/releases),
[Router v8 migration](https://reactrouter.com/upgrading/v7),
[npm registry package metadata](https://registry.npmjs.org/).


## Navigation

- Expanded primary sidebar in ordinary desktop views: **256px / 16rem**, including padding and border. The desktop zoom exception below takes precedence when that width would obstruct reflow.
- Horizontal sidebar padding: **16px / 1rem per side**. Row padding is separate.
- Use `--workspace-sidebar-width` and `--workspace-sidebar-padding-inline` in
  `src/suite-workspace.css`; keep the sidebar from shrinking and the main region
  able to shrink with `min-width: 0` or `minmax(0, 1fr)`.
- Keep the expanded width consistent across desktop widths. Do not silently
  narrow it at 1250px. Contextual inspectors and document trees are separate.
- Preserve vertical navigation scrolling, reachable footer actions, keyboard
  focus, readable wrapped labels and the full accessible name of truncated items.

## Sidebar navigation states

- Mark primary navigation rows with `workspace-nav-item` and let the existing
  router set `aria-current="page"` on the selected destination. Do not infer the
  current item from its label, DOM position or a separate visual-only flag.
- Selected row: **#1B304B** fill, **#C2D5EF** text and icons, **4px** corners,
  weight **500**, and a transparent border. Do not add a bright border, stripe,
  glow or saturated blue link text. Keep existing row geometry and badges.
- Unselected hover: **#161F2C** fill and **#CBD8E8** text/icons. A selected row
  retains its selected colors on hover. Icons inherit the row color; semantic
  badge/status colors remain independent.
- Keyboard focus is separate from selection: retain a visible **2px #8CBCFF**
  outline with **2px** offset. Never remove focus merely because a row is selected.
- Use `--workspace-nav-selected-*`, `--workspace-nav-hover-*`,
  `--workspace-nav-focus` and `--workspace-nav-radius` from the shared CSS.
  These dark-theme colors follow the verified ATO treatment; customer themes
  or accessibility requirements may override the semantic tokens deliberately.
- Verify selected, selected-hover, unselected-hover and keyboard-focus states,
  including icons, after navigation in Chromium, Firefox and WebKit. Selection
  styling must not change routes, draft guards, approvals or enabled actions.

## Typography

UI text uses locally bundled **Public Sans 400/500/600/700**, then Source Sans Pro
and system sans-serif; retain the OFL license. Code, queries, raw values and
identifiers use **SFMono-Regular, Consolas, Liberation Mono, monospace** in that
order; the installed monospace face may differ by OS.

At a 16px root, use the matching `--workspace-font-size-*` rem token for the
**11, 12, 13, 14, 16, 18, 20, 24, 28px** scale. Field, label and action aliases
are listed below. Avoid one-off sizes, fractional approximations and shrinking
text to fit. Weights/line heights shown as “inherited” retain the shared role's
existing value; this table does not introduce a new override.

| Role | Size / weight | Line height | Token, class or exception |
| --- | --- | --- | --- |
| Page title / h1; standalone empty/error title | 28px / 600 | 1.3 | `workspace-page-title` for semantic h2; ATO Create System uses this role inside its card |
| Section / h2 / card title | 18px / 600 | 1.5 | `workspace-section-title` for non-headings; `workspace-toolbar-title` for compact assistant toolbar |
| Subsection / h3, decision heading | 16px / 600 | 1.5 | 16px size token |
| Group / h4–h5; h6 | 14px / 600; 13px / inherited | inherited | Keep semantic heading levels valid |
| Body and assistant answer | 14px / 400 | 1.55 | Longer prose may retain more generous leading |
| Input/select value, placeholder, ordinary textarea | 14px / 400 | scalable 20px for inputs/selects | `--workspace-font-field`; long editor/composer leading stays app-owned |
| Editable field label | 13px / 500 | inherited | `--workspace-font-label`, #BBC6D3 |
| Compact action, dense data, secondary metadata | 12px / inherited | inherited | `--workspace-font-action` for actions; compact read-only metadata labels use 500 |
| Status / revision badge | 12px / 500 | 16.5px | Shared Badge; navigation counters and documented native/domain exceptions retain their roles |
| Optional caption / overline | 11px / inherited | inherited | `folio-overline` remains metadata even when h2; keep decisions/errors/essential instructions readable |
| Sidebar navigation | 13px / 400; selected 500 | 20px | Navigation tokens; selected/hover/focus colors below |
| Sidebar group label; secondary text; text brand | 11px / 600; 12px / 400; 14px / 600 | inherited | Logo artwork unchanged |
| Account display name; Account label | 13px / 600; 12px / 400 | inherited | Account-control behavior and geometry below |
| Emphasis / metric / document hierarchy | 20px or 24px / inherited | inherited | Not alternative page/section defaults |

Shared badges use the **dot style only**: a **5px round dot** in the semantic
color, a **6px gap**, then the label at 12px / 500 in the same semantic color.
No background fill, no border, no padding box and no pill or rounded-rectangle
container. Do not use the larger tinted/bordered pill badge. Let long labels
wrap; use the shared component CSS for scaling and semantic variants. The label
text always states the status, so meaning never relies on color alone.

Equivalent roles retain family, size, weight and semantic color across read,
edit and loading states. Verify computed styles across transitions and preserve
space for persistent labels/actions. UI and code have separate family tokens.

## Shared form text and color roles

Use the [typography table](#typography) for text metrics and
[independent deployment contract](#shared-frontend-foundations-and-independent-deployment)
for stylesheet/font ownership. The baseline bundle is documentation, not a runtime dependency.

- Placeholder and input-hint text use **#8B949E** at opacity **1** through
  `--workspace-color-placeholder`, including custom combobox placeholders. Do not
  rely on browser defaults or app-local gray values. Disabled controls retain
  their existing component-level dimming; placeholder glyph opacity does not
  override a disabled control’s opacity. The standard dark field
  surfaces provide at least 4.5:1 text contrast; verify the computed colors.
- Do not force table-cell links, metadata or sidebar roles to form sizes.
- Preserve control height, padding, border radius, layout grids, scroll regions,
  validators, selection, disabled/read-only state and all submit/draft guards.
  Explicit content/identifier monospace roles remain app-owned.
- Checkboxes, radios, range/color/file pickers and hidden controls retain their
  native geometry. Code/identifier editors marked `.vs-code`, `.font-mono` or
  `data-workspace-text-role="code"` keep their explicit code typography. Metadata
  labels may use `data-workspace-text-role="metadata"` when that is their real role.
  A label acting as an upload/action control uses `data-workspace-text-role="action"`
  and retains its action styling. Do not use either marker to bypass ordinary
  field-label parity. Helper descriptions remain muted and semantic status text
  retains its meaning; they are different roles, not alternate field-label styles.
- Common page/raised surfaces, body/heading/muted text, borders, primary actions
  and links use `--workspace-color-*` from the shared stylesheet. Ordinary titles
  use the heading color. Explicit muted/overline and semantic warning/error/success
  headings retain their meaning; contextual component surfaces are not page backgrounds.
- Workspace dropdowns keep the selected value on one line, using an ellipsis only
  when needed. Open pickers show complete option labels and allow them to wrap;
  retain the full accessible text in both states.
- Keep **Hunts selected on New Hunt** using the existing parsed route. This is a
  current-destination indicator only; callbacks, draft protection and URLs stay intact.

The 14px field role follows the [Fluent web typography scale](https://fluent2.microsoft.design/typography)
as a readable compact-UI choice, not a claim that WCAG mandates a pixel size.
Use relative units and verify [200% text resizing](https://www.w3.org/WAI/WCAG22/Understanding/resize-text)
without losing content or functionality. Avoid shrinking text to force content to fit.

## Icon roles and state visibility

Icons follow the semantic role of their control or status. Prefer SVG icons using
`currentColor` so the parent control supplies its existing token or component
variant. Use white on primary actions, the existing blue role for links and
selected controls, muted color for neutral/decorative/search roles, amber for
attention and warnings, and existing semantic status/destructive colors where
the domain requires them. Do not assign per-icon RGB values or create another
palette. Keep documented brand and domain-identity exceptions where the color is
part of recognition rather than an action state.

Preserve icon size, alignment, accessible names and context. Decorative icons
remain hidden from assistive technology; icon-only controls keep an accessible
name. Never use color alone to communicate meaning. A selected/pressed/current
state must be visually distinct through the shared component variant and exposed
with the appropriate `aria-selected`, `aria-pressed` or `aria-current` state.
Treat colored highlights used to annotate review sheets or proposals as editorial
markup, not product state.

Verify computed icon color in representative primary, link/selected, neutral,
attention, status and destructive contexts, including hover, keyboard focus,
disabled and selected states. Use the existing [interaction and accessibility](#interaction-and-accessibility)
and [workflow and popup](#workflow-and-popup-regression-coverage) checks; do not
create a separate palette or parallel QA checklist.

## Motion and reduced motion

Motion is a shared contract, not an implicit framework default. The earlier
parity checks verified appearance and interaction states but did not establish
motion parity. This section closes that gap without changing layouts or workflows.

- Equivalent hover/selection color transitions and disclosure rotations use
  **150ms**, **cubic-bezier(0.4, 0, 0.2, 1)**, and **no delay** through
  `--workspace-motion-duration` and `--workspace-motion-ease`.
- Interpolate only color, background, border, shadow and opacity for ordinary
  controls. Disclosure indicators may rotate; never animate widths, heights,
  spacing, page layout, or workflow completion to manufacture visual parity.
- Keyboard focus indicators appear immediately. Preserve focus rings, outlines,
  final selected/open states and existing accessible names.
- Existing popup enter/exit effects use the same 150ms/easing contract. Mark
  portalled content `workspace-motion-surface workspace-motion-overlay` so its
  transitions are covered outside the main workspace wrapper. Do not introduce
  popup effects or new open/close behavior where none exists.
- Loading spinners use **1s linear**; skeleton/loading pulses use **2s** with
  **cubic-bezier(0.4, 0, 0.6, 1)**. Use the shared spinner/pulse tokens and roles;
  do not add loading animations or loading delays to otherwise static controls.
- **Assistant thinking indicator.** Every suite assistant uses it while a model
  answer or drafted edit is pending. Show the assistant's spark icon (lucide
  `Sparkles`, 16px, link color) breathing on a **2s ease-in-out** cycle (opacity
  0.45 to 1, scale 0.86 to 1, a 45° turn) beside a muted **Thinking** label with a
  light shimmer sweep (**1.8s linear**, heading-color highlight). Do not show an
  elapsed-time counter. After **15s**, change the label once to **Still working**;
  where the view has a stop control, add one muted line naming it (for example
  “Stop response cancels the request.”). The shared stylesheet owns the
  `workspace-thinking`, `workspace-thinking-line`, `workspace-thinking-spark`,
  `workspace-thinking-text` and `workspace-thinking-note` roles and the
  `--workspace-motion-thinking-duration`/`--workspace-motion-shimmer-duration`
  tokens; each app keeps a small local component for the icon, label and timer.
  Keep the view's existing status text and live announcements beside it. This is a
  documented feedback role; it does not change request timing, cancellation or
  announcements. Threat Hunt (New hunt chat and saved-results questions), ATO
  (workspace assistant and assistant edits) and Incident Response (case assistant)
  implement it.
- Do not use typing dots or elapsed-time counters for pending assistant answers.
  The `--workspace-motion-typing-duration` token and `workspace-motion-typing`
  role (**1.2s ease-in-out**, **120ms** stagger) remain only for non-assistant
  feedback that already uses them.
- With `prefers-reduced-motion: reduce`, disable CSS animations, transitions and
  smooth scrolling across the app, including portals and pseudo-elements. Keep
  loading/status content visible and final disclosure/selection states intact;
  the thinking indicator and typing dots become static, keeping their text.
  Honor preference changes without a reload. Do not change API calls, polling,
  request cancellation, timers or measurement frames.
- Verify both preference modes in Chromium, Firefox and WebKit. Check actual
  navigation/disclosure roles, keyboard focus, portal scope, loading indicators,
  unchanged geometry, and restoration when the preference changes back. Include
  an explicit motion inventory and results; matching screenshots or source hashes
  alone cannot establish animation parity.

The preference follows [MDN prefers-reduced-motion](https://developer.mozilla.org/en-US/docs/Web/CSS/@media/prefers-reduced-motion)
and [WCAG animation from interactions](https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html).
These checks are not a claim of complete accessibility certification.

Parity sign-off must identify which roles were measured: typography, palette,
spacing, hover/selection, keyboard focus, disabled/loading states, overlays,
motion and reduced motion. Record each as verified, an intentional exception,
or unverified. Do not turn a source-hash match or a static screenshot check into
a claim that every interaction and motion state was exercised.

## Interaction and accessibility

This is the core verification checklist for equivalent roles. Apply the
[preservation contract](#preservation-contract); it does not require identical layouts.
Every UI/UX change needs Playwright verification: a focused rendered check for a
small visual/copy edit, relevant journeys and failures for an interaction change.
Use existing fixtures/browser caches; unit, type and build checks supplement browser evidence.

- **Keyboard focus and bypass:** every action must be keyboard reachable, with
  visible immediate focus and a logical order. Keep focus visible when containers
  scroll. Provide a keyboard-visible **Skip to workspace** link before repeated
  navigation, targeting the active main region with programmatic focus support.
- **Modal dialogs:** give every `dialog`/`alertdialog` (including non-modal
  information popups) a programmatic name connected to its visible title, preferably
  with `aria-labelledby`; verify the computed name in-browser. Give appropriate
  descriptions. For modals, move
  focus inside, contain Tab/Shift+Tab, make background content inert, and restore
  focus to the connected opener on close. Preserve existing Escape/outside-click
  and pending-operation guards. Native `showModal()` is suitable where already
  compatible with the app; Radix dialogs remain suitable. Account panels and
  non-modal help popups keep their separate existing behavior, never a modal trap.
- **Loading and error feedback:** expose a concise live status for waiting states
  and `aria-busy` on the affected region. Keep the status outside a busy subtree
  so busy suppression cannot swallow it. Announce actionable errors without
  forcing focus unless the flow needs it. Preserve retries, timers, data and
  existing request guards; do not announce every token or polling refresh.
- **Loading-to-content consistency:** skeletons must use the current loaded view's
  column order and exact labels for equivalent meanings. Preserve geometry and
  status meaning; avoid exposing placeholder rows as real data to assistive tech.
- **Disabled, readonly and validation:** use accurate native/ARIA state, keep
  duplicate-action protection and approval guards, and make reasons for unavailable
  actions discoverable. Keep associated labels/help/errors and existing native
  validation; expose truly required fields with native `required` or appropriate
  ARIA, not labels alone. Verify invalid-field focus and error recovery. Component-specific
  dimming, sizes and readonly behavior remain app-owned.
- **Essential control boundaries:** use `--workspace-color-control-border`
  (**#6E7B8D**) for enabled neutral textual fields, selects and marked composite
  field boundaries. Verify at least **3:1** against adjacent surfaces where the
  boundary identifies the control. Keep decorative dividers at #30363D. Preserve
  semantic invalid/warning states, which require their own contrast check, and
  disabled component dimming. Native controls keep their geometry. Forced-color
  modes use system colors rather than suppressing the user's contrast settings.
- **Page-state headings:** a standalone loading/error/empty screen must retain
  its correct page hierarchy. Error/empty titles use the existing 28px page-title
  role, including semantic h2 via `workspace-page-title`; card/dialog titles stay
  at their existing section role.
- **Scrolling and enlarged content:** check desktop widths **1280, 1440 and
  1920px**, enlarged text to **200%**, short desktop heights, and the affected
  panes/popups. Verify keyboard access, visible focus, reachable footer/actions,
  contained intended table/editor overflow, and no accidental page clipping.
  Record full zoom/reflow and assistive-technology qualification separately when
  not exercised; a root-font test does not prove browser zoom or screen-reader use.

For every affected app/frontend, record the route and actual state checked,
browser/viewport, expected outcome and result for the above roles, plus motion,
color, typography, computed sidebar dimensions/padding, loaded fonts and text roles.
Record the real-versus-synthetic API boundary. Run relevant unit tests, build/type
checks and existing workflow regressions. Run focused regressions in Chromium, Firefox and WebKit
when available. Distinguish **verified**, **intentional exception** and
**unverified**; do not claim complete WCAG 2.2 AA conformance from this finite suite.
Customer requirements and app-specific exceptions remain explicit. Source/style
parity, screenshots, synthetic fixtures and accessibility trees do not prove live
persistence, real identity/authorization, spoken feedback, full product or motion
coverage. Record excluded or unavailable checks and each role as **verified**,
**intentional exception** or **unverified**.

References: [WAI modal dialog pattern](https://www.w3.org/WAI/ARIA/apg/patterns/dialog-modal/),
[status messages](https://www.w3.org/WAI/WCAG22/Understanding/status-messages.html),
[non-text contrast](https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast.html),
and [bypass blocks](https://www.w3.org/WAI/WCAG22/Understanding/bypass-blocks.html).

## Workflow and popup regression coverage

Apply the [core verification checklist](#interaction-and-accessibility).
Popup-specific additions:

- At 100%, 200% and 400% native desktop zoom from 1280, 1440 and 1920px windows,
  open affected popups both before and after zooming. Check every confirmation
  action, including three-action unsaved-draft footers. All focused actions and
  ordinary popup text must fit horizontally. Allow the action row to wrap only
  within the existing fine-pointer desktop reflow scope; never shrink its text.
- Constrain an affected popup's width and horizontal position to the viewport
  while preserving its anchor, vertical placement, scrolling, open/close handlers,
  focus policy and ordinary desktop appearance. Respect the existing desktop-only
  reflow media query; this does not authorize mobile layout work.
- Exercise relevant user journeys with controlled delayed/failed requests,
  repeated submission, retries, out-of-order replies, navigation during pending
  requests and unsaved edits. Assert preserved input, selection, source content,
  request counts and intended guards. Do not treat an unavailable capability as
  a bug when the app intentionally disables it.
- Keep test locators aligned with the current user-facing wording. Fix stale
  selectors in the test; never revert approved UI copy to make a test pass.

Regression entrypoints: ATO and each IR frontend's
`e2e/desktop-accessibility.spec.ts` cover the affected three-action dialog or
capacity popup at native Chromium zoom. IR's `ContextUsageIndicator.test.tsx`
checks its accessible name, and `e2e/queue-evidence-recovery.spec.ts` uses current
evidence wording. Recheck native Firefox/WebKit zoom and the affected interactions
when those engines are available; do not substitute root-font resizing.

## Desktop zoom and conversational feedback

Apply the [core verification checklist](#interaction-and-accessibility) and
[popup-specific additions](#workflow-and-popup-regression-coverage), plus these zoom
and assistant-feedback checks. Preserve request timing and cancellation behavior.

- Test **actual full-page browser zoom at 100%, 200% and 400%**, starting from
  desktop windows of 1280, 1440 and 1920px. Verify the browser's zoom factor and
  layout viewport, keep the root font unchanged, and identify the tested engine.
  Pinch magnification, device scale emulation and changing the root font are not
  substitutes. A 320 CSS-pixel layout reached by zooming a desktop window is a
  desktop reflow check, not authorization to test or redesign mobile interfaces.
- In the opt-in `.workspace-desktop-reflow` shell, a fine-pointer, hover-capable
  desktop with an effective viewport at most 48rem reflows the sidebar before
  full-width content. Do not gate reflow on device pixel ratio: page zoom can
  change the layout viewport without a matching resolution change. This is the accessible alternative
  to pinning 256px of navigation beside a narrow workspace. Keep all navigation and
  account actions available, preserve Skip to workspace, and allow vertical page
  scrolling. Retain local horizontal scrolling for genuine tables/code/documents;
  ordinary headings, controls and prose must not require sideways page scrolling.
  These rules do not alter coarse-pointer/touch/mobile presentation.
- Verify focused controls remain fully reachable after scrolling at zoom, including
  filters, required fields, submit actions, assistant composers and modal buttons.
  Preserve modal focus/guard behavior and existing app-specific pane semantics.
- Apply the core loading/error announcement rules to chat: waiting status stays
  outside the busy transcript; the thinking indicator, time counters and typing dots do not announce every tick.
- After a **newly completed** assistant response, announce **“Assistant response
  ready.”** once without moving focus or reading a long answer automatically.
  Do not announce initial/restored history, pagination, refreshes, failed/cancelled
  requests or responses belonging to a previous workspace. This is an equivalent
  feedback role across independently implemented assistants, not shared runtime code.
- Record native zoom/reflow, accessibility-tree semantics, keyboard behavior and
  actual assistive-technology speech separately. A passing DOM/AX assertion is not
  a claim that Narrator, NVDA or JAWS speech was tested. Report unavailable engines
  or speech capture honestly. No GitHub Actions or additional runtime dependency
  is required by this validation contract.

Run each in-scope frontend's `e2e/desktop-accessibility.spec.ts` in its existing
Playwright harness using Chromium and a headed desktop session (`xvfb-run` is
suitable for Linux). Reuse the installed browser; `SUITE_UI_CHROMIUM_EXECUTABLE_PATH`
can select an existing compatible binary. The harness creates only an isolated,
temporary browser profile and extension for native zoom. Keep the usual multi-engine
interaction suite as a separate check; explicitly skipped native zoom is unverified.

## Scope and maintenance

Apply the [authority and preservation contract](#authority-and-scope),
[core verification checklist](#interaction-and-accessibility) and
[shared release procedure](#keeping-one-baseline). Those sections own exceptions,
rendered checks and synchronization; do not maintain parallel requirements here.

## Shared sidebar account and text roles

- Use the sidebar and account text roles in the [typography table](#typography).
- Keep the account control below scrolling navigation. Use a neutral 32px initials
  avatar, display name, Account label and upward chevron in one
  56px row. Preserve the full accessible name when the visible name truncates.
- Open account details and Sign out above the row. Escape closes and restores
  trigger focus; outside interaction closes the panel. Keep existing app-specific
  authentication, sign-out and draft-protection callbacks. Do not invent identity,
  email, role or shared sign-on behavior when a session does not provide it.
- The sidebar contract does not authorize changing navigation destinations,
  logos, main-content typography or print/export sizing.

## Shared sidebar geometry and interaction

- Use #10141A sidebar surfaces and #30363D dividers. Primary navigation icons
  use 16px boxes. Domain-specific badges, status markers, logo artwork and
  disclosure controls keep their own meaning and sizing.
- Navigation rows use a 40px minimum height, 8px vertical / 12px horizontal
  padding, a 10px icon gap, 20px line height and 4px spacing in plain row stacks.
  These dimensions scale with the user's root text size; rows may grow for labels.
- Brand slots use an 80px height and 8px internal horizontal inset within the
  existing 16px sidebar gutter. Preserve each logo's artwork and intrinsic size.
  Footers use a divider and 16px vertical padding around existing app content.
- Keep the account control reachable when navigation overflows. Hunt navigation
  scrolls separately from its account footer. Incident Response retains separate
  primary navigation and conversation-history regions; ATO retains its system
  selector, work/context groups, assistant action and human-review notice.
- Account panels share Enter/Space opening, Escape dismissal with trigger focus,
  outside dismissal, and Tab/Shift+Tab continuation from the trigger in document
  order. Show the supplied secondary identifier consistently without changing
  its source or the app's authentication and sign-out behavior.
- Intentional routing exceptions: Hunt keeps callback-based navigation buttons
  and its existing draft guards. ATO workflow-view buttons retain revision/draft
  guards. Incident Response and ATO route links retain normal browser link
  behavior. Do not convert guarded actions into links solely for visual parity.

## Preservation boundaries and shared palette

Use the [preservation contract](#preservation-contract). The current dark palette
is canvas **#0D1117**, raised **#161B22**, body **#BBC6D3**, heading **#E6EDF3**,
muted **#8B949E**, border **#30363D**, primary action **#1F6FEB** with white text,
and link/focus **#8CBCFF**. Sidebar roles use their dedicated values above.
Map semantic roles, not raw variable names: `accent` may mean primary action in
a companion and hover fill in an app. Status colors retain domain meanings.

Ordinary controls use the shared component contract; documented native controls,
specialized layouts and document/export typography retain explicit exceptions.
Further alignment requires rendered evidence and an intentional contract update.

## Keeping one baseline

### Approved shared UI changes: completion gate

An approved shared UI change is incomplete until these are synchronized:

1. Update the versioned suite baseline and shared stylesheet together where the
   approved change affects their contract; keep the same released version across
   Threat Hunting, ATO and Incident Response.
2. Update the three app release copies,
   terminology/theme exceptions and supporting references affected by the change.
   Preserve newer approved login/account flows, spacing, typography, colors,
   layouts, features and application-specific behavior.
3. Refresh `ui-baseline/` in the `cursor-config` repository from those verified
   releases, including this local reading edition, source snapshots, provenance
   hashes and the alignment/validation record. Keep skills and rules pointing here;
   do not create a competing numeric specification in a skill or template.
4. Validate the bundle and all three app releases with
   `python3 scripts/sync_ui_baseline.py check --app-root <hunt> --app-root <ato>
   --app-root <incident> --ref origin/main` from `cursor-config`. Fetch the intended
   approved refs first; use the working-tree default before a release is merged.
   Run each app's existing source consistency checks and the rendered/workflow
   checks required by the changed UI behavior. Record results and any deliberate
   app-specific exception; fixture tests do not prove live identity deployment.
5. Run `python3 scripts/sync_ui_baseline.py install` to refresh the permanent
   user-profile copy, then `check --installed`. On this workstation, the WSL
   path aliases the Windows folder, so update that shared physical copy once.
   When Windows and WSL use separate copies, update and verify both.

Do not declare shared UI work complete while an app, the versioned bundle or an
installed copy still carries stale shared rules. If a release or verification is
blocked, report precisely what remains out of sync. App-only behavior changes do
not require forcing unrelated parity; record an exception when they affect a
shared rule. These instructions do not grant new deployment or merge permission.

For component/foundation changes, edit canonical sources and their contracts,
copy exact bytes to all three frontends and update affected exception/adapter records.
For shared-rule changes, bump the baseline and stylesheet release together.
Editorial consolidation does not change runtime/component/foundation versions.
Keep app builds independent; theme notes and skills link here rather than repeat
numeric specifications.

Run `python3 scripts/check_suite_ui.py --require-peers --peer <ato> --peer <incident>`
in Hunt (and the existing local gates in each peer). It includes stack, component
and foundation checks. Without `--peer`, each check covers only its own repository
and says so; `--require-peers` makes that a failure. Use `--peer` on their
individual scripts for focused parity checks. The foundation check applies a
repository's recorded validation release (Incident Response's
`native_validation_release` in `docs/incident-response-ui-parity.json`) only to the
frontends that release lists. Run component/foundation fixtures where those sources change, production
build/budgets where assets change, and the affected app workflows under the core
verification checklist. Source consistency is not usability sign-off.

## Flat workspace sections

Use [Workspace section surfaces](#workspace-section-surfaces) for nested sections,
notices and tabs. ATO System Setup is the reference adoption; independent panels,
controls, dialogs and popups retain their existing treatment.


## Release history

See [release history and prior qualification boundaries](references/ai-enabled-threathunting/docs/suite-ui-history.md).
Historical exclusions are not evidence of current app coverage; record actual
verification for every new change.
