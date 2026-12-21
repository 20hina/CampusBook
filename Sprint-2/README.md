# CampusBook | Sprint 2 | API and database

CampusBook lets students and lab staff reserve equipment and rooms without overlapping assigned slots.

**CC323L / P7** · Hina Asif Mughal  /  F2023266385 · Target tag `v0.2`  
[Screenshot folder](screenshotsasproof/) · [File guide](FILES.md) · [Read the illustrated report](SPRINT-2.pdf) · [Review steps](docs/sprint-2/README.md) · [Tasks](docs/sprint-2/TASKS.md) · [Evidence](docs/evidence/README.md)

![Sprint 2 local verification](docs/screenshots/integration.png)

## Features

Trace a request from FastAPI through the socket to a committed PostgreSQL row.

## How the OS core works

The daemon uses socket, bind, listen and accept. Eight POSIX workers consume queued connections while a detached logger records results. Workers lock physical resources in ascending order. The Banker test simulates completion using each outstanding maximum claim. See the [C++ file guide](core/README.md) and [sample protocol](docs/sprint-1/PROTOCOL.md).

## Architecture

```text
Swagger UI  ->  FastAPI  ->  C++ daemon over Unix socket  ->  FastAPI  ->  PostgreSQL
```

A transaction takes an advisory lock for the date and hour before reading existing holds. The daemon checks the snapshot. A unique database key also protects each physical slot.

## Results

Local Linux verification only. See [outputs and screenshots](docs/evidence/README.md). The controlled 500-thread experiment uses 20 test slots. The unlocked check permits 480 duplicate grants and a mutex across check and claim reduces that count to zero. This is a thread simulation, separate from HTTP traffic.

## Run it locally

Extract this folder first. Windows: start Docker Desktop in Linux container mode and double-click RUN.cmd. Internet is needed to build images the first time. No other sprint folder is needed.

Browse http://localhost:8080/docs and use POST /api/login. The offline API schema is [openapi.json](docs/openapi.json).

Linux with Docker Compose v2: `sh RUN.sh`. For a plain start use `docker compose up -d --build --wait`. Use a fresh local demo database for tests. The launcher creates sample notices and booking history. Run `docker compose down` or STOP.cmd before switching sprint folders.

Local test accounts only: `student` / `LocalStudent!42` and `admin` / `LocalAdmin!42`. Replace all example values before hosting.

## Tech stack

C++17, Make, Linux, POSIX threads, Docker Compose and GitHub Actions. FastAPI, PostgreSQL and OpenAPI. 

## Team

Hina Asif Mughal owns the [solo sprint plan](docs/sprint-2/TASKS.md). Course contributions require separate verification. See [submission steps](SUBMISSION.md).

## AI usage

OpenAI Codex generated and adapted the implementation, tests, launchers, documentation and local demonstration material. The implementation builds on an earlier CampusBook version. Disclose prior work and follow instructor guidance on reuse and solo assessment. The student must be able to explain and modify the code.

## Licence

[MIT](LICENSE)
