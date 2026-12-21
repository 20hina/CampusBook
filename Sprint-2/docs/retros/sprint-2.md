# Sprint 2 | Technical retrospective

Hina Asif Mughal  /  F2023266385 · 18 points planned

Based on local verification on 14 December 2026. Course review and awarded points are separate.

## What worked

Five API tests passed. Stopping the daemon produced HTTP 503 on the health route.

## Limitation

An unavailable core blocks new decisions. Timed socket calls bound the wait but do not restore service.

## Next change

Show booking states and failures in the browser, with a way to retry.

## Follow-up

PostgreSQL now holds the slot lock across each booking transaction.
