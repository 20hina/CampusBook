# CampusBook / Sprint 1 file guide

44 files. Start with the sprint PDF. Read core/main.cpp before the other C++ files.

| Path | Purpose |
|---|---|
| [.dockerignore](.dockerignore) | Excludes Git metadata, course documents, tests, local dependencies, compiled output and environment files from the root Docker build context. It applies to the backend image build. |
| [.gitattributes](.gitattributes) | Tells Git to use LF line endings for text so Linux shell scripts work after checkout. It marks PNG images and Word files as binary. |
| [.github/README.md](.github/README.md) | Explains where the workflows live, what each checks and where to find the real CI result after pushing. |
| [.github/workflows/core.yml](.github/workflows/core.yml) | A GitHub Actions workflow triggered on pushes and pull requests. It builds and tests the C++ core on Ubuntu and checks that the 500-request comparison yields 480 duplicates in unsafe mode and zero in safe mode. |
| [.gitignore](.gitignore) | Tells Git to ignore generated executables, logs, Python caches, virtual environments, local environment files and common desktop metadata. |
| [Demo.Dockerfile](Demo.Dockerfile) | Builds the standalone Ubuntu OS lab with Make, Python and Valgrind. |
| [FILES.md](FILES.md) | This folder-specific inventory. |
| [LICENSE](LICENSE) | The MIT licence for this project. It records the permissions, redistribution conditions and warranty terms. |
| [README.md](README.md) | Start here for requirements, accounts, attribution and review links. |
| [RUN.cmd](RUN.cmd) | Windows launcher. Checks Docker and starts the local demonstration. |
| [RUN.sh](RUN.sh) | Linux launcher. Executes the sprint checks from the extracted directory. |
| [SPRINT-1.pdf](SPRINT-1.pdf) | Illustrated review with tasks, run steps and screenshots. |
| [SUBMISSION.md](SUBMISSION.md) | LMS and GitHub steps, plus unresolved evidence. |
| [compose.yaml](compose.yaml) | Builds and runs the standalone terminal demo service. |
| [core/.dockerignore](core/.dockerignore) | Excludes a locally compiled `campusbook` executable and log files from the core image build context. The Docker image builds its own Linux executable from source. |
| [core/Dockerfile](core/Dockerfile) | Builds the C++ core with g++ and Make on Ubuntu 24.04, then copies the resulting binary into a separate Ubuntu runtime image. Its startup command runs the daemon with the container’s shared socket and action log paths. |
| [core/Makefile](core/Makefile) | Builds `core/campusbook` from the four C++ source files with C++17 and `-pthread`. The default target builds, `test` invokes `test.sh` and `clean` removes the compiled executable. |
| [core/README.md](core/README.md) | The quick reference for this folder. It lists the build, test and demo commands and links to the protocol and Sprint 1 manual. |
| [core/booking.cpp](core/booking.cpp) | The booking decision logic. It parses the requested resources, the stated maximum per type and the current bookings. It locks involved resources in ascending ID order. An overlapping physical resource returns `BUSY`. For a free bundle, it simulates a Banker’s safe sequence by testing whether each booking can finish with the available resource counts plus resources released by earlier completions. |
| [core/booking.hpp](core/booking.hpp) | The public declaration of `BookingEngine` and its fixed catalogue. The six physical resources are represented by six bits across three types. The class owns one mutex per physical resource and exposes `handle` to both the server and the terminal checker. |
| [core/daemon.cpp](core/daemon.cpp) | The Linux server and logger. `serve` binds a Unix domain socket, installs stop handlers and starts eight worker threads. The listener places accepted client descriptors in the queue. A worker receives a bounded request line, calls the booking engine, replies and closes the connection. The detached logger writes queued decisions to disk. Shutdown drains the workers and waits for the logger to finish writing. |
| [core/demo.cpp](core/demo.cpp) | The two OS simulations. `run_race` creates pthreads and releases them through a start gate to compete for 20 slots. Unsafe mode forces overlapping availability reads with a second gate, then allows competing writes. Safe mode holds a per-slot mutex across the check and write. `run_students` starts student threads that read or submit posts and a worker that consumes queued posts. It joins the students, closes the queue and joins the worker. |
| [core/main.cpp](core/main.cpp) | The program entry point. It checks command-line arguments and dispatches to `--check` for stdin protocol requests, `--students` for the noticeboard, `--race` for the mutex experiment, and `--serve` for the Unix-socket daemon. Errors are printed to stderr and return a nonzero exit status. |
| [core/runtime.hpp](core/runtime.hpp) | The shared Pthreads error helpers and bounded `Queue<T>`. The queue’s mutex guards its contents and closed flag. A condition variable puts an idle consumer to sleep until work arrives or the queue closes. The daemon uses it for client connections and log messages. The student simulation uses it for notice posts. |
| [core/samples.txt](core/samples.txt) | Five input lines for `core/campusbook --check < core/samples.txt`. They exercise the health response, a grant, a physical resource conflict, an unsafe maximum claim and a safe claim. Their expected responses are `OK`, `GRANTED`, `BUSY`, `UNSAFE` and `GRANTED`. |
| [core/show-os.sh](core/show-os.sh) | The one-command Linux demonstration. It builds the executable, starts a temporary daemon, reads its kernel thread IDs from `/proc`, optionally uses Python 3 to send a `CHECK` request, and stops the daemon to show that the logger flushed. It then runs the terminal samples and compares the two 500-request modes. A cleanup handler removes the temporary socket, logs and directory. |
| [core/test.sh](core/test.sh) | The standalone core checks called by `make -C core test`. It compares the five sample replies, rejects malformed or empty input and an invalid thread count, checks smaller 40-thread race runs, and starts the student simulation. |
| [docs/BACKLOG.md](docs/BACKLOG.md) | Sixteen stories assigned across four sprints. Each has acceptance criteria and estimated points for the student’s project board. |
| [docs/DECISIONS.md](docs/DECISIONS.md) | The design rationale. Read it to answer why the project uses a Unix socket, fixed lock ordering, a database transaction and a separate controlled race experiment. |
| [docs/evidence/README.md](docs/evidence/README.md) | Indexes local verification results and captures. |
| [docs/evidence/docker.txt](docs/evidence/docker.txt) | Ubuntu Compose demo output, including memory checks. |
| [docs/evidence/run.txt](docs/evidence/run.txt) | Linux launcher results after container setup. |
| [docs/proposal.md](docs/proposal.md) | The course proposal. It states the problem, solo scope, chosen OS concepts, architecture, risks and Sprint 1 plan. |
| [docs/retros/sprint-1.md](docs/retros/sprint-1.md) | The technical retrospective for the C++ core and concurrency demo review. Fill it after Sprint 1 to record points, outcomes and a change for Sprint 2. |
| [docs/screenshots/memory.png](docs/screenshots/memory.png) | Local capture of memory. See docs/evidence for context. |
| [docs/screenshots/terminal.png](docs/screenshots/terminal.png) | Local capture of terminal. See docs/evidence for context. |
| [docs/sprint-1/ASSIGNMENTS.md](docs/sprint-1/ASSIGNMENTS.md) | The single-student task allocation and evidence sheet. It assigns the core build, race demo, resource safety checks, daemon and CI work to the solo student. Add actual issue and commit links. |
| [docs/sprint-1/GITHUB-SUBMISSION.md](docs/sprint-1/GITHUB-SUBMISSION.md) | The Sprint 1 repository, milestone, CI, tag and submission checklist. |
| [docs/sprint-1/PROTOCOL.md](docs/sprint-1/PROTOCOL.md) | The exact `PING` and `CHECK` wire format, resource bit positions, response definitions, an unsafe claim example and a live socket example. Use it with `core/samples.txt`. |
| [docs/sprint-1/README.md](docs/sprint-1/README.md) | The operating systems sprint manual. It lists the first submission files, demonstrates the core and explains how to present threads, sample input and the race results. |
| [docs/sprint-1/SOLO-PLANNING-MINUTES.md](docs/sprint-1/SOLO-PLANNING-MINUTES.md) | Solo planning record based on the backlog, implementation and test results. |
| [docs/sprint-1/TASKS.md](docs/sprint-1/TASKS.md) | Assigned user stories, estimates and acceptance criteria. |

## Original screenshots

- [memory.png](screenshotsasproof/memory.png) · Same PNG as docs/screenshots/memory.png.
- [terminal.png](screenshotsasproof/terminal.png) · Same PNG as docs/screenshots/terminal.png.
