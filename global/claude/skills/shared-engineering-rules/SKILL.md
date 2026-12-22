---
name: shared-engineering-rules
description: Find existing shared engineering rules and their Claude Code equivalents when a user or repository references a Cursor rule or skill.
---

# Shared engineering rules

Start with the current global Claude Code instructions and [engineering guidance](../engineering-guidance/SKILL.md).
The [shared rule library](references/rules/) contains the maintained conditional rules.
Read the applicable rule and its current engineering-guidance reference. Apply the
rule in the current task scope and follow the WSL baseline where legacy
tool-specific procedures differ.

Use these workflows when a source refers to a Cursor-specific skill.

| Source skill | Claude Code workflow |
| --- | --- |
| cursor-rules | engineering-guidance |
| cursor-aws-architecture-diagram | aws-architecture-diagram |
| cursor-babysit | pr-readiness and the WSL wait guidance |
| cursor-cloud-config | cloud-native-platform-architecture and terraform-cloud-deployment-standard |
| cursor-deploy | aws-deployment, cloud-native-platform-architecture, or terraform-cloud-deployment-standard as applicable |
| cursor-elastic-beanstalk | aws-elastic-beanstalk |
| cybersecurity-integration-policy | cybersecurity-integration-adapters and cybersecurity-approval-policy-gates |
| cybersecurity-workflow-architecture | cybersecurity-workflow-design |
| debug-python-issue | debugging-and-error-recovery |
| review-api-data-maintainability | review-api-data-distributed and review-maintainability-architecture |
| scope-and-diff-planning | requirements-shaping-and-diff-planning |
| security-code-review | review-security and the relevant language skill |
| windows-agent-shell-fallback | Use the WSL shell in this installation. Consult the original only for explicit Windows-native work. |

The [original Cursor skills](references/cursor-skills/) preserve any
tool-specific detail needed when maintaining that integration. Actions require
the current user's authorized scope.
