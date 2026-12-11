---
name: review-reliability-performance
description: "Review resilience, failure handling, efficiency, scaling, retries, integrations, and hot paths. Use when reviewing timeouts, retries, error handling, external calls, concurrency, or performance-sensitive code."
---
# Review Reliability And Performance

For overlapping completions, resource ownership, observability, or failure isolation, read the matching section of [reliability guidance](../engineering-guidance/references/reliability-and-performance.md). When implementation is requested, repair demonstrated failures with focused lifecycle and recovery verification.

Use this skill for resilience, scaling, and performance-focused review.

For production HTTP quotas, readiness, or resource bounds review, read [API abuse and exposure](../engineering-guidance/references/api-abuse-and-exposure.md) for the applicable controls and project checkpoints. Apply its production scope and distinguish source/template findings from live deployment evidence.

## Reliability Checks

- missing timeouts
- bad retries
- missing backoff
- weak partial-failure handling
- crash-on-malformed-input behavior
- missing degradation or recovery behavior
- poor failure observability
- retry amplification
- non-idempotent replay-prone operations

## Performance Checks

- unbounded reads
- unbounded concurrency
- repeated expensive work
- excessive copies or allocations
- blocking I/O on hot paths
- chatty network behavior
- missing batching
- missing pagination
- inefficient serialization
- avoidable memory growth

## Output

Return:
1. Reliability findings
2. Performance findings
3. Expected failure or scaling symptom
4. Concrete remediation
5. Priority order