# Local evidence | Sprint 4

14 December 2026 · x86-64 Linux virtual machine · independent sprint folder. [Launcher output](run.txt) includes the terminal results after image setup. The terminal images are direct Linux XTerm captures. Logs, screenshots and the video come from separate local runs. Repeating the tests changes row IDs, timings and Linux thread IDs.

Docker Compose started separate database, core and app services. All five integration tests passed. [Standalone core results](core.txt) and terminal.png are from Sprint 1 using the same C++ source.
Chrome exercised a bundled booking, cancellation, restricted lab request, phone-width admin approval and a notice.

## Controlled local comparison

```text
mode=unsafe requests=500 slots=20 granted=500 busy=0 occupied=20 duplicate_grants=480 elapsed_ms=246
mode=safe requests=500 slots=20 granted=20 busy=480 occupied=20 duplicate_grants=0 elapsed_ms=67
```

500 request threads share 20 slots. A barrier forces the unsafe interleaving. A per-slot mutex protects both steps in the safe run. These are local results. Public host measurements are still required for the final review.

## Captures

![approved](../../screenshotsasproof/approved.png)

![calendar](../../screenshotsasproof/calendar.png)

![history](../../screenshotsasproof/history.png)

![integration](../../screenshotsasproof/integration.png)

![mobile](../../screenshotsasproof/mobile.png)

![notices](../../screenshotsasproof/notices.png)

![race](../../screenshotsasproof/race.png)

![terminal](../../screenshotsasproof/terminal.png)
