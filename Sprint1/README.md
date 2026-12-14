# CampusBook | Sprint 1 | Linux booking engine

CampusBook lets students and lab staff reserve equipment and rooms without overlapping assigned slots.

**CC323L / P7** · Hina Asif Mughal  /  F2023266385 · Target tag `v0.1`  
[Screenshot folder](screenshotsasproof/) · [File guide](FILES.md) · [Read the illustrated report](SPRINT-1.pdf) · [Review steps](docs/sprint-1/README.md) · [Tasks](docs/sprint-1/TASKS.md) · [Evidence](docs/evidence/README.md)

[Solo planning record](docs/sprint-1/SOLO-PLANNING-MINUTES.md) · [Assignments](docs/sprint-1/ASSIGNMENTS.md) · [GitHub submission](docs/sprint-1/GITHUB-SUBMISSION.md) · [Proposal](docs/proposal.md) · [Backlog](docs/BACKLOG.md)

![Sprint 1 local verification](docs/screenshots/terminal.png)

## Features

Compile the POSIX engine, inspect the daemon and compare locking modes.

## How the OS core works

The daemon uses socket, bind, listen and accept. Eight POSIX workers consume queued connections while a detached logger records results. Workers lock physical resources in ascending order. The Banker test simulates completion using each outstanding maximum claim. See the [C++ file guide](core/README.md) and [sample protocol](docs/sprint-1/PROTOCOL.md).

## Architecture

```text
Linux terminal  ->  Unix socket  ->  worker queue  ->  ordered locks  ->  Banker check  ->  logger
```

## Results

Local Linux verification only. See [outputs and screenshots](docs/evidence/README.md). The controlled 500-thread experiment uses 20 test slots. The unlocked check permits 480 duplicate grants and a mutex across check and claim reduces that count to zero. This is a thread simulation, separate from HTTP traffic.

## Run it locally

Extract this folder first. Windows: start Docker Desktop in Linux container mode and double-click RUN.cmd. Internet is needed to build images the first time. No other sprint folder is needed.

Linux with make, g++ and Python 3: run `sh RUN.sh`. Install Valgrind for memory checks. With Docker Compose v2 use `docker compose run --build --rm demo`.



## Tech stack

C++17, Make, Linux, POSIX threads, Docker Compose and GitHub Actions.  

## Team

Hina Asif Mughal owns the [solo sprint plan](docs/sprint-1/TASKS.md). Course contributions require separate verification. See [submission steps](SUBMISSION.md).

## AI usage

OpenAI Codex generated and adapted the implementation, tests, launchers, documentation and local demonstration material. The implementation builds on an earlier CampusBook version. Disclose prior work and follow instructor guidance on reuse and solo assessment. The student must be able to explain and modify the code.

## Licence

[MIT](LICENSE)
