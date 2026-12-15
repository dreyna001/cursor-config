---
name: terraform-cloud-deployment-standard
description: "Design or review customer cloud infrastructure in Terraform, including secure defaults, repeatable operations, and verification. Use when a change adds or modifies AWS, Azure, GCP, government-cloud, or hybrid infrastructure."
---
# Terraform Cloud Deployment Standard

Apply this standard to every capability that creates or changes cloud resources. Preserve an established repository's Terraform conventions unless they conflict with a safety requirement below.

Apply this standard across AWS, Azure, Google Cloud and other providers. For service availability, region, partition, identity or provider-specific architecture, read the matching provider reference in [cloud-native platform architecture](../cloud-native-platform-architecture/SKILL.md#load-provider-guidance).

For government-cloud work or changes affecting a FedRAMP-scoped workload, use [FedRAMP scope guidance](../engineering-guidance/references/authorization-ready-apps.md#fedramp-scope-across-clouds) before planning changes to the affected scope.

For production HTTP ingress design, changes, or review, read [authorization-ready applications](../engineering-guidance/references/authorization-ready-apps.md) and [API abuse and exposure](../engineering-guidance/references/api-abuse-and-exposure.md). Verify per-client/per-route quotas at the edge and application; a shared stage throttle is not equivalent. Preserve local developer/test configurations and existing customer-owned resources; the checklist does not authorize deployment or infrastructure migration.

## Conditional data protection

When provisioning or changing persistent application data storage, or changing backup, restore, retention or recovery coverage, use [conditional backup and recovery decisions](../cloud-native-platform-architecture/references/data-protection.md) for the affected technologies through the existing deployment roots. Secret publication, rotation and setup retries use the secret-safe reference below. Open the backup guidance for secrets only when an actual backup, restore or retention control is in scope.

## Secrets and guided setup

For infrastructure secret/key handling or a guided customer setup, read
[secret-safe provisioning and recovery](references/secret-safe-provisioning.md).
It covers ephemeral/write-only versus ordinary sensitive state, readback/export
leaks, independent ownership, one-time input collection, exact saved-plan review,
partial recovery and actual-provider canary qualification. Preserve existing
customer resources; this requirement does not authorize migration or deployment.

## Required design

When production ingress serves browser content or authenticated data, also apply [application security](../engineering-guidance/references/security.md) for response-header, cache, and file-serving policies at the owning edge. Treat missing live configuration as unknown; do not infer a deployed vulnerability from an absent template.

1. Use Terraform exclusively for every new or changed cloud resource across all projects and providers. Do not create or extend SAM, CloudFormation, Bicep, ARM, Pulumi, CDK, console provisioning, or infrastructure-creating scripts. Existing alternate IaC is legacy; do not migrate its deployed resources without an explicitly scoped migration. Application builds, artifact publication, and read-only verification are outside this provisioning restriction.
2. Give each customer deployment path one documented root module and one clear entry point.
3. Put reusable resources in focused leaf modules. Keep customer choices and composition in the root.
4. Use encrypted remote state with locking, versioning, restricted access, and a documented bootstrap process. Never store secrets in committed state configuration.
5. Make planning the default action. A normal deploy command must not apply changes automatically.
6. Apply only an explicitly authorized, reviewed saved plan through the [customer apply gate](#customer-apply-gate).
7. Assign every resource to one Terraform owner. Import or reference existing resources explicitly; never silently replace customer-owned policies or resources.
8. Deploy immutable application artifacts, such as digest-pinned container images.
9. Use least-privilege identities, encrypted storage and transport, private networking where supported, and fail-closed security defaults. Document narrow scanner exceptions beside the resource with the check ID and reason.
10. Automate required bootstrap dependencies, such as image repositories and remote-state storage, without creating a second infrastructure path.
11. Validate customer inputs before planning and expose useful non-secret outputs needed for operation and troubleshooting.
12. Keep code, examples, deployment instructions, rollback steps, and tests synchronized.
13. Ship monitoring with each production root. On AWS, create CloudWatch alarms that publish to an SNS topic. On Azure, create Azure Monitor metric alerts and send diagnostic settings to Log Analytics. Make the notification target a customer input.
14. When a root enables model inference, reject inputs that allow unmetered model spend, such as a missing rate card, quota or budget limit. Accept them only when an explicit acknowledgement input is set. Validate this at input time, before planning.

## Customer apply gate

Before applying to a customer environment, verify the execution identity, cloud account/project/subscription, region and partition as applicable, root, workspace, backend and state key. Bind approval to the exact saved plan or immutable managed run, target, configuration and input versions (including artifact references and provider lockfile), and affected resource actions. Protect plan data and record only safe identifiers and summaries.

**Non-waivable stops.** Block apply when:

- Authorization, target identity, scope, resource ownership or required state locking is missing or unresolved.
- The reviewed plan identity cannot be verified, or the plan is stale or no longer matches the target, state, configuration, inputs, or pinned tool/provider versions. Material drift invalidates review. Generate and review a fresh plan.
- A planned delete, replacement, import, state move, detach, or change to IAM, exposure, encryption or data protection is unexpected or out of scope. Intentional high-impact actions need explicit scope, exact-plan review and applicable cutover and recovery evidence.
- Required checks fail or remain unverified, including applicable security and recovery checks. Unresolved secret exposure or material safety conditions that cannot be verified before apply also block it.

Enforce the gate at the apply entry point. Never bypass it with a fresh unreviewed plan, disabled locking or an alternate apply path. Treat refresh-only apply as a state mutation. After a failed or interrupted apply, inspect live resources and state, reconcile the outcome, and review a fresh plan before retrying. Verify affected customer workflows and infrastructure after apply.

## Create-or-reference deployment contract

For every required, deployable cloud prerequisite, provide an explicit choice to
create a product-owned resource or reference a compatible existing resource.
Apply this to the dependencies actually needed by the selected application and
capabilities: for example networking, state storage, registries, encryption keys,
databases, model services/deployments, search services/indexes, and source storage.
Allow `disabled` only for optional capabilities. Do not add services or change
the established application/authentication stack merely to implement this rule.

- Make ownership independently configurable for dependencies with separate
  lifecycles; support customers who already have only part of the required
  infrastructure. An existing model account can host a newly created model
  deployment, and an existing inference endpoint can use newly created private
  connectivity, or vice versa. Do not force an all-create/all-reference bundle.
  Document each choice, its required inputs and any genuinely dependent choices;
  preserve shared compatible resources instead of requiring duplicates.
- Keep the project's canonical flags/schema when they already express these
  choices. One documented customer configuration must identify ownership and
  supply either creation settings or existing identifiers, without requiring
  operators to edit module source. Reject conflicting create/existing inputs,
  missing required values, incompatible references, and disabled required
  dependencies. Do not guess ownership from a resource's presence or name.
- In existing mode, reference and validate the resource; do not replace it,
  transfer ownership, rewrite shared policies, or mutate its network/schema
  implicitly. Any permission wiring or mutation must be explicitly scoped.
  Existing application resources can be adopted only through a reviewed import
  or migration, with one owner per resource. This contract does not require a
  reuse flag for every internal resource Terraform already owns.
- Compose the choices through the documented application root and established
  bootstrap/data-plane roots. Order foundation, private connectivity/DNS, state,
  registries, application deployment, and schema configuration so initial setup
  has no circular prerequisite. Feed nonsecret outputs into later stages instead
  of repeatedly asking for IDs of resources just created. Keep state keys/owners
  separate, planning the default, and applies tied to reviewed saved plans.
- Qualify control-plane and data-plane support for the pinned provider, target
  cloud/partition/region, endpoint, identity audience, permissions, and API
  version. A management-plane resource does not prove index/schema support.
  Introduce an additional Terraform provider only for a required unsupported API,
  explain the need, and verify compatibility; preserve established version pins
  unless a scoped change is necessary. If creation is unavailable or ownership
  is externally governed, document that exception and its existing-resource
  contract rather than claiming complete create support or bypassing Terraform.
- Separate Terraform provisioning from release builds, artifact publication,
  corpus loading, external credential issuance, provider approvals/quotas, and
  customer-side network/identity changes. Document remaining prerequisites and
  automate permitted delivery steps with existing tools; wrappers must not
  provision infrastructure outside Terraform or embed provisioning in
  `local-exec`/`remote-exec`. Keep secret bytes out of committed inputs/outputs;
  preserve the established protected secret and state handling.
- Verify create mode's intended resources and wiring, existing mode's compatible
  references and preserved ownership, invalid/missing/conflicting inputs, optional
  disabled mode, mixed existing/new dependencies, and the staged bootstrap path.
  Use meaningful Terraform contract
  or plan checks; local validation alone does not establish live acceptance.

## Required verification

For every changed Terraform root:

1. Run `terraform fmt -check -recursive`.
2. Run `terraform init -backend=false` unless the test specifically covers the real backend.
3. Run `terraform validate`.
4. Run repository Terraform contract or plan tests.
5. Run the repository-pinned Terraform security scanner. Follow [container and cloud security scans](../engineering-guidance/references/security.md#container-and-cloud-security-scans) for scanner selection, artifact qualification and truthful triage.
6. Confirm scanner exceptions are narrow, truthful, inline, and reviewed. Do not use broad global skips to make CI pass.
7. Verify the documented plan and saved-plan apply commands match the implementation.
8. Treat live cloud deployment as a separate acceptance step when credentials or customer infrastructure are required; report when it was not run.

For a user-requested audit in another project, the
[reusable project prompt](references/project-audit-prompt.md) supplies the same
contract with an explicit local-only scope. Adapt the project path and the user's
actual authorization; copying the prompt does not authorize unrelated migrations.

## Verification contract

Use the user-authorized local checks or existing delivery mechanism for formatting,
backend-disabled initialization, validation, tests and security scanning. Pin tools
and retain lockfiles. Do not create, invoke or require GitHub Actions when the user
or standing policy excludes it. Respect actual repository merge protections;
passing local checks does not authorize bypassing them or deploying resources.

## Handoff

State what changed, the exact checks run, any accepted scanner exceptions, and whether live cloud validation remains outstanding.
