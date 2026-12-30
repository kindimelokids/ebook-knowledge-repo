---
id: p6-f02-07-per-book-payment.m5-gathered
title: "Per-book payment m5: the dead-letter backfill and an enqueue left open across the start"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/jobs/adapters/pg-boss/index.ts, ebook-app/test/jobs.test.ts]
depends_on: [p6-f02-07-per-book-payment.m4-gathered]
milestone: C
repo: ebook-app
severity: Low
source: review of p6-f02-07-per-book-payment.m4-gathered round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-30T18:27:40+0530
branch: card/p6-f02-07-per-book-payment.m5-gathered
review_round: 1
review_lines: 1
---

# p6-f02-07-per-book-payment.m5-gathered — The Low 1 of `p6-f02-07-per-book-payment.m4-gathered` round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: finding 1 of `p6-f02-07-per-book-payment.m4-gathered` round 1 (PASS), verbatim. Line numbers refer to that card's
head `137791c`; re-find it first.

## Acceptance criteria

- [x] AC1 — Finding 1 (Low), verbatim: `src/modules/jobs/adapters/pg-boss/index.ts:98-105` — The repeated backfill still misses an entry that was enqueued in a transaction left open across the start. pg-boss's insert takes `COALESCE("deadLetter", q.dead_letter)` when the statement runs (node_modules/pg-boss/dist/plans.js:3294). An insert that is not yet committed does not block the UPDATE, and the check SELECT cannot see it. This is a different race from finding 3, and the card did not set out to fix it. *Concrete failure:* On the first start that changes a queue's dead letter, a caller's `db.tx` calls `jobs.enqueue` before `updateQueue` commits and commits after the backfill's last check. Its entry keeps `dead_letter` null. If its retries run out before the next start, it ends `failed` with no copy and no last step. I worked this out from the SQL and did not reproduce it. `billing.events` has retryLimit 5000, so the next start almost certainly repairs it first.
  Met when the finding no longer holds in the files it names, with a test written first that fails without the fix, and the fix is recorded per the review loop.
- [x] AC2 — The fix has a test that fails without it, written first and committed first. If the race cannot be made
  deterministic, say so in the Pre-flight and show the reproduction.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f02-07-per-book-payment.m4-gathered.md` | §Review round 1: the finding and its notes |
| `ebook-app/src/modules/jobs/adapters/pg-boss/index.ts` | the backfill |
| `ebook-app/test/jobs.test.ts` | where the test goes |

## Out of scope

- Any module but `jobs`'s pg-boss adapter and its test file; changing `db`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation kind) on 2026-12-30, 1 item fixed
  (a type error in the new test, `tsc` TS2322, fixed in the test commit before the code commit).

Branch `card/p6-f02-07-per-book-payment.m5-gathered`, base `origin/master` 9cbfe9e, head `acb9494`.
Commits: `b947a70` (test only), `acb9494` (fix).

**Decision — owner-delegated 2026-12-30: recommended option.** The backfill takes a lock that conflicts with inserts into the
queue's job table, rather than having the worker repair on giveup. In one `db.tx`, it reads the queue's `table_name` from
`pgboss.queue`, runs `lock table pgboss."<table>" in share row exclusive mode`, then the UPDATE on that table. pg-boss's `send`
inserts straight into that table (`insertJobs`, `INSERT INTO ${schema}.${table}`), and a statement locks its target before it
takes the snapshot it reads `q.dead_letter` with. So the lock waits for every open transaction that wrote an entry under the old
dead letter, and any write after it reads the new one. SHARE ROW EXCLUSIVE conflicts with itself, so two starts at once queue
instead of deadlocking. A move to `retry` (finding 3 of m4) is waited out the same way, so the repeated pass and
`BACKFILL_PASSES` are gone. No other users of them exist (searched `src`, `test`, `tests`).

| AC | Evidence | Met |
|---|---|---|
| AC1 | `src/modules/jobs/adapters/pg-boss/index.ts` `backfillDeadLetter` (lines 91-107 at `acb9494`): locks the queue's table, then updates. New test `an entry enqueued in a transaction left open across the start that changes its dead letter still gets it`: a started web instance enqueues inside an open `db.tx` (entry has `dead_letter` null, checked inside the tx), the queue row's dead letter is null, then a worker's start runs. The test releases the transaction once the start has finished or its backfill is seen waiting on a lock, then asserts the entry reads `jobs.giveup`. | yes |
| AC2 | Test-first: `b947a70` touches only `test/jobs.test.ts`. At `b947a70` with the old code: `test/jobs.test.ts` 21 pass / 1 fail, the new test fails with `the entry committed after the backfill kept no dead letter` (`+ null - 'jobs.giveup'`). At `acb9494`: 22/22 pass, `tsc --noEmit` exit 0. Deterministic: the transaction is held open by a gate, not a timer. The new test and m4's finding-3 test pass 5 of 5 runs. Mutant (lock statement deleted): both race tests fail (0 pass / 2 fail). | yes |
| Full suite | GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52755833109: Success on `acb949436c7e…` (tsc, `npm test`, build). | yes |

Test change outside the new test: m4's finding-3 test waited on `query like 'update pgboss.job set dead_letter%'`. Now that the
backfill waits on the lock before it updates, the wait predicate is a shared `backfillWaits` that matches the backfill's UPDATE
or its `lock table pgboss.%` statement. What that test asserts is unchanged.

Residual risks:
- A caller transaction left open across a start makes that start wait for it, and every write to the queue's table (all queues
  but a partitioned one share `job_common`) waits behind the start until then. Callers' transactions are request-short today.
- Inserts that go through the parent `pgboss.job` (pg-boss's cron `sendScheduledJobs`, used here only for `jobs.lost`, and the
  dead letter's copy into `jobs.giveup`) lock the partition only when the row is routed, after their snapshot. Such an insert
  could still carry the old dead letter. `jobs.lost` has always been at `jobs.giveup`, and a `jobs.giveup` copy's dead letter
  is null by design, so no current path hits this.

pre-review.sh output:

```
pre-review p6-f02-07-per-book-payment.m5-gathered: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-40/p6-f02-07-per-book-payment.m5-gathered
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f02-07-per-book-payment.m5-gathered: all checks passed
```

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/jobs/adapters/pg-boss/index.ts:94-98 | The doc comment says that "a write locks the table before" it reads the dead letter, so the lock "waits for every transaction that wrote an entry under the old dead letter" and "a write after it reads the new dead letter". That is not true for an insert through the parent `pgboss.job`. Postgres locks the `job_common` partition only when it routes the row, which is after the statement took its snapshot. pg-boss inserts this way in `sendScheduledJobs` and in the dead-letter copy (`dlq_jobs`). The card's residual risk 2 records this. The code comment does not. | Reproduced with a probe on PG 17, using plain tables shaped like pg-boss's. `insert into job select q.name, q.dl from q, pg_sleep(1)` started first. While it ran, the queue row changed, then `lock table job_common in share row exclusive mode` and the UPDATE ran and committed. The routed row arrived after that with `dl` null. No path hits this today, as the card says. Someone who adds a parent-routed insert for a queue whose dead letter changes would trust the comment and miss it. |

Notes:
- Diff 9cbfe9e..acb9494 touches only the two declared files; b947a70 is test-only.
- At b947a70: `tsc` exit 0; jobs + billing 39/40, the new test failing as expected. At acb9494: 40/40; both race tests 5/5; deleting the lock fails both. CI run 52755833109: Success on acb949436c7e….
- Removing the loop is safe: the lock waits for pg-boss's retry move, and the UPDATE then takes a fresh snapshot.
- Deadlock: none; at most about a 1 s delay when the wait queue reorders.
- Stall: writes to `job_common` wait while the lock is held (milliseconds today); with no `lock_timeout`, a transaction stuck idle stalls the start (residual risk 1).
- Injection: none; the table name is quoted as an identifier and values are bound parameters.
- Both residual risks are real (risk 2 reproduced as finding 1).
````

- Low 1: fixed at close in `75fd526` (the backfill's doc comment names the parent-routed inserts the lock does not cover; comment only), coordinator exception to rule 6, 2026-12-30.

## Handoff log

- 2026-12-30 coordinator: seeded by the closer of `p6-f02-07-per-book-payment.m4-gathered` (round 1 PASS), row 1 verbatim. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: done: test first (b947a70), fix (acb9494, owner-delegated 2026-12-30: recommended option, a lock on the queue's job table); CI run 52755833109 green; next: reviewer-code round 1, do not merge before PASS.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 1). author work complete; CI green on acb9494; do not merge before PASS
- coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52755833109 (comment-only change after)
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: merged by merge-card.sh at 419f6bd (suite: tsc exit 0; jobs + billing 40/40 pass), FACTORY_MERGE_INSTALL='npm ci --offline', AI keys emptied.

## Closure

Passed round 1; Low 1 fixed at close in 75fd526 (coordinator exception to rule 6); merged at 419f6bd
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to done/. round 1 PASS
