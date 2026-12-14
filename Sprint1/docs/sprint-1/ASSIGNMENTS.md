# Sprint 1 task assignment and contribution record

**Owner for every task:** Hina Asif Mughal (solo)  
**Sprint goal:** A standalone Linux C++ core with repeatable concurrency evidence.

| Story | Assigned work | Acceptance evidence | Points | Technical evidence |
|---|---|---|---:|---|
| CB-01 | Define protocol, add CLI and Makefile, prepare sample input and validate bad input | Clean build, five sample outcomes, invalid-input exits | 3 | [main.cpp](../../core/main.cpp) |
| CB-02 | Create the 500-thread comparison, collect terminal results and explain the race | Same 20 slots in both runs, counts and duplicate grants shown | 5 | [demo.cpp](../../core/demo.cpp) |
| CB-03 | Implement ascending resource-lock order and Banker safety-sequence evaluation | Busy, unsafe and safe bundles demonstrated separately | 5 | [booking.cpp](../../core/booking.cpp) |
| CB-04 | Implement POSIX daemon workers, condition-variable queue and detached logger. Add GitHub Actions. | Workers visible in Linux, orderly shutdown, action log, CI status | 3 | [daemon.cpp](../../core/daemon.cpp) |

**Planned effort** · 16 points. Hina also owns the proposal, backlog and review documentation. This is task allocation. The course repository history establishes personal contributions.
