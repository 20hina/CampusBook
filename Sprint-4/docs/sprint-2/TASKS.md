# Sprint 2 task ownership

Hina Asif Mughal  /  F2023266385 | Solo | 18 points planned

## CB-05 / 3 points

As a student I want login so my history stays private.

Owner: Hina Asif Mughal

Acceptance criterion: Invalid credentials return 401; valid login gets a session; admin routes reject student sessions.

## CB-06 / 5 points

As a lab staff member I want resources and bookings persisted so data survives restarts.

Owner: Hina Asif Mughal

Acceptance criterion: Schema and seed apply to a fresh DB; related tables use foreign keys; confirmed and pending slot holds have a unique key.

## CB-07 / 5 points

As a student I want a booking API so I can request rooms and equipment.

Owner: Hina Asif Mughal

Acceptance criterion: Valid requests reach C++; invalid inputs return 422; core timeout yields JSON 503; a confirmed booking is committed before the 201 response.

## CB-08 / 5 points

As a student I want cancellation and a waitlist so released reservations can be reused.

Owner: Hina Asif Mughal

Acceptance criterion: Waiting requests do not hold slots; a valid cancellation promotes eligible requests in order; other users cannot cancel my requests.

