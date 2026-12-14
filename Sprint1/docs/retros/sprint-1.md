# Sprint 1 | Technical retrospective

Hina Asif Mughal  /  F2023266385 · 16 points planned

Based on local verification on 14 December 2026. Course review and awarded points are separate.

## What worked

The ten-thread daemon returned a socket decision and drained its logger. The protected run issued exactly one grant for each slot.

## Limitation

The command line has no persistent booking history. It operates on the supplied snapshot.

## Next change

Use a database transaction to protect the full read, decision and write sequence.

## Follow-up

The initial sprint defines the protocol used by later work.
