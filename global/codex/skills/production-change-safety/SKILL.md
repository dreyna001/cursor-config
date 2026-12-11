---
name: production-change-safety
description: Run in-depth regression and live operational testing. Apply risk-based compatibility, recovery, and rollout checks to delivered products across on-premises, cloud, SaaS, and hybrid deployments. Use when a change can affect a delivered customer product, or when asked for thorough or in-depth testing.
---

# Production change safety

Keep supported customer installations, data, and integrations working through an update, restart, and recovery. Apply this from design through rollout to features, dependencies, configuration, infrastructure, installers, and release artifacts that can affect a delivered product.

## Scope and verification

Before implementation or review, identify the affected components, customer environments, supported versions, persistent state, and external contracts. Use the product's support matrix, release process, and applicable requirements. Resolve material unknowns before relying on a compatibility or recovery claim. Record why a potentially relevant check does not apply.

- **Compatibility and upgrades.** Against representative existing installs, configuration and data, verify every affected supported upgrade path, including skipped versions if supported. Cover clean installs, interruption, retry and restart where affected. Check supported OS, runtime, database, dependency and API versions. Test mixed client, server, worker and event versions that can coexist during phased rollouts. Preserve settings, credentials, certificates and permissions. Route contract changes through [API, data and distributed systems](../engineering-guidance/references/api-data-and-distributed.md).
- **State and recovery.** Exercise state-changing migrations and verify data and workflow invariants for affected records, files, sessions, transactions and queues. Test recovery from representative failures, including backup restoration and rollback or roll-forward as applicable. For migrations that can affect availability or data, define the single-run or concurrency guard, interruption and resume behavior, lock and downtime limits, and the last safe rollback point. Prove the recovery path beyond it. Verify schema and data compatibility separately from reverting binaries. Use [data protection](../cloud-native-platform-architecture/references/data-protection.md) for the storage in use.
- **Release integrity and operations.** For dependency, build or artifact changes, require evidence for applicable vulnerability scanning, SBOMs, signing, provenance and verification of delivered artifacts. For runtime changes, check affected workflows, integrations, security boundaries, performance and capacity. For infrastructure changes, check drift and affected networking, storage, DNS and IAM through the [Terraform standard](../terraform-cloud-deployment-standard/SKILL.md).
- **Deployment model.** For customer-managed installations, check applicable offline or air-gapped delivery, custom configuration, prerequisites, disk and permission checks, and interrupted installer recovery. For managed rollout, check applicable tenant, region and shared-service isolation. Limit exposure by ring, tenant or region where supported. Use a flag or kill switch when it can safely disable the affected capability. Apply both sets of checks at hybrid boundaries.

## In-depth testing

For a request to run required, thorough, or in-depth testing, read the app's verification rules, release acceptance checklist, and affected deployment runbooks. Select checks by workflow, real dependencies, and deployment variant. Use the app's pass criteria and existing runners. For a whole-app request, cover each applicable bucket across critical workflows.

1. **Local regression.** Exercise rendered behavior and accessibility, API and middleware contracts, allowed and denied actions and their persisted effects, queue and database durability, migration and restore, deterministic model replay and evidence checks, IaC assertions, packaged startup, and representative performance. Use isolated real dependencies when their behavior is under test. See [correctness and testing](../engineering-guidance/references/correctness-and-testing.md#test-selection-and-trustworthy-evidence).
2. **Live operational qualification.** Use the deployed artifact and real integration paths. Check actual identity and permissions, in-flight work across independent service and database restarts, backup restoration, integration degradation, operator alerts, workloads, and rollout and rollback as applicable. Use an authorized target and isolate interruption and recovery drills from customer traffic. A broad testing request does not authorize provisioning, disruptive operations on shared or production systems, or new external access. Continue independent checks when a target, dependency, or authorization is missing.

When long-running work depends on a user's continuing authorization, revoke
the relevant permission while work is in flight on an authorized isolated
target. Verify that committed checkpoints remain intact, subsequent
unauthorized effects stop even on retry, and the interface reflects the
user's remaining access. Exercise session refresh if it applies the change.

For multi-user products, run [concurrent user workflows](../engineering-guidance/references/correctness-and-testing.md#concurrent-user-workflows) in applicable local and live checks. When both on-premises and cloud paths are in scope, qualify at least one authorized deployed instance of each. Record unavailable or failed cases in the existing verification records and backlog.

Include the [production capacity assessment](../engineering-guidance/references/correctness-and-testing.md#production-capacity-assessment) in the multi-user test report. When testing is limited to one dev instance, use its results and the deployment configuration to estimate production needs. Keep deployment qualification open where live evidence is missing.

Include a short exploratory pass through normal entry points alongside the scripted checks. Pick a few high-risk interactions in the affected or adjacent workflow, such as concurrent edits, back navigation, or retry after interruption. Use controlled test data and record reproducible steps, expected behavior, and actual results for unexpected outcomes.

Inspect [browser runtime diagnostics](../react/references/playwright-production.md#browser-runtime-diagnostics) even on visually successful browser journeys. Apply [intermittent test diagnosis](../engineering-guidance/references/correctness-and-testing.md#diagnosing-intermittent-tests) when a result is unstable. For live rollout testing, [repeat a user journey during the observation window](#user-journey-during-rollout).

Apply [error feedback verification](../self-explanatory-ui/SKILL.md#error-feedback-verification) to user-facing failure and recovery scenarios in both testing modes.

Record the revision or artifact digest, environment and real versus doubled dependencies, check and observable result, applicable threshold, and evidence or specific blocker in the product's existing verification records. Keep local results and live results distinct. Use existing artifacts such as browser traces, response diffs, queue timelines, restored file hashes, or plan summaries when they make a result inspectable.

## Release gates

Use the existing release record. Bind the decision to the release or artifact, target and phase. Record affected upgrade paths, checks and linked results, recovery evidence, remaining risks and the decision owner. Recheck evidence after changes that invalidate it. Use **PASS** when required evidence passes and **BLOCKED** when required evidence is missing or failed.

**Non-waivable stops.** Block the affected release phase for any of the following:

- Missing authorization or unresolved customer, environment or resource ownership. For Terraform apply, enforce the [Terraform apply stops](../terraform-cloud-deployment-standard/SKILL.md#customer-apply-gate).
- Unresolved data loss or corruption, unauthorized access or tenant exposure, secret disclosure, or an affected security or data-integrity invariant that cannot be verified.
- Failed or missing evidence for an affected supported upgrade path, required recovery for a state-changing update, or the live checks required for promotion. Stop on a breached rollout threshold until recovery or correction is verified. Honor customer, regulatory and product requirements that prohibit an exception.

Use **APPROVED EXCEPTION** only for explicitly waivable checks. Record the authorized approver, release and environment, rationale, verified compensating controls, expiry and follow-up owner before proceeding. Exceptions apply only to the recorded phase and scope.

Before rollout, define health signals, thresholds, observation window, stop or recovery action, and operator. Make automated entry points fail closed on missing or failed checks and invalid exceptions. For checks the delivery path cannot automate, require an operator hold until the check passes or a valid exception applies. Record manual checks and their owner. When changing an entry point, verify that it refuses blocked or unreviewed inputs. Require customer post-upgrade checks or authorized production canary evidence before broader rollout or final sign-off, as appropriate.

For customer-visible changes, prepare [customer release notes](references/customer-release-notes.md) and any required upgrade and support notices before rollout. Release readiness is separate from source merge unless project policy ties them together. Follow existing authorization for deployment, customer access, and publication.

### User journey during rollout

When live rollout verification is in scope, run a small approved user journey against the serving release before the change. Repeat the same journey several times during the agreed post-rollout observation window using comparable inputs. Record each run's outcome, unexpected errors, and elapsed time. Compare with the prior release and the rollout thresholds. If the baseline is unavailable, record the gap and continue authorized post-rollout checks.

For web releases that load versioned assets on demand, open a signed-in tab
before promotion and leave a representative edit unsaved where supported.
After promotion, open a feature that needs an asset the tab has never fetched.
Repeat from a tab opened on the candidate before rollback. Verify that assets
load and the session and draft survive each switch without a forced reload.
