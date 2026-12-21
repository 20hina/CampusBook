# Sprint 1 task ownership

Hina Asif Mughal  /  F2023266385 | Solo | 16 points planned

## CB-01 / 3 points

As a student, I want to build the C++ core so I can demo it on an Ubuntu lab machine.

Owner: Hina Asif Mughal

Acceptance criterion: A clean build succeeds with Make; sample commands return the expected decisions; malformed and empty input exit cleanly.

## CB-02 / 5 points

As a resource user, I want one winner per slot so that a competing user cannot double-book it.

Owner: Hina Asif Mughal

Acceptance criterion: A 500-worker run covers 20 slots; the unsafe and safe grant counts are printed separately; safe mode has zero duplicates.

## CB-03 / 5 points

As a student needing a bundle, I want multiple resources checked together so I can rely on the full plan.

Owner: Hina Asif Mughal

Acceptance criterion: Physical lock order is fixed; valid safe bundle passes; a free physical bundle with an unsafe maximum is denied.

## CB-04 / 3 points

As a lab reviewer, I want observable worker and logger behavior so I can inspect actual thread use.

Owner: Hina Asif Mughal

Acceptance criterion: Worker threads start and terminate; queue wait is predicate-based; decisions drain to disk; Ubuntu CI builds and tests core.

