---
id: p6-f02-07-per-book-payment.m4-gathered
title: "Per-book payment m4: billing's error handling inside a caller's transaction, the backfill's tests and race"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/jobs, ebook-app/src/modules/billing, ebook-app/test/jobs.test.ts, ebook-app/test/billing.test.ts]
depends_on: [p6-f02-07-per-book-payment.m3-gathered]
milestone: C
repo: ebook-app
severity: Medium
source: review of p6-f02-07-per-book-payment.m3-gathered round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-30T17:45:43+0530
branch: card/p6-f02-07-per-book-payment.m4-gathered
---

# p6-f02-07-per-book-payment.m4-gathered — The Medium and Lows of `p6-f02-07-per-book-payment.m3-gathered` round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: findings 1-3 of `p6-f02-07-per-book-payment.m3-gathered` round 1 (PASS), verbatim. Line numbers refer to that
card's head `2b9fc3b`; re-find each one first. Finding 1 is on the payment path and goes first: it must land before
`p6-f02-11` wires `handleProviderEvent` inside a transaction.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium), verbatim: `src/modules/billing/billing.ts:190-196, 209 (with src/modules/db/index.ts:23-26)` — `inCallersTx` assumes that when no pool is open, the caller has no transaction. That is false. `db.close()` sets `open = null` at once, but a caller's `db.tx` on that pool keeps its client and its transaction marker until it ends. Inside such a transaction, a failure after `apply`'s first write now returns 500 instead of throwing. The caller's transaction then commits `apply`'s partial writes. The doc comment at :198-202 and the map row ("may run inside a caller's `db.tx`") both say the error must reach the caller in that case. At c969741 the same case threw and rolled back. *Concrete failure:* Reproduced with a reviewer probe, card code against c969741. A capture of the right amount went through `db.tx(() => billing.handleProviderEvent(ev))`, and the pool was closed after the `unclaimed` update and before the publish. Card: answers 500, and the caller's tx commits. The payment is `unclaimed`, the event id is spent, and no `PaymentConfirmed` is enqueued. When the provider resends, the answer is 200 "event already recorded", so `PaymentConfirmed` is never published and the paid order never gets its book. Base: throws "The database is not connected" and rolls back to `created`; the resend then confirms the payment and publishes the event. Medium, not High: no code calls it inside a `db.tx` today, and the pool has to close during the call. The worker's `stop()` does close it after `jobs.stop()`'s 5 s timeout while handlers are still running.
  Met when the finding no longer holds in the files it names, with a test written first that fails without the fix, and the fix is recorded per the review loop.
- [ ] AC2 — Finding 2 (Low), verbatim: `test/jobs.test.ts:260-280` — The new test covers one case only: a start that changes the queue row, with the waiting entry in `created`. Two mutants of the fix pass all 19 jobs tests: one runs the backfill only `if (!same)`, the other cuts the state list to `('created')`. *Concrete failure:* m1's code (merged at 6758e19) has already started on some databases, so their queue rows already read `jobs.giveup` and `same` is true. Under the first mutant, the entries finding 5 named stay with no dead letter, and every test still passes. Under the second, a `billing.events` entry waiting in `retry` at the upgrade gets no dead letter and ends `failed` with no last step.
  Met when the finding no longer holds in the files it names, with a test written first that fails without the fix, and the fix is recorded per the review loop.
- [ ] AC3 — Finding 3 (Low), verbatim: `src/modules/jobs/adapters/pg-boss/index.ts:88-91` — The backfill can miss an entry that pg-boss moves to `retry` at the same moment. pg-boss does that move by deleting the row and inserting it again under the same id (`failJobsBody`). An UPDATE that was waiting on that row's lock skips the deleted version and cannot see the new row. *Concrete failure:* Reproduced on Postgres with the same statements: the backfill updated 0 rows, and the row ended `retry` with `dead_letter` null. `boss.start()` arms supervision before `ensureQueue` runs, and another worker may still be running. So during the first start after the upgrade, an entry a crashed worker left `active` can expire into `retry`. It then has no dead letter until the next start. If its retries run out before that, it ends `failed` with no copy and no last step.
  Met when the finding no longer holds in the files it names, with a test written first that fails without the fix, and the fix is recorded per the review loop.
- [ ] AC4 — Each fix has a test that fails without it, written first and committed first. Finding 3's race may need a
  test that holds the row lock; if it cannot be made deterministic, say so in the Pre-flight and show the reproduction.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f02-07-per-book-payment.m3-gathered.md` | §Review round 1: the findings and their notes |
| `ebook-app/src/modules/billing/billing.ts`, `ebook-app/src/modules/db/index.ts` (read only) | finding 1 |
| `ebook-app/src/modules/jobs/adapters/pg-boss/index.ts` | findings 2-3 |
| `ebook-app/test/jobs.test.ts`, `ebook-app/test/billing.test.ts` | where the tests go |

## Out of scope

- The wiring in `app` (`p6-f02-11`). Changing `db` itself: if finding 1 needs an edit in `src/modules/db`, stop and re-cut.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation kind) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 coordinator: seeded by the closer of `p6-f02-07-per-book-payment.m3-gathered` (round 1 PASS), rows 1-3 verbatim. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
