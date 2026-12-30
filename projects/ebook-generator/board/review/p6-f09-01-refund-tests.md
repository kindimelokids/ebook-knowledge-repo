---
id: p6-f09-01-refund-tests
title: "Failing tests: a refund decided in the caller's transaction is issued once, outside it, and ends refunded or with the owner"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: review
modules: [ebook-app/tests/f09-refund, ebook-app/tests/PENDING]
depends_on: [p6-f02-07-per-book-payment]
milestone: C
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-30T14:30:38+0530
branch: card/p6-f09-01-refund-tests
created: 2026-12-29
review_round: 1
review_lines: 1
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

- [x] AC1 — Given the criteria of `p6-f09-03`, `-04` and `-05`, when the suite runs, then each has a test named after it,
  and each fails with a message naming the missing behaviour, not an import error.
- [x] AC2 — Given the invariants, then the suite asserts them: the fake provider records whether a `db.tx` was open at
  each call, and none was; `refund` in a transaction that rolls back leaves no row, no entry and no call; the provider
  key on both header and `receipt` is `rf-<paymentId>-<attempt>`, the attempt raised past every `failed` receipt; a
  payment is refunded at most once across two entries for one row at once, a redelivered `refund.processed`, and a
  crash after the call before its record (`adr/known-issues-adr.md` §ADR 0002 round 1, finding 3).
- [x] AC3 — Given the fake provider scripted with every row of provider-calls.md §What each provider answer does (the
  6-month 400 included, `architecture/known-issues-architecture.md` §risk-001…m1 round 1, finding 2), when each runs,
  then the test expects that row's refund-row state, payment state, next attempt and alert, and the stop rows `stopped`.
- [x] AC4 — Given the timed duties (the 10-minute sweep, the daily retry and read, the 24-hour and 7-day bounds, the age
  mark), when tested, then each is driven by calling its handler with an injected clock and the fake's `created_at`,
  never by waiting on pg-boss's cron, and each bound is asserted one minute before and after its edge
  (`specs/features/known-issues-f03.md` §p5-02 round 2, finding 5, the lesson).
- [x] AC5 — Given the finished suite, then the exact command to run it (with the local Postgres it needs) and the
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (§Code — a test-first card, and the shared items) on 2026-12-30, 1 item fixed (a start-up check that already passed on master, built by `p6-f02-07`, was folded into the AC5 queue test so no test passes before `p6-f09-03`). `pre-review.sh` passes (a)-(e).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | One test per criterion of 03/04/05, named `p6-f09-0N ACn: …`: 03 AC2 `decide.test.ts:19,44,63,78,100,117`; 03 AC3 `issue.test.ts:13,28,36,49,73`; 03 AC4 `issue.test.ts:83,102,127,138,149,162`; 03 AC5 `alerts.test.ts:15`, `startup.test.ts:17`; 04 AC2 `sweep-and-stop.test.ts:32,57,81`; 04 AC3 `:98,115,134,147,161`; 04 AC4 `:186,213,235,251`; 04 AC5 `startup.test.ts:36`, `sweep-and-stop.test.ts:270,287,305,322`; 05 AC2 `owner.test.ts:34,47,70,82`; 05 AC3 `owner.test.ts:104,131,163`; 05 AC4 `owner.test.ts:192`, `close-race.test.ts:12`; 05 AC5 `owner.test.ts:204,228,243`. AC1 of each card is "these pass unchanged": no test of its own. The run: 56 tests, 0 pass, 56 fail, every failure an assertion naming the missing call and its card (handoff log), no import error | yes |
| AC2 | `invariants.test.ts:48` (onCall records `db.inTx()` at every call, plus a second connection's open-transaction count), `:72` (rollback: no row, entry, key or call; seeds 1, 7, 42), `issue.test.ts:49` and `invariants.test.ts` `assertInvariants` (key `rf-<id>-<n>` on header and receipt, raised past every failed receipt, numeric), `invariants.test.ts:105` (two entries at once), `:124` (redelivered `refund.processed`), `:137` (crash after the call, before its record), `:163` (seeded sequences, seeds 1, 7, 42, 2026) | yes |
| AC3 | `answers.test.ts:69`: 38 rows of §What each provider answer does (each named text, the 6-month 400, own-request and owner faults, unnamed answers incl. empty, Devanagari, 5,000 chars, 422; USD PayPal balance; a fault on step 1's read), each asserting row state, payment state, attempt, alert count and alert row state; stop rows `stopped`; `:110` a stopped row is never sent again | yes |
| AC4 | `support.ts` `sweep`/`daily`/`scheduleOf`: handlers billing gave `jobs.schedule` are called with a slot and the injected clock; pg-boss's cron is never awaited (schedules are not forwarded except in `startup.test.ts`, which only reads them back). Edges at ±1 minute: age mark `sweep-and-stop.test.ts:98`, 7 days owner-fix `:186`, 24 hours owed `:213`, 24 hours closing `owner.test.ts:163`; the 10-minute and daily duties `sweep-and-stop.test.ts:32,57` | yes |
| AC5 | Handoff log below: the command and the expected failures. Regression steps 1-2 `sweep-and-stop.test.ts:270`, 3 `:287`, 4 `:115`, 5 `:305`, 6 `:322`, 8 `owner.test.ts:204` (and step 7's not-erased variant `owner.test.ts:228`) | yes |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code's tests). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: suite written on `card/p6-f09-01-refund-tests` (app `3d444f8`): `ebook-app/tests/f09-refund/`, 9 test files, `support.ts`, `VERIFY.md` (fixtures, invariants, output contract, settled interfaces: the fake provider's refund surface, the schedule slot, the `owner-alert.<reason>` words key). Run, from `ebook-app` (local Postgres 17 started by `test/helpers/pg.ts`, embedded-postgres; no key, no network): `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f09-refund/*.test.ts'`. Expected now: 56 tests, 0 pass, 56 fail, about 2 minutes; failures by message: 38 "the fake provider has no script(op, paymentId, answers)… refunds on the fake are p6-f09-03's", 9 "billing has no billing.refund(paymentId)… (p6-f09-03 makes this pass)" (one of them inside the ten-callers answer list), 3 "the fake provider has no setPayment(…)", 3 "table billing_refunds does not exist… (p6-f09-03…)", 1 "the queue billing.refunds was not created… (p6-f09-03)", 1 "billing registered no schedule with cron */10 * * * * (p6-f09-04)", 1 "billing has no billing.payments({refundRows: 'owner'})… (p6-f09-04…)". Tests of 04 and 05 fail first on 03's absence; after 03 they fail on their own card's call. `tsc --noEmit` clean; `npm run build` n/a (no app code).
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: **outside this card's modules, for the coordinator**: `tests/PENDING` needs the line `tests/f09-refund  p6-f09-03-refund-decided-and-issued p6-f09-04-refund-sweep-and-stop p6-f09-05-owner-resolves-refund` before this branch merges, or `npm test` on master fails on this suite. The card's `modules:` holds only `ebook-app/tests/f09-refund` (unlike `p6-f03-08`, which also declared `ebook-app/tests/PENDING`), so it was not added here.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: full `npm test` on the branch (no `tests/PENDING` line for this suite): 943 tests, 781 pass, 57 fail, 2 cancelled, 103 skipped; 56 of the failures are this suite's, as expected; the other failure (`test/worker-entry.test.ts` AC4 SIGTERM) and the 2 cancelled (`test/render.test.ts`, 60 s timeouts) are outside this card: re-run alone, worker-entry passed and render's two were cancelled at 60 s again (67 tests, 0 fail, 2 cancelled; render.test.ts asks for RENDER_TYPST_PATH and RENDER_FONT_DIR). `pre-review.sh`: all checks pass. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). 
- 2026-12-30 coordinator: added `ebook-app/tests/PENDING` to modules; a test-first card writes its own PENDING line. `p6-f08-01` (also in review) adds a different line to the same file: whichever merges second rebases and keeps both lines.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: `tests/PENDING` now lists `tests/f09-refund  p6-f09-03-refund-decided-and-issued p6-f09-04-refund-sweep-and-stop p6-f09-05-owner-resolves-refund` (its own commit; module added to the card by the coordinator). New head `6179c8d` (pushed). Checked without a full run: the `npm test` script's file selection prints "tests/PENDING: skipping … tests/f09-refund/" and keeps 53 files, 0 under tests/f09-refund. `pre-review.sh` passes (a)-(e). The branch is 4 commits behind origin/master, none touching `tests/PENDING`.
