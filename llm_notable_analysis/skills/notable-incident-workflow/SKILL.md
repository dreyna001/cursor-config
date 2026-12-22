---
name: notable-incident-workflow
description: "Change llm_notable_analysis case evidence, analysis, archived projections or native UI contracts across its supported deployments while preserving read-only and deployment boundaries."
---

# Notable incident workflow

Use only in `llm_notable_analysis`. Read current root and nested `AGENTS.md`
instructions. Use installed global `agentic-security-workflows` with its incident
response reference, `llm-evidence-regression` for analysis/grounding changes,
`report-export-parity` for paired report surfaces and `evidence-field-mapping`
for mapping changes. Do not duplicate those global workflows here.

## Case analysis and archives

Read current `docs/case-analysis-contract.md`; the
[packaged contract](references/case-analysis-contract.md) records product detail.
Preserve typed findings and supported current-alert field literals. For a new
analysis, ask for the best-fitting adversary explanation and state weak support
in the explanation and its gaps. Include a benign explanation only when
current-alert evidence or relevant attributed context affirmatively supports
a normal or expected cause. Rank explanations by fit and cite current-alert
evidence for each. Keep the validator's partial-result behavior and preserve
legacy archives with zero through three explanations. Initial analysis
generates no SIEM query and executes no search. Recommendations remain proposals.

Preserve bounded native validation/repair, partial-result warnings, raw attempts,
source provenance, semantic-review limits and existing model-pass budgets. Retain
archives, legacy links, saved search outcomes and unknown/partial distinctions.
Azure completed-analysis reuse requires matching current fingerprints; an upgrade
does not rewrite saved cases or bypass replay validation. Local tests and valid
citations establish neither general narrative truth nor live model quality.

## Supported deployments and approved presentation pilot

Read current `docs/incident-response-ui-parity.md` and its JSON manifest. The
[snapshot](references/incident-response-ui-parity.md) preserves the on-prem-first
pilot. Shared sources and cloud copies retain their required parity; reviewed
on-prem overrides remain individually pinned by hash and reason. Do not broaden
the exception or roll the pilot into cloud products without explicit scope.
Keep native authentication, API, upload, recovery, token provenance and capability
gates. All products remain independently buildable and deployable.

For commercial AWS work follow the current app deployment guidance. The
[retired pipeline boundary](references/commercial-aws-boundary.md) is historical
context for an explicitly scoped revival. Preserve the GovCloud boundary and
require explicit approval for live deployment.
For production HTTP changes reverify the
[dated security checkpoint](references/production-http-checkpoint.md).
The [full root AGENTS snapshot](references/repository-agents.md) supplies historical
context; keep local backlogs untracked and preserve current operational gates.
