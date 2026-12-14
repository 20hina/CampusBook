# CampusBook

CampusBook is a prototype booking engine and operating-systems demonstration. Its C++17 core models reservations for a small catalogue of campus resources, checks whether allocations are safe, and demonstrates how synchronization prevents conflicting grants. The current repository focuses on this Linux core; the web interface, API, and database described in the project proposal are not included here.

## What it does

- Accepts booking checks for six physical resources: two labs, two projectors, and two pieces of equipment.
- Uses per-resource mutexes acquired in a consistent order to avoid lock-order deadlocks.
- Applies a Banker-style safety check to candidate and active bookings with declared maximum resource needs.
- Provides a Unix-domain-socket daemon with eight worker threads and an asynchronous decision logger.
- Includes a noticeboard producer/consumer simulation and a controlled safe-versus-unsafe race demonstration.

## Quick start

The project is in [`Sprint1/`](Sprint1/). Run the following commands from that directory.

### Linux

Requirements: Ubuntu or another Linux distribution, `g++`, `make`, and Python 3 for the optional live socket portion of the demo.

```sh
sh RUN.sh
```

To build and run the core checks directly:

```sh
make -C core
make -C core test
```

### Windows with Docker

Install Docker Desktop and start it in Linux-container mode. From the repository root, run:

```powershell
.\Sprint1\RUN.cmd
```

Alternatively, with Docker Compose v2:

```powershell
Set-Location .\Sprint1
docker compose run --build --rm demo
```

The first Docker run needs an internet connection to download the Ubuntu image and packages.

## Core commands

After building with `make -C core`, run these from `Sprint1/`:

```sh
core/campusbook --check < core/samples.txt
core/campusbook --students 6
core/campusbook --race safe 500
core/campusbook --race unsafe 500
core/campusbook --serve /tmp/campusbook.sock /tmp/campusbook.log
```

`--serve` runs the Unix-socket daemon until it is stopped. The request and response format is documented in [`Sprint1/docs/sprint-1/PROTOCOL.md`](Sprint1/docs/sprint-1/PROTOCOL.md).

## Project layout

- [`Sprint1/core/`](Sprint1/core/) — C++ booking engine, daemon, simulations, Makefile, and tests.
- [`Sprint1/docs/`](Sprint1/docs/) — proposal, technical decisions, protocol, sprint records, and local run evidence.
- [`Sprint1/README.md`](Sprint1/README.md) — sprint overview and course materials.
- [`Sprint1/FILES.md`](Sprint1/FILES.md) — detailed inventory of the project files.

## Scope and status

This repository demonstrates the standalone booking decision engine and concurrency concepts. It does not currently provide a student-facing booking website, HTTP API, PostgreSQL persistence, authentication, or a public deployment. The course proposal describes these as part of the broader product direction; do not treat them as implemented features.

## License

See [`Sprint1/LICENSE`](Sprint1/LICENSE) for the MIT License.
