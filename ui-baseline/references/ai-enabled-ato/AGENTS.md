# Repository guidance

## Customer deployment architecture

Use one tagged ATO source release and one Dockerfile for customer deployments.
Customers build and publish their image in their own approved environment. The
image runs the `web`, `worker`, or `migrate` command. `web` serves the portal and
API on one origin. `worker` runs queued SSP generation without an HTTP listener.
`migrate` runs once before starting or upgrading services.

Run `web` and `worker` in every supported deployment. Docker Compose includes a
private PostgreSQL service with persistent storage for on-premises installations.
Azure Container Apps and AWS ECS on Fargate use their partition's managed
PostgreSQL and an approved in-boundary model service. PostgreSQL holds saved-file
records on every path. By default it also holds the bytes. Operators can select
a persistent directory on the server for on-premises Compose and RHEL, Azure
Blob for Azure Container Apps, or S3 for AWS ECS. Change the backend through the verified offline copy procedure. Keep
each environment's identity, secrets, network, temporary scan staging, backup
and model settings in its configuration and provider integrations. Use
Terraform for cloud infrastructure.

Use blue-green revisions for the Azure web service. Stage at zero production
traffic, explicitly switch or restore the serving revision, and roll the worker
separately. Verify database compatibility before allowing releases to overlap.

A change to the customer topology or another supported deployment path requires
explicit user direction. Delete superseded deployment files, scripts, tests, and
operator instructions when their replacement is verified. Preserve schema
migrations, customer data compatibility, and provider integrations used by the
supported path. Develop and verify locally with disposable dependencies.

## Prototype observability lifecycle

Require an explicit user request and a reviewed Terraform plan before creating
or recreating cloud resources. Application startup, tests, local setup, and
routine agent work must use existing cloud resources.

At prototype closeout, inventory and tear down the observability resources owned
by this prototype, including its AWS resources and local Langfuse/Collector
runtime. Follow the [observability closeout checklist](docs/PROTOTYPE_OBSERVABILITY.md#prototype-closeout).
Preserve shared resources and retain Terraform state until the managed resources
have been destroyed and the final state is safely recorded.

## Agentic SSP workflow

Use the shared `agentic-security-workflows` skill at
`$HOME/.agents/skills/agentic-security-workflows/SKILL.md` with its SSP-authoring reference for evidence, drafting, contextual-assistant and
review/export changes. The [regression obligations](docs/SSP_ROADMAP_AND_BACKLOG.md#regression-obligations)
preserve current-profile scope, revision approval and authority/release gates.
They do not add an authorization workflow.

Inherit `~/.codex/AGENTS.md` and use applicable global skills under `~/.agents/skills/`. Keep shared instructions there; project-specific validation policy follows.

## Local validation policy

GitHub Actions is disabled for this project, as stated by the user on October 12, 2026. Use local verification and reviewable local diffs. Do not initiate GitHub work, enable Actions, maintain workflows or treat inactive workflow findings as active remediation tasks unless the user explicitly requests it. Existing workflow files are retained as inactive references, not evidence of executed checks. Preserve application security checks and production qualification requirements; run applicable checks locally within the authorized task scope.

When asked to run required or in-depth testing, read [ATO's in-depth testing
checklist](docs/CUSTOMER_ONBOARDING.md#in-depth-testing), the applicable deployment
runbooks, and the installed `production-change-safety` skill's in-depth testing
section. Run the applicable local regression and authorized live scenarios.
For app-wide testing, include every checklist bucket and record coverage by
deployment path. Keep any unavailable or unauthorized live scenario open and
continue the checks that can run within scope.

## SSP field assignment

For SSP generation, imports and synthetic setup inputs, populate each field with
only information that matches its documented meaning. A component's name identifies
it, its purpose describes its function, and its placement describes its relationship
to the authorization boundary. Do not paste a composite inventory line into purpose
or put personnel, ownership, versions, instance counts or deployment settings there.
Preserve the original source and citation, including accountability information;
use the corresponding supported personnel/inventory fields or relevant control
narrative. Do not invent schema fields or remove legitimate names from component
identities, functional subjects or responsible-actor statements. For the verified
failure and regression boundaries, see [SSP field mapping](docs/PROJECT_CONTEXT.md#ssp-field-mapping).

<!-- BEGIN ato-project-context -->
## Project context for learning

Use [the ATO project context](docs/PROJECT_CONTEXT.md) as a starting point for the inherited contextual-learning workflow. The always-apply stub is `.cursor/rules/contextual-learning.mdc`. Before using a lesson, verify the relevant architecture, environment, versions, diagnostic evidence and exclusions against current source and the intended instance. Explain why it applies; skip or narrow mismatches while preserving ATO's safeguards. Distinguish source implementation, installed behavior, test coverage and live qualification. After a meaningful failure or correction, follow the post-fix checklist in that project context. Keep project commands and exceptions here; do not create a second global policy, skill or lesson store, and do not auto-create skills or rules.
<!-- END ato-project-context -->

## Suite terminology

For UI copy changes, follow **Suite terminology for UI copy** in the installed
shared UI baseline. If the baseline is unavailable, use the implementation
guidance in the [Suite Vocabulary and Object Model](docs/suite-vocabulary-and-object-model.md).
See [the terminology audit](docs/suite-terminology-audit.md) for local exceptions.

## Shared workspace UI

Read [the authoritative Suite Workspace UI Standard](docs/suite-ui-standard.md)
before UI work. It defines precedence, adaptation, shared appearance and
verification; the HTML companion is illustrative, not an independent authority.
For view reviews and HTML mockups, use the same criteria and evidence format in
[ATO workspace view review](docs/ATO_WORKSPACE_VIEW_REVIEW.md) for each view.
For Help captures, follow the [annotated walkthrough guidance](docs/ATO_WORKSPACE_VIEW_REVIEW.md#annotated-help-walkthrough).
For ATO navigation changes, use the [workspace sidebar contract](docs/SSP_ROADMAP_AND_BACKLOG.md#collapsible-ato-workspace-sidebar).
Keep released copies and shared `suite-workspace.css` identical across the suite.
Run `python3 scripts/check_suite_ui.py` and relevant rendered/workflow checks.
Preserve each app's layouts, accessible primitives, features, intended behavior,
draft/review guards and print/export contracts. Document necessary exceptions.

For shared UI work, complete the central baseline's **Interaction and accessibility**
checks and its role/state coverage record. Exercise keyboard focus and bypass,
modal/popup semantics, disabled/readonly/validation, loading/error announcements,
loading-to-content consistency, field-boundary contrast, and scrolling/enlarged
content in the affected apps. Preserve app-specific guards and layouts. Record
actual browser/route/state evidence and any unverified areas; source parity alone
is not interaction or accessibility sign-off.

For desktop zoom and assistant-feedback work, follow the central baseline's
**Desktop zoom and conversational feedback** section. Verify actual browser zoom
separately from root-font resizing, preserve the requested desktop/mobile scope,
and test waiting/error/completion announcements, required states and guarded flows.
Distinguish accessibility-tree evidence from actual screen-reader speech; record
excluded apps and unavailable checks rather than claiming whole-suite coverage.

For ATO, keep Playwright zoom coverage focused. Verify ordinary UI changes at
the affected desktop viewport and run the relevant interaction regressions.
For a reported zoom defect, reproduce and verify the specific browser zoom and
window size involved. Run extensive browser zoom matrices only when the user
explicitly requests them. This limits the zoom matrix in the central baseline
for this project.

For every UI/UX change, use Playwright to verify the affected surface and follow the central baseline's **Workflow and popup regression coverage**.
Verify every dialog's accessible name, all constrained desktop confirmation actions,
popup viewport fit, and relevant delayed/failed-request, retry, duplicate-submit and
unsaved-navigation paths. Preserve each app's guards and desktop/mobile scope;
record actual browser/role/state evidence and synthetic-versus-live test boundaries.

For shared frontend architecture changes, follow the baseline's **Shared frontend
foundations and independent deployment** and **Foundation decision review**.
Run `scripts/check_suite_foundation.py` as well as the UI/workflow checks.
Treat the current implementation as a reviewed default, not proof of optimality;
record evidence, alternatives and intentional domain adapters. Each app must
remain buildable and deployable without another application's checkout.
