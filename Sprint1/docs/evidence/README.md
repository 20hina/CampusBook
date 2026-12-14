# Local evidence | Sprint 1

14 December 2026 · x86-64 Linux virtual machine · independent sprint folder. [Launcher output](run.txt) includes the terminal results after image setup. The terminal images are direct Linux XTerm captures. Logs and screenshots come from separate local runs. Repeating the tests changes row IDs, timings and Linux thread IDs.

Native Alpine Linux and [Ubuntu container](docker.txt) runs checked the CLI, socket, daemon shutdown, student simulation, two race modes and two Valgrind cases.

## Controlled local comparison

```text
mode=unsafe requests=500 slots=20 granted=500 busy=0 occupied=20 duplicate_grants=480 elapsed_ms=61
mode=safe requests=500 slots=20 granted=20 busy=480 occupied=20 duplicate_grants=0 elapsed_ms=52
```

500 request threads share 20 slots. A barrier forces the unsafe interleaving. A per-slot mutex protects both steps in the safe run. These are local results. Public host measurements are still required for the final review.

## Captures

![memory](../../screenshotsasproof/memory.png)

![terminal](../../screenshotsasproof/terminal.png)
