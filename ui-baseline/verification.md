## Snapshot refresh — 2026-12-17

Source snapshots follow Threat Hunt `245da63`, ATO `88b4247b` and Incident
Response `14a28ff1` (origin/main). The three apps publish the same 1.18.0
standard, history, vocabulary and `suite-workspace.css` bytes as the previous
refresh, so the baseline stays 1.18.0 and the reading edition body, visual
companion and generated skill previews do not change. 24 snapshots changed
(Threat Hunt 9, ATO 7, Incident Response 8):

- Shared components, identical in the three frontends under the unchanged 1.18.0
  contract: the Badge is a dot and label with no fill, border or pill
  (`suite-components.css`, style fixture and contract hashes). The component and
  foundation Playwright configs cap Mesa llvmpipe at AVX so WebKit does not crash
  on WSL2.
- App records: Threat Hunt `AGENTS.md` and visual standard (button hover hints
  always on), Threat Hunt and Incident Response component exceptions (reviewed
  source hashes), Incident Response `AGENTS.md` (all instances serve one portal)
  and ATO `portal/package.json` (removes `openapi-zod-client`).
- The bundle-level `suite-component-contract.json` and
  `suite-foundation-contract.json` that the visual companion links to now copy
  Threat Hunt's 1.18.0 contracts (they were 1.16.0). The installed copy already
  had these bytes from an unversioned local install on 2026-12-14, so installing
  this bundle does not downgrade them.
- 23 snapshots have no source at origin/main. Each removal is a committed app
  change made before the previous refresh. They stay as history with their
  recorded provenance: Threat Hunt `design-previews/20261018/unified/*`,
  terminology audit, qualification records and performance check; ATO
  `PORTAL_THEME.md`, unified mockup and qualification records; Incident Response
  qualification records and `openapi/schemas-only.hbs`. The three retired
  Incident Response frontend snapshots also stay as history and are not compared.

Checks: `sync_ui_baseline.py check --ref origin/main` with the three app roots
passed (3 frontends). `check_suite_ui.py`, `check_suite_components.py`,
`check_suite_foundation.py` and `check_suite_terminology.py` passed with both peers
in each app at origin/main (ATO's `check_suite_ui.py` has no `--require-peers`
option and ran with both peers). Incident Response keeps its recorded `zod/mini`
validation adapter. No rendered, workflow or deployment checks ran; no source
behavior changed in this refresh.

## Frontend count wording — 2026-12-14

Editorial correction in Threat Hunt `2add0f9`, ATO `0daf259d` and Incident
Response `e0762f58`: the standard and shared vocabulary say the suite has three
frontends, one per app, instead of six frontends or four Incident Response
variants. No requirement, style or source changed; the baseline stays 1.18.0.
All four suite checks passed with both peers.

## Assistant thinking indicator — 2026-12-13

v1.18.0 makes the assistant thinking indicator the shared pending-answer style:
the suite stylesheet owns the `workspace-thinking` roles, spark and shimmer
keyframes and motion tokens, static under reduced motion. Threat Hunt `658b40b`,
ATO `14e3c460` and Incident Response `480909f6` carry the same standard, history,
contracts and stylesheet; each app keeps a small local component. The release also
records the dot-only status badge rule and the shared tab focus-ring fix.

- Source parity: `check_suite_ui.py`, `check_suite_components.py`,
  `check_suite_foundation.py` and `check_suite_terminology.py` passed with both
  peers from each of the three repositories.
- Component fixture (`npm run test:components`): 18/18 in each frontend.
- Threat Hunt: typecheck; vitest for the indicator and Investigation chat;
  `new-hunt-conversation` and `saved-analysis` 48/48. Screenshot checked: spark and
  Thinking beside the assistant avatar while a reply is pending.
- ATO: typecheck; vitest for the indicator (including the 15s Still working switch),
  workspace assistant, assistant edits and global chatbot 76/76;
  `desktop-accessibility` assistant cases 7/7 portal-only with mocked APIs.
  Screenshot checked: spark and Thinking in the pending saved-request box.
- Incident Response: typecheck; `ChatPanel` and `ChatPanelAssistant` 43/43;
  `onprem-assistant` 14/14 (Chromium). `check_suite_performance.py` reports
  `totalJavaScriptBytes` 892551 over the 840000 budget; the unchanged base revision
  fails the same way (892536).
- The offline app comparison now lists only Incident Response's active on-prem
  frontend; the three retired frontend CSS snapshots remain as history.
- Known gaps: no live model or deployment checks; real screen-reader speech not
  verified; ATO's managed-stack browser journeys were not run.

## Search dialog size — 2026-12-11

v1.17.0 adds the shared `search` dialog size (ATO Search workspace sizing:
680px wide, anchored `max(16px, 8dvh)` from the top, `suite-dialog-results`
filling the remaining viewport). Shared dialog source, CSS, component fixture and
contract hashes match byte for byte in Threat Hunt, ATO and the active Incident
Response frontend (`check_suite_components.py` with both peers passed).

- Component fixture (`npm run test:components`): 18/18 in Chromium, Firefox and
  WebKit in each of the three frontends, including the new search-dialog test
  (680px width, fixed top edge while results grow, scrolling results at
  1280×720, 1440×900 and 1920×1080, Escape restores focus).
- Threat Hunt Go to: build passed; `hunts-reference`, `record-list-layout` and
  `desktop-accessibility` 26/26 under xvfb.
- ATO Search workspace: typecheck and build passed; `go-to-search`,
  `workspace-ux-polish`, `filename-cap`, `scroll-list-fade` 32/33. The failing
  organization-defaults fade test also fails on the unchanged base revision.
- Incident Response: typecheck passed; it has no search dialog to adopt.
- Known gaps: Threat Hunt's `check_suite_ui.py --peer` reports Incident Response's
  documented `zod/mini` validation module as foundation drift (unchanged for four
  weeks), and the offline app comparison still expects three retired IR
  frontend paths. Synthetic fixtures only; no deployment.

## Button hierarchy — 2026-12-07

Local guidance v1.16.2 defines action roles. The three app standards, histories,
shared component manifests, and active CSS copies match byte for byte. Shared
component hashes and CSS declarations are unchanged. The retired IR snapshots
retain their provenance. Independent Threat Hunt and ATO source checks pass.
Cross-repo stack/foundation pins already differ, and the offline app-comparison
helper still expects three retired IR frontend paths. No peers were deployed.

Threat Hunt verification used the `38e3196` working tree and the local
`threat-hunting:button-hierarchy-38e3196` image
(`sha256:11caac8844f211cc5d50a3ae0b9a612e2d37914ba759fa1871e18caa88291b5d`).
The production build, 460 unit tests, terminology check and focused desktop
Playwright checks passed. Chromium, Firefox and WebKit checked schedule create,
edit, approval, access and restore, report editing, plan editing, evidence
display, investigation resume, action history, old recurring controls and
hunt-load recovery. The focused detection-draft hierarchy passed in all three.
Two native Chromium desktop zoom cases covered the schedule workspace and the
detection-draft confirmation.
The broader detection-draft handoff passed in Chromium and WebKit. Firefox's
existing custom selector for the detection builder does not expose values for
field options defined without an explicit value, so that full Firefox journey
was not qualified. API responses in the Playwright fixture suite are synthetic.

A separate 1440×900 Chromium check signed into the live local demo before and
after the update. The same schedule editor showed eight primary-styled controls
before and one after. Weekday selection stayed visible and accessible. The grey
edit action and red revoke/confirmation rendered. Escape canceled the prompt,
all eight schedules remained, and no app API mutations or JavaScript errors
occurred after sign-in. Worker and database images were unchanged. No live
hunts were run.

## Icon roles and selection visibility — 2026-12-05

Guidance v1.16.1 is published in Threat Hunt `6d89d86` (included in `832b13b`),
ATO `a704d07` and Incident Response `0559f2d2`. App standard/history files and
current shared CSS copies match; archived retired IR snapshots remain in the
reference bundle. Per-file manifest provenance advances only where the published
Git contents match the recorded source hash; historical adapted companions keep
their source attribution.

Threat Hunt inherits control text for disclosure/query icons, uses the muted role
for connection providers, and uses the shared primary variant for selected weekday
buttons. Desktop Chromium, Firefox and WebKit pass the affected connection,
retained-query and schedule cases (9). Chromium also checks the real local routes,
computed normal/hover colors, white primary actions and amber required context;
all eight saved schedules and the session are preserved. Approval/context API
fixtures are synthetic; no new live hunt was dispatched for this change.

Final Threat Hunt qualification includes 460 frontend unit tests, 404 backend
regressions, the production build and six desktop browser cases covering cadence
and offset-free UTC timestamps in America/New_York. Root-font enlargement is
reported separately from native browser zoom. App UI/terminology gates, bundle
hash/link checks, generated-template checks and installed parity pass. IR's
previously recorded dependency/path drift remains outside this guidance release.
The two refreshed static companions were rendered in desktop Chromium. No mobile
checks or screen-reader speech certification are claimed.

## Editorial consolidation — 2026-12-04

Authorized scope: remove repeated explanations while preserving numeric roles,
exceptions, permissions/workflow guards and verification requirements. Shared
runtime CSS, component/foundation implementations and dependency pins are unchanged.
The three app standard/history files match byte for byte. The local reading edition
now derives its normative text from the canonical standard, with local links.
Active standard: 8,709 to 8,391 words; local reading edition: 9,811 to 8,525 words.
Historical notes and prior qualification exclusions moved to `suite-ui-history.md`.
The six current bundled/distributed HTML companions/templates embed the same text.

Threat Hunt base `ee6c46cd2890ec72193d837d0bde1492e0e98242`, plus existing working
changes. Production frontend build and all six Scheduled Hunts desktop Chromium
workflow tests pass. Live local Chromium at 1440×900 confirms the approval guidance
sentence is absent, the named approval dialog/Confirm/Cancel and focus restoration
work, and all eight schedules and the signed-in session survive the frontend-only
rollout. No unexpected page exceptions. No approval was submitted during the live
check. Local serving image: `threat-hunting:scheduled-copy-cleanup-ee6c46c-20261204`.
Backend/worker scheduler implementation and settings are unchanged.

Threat Hunt and ATO source UI gates and terminology check pass. The unchanged
baseline installer tests pass (7). Bundle hash/link validation passes. Full app-root
six-frontend comparison is unavailable: the current Incident Response checkout lacks
three legacy frontend directories, and its existing on-prem package pins disagree
with its own stack contract (`@tailwindcss/vite` 4.3.5 versus 4.3.3). These failures
were reproduced before the editorial changes. The three present runtime CSS copies
match the existing shared hash `039f0d147ed4`; no suite runtime qualification or
production rollout is claimed. Candidate hashes, prior documents, browser logs,
screenshots and live results are in this chat's `ui-baseline-cleanup` artifact folder.

# ATO reference patterns — 1.16.0

## Guidance amendment, 2026-12-01

The three app guides and offline companion document ATO's typography across
states, shared badge sizing, compact toolbars, contextual help and short
desktop windows. The app copies match byte for byte. This amendment changes
guidance only. All three source UI, component and terminology checks passed.
Chromium measured the existing shared badge in a fixture using each of the
six frontends' stylesheets and opened the updated offline and skill
companions. This test covers the primitive and guidance, with no claim about
toolbar or typography conformance on individual production screens.

Published the same documentation section to ATO `d823630`, Threat Hunting
`54d00f3` and Incident Response `e0aeac12`. Suite UI, component and terminology
checks passed on all three publication candidates. Threat Hunting's existing
remote v1.15.0 baseline version remains in place. Each commit changes only
`docs/suite-ui-standard.md`.

## Incident Response publication, 2026-12-01

Incident Response remote main includes `ef7c1856`. The suite standard, vocabulary
and shared contracts match ATO remote main at `6dfa0bc`. The four Incident
Response CSS files changed only in the version comment. Source parity, shared
components, foundation, terminology and four frontend type checks passed.
Forty local Chromium tests passed using mocked services, including chat
citations, evidence dialogs and case queue recovery. The local baseline check
covered all six frontends. Threat Hunting has v1.16.0 locally and its remote
main at `667458b` still carries v1.15.0.

## Local guidance validation — 2026-11-20

ATO is the reference for object-first workspace headers and flat detail sections,
separate access and workflow labels, and recovery beside the affected content.
Threat Hunting retains investigation, timeline and evidence-inspector layouts.
Incident Response retains case queues, case detail and its case-scoped assistant.

The local change sets use ATO `647ce6e`, Threat Hunting `3a0fa12` and Incident
Response `c78b3b1`. The canonical wording incorporates the newer Threat Hunting
main reference at `e5c8f13`. The app copies of the standard and vocabulary match.
The six stylesheets and associated contracts carry the version marker. CSS
declarations, component implementations and app behavior were outside this
change.

- Each repository's local suite UI and terminology checks passed. A disposable
  snapshot of Threat Hunting at `e5c8f13` also passed both checks with the
  guidance applied and its candidate package pins preserved.
- The combined peer checks encounter existing app-specific differences in the
  Threat Hunting component overrides and Incident Response dependency pins.
  Shared documents, vocabulary and all six CSS copies were checked directly.
- Chromium at 1440 × 1000 opened both HTML companion copies and the three
  generated templates. Checks covered the version marker, first-Tab skip link,
  Enter bypass to main, the shared pattern text, guidance-link targets and
  page errors.
- The archived generator lacks its asset inputs. The existing companion layout
  was retained and its embedded Markdown, CSS version marker and revision label
  were refreshed. Its three derived templates were regenerated with the bundle
  tool.

This is a local guidance update. The desktop application comparison used
synthetic data and informed the examples. A fresh ATO conformance evaluation,
live identity and production rollout are separate from this guidance validation.

---

# Flat workspace surfaces — 1.15.0

## Published sources and fresh release gate — 2026-10-25

The application release is merged: [Hunt #90](https://github.com/dreyna001/ai-enabled-threathunting/pull/90),
[ATO #40](https://github.com/dreyna001/ai-enabled-ato/pull/40), and
[Incident Response #53](https://github.com/dreyna001/llm_notable_analysis/pull/53).
ATO's runtime adoption was already included in its preceding `c020a51` main
commit; #40 closes its publication notes. The manifest now pins actual merged
release source commits rather than the older pre-v1.15 candidate HEADs. Every
repository-backed snapshot hash was checked against its pinned Git object.

Fresh validation across all six frontends passed **1,707 unit tests**, all
typechecks/production builds, installed pins and JavaScript budgets. Shared
component fixtures passed **90 browser cases**: five cases in each of Chromium,
Firefox and WebKit for each frontend. This covers computed roles and contrast,
keyboard focus, disabled/readonly/required states, named dialogs with focus
containment/restoration, duplicate submission, failure/retry, popup/tabs,
constrained desktop/enlarged content and reduced motion. ATO's two adopting
System Setup/document-settings cases passed in all three engines (**six further
cases**) with synthetic API fixtures. The test window included concurrent
documentation-only closeout commits; the application sources under test were
unchanged. These fresh 96 executions are separate from the earlier closeout
record below and must not be added to it as unique coverage.

The six existing Cursor UI routing/template profile copies were refreshed with
backups of their prior contents. Codex global plan/sync/verify passed with no
pending skill-source changes. Learning/security rules were not changed. The
permanent offline baseline is installed through the guarded baseline installer
and checked against this versioned bundle. No live model, identity, customer
service or production deployment was involved. Native browser zoom and actual
screen-reader speech remain outside this flat-surface qualification; 200% root
text is recorded separately.

The [machine-readable record](evidence/v115-release-20261025/qualification.json)
contains per-frontend counts, budgets, source commits and scope. Representative
browser captures show [ATO System Setup](evidence/v115-release-20261025/ato-system-setup-chromium.png),
[ATO document settings](evidence/v115-release-20261025/ato-document-settings-chromium.png),
[Hunt controls](evidence/v115-release-20261025/hunt-components-chromium.png), and
[IR controls](evidence/v115-release-20261025/ir-azure-components-chromium.png).

## Original flat-surface qualification

Qualified locally on 2026-10-24. This is local verification, not a production deployment.

The approved surface update keeps the existing palette and canvas colors. Ordinary
nested workspace sections are transparent with no enclosing card edge; notices use
the existing semantic text and border colors as a left rule; tabs remain transparent
with their existing selection indicator. Dialogs, popups, controls, badges and
independent record cards retain their role-specific treatment.

The generated visual companion was rendered in Chromium at 1440px: the section
resolved to the existing canvas color (`rgb(13, 17, 23)`), the notice background was
transparent with a 2px semantic left rule, and the selected tab was transparent with
the existing underline (`rgb(140, 188, 255)`). This is static-companion render
evidence, not a live application workflow.

ATO focused browser style assertions passed in Chromium, Firefox and WebKit (3/3).
The surface, palette and reflow checks covered desktop widths 1280/1440/1920 at
default and 200% root text size; Enter keyboard activation was checked at both tab
levels.
Additional Chromium checks passed for unsaved-draft guard/focus (2 cases) and
creation/profile retry (1 case). The ATO typecheck, production build,
performance/public-bundle checks and 137 Vitest cases passed. Browser evidence is
scoped to the exercised ATO routes and states; this is not live model/API, SSO,
screen-reader speech or mobile qualification. Native browser zoom was not tested;
the 200% check changed root text size. No live writes or model calls were made.

The Agency document settings route also passed a Chromium render check at 1440 ×
1000: all three ordinary sections were transparent and borderless in the success
state, and the fourth section stayed flat in the HTTP 503 fallback. Existing input
fill/border and editor heading colors were preserved. The ATO route-level details
and capture are recorded in `docs/ui-flat-surfaces-verification-20261024.md`.

All six frontend CSS mirrors, release documents, component/foundation/version
metadata and visual companions passed the v1.15.0 source/link/version checks across
Hunt, ATO and IR. Peer source review found no semantically equivalent nested-section
cards requiring a peer UI edit; standalone record cards remain intentional.

## Closeout verification — 2026-10-25

All four IR frontends passed their shared component suites in Chromium, Firefox
and WebKit (60 cases). ATO passed nine flat-surface/settings/retry cases across
the same engines, including 1280/1440/1920 desktop widths and 200% root text.
Hunt passed 27 component/foundation cases across the three engines. Total: 96
passing synthetic browser cases. The IR report is
`docs/UI_BASELINE_1_15_IR_BROWSER_QUALIFICATION_2026-10-25.md`; ATO reuses
`portal/e2e/security/ssp-workspace-ui.spec.ts`. No native zoom, screen-reader
speech, live identity/service, paid model call or deployment is claimed.

The v1.14 prose and machine-readable publication notes now distinguish original
local qualification from the subsequent merges (IR #52, ATO #39, Hunt #87).
Measured counts and original source identities were not rewritten.

## Previous qualification — 1.14.0

Qualified locally on 2026-10-24; the v1.14 implementation was subsequently committed and merged into all three application repositories. No deployment is implied.

All six frontends passed typecheck, production build and 1639 unit checks.
162 shared browser cases, 341 product cases,
48 queue/recovery cases, 36 real-browser transport
cases, and 5 isolated real ATO API/PostgreSQL journeys passed.

See [the decision, measurement and coverage record](suite-foundation-architecture-review.md)
and `suite-foundation-qualification.json` for per-app counts, exact scenarios,
source state and qualification limits. Per-engine approved component style
assertions passed in every frontend; layouts and domain guards remain app-specific.
The versioned performance contract and production manifest checker prevent
unreviewed eager and total JavaScript growth. Cross-repo code/runtime dependencies
remain prohibited. The disposable ATO stack was cleaned up.


## Previous qualification history

# Suite UI verification — v1.11.0

All six frontend dependency sets now use the shared version contract. Type checks, production builds, 1541 unit tests and 221 scoped synthetic browser cases passed.

[Current qualification and exclusions](evidence/verification-v1.11.0.md). [Machine-readable scenario record](evidence/frontend-stack-1.11.0.json).

This is a local working-tree implementation, not a production deployment. Python runtimes remain separate. Inactive workflow selectors and existing running services are explicitly recorded as operational drift.

---

# Suite UI verification — v1.10.1

Version 1.10.1 explicitly requires scoped Playwright verification for every UI/UX
change. Runtime code is unchanged from the verified 1.10.0 fix, apart from the
stylesheet version marker; source-preservation checks passed in all three apps.

## Fixed and verified

- ATO's three-action unsaved-draft footer wraps within the existing fine-pointer
  desktop reflow scope. All actions are visible; cancellation preserves the draft.
- All four IR capacity popups remain inside the desktop viewport and expose the
  visible title as their accessible dialog name. Their non-modal handlers remain.
- 264 synthetic browser workflow cases pass across Chromium, Firefox and WebKit.
  They cover navigation/drafts, duplicate submissions, delayed responses, retries,
  capability guards, evidence preservation and keyboard/feedback states.
- Five committed native Chromium regressions pass, plus 90 native Firefox/WebKit
  samples across 1280/1440/1920 desktop widths at 100/200/400% zoom. Root font stays
  16px. Focused component tests, builds and applicable TypeScript checks pass.
- Shared CSS, release documents, visual companion and rule entrypoints agree on
  baseline 1.10.1. The existing Playwright skill guide documents the workflow.

[Execution record](evidence/workflow-gaps-verification.json).

These are controlled frontend tests, not live backend/SSO qualification or complete
accessibility certification. Narrator/screen-reader speech and mobile work were
excluded. WebKit is the Linux test engine, not macOS Safari. Threat Hunt received
documentation and inactive shared CSS roles; its runtime was not retested here.

[Previous baseline verification](evidence/verification-v1.10.0.md) remains historical.

## Guidance amendment — 2026-10-29

Local guidance edition 1.15.1 clarifies maintenance versus an authorized redesign,
visual-state verification and mockup-versus-production scope. Production reference
files and their 1.15.0 source checksums remain unchanged. No production UI rollout
is claimed. The local companion labels the amendment and the historical visual
release separately.


## Publication review — 2026-11-04

Reviewed and published the previously local 1.15.1 guidance and its five Codex
skill routes with the corresponding Cursor distribution. Maintenance preserves
the approved appearance; an explicitly selected redesign owns only its authorized
visual scope. Permissions, evidence, approval/review, accessibility and workflow
guards remain unchanged. The embedded production visual release remains 1.15.0;
no six-frontend application rollout or production qualification is claimed.

Review corrected the released-default attribution in the Investigation Desk
handoff, kept the skip link first, and placed the guidance notice outside the
fixed sidebar. The source companion and all three generated copies passed 12
focused desktop checks: Chromium, Firefox and WebKit at 1440x1000, first-Tab skip
focus, Enter bypass to main content, current-guidance link resolution, notice
geometry and no JavaScript errors. Source-companion screenshots were inspected.
These are static-reference browser checks through a local HTTP server; they do
not exercise application APIs, authentication, storage or screen-reader speech.

All 28 configuration/installer preservation tests and nine affected skill
entrypoint validations passed, along with source hashes, package/link/mirror and
generated-companion checks. Installed native Windows configuration and the
shared permanent Windows baseline were left unchanged.
