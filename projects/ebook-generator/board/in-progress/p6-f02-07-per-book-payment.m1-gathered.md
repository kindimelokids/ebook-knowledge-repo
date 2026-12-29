---
id: p6-f02-07-per-book-payment.m1-gathered
title: "Per-book payment: the dead letter of jobs' own queues, a held event in a caller's transaction, the missing money-path tests, the pool, the last-step alert"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/jobs, ebook-app/src/modules/billing, ebook-app/src/modules/db, ebook-app/test/billing.test.ts, ebook-app/test/db.test.ts, ebook-app/test/jobs.test.ts]
depends_on: [p6-f02-07-per-book-payment]
milestone: M1
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T23:04:36+0530
branch: card/p6-f02-07-per-book-payment.m1-gathered
created: 2026-12-29
---

# p6-f02-07-per-book-payment.m1-gathered — Findings gathered from round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the Mediums 3-8 and the Lows 10, 12 and 13 of `p6-f02-07-per-book-payment` round 1 (FAIL on Highs 1 and 2,
fixed in that card), verbatim from that card's §Review. Finding 3 comes first: it is a defect in what the card built
(`jobs.lost` and `jobs.giveup` dead-lettering with no definition). Findings 9 and 11 are map and ADR syncs, in
`architecture/known-issues-architecture-part2.md` §p6-f02-07-per-book-payment round 1.

## Acceptance criteria

- [ ] AC1 — Medium 3: `src/modules/jobs/adapters/pg-boss/index.ts:97-98, 122-123, 154, 159`. `jobs.lost` and `jobs.giveup` are never added to `defs`, but the dead-letter worker and the sweep look queues up there. `jobs.lost` still dead-letters to `jobs.giveup`. Concrete failure: "(a) Reproduced: a lost entry whose last step keeps failing through 5 retries (about 5 min) makes that slot's `jobs.lost` entry fail. Its `jobs.giveup` copy then throws "no queue of that name is defined" on each of up to 5,001 tries (about 31 days), and the failed rows are never deleted. (b) Reproduced: a waiting `jobs.giveup` copy deleted outside `jobs` (for example the owner clearing a listed copy, as account-deletion.md describes) becomes a `jobs_lost` row that no pass can clear. Every later pass then throws and every slot repeats (a): up to 2 junk rows per 10 minutes, flooding the owner's list of failed copies."
- [ ] AC2 — Medium 4: `src/modules/billing/billing.ts:174, 194-197`. Inside a caller's `db.tx` (the map allows this), an error that is not an SQL error is answered 500, but the caller's transaction keeps the writes `apply` already made. Concrete failure: "Reproduced: a mismatched capture, inside `db.tx`, whose owner alert (`messaging.send`) rejects. The answer is 500, yet the caller commits state `captured` and the spent event id. The provider's retry gets 200 "event already recorded", and the alert is never sent. No caller wraps this call in a tx yet."
- [ ] AC3 — Medium 5: `billing.ts:169-171 (tests)`. No test sends a capture of another amount to a `failed` payment (a late authorization). Concrete failure: "The mutant "skip the amount check when the state is `failed`" survives the full `npm test` and f02-pay. A regression like that would mark an underpaid late capture `unclaimed` and publish `PaymentConfirmed` with nobody noticing. The code is correct today."
- [ ] AC4 — Medium 6: `billing.ts:49 (tests)`. No test sends a second capture event to a held (`captured`) payment. Concrete failure: "The mutant that adds `captured` to `OPEN_FOR_CAPTURE` survives both suites. That regression would auto-confirm a held capture, which HANDOFF §Decisions 2026-12-29 forbids. The code is correct today."
- [ ] AC5 — Medium 7: `src/modules/db/adapters/postgres.ts:11-17, 29`. The pool's `max: 50` applies per process, but the comment ("max_connections, 100 by default, must stay above it") counts only one process. Concrete failure: "ADR 0002 Decision 1 runs web and worker on one Postgres, each with this pool: 2 x 50 = 100, which equals the default `max_connections` (embedded-postgres does not change it). At full use, any third client (psql, a migration) is refused with "too many clients". The pool size is not measured (open item 2 stays open)."
- [ ] AC6 — Medium 8: `pg-boss/index.ts:107-113, 127-131`. A last step that fails is retried and logged but never alerted. ADR 0002 §Queues requires an alert ("alerted at its first failure", "keeps it and alerts the owner"), and so does account-deletion.md's `jobs_lost` row. Concrete failure: "A `giveUp` that keeps failing (for `billing.events` that is the owner alert itself) retries for up to about 31 days with nobody told. `jobs` has no alert path. No acceptance criterion names this."
- [ ] AC7 — Low 10: `pg-boss/index.ts:69-73`. `ensureQueue` removes `deadLetter` before calling `updateQueue`, although pg-boss 12.43.0's `updateQueue` accepts it. Concrete failure: "A queue that already exists with no dead letter, or a different one, keeps it (for example in a local `.tmp/postgres` kept from older code), and its failed entries end with no last step. The read-back test only covers queues this code created."
- [ ] AC8 — Low 12: `pg-boss/index.ts:93-99 (tests)`. No test covers a dead-letter copy of a queue that this process does not define. Concrete failure: "The mutant "complete the copy silently" survives both suites. A regression like that would drop the entry's last step with no trace."
- [ ] AC9 — Low 13: `pg-boss/index.ts:53 (tests)`. No test pins the web role to `supervise: false` (ADR 0002 Decision 1, P9c). Concrete failure: "The mutant `supervise: true` survives both suites."

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/*/p6-f02-07-per-book-payment.md` §Review (round 1) and §Handoff log | the verdict these rows come from |
| `ebook-app/src/modules/jobs/`, `ebook-app/src/modules/billing/billing.ts`, `ebook-app/src/modules/db/adapters/postgres.ts` | what changes |
| `ebook-app/test/jobs.test.ts`, `ebook-app/test/billing.test.ts`, `ebook-app/test/db.test.ts` | where the new tests go |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Queues, capacity and the scheduler | AC1, AC6, AC7 |

## Out of scope

- Findings 9 and 11 (map and ADR 0002 sync): `architecture/known-issues-architecture-part2.md`.
- `ebook-app/test` files other than the three named in Files to load (`p6-f02-05a…` holds `ebook-app/test` too).
- Any real SIGKILL of a Postgres, and `ipcrm`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-29: written from `p6-f02-07-per-book-payment` round 1, Mediums 3-8 and Lows 10, 12, 13. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
