---
id: p6-f02-07-per-book-payment.m3-gathered
title: "Per-book payment m3: a waiting entry's dead letter, billing before the pool is open, the alert's ids pinned"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/jobs, ebook-app/src/modules/billing, ebook-app/test/jobs.test.ts, ebook-app/test/billing.test.ts]
depends_on: [p6-f02-07-per-book-payment.m1-gathered]
milestone: side
repo: ebook-app
severity: Medium
source: review of p6-f02-07-per-book-payment.m1-gathered round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-30T14:33:33+0530
branch: card/p6-f02-07-per-book-payment.m3-gathered
review_round: 1
review_lines: 1
---

# p6-f02-07-per-book-payment.m3-gathered — The Lows of `p6-f02-07-per-book-payment.m1-gathered` round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: findings 5-7 (Low) of `p6-f02-07-per-book-payment.m1-gathered` round 1 (PASS), verbatim. Line numbers refer to
that card's last commit `25ae40a`; re-find each one first.

## Acceptance criteria

- [ ] AC1 — Finding 5 (Low), verbatim: `src/modules/jobs/adapters/pg-boss/index.ts:85` — `updateQueue` changes only entries made after it. pg-boss copies `dead_letter` onto each job when it is inserted (`plans.js` `COALESCE("deadLetter", q.dead_letter)`). An entry already waiting when a start brings its queue to `jobs.giveup` keeps no dead letter. The AC7 tests read back only the queue row. *Concrete failure:* Reproduced: a queue with `dead_letter` null and one entry waiting, then a worker start with this code. The queue now reads `jobs.giveup`, but the entry still has `dead_letter` null. Its handler fails at retryLimit 0, and it ends `failed` with 0 copies and `giveUp` run 0 times.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [ ] AC2 — Finding 6 (Low), verbatim: `src/modules/billing/billing.ts:200` — `inTx()` calls `connected()`, which throws when no pool is open. Outside any tx, an event that arrives while `db` is not connected now throws instead of answering 500. *Concrete failure:* Reproduced: after `db.close()`, a valid fake capture makes the call reject with "The database is not connected". At e83ce0c the same call answered 500. Next turns the throw into a 500, so the provider still resends and no event is lost.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [ ] AC3 — Finding 7 (Low), verbatim: `test/jobs.test.ts:184, 203, 233` — No test asserts the alert's `entryId` on the dead-letter path, or its `owner` on the sweep path. *Concrete failure:* Mutant `entryId: job.id` (the copy's id, not the failed entry's) survives the full `npm test` and f02-pay. So does mutant sweep `owner: 'unknown'`. A regression like either would point the owner at the wrong row, or at no module.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [ ] AC4 — Each fix has a test that fails without it, written first. Finding 6's test belongs in `test/billing.test.ts`, which
  this card's `modules:` does not name (the coordinator named `test/jobs.test.ts` only): the implementer adds the exact
  file `ebook-app/test/billing.test.ts` to `modules:` in a log line, if no other in-flight card holds it, and stops
  and re-cuts the card if one does.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f02-07-per-book-payment.m1-gathered.md` | §Review round 1: the findings and their notes |
| `ebook-app/src/modules/jobs/adapters/pg-boss/index.ts`, `ebook-app/src/modules/billing/billing.ts` | what changes |
| `ebook-app/test/jobs.test.ts` | where the tests go |

## Out of scope

- The map rows (`p6-f02-07-per-book-payment.m2-gathered`) and the wiring in `app` (`p6-f02-11` AC6).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation kind) on 2026-12-30, 0 items fixed.

| AC | Evidence | Met? |
|---|---|---|
| AC1 (finding 5) | `ebook-app/src/modules/jobs/adapters/pg-boss/index.ts` `ensureQueue`: after `updateQueue`, one `update pgboss.job set dead_letter = ... where name = $1 and state in ('created','retry','active') and dead_letter is distinct from ...`. Test `test/jobs.test.ts` "an entry already waiting when a start brings its queue to jobs.giveup gets the dead letter too, and its last step runs when it fails": failed first at `dead_letter` null vs `jobs.giveup` (1ba41ab), passes at 2b9fc3b; it also runs the entry to failure and sees `giveUp` run once and entry and copy gone. Mutant "`and false` on the update" fails it | yes |
| AC2 (finding 6) | `ebook-app/src/modules/billing/billing.ts` `inCallersTx()` wraps `inTx()`, so a closed pool is "no caller transaction" and the catch answers 500. Test `test/billing.test.ts` "outside a transaction, an event that arrives while the database is not connected is answered 500": failed first with "The database is not connected" thrown from `inTx` (1ba41ab), passes at 2b9fc3b; it also checks no event id and the payment still `created` | yes |
| AC3 (finding 7) | `test/jobs.test.ts`: the dead-letter tests now assert `entryId` is the failed entry's id (not the copy's, with `key` `jobs:giveup:<copy id>`) and `owner` `x`/`unknown`; the sweep test asserts `owner` `x` and `entryId`. Mutants run: `entryId: job.id` fails 2 tests; sweep `owner: 'unknown'` fails the sweep test | yes |
| AC4 | Tests committed first (1ba41ab), each failing without its fix as above (AC3's assertions pass on the unchanged code and kill the two mutants). `ebook-app/test/billing.test.ts` was already in `modules:` (coordinator log line); no other card holds it | yes |

Runs at 2b9fc3b: `tsc --noEmit` 0; `npm run build` 0; `npm test` 889 tests, 785 pass, 103 skipped, 1 fail: `test/worker-entry.test.ts` "AC4: SIGTERM to the dev runner stops the web process and the worker" (stand-in processes and a timed SIGTERM; not touched by this card). It fails the same way alone, and on the untouched base c969741 in a scratch worktree (removed), so it is the known environment flake under load, not this diff. `test/jobs.test.ts` + `test/billing.test.ts` 36/36. `pre-review.sh`: all PASS (a-e).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/billing/billing.ts:190-196, 209 (with src/modules/db/index.ts:23-26) | `inCallersTx` assumes that when no pool is open, the caller has no transaction. That is false. `db.close()` sets `open = null` at once, but a caller's `db.tx` on that pool keeps its client and its transaction marker until it ends. Inside such a transaction, a failure after `apply`'s first write now returns 500 instead of throwing. The caller's transaction then commits `apply`'s partial writes. The doc comment at :198-202 and the map row ("may run inside a caller's `db.tx`") both say the error must reach the caller in that case. At c969741 the same case threw and rolled back. | Reproduced with a reviewer probe, card code against c969741. A capture of the right amount went through `db.tx(() => billing.handleProviderEvent(ev))`, and the pool was closed after the `unclaimed` update and before the publish. Card: answers 500, and the caller's tx commits. The payment is `unclaimed`, the event id is spent, and no `PaymentConfirmed` is enqueued. When the provider resends, the answer is 200 "event already recorded", so `PaymentConfirmed` is never published and the paid order never gets its book. Base: throws "The database is not connected" and rolls back to `created`; the resend then confirms the payment and publishes the event. Medium, not High: no code calls it inside a `db.tx` today, and the pool has to close during the call. The worker's `stop()` does close it after `jobs.stop()`'s 5 s timeout while handlers are still running. |
| 2 | Low | test/jobs.test.ts:260-280 | The new test covers one case only: a start that changes the queue row, with the waiting entry in `created`. Two mutants of the fix pass all 19 jobs tests: one runs the backfill only `if (!same)`, the other cuts the state list to `('created')`. | m1's code (merged at 6758e19) has already started on some databases, so their queue rows already read `jobs.giveup` and `same` is true. Under the first mutant, the entries finding 5 named stay with no dead letter, and every test still passes. Under the second, a `billing.events` entry waiting in `retry` at the upgrade gets no dead letter and ends `failed` with no last step. |
| 3 | Low | src/modules/jobs/adapters/pg-boss/index.ts:88-91 | The backfill can miss an entry that pg-boss moves to `retry` at the same moment. pg-boss does that move by deleting the row and inserting it again under the same id (`failJobsBody`). An UPDATE that was waiting on that row's lock skips the deleted version and cannot see the new row. | Reproduced on Postgres with the same statements: the backfill updated 0 rows, and the row ended `retry` with `dead_letter` null. `boss.start()` arms supervision before `ensureQueue` runs, and another worker may still be running. So during the first start after the upgrade, an entry a crashed worker left `active` can expire into `retry`. It then has no dead letter until the next start. If its retries run out before that, it ends `failed` with no copy and no last step. |

Notes: Scope: c969741..2b9fc3b, 4 files, all in `modules:`. Not a chain card (`chain.sh` exit 3). Tests came first in 1ba41ab: there the AC1 test fails (null vs `jobs.giveup`) and the AC2 test fails ("not connected" thrown); the other 34 pass. Backfill safety: it never points an entry at the wrong queue. `enqueue` sets no per-entry dead letter, and `jobs.giveup` is set to null, which ends the chain. The foreign key `job.dead_letter -> queue(name)` holds because `jobs.giveup` is ensured first. The jobs trigger fires on DELETE only. pg-boss reads `dead_letter` from the row when an entry fails, and caches nothing. Two starts at once are safe: the second UPDATE waits, rechecks `is distinct from`, and skips. The only gap is row 3. `inCallersTx` catches only `connected()`'s error. It never lets a payment confirm outside a transaction, because `apply` always runs in one, and it never answers 200 on a failure; row 1 is its only wrong case. AC3: the assertions hold. Mutant `entryId: job.id` fails 2 tests and sweep `owner: 'unknown'` fails 1. Runs on the trial merge onto origin/master c969741 (aborted after): `tsc` exit 0. Full `npm test` 891: 727 pass, 57 fail, 3 cancelled, 104 skipped. Every failure came from the machine: the test Postgres was not up within 90 s, shmget failed with "No space left on device", or an app or Chrome timed out. Every failing file passed on a rerun on the merge (38/38; 93 pass, 19 skipped, 0 fail; 50/51), the only failure left being the AC4 test below. f02-pay (PENDING): 54 pass / 14 fail on both the merge and c969741, the same failing set. Build not run: `src/app` is unchanged.
````

- Follow-ups: round 1 Mediums/Lows are `todo/p6-f02-07-per-book-payment.m4-gathered`; it is a `depends_on` of `p6-f02-11-pay-accepts-order`.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2: seeded by the closer of `p6-f02-07-per-book-payment.m1-gathered` (round 1 PASS), rows 5-7 verbatim, coordinator decision 2026-12-30. Not claimed.
- 2026-12-30 coordinator: added `ebook-app/test/billing.test.ts` to `modules:` for the row 6 regression test.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: done: tests first, the three fixes, pre-flight; next: reviewer-code round 1, then merge. Residual: the worker-entry AC4 SIGTERM test fails on the base too under load.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 1). 
- 2026-12-30 coordinator 2026-12-30: narrow merge suite under host load

## Closure

Passed round 1; round 1 Medium/Lows are `.m4-gathered` (a `depends_on` of `p6-f02-11`); merged at 56639cc
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: released to done/. round 1 PASS; findings to .m4-gathered
