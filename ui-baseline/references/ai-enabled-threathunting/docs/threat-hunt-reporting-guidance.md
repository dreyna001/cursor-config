# Threat-hunt report guidance

This is the browser/PDF presentation contract. Preserve canonical saved content,
analyst edits, evidence identity, schema, validation, approvals, editing, saving,
finalization and immutable historical PDFs. Presentation never authorizes searches,
model calls or changes to factual reasoning.

## Reading order and hierarchy

Lead with the saved assessment, full question answers and essential limits, with
hypothesis/scope context nearby. Do not invent an overall assessment when the saved
conclusion is already the question-answer projection. Put inventories, raw dumps,
diagnostics and repeated observations in available supporting detail. Legacy reports
without explicit observation provenance retain their narratives and reading order.

Use one title, no repeated generic running-header label, and restrained
section/subsection hierarchy with real headings and spacing for background,
objective, UTC window, focus and planned telemetry. Use Public Sans / Source Sans
Pro / system-ui; monospace for atomic IDs, queries and code. PDF sizes: title 20 pt,
section 14 pt, subsection 11 pt, body 9.2 pt. Keep headings with content, tables/links
inside page edges, and space between a table's final border and its note.

State the hypothesis once without a redundant “working assumption” label. Omit
only the exact terminal display clause “; treat the assumption itself as unverified”
(with optional final period); preserve internal/quoted occurrences, other qualifiers
and saved text. New reports use the reviewed hypothesis; saved edits remain canonical.

Introduce the reported concern, recorded trigger, relevant assets/behavior, window
and question for a first-time reader. Label missing background rather than inventing
an alert, impact or causal story. Keep intake reports separate from findings.
“Additional cited source observation” identifies a selected supporting record, not
necessarily the initiating event. Examples retain time/citation, selected-versus-raw
field distinctions, conflicts and multivalues. Network endpoints do not prove process
attribution; Zeek responders remain responders, not relabeled destinations.

## Approved scope and executed coverage

Retain the approved objective, terrain, behavior, questions and exact UTC start/end.
Label those bounds **Approved log window**. Show **Hunt started (UTC)** separately
when the engine recorded an execution start. Never infer start from the scheduled
time, event timestamps, or report creation. Keep historical PDF bytes unchanged.
Distinguish planned sources/targets from those actually searched and from unavailable,
failed, partial, truncated, unqueried or out-of-retention coverage. Identify affected
scope/time when known. Zero matches differ from no search or missing data; isolated
observations do not prove continuous telemetry.

## Event chronology and analyst activity

**Event timeline** is a chronological table of environmental observations: UTC time,
behavior, host/terrain and source citation, with uncertain times/order explicit.
Point events do not establish continuity, causation or a common process.
**Hunt timeline** records investigation actions (searches, pivots, decisions, edits)
separately. These are local labels, not universal source-mandated vocabulary.
The browser table may collapse as a whole; PDF prints it fully with repeated table
headers on continuation pages.

The report timeline retains event time, host, behavior, result, user, process,
parent process, file/module, source/destination address, DNS context, source
metadata, search coverage and citations. Known supplemental source fields such as
GUIDs, hashes, session/process IDs, ports, full paths and collection timestamps
are available in Evidence > Source values > Saved timeline detail and its
report-revision source inventory export. Both retain every original timeline row
and field in saved order, including repeated IDs, nulls, zeroes and unknown fields.
Authored notes, limitations, caveats, interpretation, summary, description and
uncertainty remain in the report. Other supplemental fields are retained in
Evidence and its export. Saved timeline detail never substitutes a
current result for the requested report revision.

Group repeated timeline host labels, source labels and source-field paths in a
shared context table, with references on every affected event. Host labels must
match exactly across at least two timeline positions. A source label requires
one complete, unambiguous index/sourcetype pair across all saved snapshots for
that event's evidence ID, repeated across at least two timeline positions.
Group source-field paths only when their complete ordered sets match across
distinct events. Preserve case, whitespace, missing values and conflicting
snapshots. Keep every event row in its saved position, including repeated
evidence IDs and timestamps. Event actions, values, citations, coverage and
distinct caveats stay with their event. Shared labels do not establish common
identity, continuous coverage or causation. Context links and existing evidence
links retain separate targets in both browser and PDF.

## Findings, assessment, and caveats

Separate observation, interpretation and uncertainty. Hosts/IPs/hashes/dates are
neutral observed values unless evidence supports an IOC/malicious label. Answer what
supports, contradicts or leaves the hypothesis unresolved; coverage boilerplate
cannot replace the conclusion. Model confidence is not attack probability, severity
or a likelihood badge. Do not invent numeric scores.

Keep every distinct limitation, count, scope and uncertainty attached to its owning
answer/finding/source/time. New evidence does not automatically resolve earlier
limits; earlier candidate limits do not apply to all later evidence. Retain conflicts.
New generated answers separate material unresolved limits from recommended future
checks. A fully supported answer can have an empty limits list. Recommended checks
retain their purpose, conditional prerequisites and affected scope. Historical
free-text limits keep their saved wording rather than being reclassified by a
heuristic.
Group exact application-generated image qualifications within an answer only
when the complete value, source-field list and qualification match. Keep every
evidence/search pair and every original note target. Display those groups under
Source qualifications in both surfaces. Edited, unfamiliar or distinct wording
stays with the answer's caveats. This presentation preserves the original saved
answer and its raw source context.
For identical whole-string question limits, show the first wording and collect
later occurrences into a concise shared-limit reference with consecutive ranges.
Keep each distinct caveat and its original note number. A range opens its first
note; existing individual note links still resolve to the original wording.
Collect exact report-wide matches into one reference paragraph while retaining
every affected question/note association. Identical text does not establish
identical source scope. Changed wording, punctuation and source suffixes stay
separate. Browser links focus the saved note; PDF uses internal navigation.

Shared planning and discovery context is recorded before execution. Group a
note only when the exact `Planning note (before execution): ` entry appears in
`coverage_limitations` for at least two saved answers and no answer also records
it in `limitations` or `limitation`. Current answer limits take precedence.
Show the shared wording once under Coverage and limits, with its affected
questions and concise references beside each answer. Remove the exact marker
only from that shared display because the section retains its temporal label.
Unique notes, differing wording or source suffixes, and unrecognized prose stay
with their answers. Preserve original question-limit identifiers as aliases to
the shared note. Canonical saved text and report revision remain unchanged.

Compact explicitly empty saved field lists only when roles and missing/multivalue/
non-scalar/omitted counts match. Keep each field/count and say **no listed values**;
unknown, null and zero differ. Preserve populated typed values and bindings.

## Citations and evidence identity

Use stable, readable numbered citations shared by browser and PDF. Separate sequences
need explicit type labels. Reuse numbers only for the same immutable record; similar
text with different IDs stays distinct. Labels never replace canonical IDs/UUIDs.
Browser links target the correct available source and show unavailable states instead
of dead/misleading links. The Event timeline is the shared location for excerpts
with saved timeline records. Reuse their Evidence numbers in answers and observations.
Present selected-evidence metadata as a compact table with Evidence, Search,
Index, Sourcetype and Time (UTC) columns. Keep each saved snapshot's fields in one
row, preserving row order and duplicate IDs instead of independently combining
their metadata. A missing field is `Not recorded`; null, empty strings, booleans,
numbers, arrays and objects retain distinct literal representations. Reuse an
existing timeline excerpt only when its selected snapshots have complete,
identical string metadata. Incomplete and conflicting snapshots for a timeline-linked ID retain their
separate ledger rows. Citation labels keep their canonical evidence/search ID
bindings. Full saved snapshots, including legacy fields, remain in Evidence and
its report-revision source inventory export.
For the same record and activity field, show an identical literal once and retain
the saved field paths. Distinct values, records, and timeline observations stay
separate. Evidence cited without a timeline record keeps its saved metadata with
its citation. Number ranges may open the first source. Use the saved report
revision for excerpts and keep the display within approved source scope.

## Browser and PDF details

The browser Report supports question-by-question review with expandable answers,
the first answer initially open, and separate caveat, source qualification and
recommended-check disclosures. Show the question and recorded answer state in
each summary. Keep full answers and citations available without rewriting them
into preview snippets. Six supporting sections use native disclosures with
chevrons and View/Hide details cues. Preserve section hashes/history,
all saved detail and approval/editing guards. At wide desktop sizes, a scope/coverage
rail can be replaced by the source inspector without shifting the document; with
constrained space/enlarged text, show inspection inline at its owning answer/section.
Preserve keyboard focus, Escape return and explicit saved/unavailable/separately
requested current-record states. The inspector links to an excerpt already in
the Event timeline. Open the full retained evidence record in the Evidence workspace,
where its source identity and revision can be checked. PDF citations link directly
to the saved excerpt or its metadata.
New reports also save app-owned `timeline_total`, `question_outcomes` and
`caveat_omissions`; analyst saves cannot add, change or remove them, and older
reports keep their previous wording without a backfill. Both surfaces show the
timeline excerpt as "20 of N" retained raw records. Each question shows its saved
outcome (Answered, Partly answered, Unanswered) with its basis: no saved finding,
a recorded unresolved requirement or coverage gap, or saved findings without a
recorded gap. Outcomes never verify completeness. Omitted finding caveats and
report-context lines are shown from the saved counts, never by parsing notices.
Citation and note navigation opens every enclosing disclosure and focuses the
original target. The PDF prints every answer, caveat, source qualification and
recommended check in full; browser expansion is a medium-specific interaction.

Completed hunts open Investigation Desk's Findings first, with Report in its own tab.
Keep setup, plan approval, search activity and evidence library in their named
workflow destinations. Retain bounded source reads, complete exports, visible load
failures and unsaved-edit status beside save/finalize even with the JSON editor shut.

Supporting source observations start collapsed with observation and unavailable-detail
counts; citations reveal their section/record. Preserve saved statement, interpretation,
action, event/collection time and bindings; PDF observations are static. Group only
explicitly identified, untouched application observations, never by title/prose/confidence.
Edited observations remain primary findings; save/finalize recomputes membership.
Missing detail stays counted with retained-finding access. One-record timestamp caveats
may share a warning only when identical and their timestamps remain in verified rows;
distinct wording, intervals and analyst caveats remain.

Within an observation statement, keep the first full source-bound endpoint descriptor
and replace later byte-for-byte identical copies with the same Evidence citation.
Require the descriptor's ID in that finding's saved evidence references. Preserve
changed values, different IDs, initial source-value lists, source streams, shared
fields, declared comparisons, temporal ordering, interpretation and all surrounding
caveats. This exact-fragment reuse also applies to legacy statements without
provenance. Keep the original statement in saved finding fields; browser details
and PDF show the same concise projection. Full retained records stay in Evidence.

For raw observation payloads, both report surfaces use compact recorded-field
tables for completely parsed scalar source-value lists, source-bound descriptors,
flat JSON records and exact shared-field sets. Embedded stream/shared-field JSON
requires a complete recognized relationship sentence with both endpoint citations
bound to the finding. Quoted markers alone never establish that relationship.
Retain field order, repeated fields,
types, source citations, relationship prose, interpretation and every distinct
caveat. Share descriptor fields only when every listed source row has the exact
same field and value. Conflicting descriptors for one source stay in their original
text. Malformed, nested, duplicate-key or unsupported numeric payloads remain
verbatim rather than being partially interpreted. Full original findings,
including statements and unknown metadata, appear in Evidence > Source values >
Saved observation payloads and in the same report revision's source inventory
export. Saved scope/source fields in the Report exclude that relocated payload.

Preserve disposition, selected metadata, timeline search coverage, all distinct notes
and edits across both surfaces. Missing saved observations stay unavailable with links
to separately loaded results; current prose cannot fill them. Keep cited source
excerpts and their saved source labels in both report surfaces. Evidence shows the
full inventory from the saved report, including exact values, types, roles and
raw-event versus result origins. These values alone do not establish affected
assets, relationships or unique processes. The separate JSON source inventory
export names the hunt, report ID and version, and preserves the saved fields,
values, counts and evidence/search bindings for that revision. The export does
not replace missing snapshots with current results. Full results exports still
retain action and timestamp catalogs.
In both Report and PDF, summarize inventories with retained record totals,
search scope, recorded search coverage and diagnostic categories. Keep explicit
omitted-reference limits and authored caveats. Detailed per-field counts,
including distinct values, missing, multivalue and non-scalar counts, appear in
Evidence and its revision-bound inventory export. Apply this presentation to
current and legacy inventories. Missing or null counts remain distinct from zero
in the saved data; a concise summary does not establish complete field coverage.
Omitted values/references remain limits. Application coverage and the assistant's
requirement self-assessment remain distinct; valid structure is not semantic completeness.

Inventory search coverage uses one compact table across modern and legacy
inventories. Keep execution and retrieval states separate. Preserve returned,
available, retained and inventoried row counts in their labeled order, each
search's UTC bounds, truncation and source-limit flags, and stop reasons.
Missing fields, nulls, empty strings, false and zero stay distinguishable.
Retain duplicate rows and additional saved fields or caveats with their inventory
and search references. Shared inventory disclaimers appear once. The table is a
presentation of the saved revision and does not infer complete source coverage.


Omit **Query Appendix** and **Reference Key** in browser/new PDFs while retaining
canonical queries, evidence, validation and editor. PDFs show citations without the
full ID-to-label index. Hide only exact allowlisted benchmark title suffixes in display;
never trim ordinary text/punctuation or stored titles. Classification/confidence badges
are omitted only from the readable overview.

## Preserve report content and editing behavior

Keep every supported answer, finding, observation, caveat, query and binding accessible.
Never replace a custom analyst conclusion with a generated summary. Remove duplicate
question/answer framing only for an exact known paired projection; familiar `Question:`
or `Answer:` prefixes alone do not justify slicing. Preserve standalone answers and
analyst-authored Q/A conclusions.

New PDFs retain the eight-section order, Event timeline before Search summary, with
static scope/coverage replacing the rail and cited source excerpts in the report.
Keep one saved-report PDF with its report ID and version, clickable contents,
question bookmarks and internal citations. Download the full source inventory
separately from Evidence for the matching report revision.
Move detailed requirement coverage/process comparisons into supporting detail with
bidirectional links. Keep short answers with limits when they fit; let long answers
continue without truncation. Apply layout changes only through normal new finalization;
never rewrite historical exports.

## Paired browser/PDF review gate

For changes to report content, headings, ordering, labels, coverage, citations,
projections or rendering:

- State **Browser impact** and **PDF impact** in the PR: changed, unchanged with
  reason, or deferred with a link to README current status. Unverified/deferred
  surfaces are not complete parity.
- Apply shared meaning/design to both, preserving intentional differences such as
  interactive panels versus static print. Do not restore omitted appendices.
- Check the same representative saved fixtures for answers, edits, distinct limits,
  scope, event times, labels, exact IDs, snapshot/current provenance and unavailable
  states. Retain parity tests and add focused regressions for changed behavior.
- For PDF changes, use the `pdf` skill, generate/render actual PDFs and inspect every
  page for headings, legibility, long values, continued tables, links and clipping.
  Extraction/tests alone do not prove visual correctness. Verify download/finalization
  with isolated data; use desktop Playwright for affected browser behavior.
- Record fixture/source versions, commands/results and rendered checks in the handoff;
  distinguish synthetic/live and unavailable checks. Complete required checks before merge.

Documentation compression alone does not change either renderer. This gate changes
neither suite standards nor schemas, prompts, approval rules or historical files.

## Basis and local conventions

[NIST SP 800-61 Rev. 3](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-61r3.pdf),
§3 RS.AN-03/06/07/08, informs event sequence/assets, recorded actions, provenance and
validated magnitude. [MITRE TTP-Based Hunting](https://www.mitre.org/sites/default/files/2021-11/prs-19-3892-ttp-based-hunting.pdf),
§§1.2, 2.3, 2.5, informs time/terrain/behavior scope, hunt timeline, affected systems,
risk/facts and avoiding speculation. Layout, ordering, display omissions and citation
style are local conventions, not certification or source-mandated templates. MITRE's
behavior-prioritization likelihood does not turn LLM confidence into report probability.
