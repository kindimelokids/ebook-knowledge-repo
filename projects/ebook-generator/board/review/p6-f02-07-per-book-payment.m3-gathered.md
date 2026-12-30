---
id: p6-f02-07-per-book-payment.m3-gathered
title: "Per-book payment m3: a waiting entry's dead letter, billing before the pool is open, the alert's ids pinned"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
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
- Round 1: pending (author released 2026-12-30; branch `card/p6-f02-07-per-book-payment.m3-gathered` head 2b9fc3b)

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2: seeded by the closer of `p6-f02-07-per-book-payment.m1-gathered` (round 1 PASS), rows 5-7 verbatim, coordinator decision 2026-12-30. Not claimed.
- 2026-12-30 coordinator: added `ebook-app/test/billing.test.ts` to `modules:` for the row 6 regression test.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: done: tests first, the three fixes, pre-flight; next: reviewer-code round 1, then merge. Residual: the worker-entry AC4 SIGTERM test fails on the base too under load.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 1). 
