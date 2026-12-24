# CampusBook / Sprint 4 file guide

86 files. Start with the sprint PDF. Read core/main.cpp before the other C++ files.

| Path | Purpose |
|---|---|
| [.dockerignore](.dockerignore) | Excludes Git metadata, course documents, tests, local dependencies, compiled output and environment files from the root Docker build context. It applies to the backend image build. |
| [.gitattributes](.gitattributes) | Tells Git to use LF line endings for text so Linux shell scripts work after checkout. It marks PNG images and Word files as binary. |
| [.github/README.md](.github/README.md) | Explains where the workflows live, what each checks and where to find the real CI result after pushing. |
| [.github/workflows/core.yml](.github/workflows/core.yml) | A GitHub Actions workflow triggered on pushes and pull requests. It builds and tests the C++ core on Ubuntu and checks that the 500-request comparison yields 480 duplicates in unsafe mode and zero in safe mode. |
| [.github/workflows/stack.yml](.github/workflows/stack.yml) | A second workflow that builds and starts the Compose services, runs the integration tests, prints service logs on failure and removes the workflow’s test containers and volumes afterward. |
| [.gitignore](.gitignore) | Tells Git to ignore generated executables, logs, Python caches, virtual environments, local environment files and common desktop metadata. |
| [DEMO.mp4](DEMO.mp4) | Short local screen recording of booking and lock behavior. |
| [FILES.md](FILES.md) | This folder-specific inventory. |
| [LICENSE](LICENSE) | The MIT licence for this project. It records the permissions, redistribution conditions and warranty terms. |
| [README.md](README.md) | Start here for requirements, accounts, attribution and review links. |
| [RUN.cmd](RUN.cmd) | Windows launcher. Checks Docker and starts the local demonstration. |
| [RUN.sh](RUN.sh) | Linux launcher. Executes the sprint checks from the extracted directory. |
| [SPRINT-4.pdf](SPRINT-4.pdf) | Illustrated review with tasks, run steps and screenshots. |
| [STOP.cmd](STOP.cmd) | Stops the web stack but keeps database volumes. |
| [SUBMISSION.md](SUBMISSION.md) | LMS and GitHub steps, plus unresolved evidence. |
| [backend/Dockerfile](backend/Dockerfile) | Builds the Python app image. It installs the requirements, copies the backend, database scripts and frontend, then starts Uvicorn on port 8080 as the app user. |
| [backend/README.md](backend/README.md) | The folder manual for the API, configuration, files and OpenAPI interface. Use it when starting the supporting web demo or troubleshooting the API. |
| [backend/core_client.py](backend/core_client.py) | The API’s Unix-socket client. It converts selected resource IDs into a bit mask and sends a newline-terminated `CHECK` request with maximum claims and current allocations. It waits up to 2.5 seconds for a recognized response and reports unavailable or invalid core responses to the API. |
| [backend/main.py](backend/main.py) | The FastAPI entry point and web application routes. It checks input and session cookies, handles the calendar and booking lifecycle, and calls the core for each proposed allocation inside a database transaction. It manages cancellation, waitlist promotion, administrator approval and notices, and serves the static frontend files. |
| [backend/requirements.txt](backend/requirements.txt) | Lists FastAPI, Uvicorn and Psycopg with its binary extension. The app’s Docker build installs the versions specified here. |
| [backend/security.py](backend/security.py) | Password and session-token hashing. It uses a random salt and PBKDF2-HMAC-SHA256 for password hashes and a constant-time comparison when checking them. It hashes the session token before the API stores or looks it up. |
| [backend/store.py](backend/store.py) | The PostgreSQL helper layer. It opens connections, runs the schema and seed SQL on startup, configures demo accounts, reads active bookings, and inserts holds. Its transaction lock is keyed by day and hour so another API request cannot modify the same slot between the database read, C++ decision and database write. |
| [compose.yaml](compose.yaml) | Starts the `db`, `core` and `app` services. The app waits for healthy database and core services. The app shares the core’s Unix-socket directory and connects to the database over the Compose network. Named volumes hold database state and logs. The web port binds to localhost by default. |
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
| [database/README.md](database/README.md) | The folder manual for the tables, resource IDs, initialization and a command for inspecting the local database. |
| [database/schema.sql](database/schema.sql) | Defines the PostgreSQL tables at startup. Users and sessions support sign-in. Resources define bookable items. Bookings track status and maximum claims. Booking items connect reservations to resources. Slot allocations represent active exclusive holds. Notices store announcements. A primary key on slot date, hour and resource blocks duplicate holds. |
| [database/seed.sql](database/seed.sql) | Inserts the initial six lab, projector and equipment records and two announcements. Resource IDs match the six bits used in C++. The inserts skip existing IDs or notice titles, so startup can rerun the script. |
| [docs/BACKLOG.md](docs/BACKLOG.md) | Sixteen stories assigned across four sprints. Each has acceptance criteria and estimated points for the student’s project board. |
| [docs/DECISIONS.md](docs/DECISIONS.md) | The design rationale. Read it to answer why the project uses a Unix socket, fixed lock ordering, a database transaction and a separate controlled race experiment. |
| [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md) | The small reference for the web interface’s colors, layout, navigation and responsive rules. Use it if editing the frontend. |
| [docs/FINAL-REPORT.md](docs/FINAL-REPORT.md) | The short project report. It describes the system, explains the controlled race experiment and points to the results and reproduction steps. |
| [docs/evidence/README.md](docs/evidence/README.md) | Indexes local verification results and captures. |
| [docs/evidence/core.txt](docs/evidence/core.txt) | Standalone Sprint 1 Linux output for the shared core. |
| [docs/evidence/run.txt](docs/evidence/run.txt) | Linux launcher results after container setup. |
| [docs/proposal.md](docs/proposal.md) | The course proposal. It states the problem, solo scope, chosen OS concepts, architecture, risks and Sprint 1 plan. |
| [docs/retros/sprint-1.md](docs/retros/sprint-1.md) | The technical retrospective for the C++ core and concurrency demo review. Fill it after Sprint 1 to record points, outcomes and a change for Sprint 2. |
| [docs/retros/sprint-2.md](docs/retros/sprint-2.md) | The technical retrospective for the API, daemon and database handoff. Record what worked, what failed and whether Sprint 1’s improvement was applied. |
| [docs/retros/sprint-3.md](docs/retros/sprint-3.md) | The technical retrospective for the browser workflows and clean Compose setup. Capture what the review revealed and the adjustment for Sprint 4. |
| [docs/retros/sprint-4.md](docs/retros/sprint-4.md) | The technical retrospective for deployment, benchmarking and viva. Record the final review outcomes and a concrete improvement for future work. |
| [docs/screenshots/approved.png](docs/screenshots/approved.png) | Local capture of approved. See docs/evidence for context. |
| [docs/screenshots/calendar.png](docs/screenshots/calendar.png) | Local capture of calendar. See docs/evidence for context. |
| [docs/screenshots/history.png](docs/screenshots/history.png) | Local capture of history. See docs/evidence for context. |
| [docs/screenshots/integration.png](docs/screenshots/integration.png) | Local capture of integration. See docs/evidence for context. |
| [docs/screenshots/mobile.png](docs/screenshots/mobile.png) | Local capture of mobile. See docs/evidence for context. |
| [docs/screenshots/notices.png](docs/screenshots/notices.png) | Local capture of notices. See docs/evidence for context. |
| [docs/screenshots/race.png](docs/screenshots/race.png) | Local capture of race. See docs/evidence for context. |
| [docs/screenshots/terminal.png](docs/screenshots/terminal.png) | Local capture of terminal. See docs/evidence for context. |
| [docs/sprint-1/ASSIGNMENTS.md](docs/sprint-1/ASSIGNMENTS.md) | The single-student task allocation and evidence sheet. It assigns the core build, race demo, resource safety checks, daemon and CI work to the solo student. Add actual issue and commit links. |
| [docs/sprint-1/GITHUB-SUBMISSION.md](docs/sprint-1/GITHUB-SUBMISSION.md) | The Sprint 1 repository, milestone, CI, tag and submission checklist. |
| [docs/sprint-1/PROTOCOL.md](docs/sprint-1/PROTOCOL.md) | The exact `PING` and `CHECK` wire format, resource bit positions, response definitions, an unsafe claim example and a live socket example. Use it with `core/samples.txt`. |
| [docs/sprint-1/README.md](docs/sprint-1/README.md) | The operating systems sprint manual. It lists the first submission files, demonstrates the core and explains how to present threads, sample input and the race results. |
| [docs/sprint-1/SOLO-PLANNING-MINUTES.md](docs/sprint-1/SOLO-PLANNING-MINUTES.md) | Solo planning record based on the backlog, implementation and test results. |
| [docs/sprint-1/TASKS.md](docs/sprint-1/TASKS.md) | Assigned user stories, estimates and acceptance criteria. |
| [docs/sprint-2/README.md](docs/sprint-2/README.md) | The API and database review manual. It lists endpoints, walks through a reservation transaction and shows how to inspect the database and C++ log. |
| [docs/sprint-2/TASKS.md](docs/sprint-2/TASKS.md) | Assigned user stories, estimates and acceptance criteria. |
| [docs/sprint-3/README.md](docs/sprint-3/README.md) | The application review manual. It describes student and administrator walkthroughs and the desktop, mobile and integration checks. |
| [docs/sprint-3/TASKS.md](docs/sprint-3/TASKS.md) | Assigned user stories, estimates and acceptance criteria. |
| [docs/sprint-4/README.md](docs/sprint-4/README.md) | The release manual. It covers Linux hosting, HTTPS, measurement on the deployment host, the final demo schedule and the release evidence to record. |
| [docs/sprint-4/TASKS.md](docs/sprint-4/TASKS.md) | Assigned user stories, estimates and acceptance criteria. |
| [docs/sprint-4/VIVA.md](docs/sprint-4/VIVA.md) | Viva questions, answers and a practice change. Start with threads, deadlock avoidance, the Banker’s check, condition variables and the logger. |
| [frontend/README.md](frontend/README.md) | The folder manual for running and navigating the browser interface. It connects the screens to the Sprint 3 walkthrough. |
| [frontend/app.js](frontend/app.js) | The browser behavior. It uses `fetch` to call the API, checks the session and draws the current screen. It handles date and resource selection, booking and cancellation, notices, and admin decisions. The URL fragment selects the screen, and the script renders loading, empty and error states. |
| [frontend/index.html](frontend/index.html) | The browser’s starting document. It supplies the page title, main navigation, sign-out control and page content area, and loads the CSS and JavaScript module. |
| [frontend/styles.css](frontend/styles.css) | The visual rules for the shell, forms, resource cards, buttons, links and tables. At smaller widths the panels stack, and wide tables can scroll inside their section. |
| [tests/README.md](tests/README.md) | Explains how to run the suite against a local test stack and what activity it creates in the test database. |
| [tests/test_api.py](tests/test_api.py) | Five integration tests that call a running app through HTTP. They check authentication, validation, concurrent booking and waitlist promotion, Banker rejection and administrator approval, and notice creation. The test client keeps cookies and uses a separate session for each role. |

## Original screenshots

- [approved.png](screenshotsasproof/approved.png) · Same PNG as docs/screenshots/approved.png.
- [calendar.png](screenshotsasproof/calendar.png) · Same PNG as docs/screenshots/calendar.png.
- [history.png](screenshotsasproof/history.png) · Same PNG as docs/screenshots/history.png.
- [integration.png](screenshotsasproof/integration.png) · Same PNG as docs/screenshots/integration.png.
- [mobile.png](screenshotsasproof/mobile.png) · Same PNG as docs/screenshots/mobile.png.
- [notices.png](screenshotsasproof/notices.png) · Same PNG as docs/screenshots/notices.png.
- [race.png](screenshotsasproof/race.png) · Same PNG as docs/screenshots/race.png.
- [terminal.png](screenshotsasproof/terminal.png) · Same PNG as docs/screenshots/terminal.png.
