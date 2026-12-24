# Agent and LLM logging

Apply this reference when you add, change or review application model calls,
agent tool loops, retrieval, guard checks, human approvals, or the logs, audit
records and traces that record them. It tells you which events to record, which
fields each record must have, where each record goes and how to protect it.

This reference sets the method. Each application records its values in its LLM
runtime contract or logging document: retention periods, the content-capture
setting, the guard classifier, alert destinations and the event catalog.
[Authorization-ready applications](authorization-ready-apps.md) still applies to
authentication, authorization and administrative events.

## Sources

| Source | What it requires for agent logging |
| --- | --- |
| NIST SP 800-53 Rev. 5 AU family, FedRAMP High baseline | Defined event types (AU-2), record content (AU-3, AU-3(1)), failure response and alerts (AU-5), review (AU-6), UTC time (AU-8), protection and restricted access (AU-9), retention (AU-11), generation across components (AU-12). |
| OMB M-21-31 | Structured logs, 12 months in active storage and 18 months in cold storage, unless the system's approved retention is longer. |
| NIST AI 600-1 (Generative AI profile) | Record model inputs, outputs, versions and provenance so that incidents and output errors can be traced and reviewed. |
| OWASP Top 10 for LLM Applications 2025 | LLM01: detect prompt injection in untrusted content. LLM02: keep sensitive data out of logs. LLM06: record each agent action and its approval. LLM10: record consumption and limit breaches. |
| OpenTelemetry GenAI semantic conventions | `gen_ai.*` span attributes for model and tool spans. Content capture is off by default. The conventions are in development status, so pin the version that you use. |
| CISA and NSA, Deploying AI Systems Securely (2024) | Monitor model behavior, inputs and outputs, and alert on anomalous use. |

## Record types

Each event goes to the record type that its content and its readers need. Do
not put content that a record type does not permit into that record type.

| Record type | Content | Protection | Retention |
| --- | --- | --- | --- |
| Operational log | JSON lines with metadata only. No prompt text, response text, evidence text or tool output. | Standard log access. | The operational log period of the app. |
| Audit record | Security-relevant events with actor, outcome and identifiers. Content hashes, not content. | Append-only, tamper-evident (hash chain or anchors), restricted read access, no update or delete path in the app. | The approved audit period (at least the M-21-31 minimum). |
| Model run record | Full prompt, response and tool-output text for each model call. | The same protection as the audit record. The app role can insert only. A separate reader role can read. | The audit period. |
| Trace | OpenTelemetry spans with `gen_ai.*` attributes. Metadata only. | Collector access. | The trace backend period. |

The model run record is on by default (user decision, December 23, 2026). It
is the record that lets a reviewer trace an output error or an incident back to
the exact model input and output. The record holds the same data categories as
the source evidence (for example CUI), so store it inside the authorization
boundary. A deployment can turn it off only when its data owner records that
decision. When it is off, the audit record keeps the SHA-256 hash of each input
and output so that a reviewer can match a stored artifact to the call that made
it. Do not keep full text in workflow state, checkpoints or caches as a
substitute for the model run record: those stores do not have its protection or
retention.

## Required events

| Event | Record types | Trigger |
| --- | --- | --- |
| Run start and run end | Audit, operational, trace | An agent run, a generation job or a chat turn starts or ends. Include the outcome. |
| Model call | Operational, trace; audit for calls that change saved content or a decision | Each request to a model endpoint, including helper calls (rerank, repair, compaction). |
| Tool call | Audit, operational, trace | Each tool or external-system call that an agent requests, including denied calls. |
| Retrieval | Operational, trace | Each retrieval that supplies model context. |
| Guard verdict | Audit for flags and failures; operational for passes | Each input screen and each output check. |
| Human approval, rejection or override | Audit | A person approves, rejects or edits an agent proposal or action. |
| Limit breach | Audit, operational, alert | A model call limit, token budget, rate limit, turn limit or time limit stops or reduces a run. |
| Model or prompt change | Audit | A deployment changes a model ID, a prompt template version or a guard setting. |
| Logging failure | Alert, operational | A write to the audit record or the model run record fails (AU-5). |
| Heartbeat | Operational, alert when absent | Each service emits a heartbeat line at a fixed interval. |

## Required fields

All records:

- UTC timestamp in RFC 3339 format with milliseconds, from a synchronized clock.
- `run_id`, `trace_id` and `span_id`. Propagate them from the web request
  through the queue and the worker to each model and tool call.
- `actor` (user or service identity), `tenant` or workspace, and `trigger`
  (user action, schedule, queue job).
- `event_type`, `outcome` and `component`.

Model call, in addition:

- `gen_ai.operation.name`, `gen_ai.provider.name`, `gen_ai.request.model` and
  `gen_ai.response.model`. Use the deployment target ID (Bedrock model or
  inference profile ID, Azure OpenAI deployment name, local model name).
- Prompt template ID and the hash of its version.
- Request parameters: temperature, maximum output tokens, thinking setting.
- `gen_ai.usage.input_tokens`, `gen_ai.usage.output_tokens`, latency in
  milliseconds, `gen_ai.response.finish_reasons`, retry count and error class.
- SHA-256 of the serialized input and of the output.

Tool call, in addition:

- Tool name, operation class (read, write, external), and the policy decision
  with the policy version.
- SHA-256 of the arguments and a redacted argument summary.
- Approval ID when the action required approval.
- Result status, result size and latency.

Retrieval, in addition:

- SHA-256 of the query, the source and chunk IDs that the retrieval returned,
  and the source IDs that the output cites.

Guard verdict, in addition:

- Guard name and version, the checked input or output reference, the verdict
  and the score. For output checks, include the schema, grounding or citation
  result and the repair attempt count.

## Untrusted input screening

Screen untrusted content before it goes into model context: uploaded
documents, evidence, alert payloads, log data, retrieved text and tool output.
Use a classifier that the deployment approves and that meets the US-made rule.
Run it in the authorization boundary. A self-hosted classifier is a local model:
get explicit approval before you download or run it.

By default, the screen detects, logs and flags. It does not block. The flag
shows in the run record and in the reviewer's view. An app can block only when
its contract says so. A screen failure or timeout is a flagged verdict, not a
pass.

## Redaction

- Do not log secrets, tokens, credentials, signed URLs or authorization headers.
- Do not log raw exception text from authentication, identity, model or tool
  code. Log the exception class, a fixed safe message and an error ID. Keep the
  stack trace only in a restricted record, or keep it after a redaction filter.
- Do not log prompt, response, evidence or tool-output text in the operational
  log or in traces. Use the model run record.
- Apply a redaction filter at the log handler as a second control. Do not use
  it as the only control.

## Protection and alerts

- Write audit records append-only. Detect tampering with a hash chain or
  periodic anchors. Give the app no update or delete path.
- Send an alert when an audit write fails. Decide in the app contract whether
  the failed action stops or continues (AU-5).
- Send an alert when heartbeat lines stop. Configure the alert in each
  supported log system: CloudWatch, Azure Log Analytics or the site log system.
- A failure to export telemetry must not stop the application. A failure to
  write a required audit record follows the AU-5 decision.

## Verification

Each app must have tests for:

- Each required event: the event is written with the required fields.
- Correlation: one `run_id` and `trace_id` from the web request to the model
  and tool calls in the worker.
- Redaction: a secret, a token and an exception message do not appear in the
  operational log or in traces.
- Content: the full text appears only in the model run record, and the app
  role can insert but cannot read, update or delete it. With the record turned
  off, no prompt or response text appears in any record.
- Protection: the app has no update or delete path for audit records, and the
  tamper check detects a changed record.
- Failure: an audit write failure sends an alert, and a telemetry export
  failure does not stop a run.
- Guard: a flagged input is logged and shown, and a screen timeout is flagged.

## Application logging contract

Each application records:

- The event catalog with the record types for each event.
- Retention for each record type and where the deployment configures it.
- The model run record setting for each deployment path, and its approval.
- The guard classifier, its version and its timeout.
- The alert destinations for each deployment path.
- The AU-5 decision for each event type.
