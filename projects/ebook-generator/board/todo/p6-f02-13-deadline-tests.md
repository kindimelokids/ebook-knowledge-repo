---
id: p6-f02-13-deadline-tests
title: "Write failing tests for an order's deadlines, its delay notice and its refund"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f02-deadlines]
depends_on: [p6-f02-11-pay-accepts-order, p6-f03-08-attempt-policy-tests.m1-gathered]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f02-13-deadline-tests — Write failing tests for an order's deadlines, delay notice and refund

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

A test-first card: a failing suite in `ebook-app/tests/f02-deadlines/` for what `orders` does after acceptance (SPEC F3
failure modes; map: `orders` owns the order's deadlines, delay notice and refunds), before `p6-f02-14` and `p6-f02-15`
exist. Timers, redelivered events and a refund decided outside the provider call are not obvious, so they come first.
Written against module-map's interfaces of `generation`, `notifications`, `library` and `billing.refund`, which other
plans' cards build.

## Why these dependencies

`p6-f02-11-pay-accepts-order`: the accepted order these tests start from.

## Acceptance criteria

- [ ] AC1 — Given the criteria of `p6-f02-14` and `p6-f02-15`, when the suite runs, then each has a test named after it,
  and each fails with a message naming the missing behaviour, not an import error.
- [ ] AC2 — Given the invariants, then the suite states and asserts them: the policy passed to `generation.start` is 4
  attempts (1 and 3 more, R32), late at acceptance + 30 minutes, ended at acceptance + 24 hours, `lateAt` and `endAt` as `Date` objects (plan §Generation interface), held in `orders` only;
  a redelivered `JobLate`, `JobSucceeded` or `JobEnded` does nothing; one delay notice per order at most (keyed); a
  failed order's refund is decided once, inside `orders`' `db.tx`, with no provider call in it (provider-calls.md §The rule).
- [ ] AC3 — Given fixtures with an injected clock (made at 10 minutes: no notice; made at 31 minutes: one notice, then
  delivered; every attempt failed at 10 minutes: refunded at once; not made at 24 hours: refunded; a `JobSucceeded`
  arriving after 24 hours: delivered, no refund, since `generation` alone decides (feature-03 plan Risk 3); another
  owner's `JobEnded`: ignored), when the suite runs, then each ends as SPEC F3 says (N4).
- [ ] AC4 — Given a failed order, when its owner opens it, then the suite expects the full record beside what was
  refunded (amount, currency, state, time) and the bank's time as the provider publishes it (owner 2026-12-24).
- [ ] AC5 — Given the finished suite, then the exact command to run it and the expected failures are in this card's
  handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks rows 4, 5 | the cards these tests are for; who builds the interfaces |
| `projects/ebook-generator/board/todo/p6-f02-14-deadlines-and-delay-notice.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/board/todo/p6-f02-15-failed-order-refund.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/specs/SPEC.md` §F3 (failure modes), §Non-functional requirements (N2, N4) | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `generation`, `notifications`, `library`, `billing`), §Boundary test (row "The order's 3 retries…") | the interfaces under test |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface, §Risks row 3 | the exact `generation` calls and event payloads the fakes publish (`JobLate`, `JobSucceeded`, `JobEnded` and its `reason`) |
| `projects/ebook-generator/plans/feature-09-payments.md` §Billing interface | the exact `billing.refund`, `payment` and notice shapes the fakes answer |
| `projects/ebook-generator/architecture/provider-calls.md` §The rule | the refund decided in the tx, called after |
| `projects/ebook-generator/architecture/cost-model.md` §Refunds and failed books | the failed-book cases |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |

Known-issues lists by the rule: the suite's module is `orders`; no section is tagged with it (2026-12-29).

## Out of scope

- Making them pass → `p6-f02-14`, `p6-f02-15`. The ready notice and the progress page → feature 03's plan (`p5-02`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: edited by `p5-02-plan-f03-generation` for the coordinator (its round 1, finding 3; plan Risk 2): loads feature 03's §Generation interface.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome`: AC3 adds a `JobSucceeded` after 24 hours: delivered (plan Risk 3).
- 2026-12-29 p5-10-pre-build-coordinator-edits: Files to load gains `plans/feature-09-payments.md` §Billing interface (f09 plan Risk 10; known-issues-f02 §4 finding 5). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-generation-interface-decisions`, coordinator decision D2 of 2026-12-30, owner-delegated; `p6-f03-08` round 1 finding 8): AC2's policy times are `Date` objects, not ISO strings or epoch milliseconds, as `generation.start` takes them. No other criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner, `p6-f03-08-attempt-policy-tests.m1-gathered`; owner-delegated 2026-12-30: recommended option): `depends_on` gains `p6-f03-08-attempt-policy-tests.m1-gathered`: plan §Generation interface now says event times (`at` on `JobSucceeded` and `JobEnded`, and `JobLate.lateAt`) are ISO 8601 strings; fake them as strings, not a `Date` or a number.
