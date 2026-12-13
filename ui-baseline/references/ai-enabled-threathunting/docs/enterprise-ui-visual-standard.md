# Enterprise Workspace visual adaptation guide

## Single authority

Read the [Suite Workspace UI Standard](https://github.com/dreyna001/ai-enabled-threathunting/blob/main/docs/suite-ui-standard.md) for the
authoritative rules, current version, adaptation boundaries. In an existing suite checkout, use `docs/suite-ui-standard.md` from that
release. ATO and Incident Response carry identical released mirrors.

App requirements and intended behavior take precedence as defined by the standard.

Preserve the destination's layout, accessible primitives, component stack,
features, identity, permissions, draft/review guards and exports. For new
enterprise work, use the same visual language with product-specific judgment.
Do not paste prototype CSS or sample behavior into an app as a replacement for
its implementation. Shared-rule changes belong in the canonical standard and
stylesheet, followed by regenerated/released copies and rendered verification.

## Icon role verification — 2026-12-05

Apply the shared [Icon roles and state visibility](suite-ui-standard.md#icon-roles-and-state-visibility)
contract. Threat Hunt's neutral ResultBrowser disclosures and saved-search arrows
now inherit their control color; noninteractive provider identity icons use the
muted token. Brand artwork and semantic status/attention colors retain their roles.
Weekday selection uses the existing primary/outline variants so selected days are
visibly distinct as well as exposed through `aria-pressed`.

Desktop Chromium, Firefox and WebKit workflow checks cover connection recovery,
retained-query browsing and custom recurrence. Live desktop checks cover the
main routes, neutral/hover colors, primary actions, analyst attention and retained
weekday drafts. Generic disclosure color also has a serving-CSS probe; hunt
approval/context checks use mocked APIs. Saved schedules are unchanged. These
are browser controls; PDF content, saved report data and export rendering are
unchanged. Evidence: chat artifact `icon-role-audit-20261205`.

## Badge parity verification — 2026-12-04

The existing [Typography, badges and compact controls baseline](suite-ui-standard.md#typography-badges-and-compact-controls)
requires ATO's shared badge for ordinary status and revision labels. The released
ATO `0057a7a` Badge component, component CSS, workspace CSS and bundled Public Sans
fonts are byte-identical to Threat Hunt's shared implementation. This table records
that implementation at a 16px root; the baseline and
[canonical component stylesheet](../frontend/src/components/ui/suite-components.css)
remain the authority.

| Property | Released ATO shared badge |
| --- | --- |
| Font | Public Sans, 12px, weight 500 |
| Line height | 16.5px |
| Padding | 2px vertical, 8px horizontal |
| Minimum height | 24px; grows for wrapped labels |
| Border / radius | 1px / 4px |
| Internal gap / optional dot | 6px / 5px |

Ordinary badges in Scheduled Hunts, Findings, Connections, New Hunt supporting
metadata and Report disposition use the shared variants. Existing labels, status
meaning and workflows remain. Navigation counters and plain dot-plus-text queue
statuses keep their distinct baseline roles. Long labels wrap instead of shrinking
the type. Font size and line height follow the existing rem-based text scale.

Browser impact: older custom badge typography/insets now use the shared component.
PDF impact: unchanged; the PDF renderer does not consume browser badge CSS, and saved
report text and finalization guards retain their existing print contract.

## Conversation-first intake review — 2026-12-07

The user selected the scheduled-chat PNG and requested adaptation of ATO and
Incident Response assistant patterns. The local `.vs-intake-reference` redesign
covers manual and scheduled intake, including its portalled Context and Search
window dialogs. It preserves the suite shell, Public Sans text roles, shared
accessible controls and Lucide icons. ATO supplies the persistent composer,
reader-position preservation and New reply pattern; Incident Response supplies
the compact toolbar and growing text input. Each app remains independently built.

The review and matched source/rendered comparisons are in
[design QA](../design-qa.md). Keep UTC author/timestamp metadata, attachments,
Ctrl/Cmd+Enter, raw supporting context, local draft/import recovery, strict UTC
validation and nested-calendar focus behavior. Preparing a plan does not approve
or run a hunt or activate a schedule. Investigation and Report are outside this
redesign; the shared baseline and component source do not change. The local
stylesheet digest is refreshed only after scoped source and rendered checks.

## Current application-specific CSS exceptions

The following approved scopes retain their original CSS hashes in
[`suite-component-exceptions.json`](suite-component-exceptions.json). This is
the current exception registry, not a new appearance approval. Consolidating
documentation does not permit a CSS or behavior change; modified scopes still
require the existing review and browser checks.

| Stylesheet | Scope | Preserved behavior |
| --- | --- | --- |
| `frontend/src/hunts-reference.css` | `.vs-hunts-reference` | The Hunts list uses page search, clickable Origin and Status filters and Updated sorting. A single status with an exact server state is filtered, paged and counted by the server; the Active and Needs attention groups, New (which the server cannot separate from unfinished setups), Origin and search filter the loaded page, as does every status on an older server that sends no total. All four column headers share the data text role. The search toolbar stays available while scrolling at desktop sizes of at least 1280 × 720 CSS pixels. |
| `frontend/src/workspace-header-tabs.css` | `.vs-header-tabs` | The ATO Controls header is the reference for hunt workspace links. Preserve keyboard focus, selection and route navigation. |
| `frontend/src/new-hunt-conversation.css` | `.vs-intake-reference` | User approved conversation-first New hunt reference for scoped implementation; reuse existing shared accessible controls with selected skin while preserving features, rawcontext, draft recovery and exactapproval workflow. |
| `frontend/src/investigation-reference.css` | `.vs-investigation-reference` | User-requested ATO-inspired investigation typography, compact headers and flat evidence panel; native route only. Preserve shared primitives, all content, source links, approvals and workflows. Preserve the existing conversation-first behavior. |
| `frontend/src/report-reference.css` | `.vs-report-reference` | User approved Report reference with continuous assessment/answers and reserved source pane; retain shared controls, all saved content/citations, editing and PDF lifecycle. |
| `frontend/src/evidence-reference.css` | `.vs-evidence-reference` | User approved scoped Evidence reference implementation; retain shared controls, saved records, complete source/query details, provenance and bounded read/export behavior. |
| `frontend/src/configuration-reference.css` | `.vs-configuration-reference` | Connections uses one row per service with separate reachability and model-call status. Each Details control expands sanitized diagnostics and UTC timestamps beneath its row. Settings shows the selected hunt’s recorded model on Model. Limits shows new-plan defaults, deployment maximums and enforcement status. Retention shows the deployment’s cleanup eligibility periods for finished and abandoned hunts, measured from the last update. Administrator edit controls and recovery paths use the existing settings workflow. |

#### Evidence selection-row review — 2026-12-04

The user approved full-width flat rows for comparable Threat Hunt selection lists.
The `.vs-evidence-reference` review covers square, separated Evidence rows with
16px internal padding, the local ATO selected tint and 2px inset selection line,
and keyboard focus drawn inside the scroll clip. Moving `Record N` from its
separate leading column into the time/source/type metadata gives the title the
available content width. Saved facts, original identifiers, provenance, filters,
record selection, pinning and read/export callbacks remain intact.

Reviewed the final JSX/CSS and Chromium, Firefox and WebKit screenshots. Final
Evidence geometry, selection, pinning, readable values, scrolling and recovery
checks passed, as did the focused entity-activity and long-title list checks in
all three engines. The older Firefox conversation-sequence journey remains
unverified past a content-process SIGSEGV reproduced against the previous serving
build before the changed activity rows mount; direct activity coverage passed.
The reviewed candidate hashes, screenshots and logs are retained in
`/home/dreyna/.codex/visualizations/2026/12/04/01a23e89-4a0a-7793-a62c-61b89fc5d48a/threat-list-parity`.
The exception refresh changes only this stylesheet's reviewed hash and reason.

### ATO workspace alignment

The Threat Hunting desktop uses Suite UI v1.16.0. The expanded sidebar and
collapsed rail follow ATO at 256px and 48px, with 16px outline icons,
Public Sans text roles and the inset header chevron. The expanded rail has a
text-only workspace title. The Work group uses ATO's inset and label tracking.
The navigation uses ATO's scrollbar styling and fades the bottom edge while
more rows are available. Hunts stays selected on Plan and the other hunt
sections, with Advanced tools selected on its own page. Help and the account
stay below the scrolling navigation. Collapsed navigation opens action
flyouts beside the rail, with the first action aligned to its icon when
the viewport allows. Collapsed Help opens the existing role guides and the
account flyout offers sign-out through the same workspace guard. The expand
control shows its hint when [enabled for the deployment](deployment.md#workspace-hover-hints).
Go to uses the ATO search layout with grouped
Threat Hunt destinations and accessible hunt matches. The Hunts
toolbar places page search, result count and filter recovery above the status
tabs. The tab row uses the ATO Controls divider, flat labels and compact count
badges. The search field and tab positions stay fixed as selection and counts
change. The hunt workspace uses the same tab styling for its section links.
The Investigation header identifies the hunt, edit access and saved revision.
Plan review shows coverage caveats separately from the recorded work budget.
Scheduled Hunts uses the ATO management header, compact record controls and
form footer. Run history keeps its heading and actions visible above the
scrolling records and stacks below the list in constrained desktop windows.

Threat Hunt maps the equivalent screen text roles to the released ATO
workspace. Page and hunt titles use 28px, section titles use 18px, subsections
use 16px, and ordinary prose and entered values use 14px. Field labels use
13px and compact actions and metadata use 12px. These roles use bundled
Public Sans and the same heading, body, muted, and link tokens as ATO.
Long-form answers retain a reading line height. Raw records and code retain
the shared monospace stack. The Report screen uses these roles and its
browser print and saved PDF follow their existing medium-specific rules.

The Intake conversation and fixed composer share the available main column
as text grows. Investigation reserves enough room to scroll and focus a
citation when the workspace header wraps. The Evidence toolbar displays its
current record count and announces each count change once.

The application uses ATO's themed select and inline validation patterns.
Browsers with customizable select pickers use the themed native picker.
Other supported browsers use the workspace listbox. The Settings and review
forms use themed steppers. Hunt intake uses the calendar with a UTC date and
time field, and schedule editing uses a themed UTC time dialog. File uploads
open the system chooser from application buttons.

Keyboard and pointer hints use the workspace theme. Browser Back and Forward
through an unsaved hunt use an in-app confirmation and restore the original
history entry until the user confirms. Closing or reloading the tab uses the
browser's existing draft protection.

The docked Evidence Inspector keeps the cited record beside the conversation
and returns focus to its opener. Planning references show the excerpt saved
with the plan and its recorded KB version and section. Historical answer
citations retain their saved revision and source. Live evidence links open the
same retained record in the Evidence view.

The browser Report shares the hunt workspace section links. The standalone PDF
uses printed headings. The saved report content and PDF renderer retain the same
evidence bindings, revisions and finalization contract. The local checks use
synthetic editor and read-only fixtures and the AWS-connected demo's saved
Windows plan.
