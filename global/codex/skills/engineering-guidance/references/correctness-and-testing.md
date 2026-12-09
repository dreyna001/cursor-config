# Correctness And Testing

- Verify boundary conditions, malformed input handling, and empty or missing inputs.
- Check duplicate inputs, replay behavior, idempotency, and partial-failure behavior where relevant.
- Review timezone and date correctness anywhere timestamps or ranges matter.
- Check state transition validity, ordering assumptions, and uniqueness assumptions.
- Flag silent failure paths, swallowed exceptions, duplicate side effects, and invalid retry behavior.

# Testing

- Require happy-path, edge-case, negative-path, and regression coverage for non-trivial changes.
- Keep tests deterministic and behavior-focused.
- Avoid flaky assertions and tests tightly coupled to implementation details.
- Test names should describe behavior, not just function names.
- Behavior changes warrant tests for the happy path, representative failure modes, and regressions for parsers, validators, retries, and policy checks.
- Inject clocks, fake HTTP, stubs, or mock model calls instead of live network or real models in unit tests unless explicitly integration-scoped.
- When changing runtime contracts, update examples, operator docs, and runbooks in the same change.
- New features should include a clear verification path when non-obvious.
- Verify that required test, lint, and type checks actually run in the repository's automation when changing its delivery path. Distinguish a locally passing command from configured CI coverage; report missing production-specific validation rather than inferring it from test counts.

## Test selection and trustworthy evidence

- Start from the requirement, documented contract, or independently checked example. State the behavior a test must prove. Do not compute expected results with the same implementation/helper under test or accept generated snapshots solely because they match current output; exact snapshots and source/artifact checks remain useful for contracts that actually require them.
- Choose the smallest set of layers that exercises the changed failure boundary: unit/component tests for deterministic logic, application integration for routing/authentication/persistence/transactions, and real-browser journeys for important user-visible wiring. Do not prescribe a fixed test ratio, count, coverage percentage, or a browser test for every change.
- In integration tests, exercise the actual registered route or component and an isolated production-equivalent dependency when its semantics matter. Mock beyond the boundary being proved, not the behavior being tested. For database migrations, constraints, locking, and transaction isolation, use the production database engine; mocks or SQLite do not prove another engine's behavior. Report unavailable infrastructure and its unverified scope.
- Distinguish browser flows with mocked application APIs from journeys through the real application API and isolated persistent store. For material persistence or authorization journeys, verify the durable outcome through a fresh request/session or reload, and pair denied operations with valid authorized controls. A success message or HTTP status alone does not prove the stored result or absence of forbidden side effects. Stub paid or consequential external effects at their appropriate boundary and identify what that leaves untested.
- For defect regressions, establish failure without the correction and success with it when practical. Confirm that the failure reflects the intended behavior, not setup/collection errors. If the original state cannot safely run, state the limitation and use another meaningful control. Selective fault injection or mutation testing can probe important assertions when useful; use isolated disposable fixtures, inspect surviving/equivalent mutations, and avoid mandatory mutation infrastructure or score thresholds.
- Review changes to expectations, snapshots, skips/xfails, discovery filters, retries, and harness configuration as carefully as application changes. Do not weaken assertions, swallow failures, bypass collection, or suppress checks to obtain green results. A legitimate requirement/test correction needs an explicit reason and preserved independent controls; diagnose flaky tests instead of masking them with extra retries or sleeps.
- For consequential or unfamiliar changes, use independent requirement-based review, additional cases not copied from implementation examples, or expert review where judgment is needed. A second agent/model is useful assistance, not an independent correctness oracle by itself. Keep LLM schema/grounding/retention checks distinct from analytical quality and live-provider behavior; use the existing LLM regression guidance when applicable.
- Record the actual command, source/build or installed-artifact identity, test environment and real versus doubled dependencies, collected/executed tests, failures, skips/xfails, retries, and relevant result artifacts. Report collection errors, all-skipped runs, and unavailable checks explicitly; do not present them as successful verification. Follow the repository's local/CI policy rather than enabling automation or live services merely to satisfy a checklist.
- Keep tests that protect meaningful behavior. Consolidate or remove obsolete/redundant tests only after identifying the protected contract and showing where equivalent or stronger coverage remains. Do not remove a test solely because it is small, agent-written, or inconvenient; avoid accumulating trivial tests that mirror implementation details.
- Claim browser-engine coverage only from a full-suite run in that engine; a run of changed specs does not qualify the rest of the suite. When the UI renders engine-dependent controls (for example a native select only where `appearance: base-select` is supported and an accessible popup elsewhere), drive and assert them through shared helpers that handle each rendered form with the same value/label semantics, not engine-specific APIs such as `selectOption`. Check that synthetic-event fixtures deliver the same data in every engine; for example, Firefox's `ClipboardEvent` constructor drops files from a supplied `DataTransfer`. When an engine crashes or fails only under the test harness, isolate it on a bare page before treating it as an application defect. Record any harness workaround in the test and recheck it after tool upgrades.

## Concurrent user workflows

Include overlapping user activity when in-depth testing covers a multi-user product.

- Reuse product runners and test data. Run a serial baseline, then exercise critical normal workflows concurrently with independent sessions and authorized test identities. Use the product's expected workload and an agreed ceiling. Cover overlapping actions such as sign-in, navigation, saves, uploads, previews, or background jobs as applicable. Where users can act on the same record, verify the expected conflict or reconciliation. Where sessions should be isolated, reload in a fresh session and verify access and durable outcomes.
- Where users share egress through NAT or a proxy, include simultaneous cold browser loads and normal navigation through that deployment's actual ingress. Confirm which client identity the limiter keys on. Capture required-asset and API responses, especially unexpected HTTP 429s, plus browser failures, visible behavior, recovery, and timings against the product's criteria. Keep production protections active. Use isolated fixtures and stop at the agreed workload or customer-impact threshold. Stress tests require separate scope.
- In local regression, exercise applicable contention with isolated dependencies. For live qualification, use the deployed artifact and real ingress and dependencies. Cover at least one authorized on-premises deployment and one authorized cloud deployment when both models are supported and in scope. Track each target independently. Local packaging, mocks, and sequential runs provide separate evidence.
- Record the target, revision or artifact, test roles, shared egress and cache conditions, workload, and pass criteria alongside the results. Record failed or unavailable checks and the next action in the project's existing backlog. Limit remediation to the user's authorized scope.

### Production capacity assessment

- When scope is limited to one local dev instance, run the bounded concurrent workload there. Record the resources allocated to the tested services, concurrent users and actions, response times and failures, and available measurements of CPU, memory, disk I/O, database pressure, and queue depth and wait time. Record dependency quotas or test doubles that limit what the results show.
- Compare the measured workload with expected production use and the actual deployment configuration. Report estimated cloud compute by service, replica counts, and managed database and storage needs. Report estimated on-premises vCPU or cores, RAM, storage capacity and I/O, and any separate database or worker needs. Give assumptions and evidence gaps for each supported model. A local run informs the estimates. Live qualification requires evidence from the deployed path.
- Identify whether existing code and infrastructure can support the expected workload and where changes are needed. Evaluate ingress quotas, database contention, and existing queue and worker capacity before proposing additions. Record evidence-backed code or stack gaps and a verification step in the project backlog. Remediate only when authorized.

## Diagnosing intermittent tests

Preserve the first failure and its evidence. Run a bounded, repeated selection of the affected tests in isolation with automatic retries disabled when the runner supports it. Compare with the original execution conditions if timing, ordering, or shared state may matter. Report a pass on retry as flaky and retain the earlier failure when reporting subsequent results.

## Implicit state machines

Apply when investigating workflow bugs or changing stateful behavior. Identify states, events, transition guards, side effects, and the authoritative state owner before editing. Include persisted state and async completions as well as UI flags.

- Demonstrate a reachable invalid transition, contradictory state, or missed recovery path. Separate a confirmed bug from a preference for a different representation. Prioritize real entry points and preserve existing valid flows.
- Trace success, failure, retry, cancellation, navigation, and re-entry where supported. Separate independent state dimensions from mutually exclusive states. An enum still needs explicit transition and async-ordering rules.
- Use the smallest suitable representation and transition guard. Keep simple workflows local. Use an existing reducer or state-machine abstraction when its complexity warrants it. Introduce a new library only when existing mechanisms cannot express the required behavior maintainably.
- Enforce durable transitions at their authoritative write boundary, including concurrent callers. Route atomicity and compatibility to [API and data guidance](api-data-and-distributed.md), and async ownership and cleanup to [reliability guidance](reliability-and-performance.md).
- Exercise the triggering event order and assert observable states, allowed actions, and side effects. Include valid recovery alongside rejected transitions. Use the existing regression and boundary-testing guidance for the relevant test layers.
