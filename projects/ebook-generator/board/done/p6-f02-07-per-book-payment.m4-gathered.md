---
id: p6-f02-07-per-book-payment.m4-gathered
title: "Per-book payment m4: billing's error handling inside a caller's transaction, the backfill's tests and race"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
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
review_round: 1
review_lines: 1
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

- [x] AC1 — Finding 1 (Medium), verbatim: `src/modules/billing/billing.ts:190-196, 209 (with src/modules/db/index.ts:23-26)` — `inCallersTx` assumes that when no pool is open, the caller has no transaction. That is false. `db.close()` sets `open = null` at once, but a caller's `db.tx` on that pool keeps its client and its transaction marker until it ends. Inside such a transaction, a failure after `apply`'s first write now returns 500 instead of throwing. The caller's transaction then commits `apply`'s partial writes. The doc comment at :198-202 and the map row ("may run inside a caller's `db.tx`") both say the error must reach the caller in that case. At c969741 the same case threw and rolled back. *Concrete failure:* Reproduced with a reviewer probe, card code against c969741. A capture of the right amount went through `db.tx(() => billing.handleProviderEvent(ev))`, and the pool was closed after the `unclaimed` update and before the publish. Card: answers 500, and the caller's tx commits. The payment is `unclaimed`, the event id is spent, and no `PaymentConfirmed` is enqueued. When the provider resends, the answer is 200 "event already recorded", so `PaymentConfirmed` is never published and the paid order never gets its book. Base: throws "The database is not connected" and rolls back to `created`; the resend then confirms the payment and publishes the event. Medium, not High: no code calls it inside a `db.tx` today, and the pool has to close during the call. The worker's `stop()` does close it after `jobs.stop()`'s 5 s timeout while handlers are still running.
  Met when the finding no longer holds in the files it names, with a test written first that fails without the fix, and the fix is recorded per the review loop.
- [x] AC2 — Finding 2 (Low), verbatim: `test/jobs.test.ts:260-280` — The new test covers one case only: a start that changes the queue row, with the waiting entry in `created`. Two mutants of the fix pass all 19 jobs tests: one runs the backfill only `if (!same)`, the other cuts the state list to `('created')`. *Concrete failure:* m1's code (merged at 6758e19) has already started on some databases, so their queue rows already read `jobs.giveup` and `same` is true. Under the first mutant, the entries finding 5 named stay with no dead letter, and every test still passes. Under the second, a `billing.events` entry waiting in `retry` at the upgrade gets no dead letter and ends `failed` with no last step.
  Met when the finding no longer holds in the files it names, with a test written first that fails without the fix, and the fix is recorded per the review loop.
- [x] AC3 — Finding 3 (Low), verbatim: `src/modules/jobs/adapters/pg-boss/index.ts:88-91` — The backfill can miss an entry that pg-boss moves to `retry` at the same moment. pg-boss does that move by deleting the row and inserting it again under the same id (`failJobsBody`). An UPDATE that was waiting on that row's lock skips the deleted version and cannot see the new row. *Concrete failure:* Reproduced on Postgres with the same statements: the backfill updated 0 rows, and the row ended `retry` with `dead_letter` null. `boss.start()` arms supervision before `ensureQueue` runs, and another worker may still be running. So during the first start after the upgrade, an entry a crashed worker left `active` can expire into `retry`. It then has no dead letter until the next start. If its retries run out before that, it ends `failed` with no copy and no last step.
  Met when the finding no longer holds in the files it names, with a test written first that fails without the fix, and the fix is recorded per the review loop.
- [x] AC4 — Each fix has a test that fails without it, written first and committed first. Finding 3's race may need a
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation kind) on 2026-12-30, 2 items fixed
  (two test type errors `tsc` found, fixed in db7d46e before the AC3 code commit).

Branch `card/p6-f02-07-per-book-payment.m4-gathered`, head `137791c`, on origin/master `8e93e16` (rebased before the first
push, so that `.github/workflows/test.yml` runs on it). Commits: `bc683fd` tests (all three findings), `4281f99` AC1 fix,
`db7d46e` test type-check, `137791c` AC3 fix. Diff: `src/modules/billing/billing.ts`, `src/modules/jobs/adapters/pg-boss/index.ts`,
`test/billing.test.ts`, `test/jobs.test.ts`; no edit in `src/modules/db`.

| AC | Evidence | Met |
|---|---|---|
| AC1 | `billing.ts`: `handleProviderEvent` reads `inCallersTx()` once, as the call begins, before any await; the catch throws on that value, not on a read made after the failure (when `db.close()` has already forgotten the pool). With no pool open at entry, `tx` throws before `apply` writes, so the 500 stays right there. Doc comment on `inCallersTx` says so. Test `inside a caller's db.tx, a pool closed between the state move and the publish throws, rolls back, and the resend confirms` (the reviewer probe as a test: the rig's `enqueue` closes the pool and queries, as `jobs.enqueue`'s own `db.tx` would): on bc683fd it fails, "Missing expected rejection" (500 answered, the caller's tx commits); after 4281f99 it passes: rejects with "not connected", state `created`, event id unspent, nothing enqueued; the resend answers 200 `captured`, state `unclaimed`, one `PaymentConfirmed`. | yes |
| AC2 | Test `a start whose queue row already reads jobs.giveup still gives the dead letter to entries waiting in created, retry and active` (queue row already `jobs.giveup`, so `same` is true; entries in `created`, `retry`, `active` get `jobs.giveup`; a `failed` one stays null). Mutants run by hand on the code, each restored after: backfill only `if (!same)` fails it; state list cut to `('created')` fails it. Finding 2 needed tests only; no code change for it. | yes |
| AC3 | `pg-boss/index.ts`: `backfillDeadLetter` repeats the UPDATE until a SELECT with the same predicate finds no entry left (a new statement sees the row pg-boss inserted again); bounded at `BACKFILL_PASSES = 5`, after which the start throws naming the queue (recommended option, owner-delegated 2026-12-30: a start that fails loudly, not entries left silently with no last step). pg-boss 12.43.0's `failJobsBody` copies `dead_letter` from the deleted row (`dist/plans.js` 3625ff), so a move after a pass keeps the value. Test `an entry pg-boss moves to retry while the backfill waits on its row still gets the dead letter`: deterministic, not timed — a `db.tx` deletes the row and inserts it again (state `retry`) and holds the commit until `pg_stat_activity` shows the backfill UPDATE waiting on a lock, then commits. On bc683fd: `['retry', null]` vs `['retry', 'jobs.giveup']`, fails; after 137791c passes, 3/3 runs. | yes |
| AC4 | Tests committed first (bc683fd), each failing on its base as above; AC3's race made deterministic (no reproduction needed beyond the test). `pre-review.sh` (c) PASS. | yes |

Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52749583141 on `137791c`: completed,
success (Type check, Test, Build all success). Locally: `test/billing.test.ts` + `test/jobs.test.ts` 39/39 pass; `npx tsc
--noEmit` exit 0. `tests/f02-pay` (PENDING, by hand with the header's command): 69 tests, 55 pass / 14 fail on both head
`137791c` and base `8e93e16`, the same failing set (the p6-f02-11 tests and the others it waits on). This card's id is on
no `tests/PENDING` line; that file is unchanged.

`pre-review.sh` final output:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f02-07-per-book-payment.m4-gathered: all checks passed
```

Residual risks: (1) AC1 reads the transaction as the call begins; a caller whose tx is on a pool closed before the call and
a new pool connected in between gets a 500 from an independent tx of the new pool, which rolls back on failure, so nothing
of the event is written — correct by the doc, not tested. (2) AC3's bound: if something keeps moving entries for five passes
the worker start throws; the next start tries again.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/jobs/adapters/pg-boss/index.ts:98-105 | The repeated backfill still misses an entry that was enqueued in a transaction left open across the start. pg-boss's insert takes `COALESCE("deadLetter", q.dead_letter)` when the statement runs (node_modules/pg-boss/dist/plans.js:3294). An insert that is not yet committed does not block the UPDATE, and the check SELECT cannot see it. This is a different race from finding 3, and the card did not set out to fix it. | On the first start that changes a queue's dead letter, a caller's `db.tx` calls `jobs.enqueue` before `updateQueue` commits and commits after the backfill's last check. Its entry keeps `dead_letter` null. If its retries run out before the next start, it ends `failed` with no copy and no last step. I worked this out from the SQL and did not reproduce it. `billing.events` has retryLimit 5000, so the next start almost certainly repairs it first. |
| 2 | Low | src/modules/billing/billing.ts:190-192 | The doc comment says that with no pool open when the call begins, `tx` throws before `apply` writes anything. That is untrue when a pool connects while `parseEvent` is waiting. | Probe: with no tx at entry and a pool opened during `parseEvent`, `apply` runs in an independent tx of the new pool and commits. The behaviour is correct, but a reader of the comment would expect a 500. This is wording only. |

Notes:
- Diff 8e93e16..137791c touches four declared modules; no new dependency. Tests-first order holds.
- At head: `tsc` exits 0; billing + jobs tests 39/39. At bc683fd: 37 pass / 2 fail, each naming the missing behaviour.
- AC1: five probes (pool closed or reopened before or during the call; publish failing or succeeding) found no case that answers 200 on a failure.
- AC2: both reviewer mutants fail the new test.
- AC3: the 5-pass cap has no normal-operation trip path; the race test is deterministic (5/5) and bounded at 25 s.
- CI: run page shows Success on head 137791ce75c4…, job "test" in 6m54s.
````

- Low 2: fixed at close in `19d9c60` (the `inCallersTx` doc comment; wording only), coordinator exception to rule 6, 2026-12-30.
- Low 1: filed as `todo/p6-f02-07-per-book-payment.m5-gathered`.

## Handoff log

- 2026-12-30 coordinator: seeded by the closer of `p6-f02-07-per-book-payment.m3-gathered` (round 1 PASS), rows 1-3 verbatim. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: done: tests first (bc683fd), AC1 fix (4281f99), AC3 fix (137791c), AC2 by tests and mutants; CI run 52749583141 green; next: reviewer-code round 1, do not merge before PASS.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 1). author work complete; CI green on 137791c
- coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52749583141 (comment-only change after)
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: merged by merge-card.sh at 9cbfe9e (suite: tsc exit 0; billing + jobs 39/39 pass), FACTORY_MERGE_INSTALL='npm ci --offline', AI keys emptied.

## Closure

Passed round 1; Low 2 fixed at close in 19d9c60 (coordinator exception to rule 6); Low 1 is `.m5-gathered`; merged at 9cbfe9e
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: released to done/. round 1 PASS
