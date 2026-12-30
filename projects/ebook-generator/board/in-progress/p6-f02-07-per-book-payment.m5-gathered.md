---
id: p6-f02-07-per-book-payment.m5-gathered
title: "Per-book payment m5: the dead-letter backfill and an enqueue left open across the start"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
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

- [ ] AC1 — Finding 1 (Low), verbatim: `src/modules/jobs/adapters/pg-boss/index.ts:98-105` — The repeated backfill still misses an entry that was enqueued in a transaction left open across the start. pg-boss's insert takes `COALESCE("deadLetter", q.dead_letter)` when the statement runs (node_modules/pg-boss/dist/plans.js:3294). An insert that is not yet committed does not block the UPDATE, and the check SELECT cannot see it. This is a different race from finding 3, and the card did not set out to fix it. *Concrete failure:* On the first start that changes a queue's dead letter, a caller's `db.tx` calls `jobs.enqueue` before `updateQueue` commits and commits after the backfill's last check. Its entry keeps `dead_letter` null. If its retries run out before the next start, it ends `failed` with no copy and no last step. I worked this out from the SQL and did not reproduce it. `billing.events` has retryLimit 5000, so the next start almost certainly repairs it first.
  Met when the finding no longer holds in the files it names, with a test written first that fails without the fix, and the fix is recorded per the review loop.
- [ ] AC2 — The fix has a test that fails without it, written first and committed first. If the race cannot be made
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation kind) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 coordinator: seeded by the closer of `p6-f02-07-per-book-payment.m4-gathered` (round 1 PASS), row 1 verbatim. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
