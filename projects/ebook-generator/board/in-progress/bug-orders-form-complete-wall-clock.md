---
id: bug-orders-form-complete-wall-clock
title: "orders-form-complete test fails on a wall-clock limit of 100 ms on a loaded Mac"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/orders-form-complete.test.ts]
depends_on: []
milestone: side
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2027-01-01T23:47:17+0530
branch: 
created: 2027-01-01
---

# bug-orders-form-complete-wall-clock — orders-form-complete test fails on a wall-clock limit of 100 ms on a loaded Mac

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Pre-flight](#pre-flight)
5. [Review](#review)
6. [Handoff log](#handoff-log)

## Goal

`test/orders-form-complete.test.ts:189` asserts that a check finishes within 100 ms of wall-clock time. On this Mac it
takes 127 to 168 ms, even with a load under 10. It passes in CI. This makes pre-review FAIL locally on unrelated cards
(reported by p6-f05-07-lay-out-picture-book, 2027-01-01). What the test means to catch is growth that is not linear.
It should measure that growth rather than an absolute time.

## Acceptance criteria

- [ ] AC1 — The test asserts the growth rate. For example: the time at 10× the input is at most about 20× the time at
  1× the input, over the median of several runs. It no longer asserts an absolute limit in milliseconds.
- [ ] AC2 — A mutant that makes the check quadratic fails the new test. A machine 3× slower does not make it fail:
  show this by scaling the measured times.
- [ ] AC3 — The test file passes locally at a load under 30, and in CI.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/test/orders-form-complete.test.ts` | the test |

## Pre-flight

- [ ] Checked against the acceptance criteria.

## Review

- Round 1: pending

## Handoff log

- 2027-01-01 coordinator: filed from the f05-07 author's pre-review note.
- 2027-01-01 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
