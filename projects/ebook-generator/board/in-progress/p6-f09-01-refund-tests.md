---
id: p6-f09-01-refund-tests
title: "Failing tests: a refund decided in the caller's transaction is issued once, outside it, and ends refunded or with the owner"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/tests/f09-refund]
depends_on: [p6-f02-07-per-book-payment]
milestone: C
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-30T14:30:38+0530
branch: card/p6-f09-01-refund-tests
created: 2026-12-29
---

# p6-f09-01-refund-tests — Failing tests: a refund decided in the caller's transaction is issued once, outside it, and ends refunded or with the owner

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

A test-first card: a failing suite in `ebook-app/tests/f09-refund/` for `billing`'s refunds, before `p6-f09-03`, `-04`
and `-05` exist. Its invariants are not obvious: the provider call never runs inside a `db.tx`, a decision lost before
its commit makes no refund, a call made and not recorded is found by the next read, two entries for one row send one
refund, and a refund that will not clear stops once and goes to the owner (`architecture/provider-calls.md`).

## Why these dependencies

`p6-f02-07-per-book-payment`: `billing`, its fake provider adapter and `jobs` exist, so the suite extends their test
set-up instead of inventing one. The suite is written against this plan's §Billing interface and provider-calls.md.

## Acceptance criteria

- [ ] AC1 — Given the criteria of `p6-f09-03`, `-04` and `-05`, when the suite runs, then each has a test named after it,
  and each fails with a message naming the missing behaviour, not an import error.
- [ ] AC2 — Given the invariants, then the suite asserts them: the fake provider records whether a `db.tx` was open at
  each call, and none was; `refund` in a transaction that rolls back leaves no row, no entry and no call; the provider
  key on both header and `receipt` is `rf-<paymentId>-<attempt>`, the attempt raised past every `failed` receipt; a
  payment is refunded at most once across two entries for one row at once, a redelivered `refund.processed`, and a
  crash after the call before its record (`adr/known-issues-adr.md` §ADR 0002 round 1, finding 3).
- [ ] AC3 — Given the fake provider scripted with every row of provider-calls.md §What each provider answer does (the
  6-month 400 included, `architecture/known-issues-architecture.md` §risk-001…m1 round 1, finding 2), when each runs,
  then the test expects that row's refund-row state, payment state, next attempt and alert, and the stop rows `stopped`.
- [ ] AC4 — Given the timed duties (the 10-minute sweep, the daily retry and read, the 24-hour and 7-day bounds, the age
  mark), when tested, then each is driven by calling its handler with an injected clock and the fake's `created_at`,
  never by waiting on pg-boss's cron, and each bound is asserted one minute before and after its edge
  (`specs/features/known-issues-f03.md` §p5-02 round 2, finding 5, the lesson).
- [ ] AC5 — Given the finished suite, then the exact command to run it (with the local Postgres it needs) and the
  expected failures are in this card's handoff log; provider-calls.md §The stop's regression steps 1-6 and 8 are tests.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `projects/ebook-generator/plans/feature-09-payments.md` §Phase table, §Billing interface, §Risks rows 6-8 | the cards these tests are for, the shapes |
| `projects/ebook-generator/board/todo/p6-f09-03-refund-decided-and-issued.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/board/todo/p6-f09-04-refund-sweep-and-stop.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/board/todo/p6-f09-05-owner-resolves-refund.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/architecture/provider-calls.md` §The rule, §Refunds: the billing.refunds queue, §Keys, attempts and job keys, §What each provider answer does | the behaviour under test |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `jobs`, `billing`), §Rules every module keeps (4, 9) | interfaces, injected clock, no call in a tx |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Queues, capacity and the scheduler | the `billing.refunds` settings and schedules |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5; §risk-001…f1-close-note-intent round 1; §risk-001…m1 round 1, findings 2-5 | loaded by the rule (`billing`); cards 04, 05 carry them |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9 | finding 3 (AC2) |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 2, findings 3-7 (finding 5) | the clock lesson (AC4) |
| `projects/ebook-generator/specs/features/known-issues-f09.md` INDEX only | every entry is accounted in the plan |

## Out of scope

- Making them pass → `p6-f09-03`, `-04`, `-05`. Duplicates and pending payments → `p6-f09-02`. A restore's replay → later (account deletion).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code's tests). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: claimed.
