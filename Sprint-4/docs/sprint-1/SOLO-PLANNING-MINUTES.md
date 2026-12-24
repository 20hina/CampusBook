# Sprint 1 | Solo planning record

Hina Asif Mughal  /  F2023266385 · CC323L · P7

Compiled on 14 December 2026 from the project plan, implementation and test evidence. No separate student meeting was documented.

## Scope and responsibility

Hina Asif Mughal is the sole assigned owner of CB-01 through CB-04. The first milestone isolates the Linux engine from the web stack so the concurrency mechanism can be inspected directly.

## Resource model

A request names physical resources and maximum demand by type. The daemon acquires locks by ascending resource ID. The Banker test rejects an allocation if the remaining requests cannot finish in any safe order.

## Test strategy

Use the same 20 slots and 500 request threads in both modes. Force all unprotected reads to happen before writes. In the protected version, keep the availability check and the claim under one mutex.

## Review evidence

Inspect the Linux process, worker threads and socket reply. Compare BUSY with UNSAFE, then examine the logger after shutdown and the memory report for the sample checker.

## Constraint and next step

The terminal checker accepts a snapshot. Sprint 2 adds a transaction around the snapshot, the daemon decision and the durable write so competing clients cannot commit stale decisions.

[Task allocation](ASSIGNMENTS.md)
