# Local evidence | Sprint 2

14 December 2026 · x86-64 Linux virtual machine · independent sprint folder. [Launcher output](run.txt) includes the terminal results after image setup. The terminal images are direct Linux XTerm captures. Logs and screenshots come from separate local runs. Repeating the tests changes row IDs, timings and Linux thread IDs.

Docker Compose started separate database, core and app services. All five integration tests passed. [Standalone core results](core.txt) and terminal.png are from Sprint 1 using the same C++ source.
Stopping the core yielded HTTP 503 on the health route. The services were restored afterward.

## Captures

![api](../../screenshotsasproof/api.png)

![integration](../../screenshotsasproof/integration.png)

![terminal](../../screenshotsasproof/terminal.png)
