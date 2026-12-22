# ATO Runtime and Deployment Contract

Apply only when working in the ai-enabled-ato repository or a documented successor that uses `ATO_TECHNICAL_SPEC.md` and the ATO runtime contract. Resolve all paths below against that repository. These constraints do not apply to unrelated projects.

- Follow `ATO_TECHNICAL_SPEC.md` Section 31, then `docs/requirements/traceability.yaml` and `docs/requirements/hard-stops.yaml`. Product-plan documents do not override them.
- Keep non-secret runtime settings in the schema-validated JSON selected by `ATO_RUNTIME_CONFIG_PATH` or `--config`. Do not introduce `config.env` or per-setting environment overrides.
- Keep secret bytes outside JSON. JSON may contain only credential references; `ATO_DATABASE_DSN_FILE` is a development/migration bootstrap exception.
- Use explicit capability flags with fail-fast dependency validation. Do not add capability bundles or presets until at least three real optional capabilities need them and precedence/migration rules are approved.
- Treat code, schemas, examples, Compose, RHEL 9 Quadlet/systemd, and nginx assets, install/smoke scripts, operator docs, traceability, and deployment-contract tests as one runtime contract. Change them together when a value or behavior changes.
- Add process-specific configuration and credentials only when that process exists. Apply least privilege: root-owned application code, narrow writable paths, and only the credentials each process consumes.
- Never overwrite live customer configuration or credentials. Ship placeholder deployment files inactive and require explicit migration, start, and smoke actions.
- Keep `/health/ready` deterministic and free of model calls. For production `/health/live` and `/health/ready`, apply the installed global engineering guidance for API abuse and exposure, including edge/app quotas and whole-request health behavior. Identify the affected deployment paths in the current `deployment/README.md`. For Compose, check the service and migration lifecycle. For dedicated RHEL 9, check the Podman/Quadlet installer, systemd service and credentials, and its migration lifecycle. Contract tests do not establish live qualification of either path, PostgreSQL, TLS, backup, or recovery.
- Do not add worker, portal, timer, model-hosting, or active proxy assets before the corresponding runtime and acceptance tests exist.
- Use `docs/CONFIGURATION.md`, `deployment/README.md`, and `docs/OPERATIONS_AND_RECOVERY.md` for the detailed operator contract.
