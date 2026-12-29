---
id: p6-f02-07-per-book-payment.m1-gathered
title: "Per-book payment: the dead letter of jobs' own queues, a held event in a caller's transaction, the missing money-path tests, the pool, the last-step alert"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/jobs, ebook-app/src/modules/billing, ebook-app/src/modules/db, ebook-app/test/billing.test.ts, ebook-app/test/db.test.ts, ebook-app/test/jobs.test.ts]
depends_on: [p6-f02-07-per-book-payment]
milestone: M1
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T23:04:36+0530
branch: card/p6-f02-07-per-book-payment.m1-gathered
created: 2026-12-29
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 0 items fixed after the check (the full suite, tsc and build were green on the first run of the final code).

Branch `card/p6-f02-07-per-book-payment.m1-gathered` (ebook-app, pushed, not merged), off `origin/master` `e83ce0c`. Tests first, failing: `ea55075` (own tests: jobs 7 failing, billing 1, db whole file); code: `25ae40a`.

| AC | Evidence |
|---|---|
| AC1 (a) | `test/jobs.test.ts` "a jobs.lost entry that keeps failing ends through the dead letter": failed first (25 s timeout, copy kept for ever), passes. `jobs.lost` and `jobs.giveup` have a definition of their own (`ownQueues`, no last step) |
| AC1 (b) | "a waiting jobs.giveup copy deleted outside jobs leaves a lost row that one sweep clears": failed first ("no queue jobs.giveup is defined"), passes |
| AC2 | `test/billing.test.ts` "inside a caller's db.tx, an owner alert that rejects throws out of the call...": failed first ("Missing expected rejection"). `handleProviderEvent` rethrows when `db.inTx()`; outside a tx still 500 with nothing left (own test, passes before and after). `db.inTx` tested in `test/db.test.ts` |
| AC3 | "a capture of another amount after the payment failed is held..." passes (the code was right); mutant M7 kills it |
| AC4 | "a second capture event, of the right amount, to a held payment moves nothing..." passes; mutant M8 kills it |
| AC5 | `db.connect(url, {poolMax})` (default 50, the worker's; invalid refused); comment rewritten as per process with the budget (50 + 20 leaves 30 of 100). `test/db.test.ts` observes at most 3 sessions with a ceiling of 3. The pool size is still not measured (open item 2 stays) |
| AC6 | `JobsOptions.alertOwner` (injected: `jobs` is rank 0 and reaches no `messaging`). Copy path: key `jobs:giveup:<copy id>`; sweep path: `jobs:lost:<job id>`; once per key per process, an alert that throws is retried at the next failure; no alert given: logged. Tests: failing last step alerted once over 3 failures after the first alert threw; a lost row alerted once over 2 passes; a copy of an undefined queue |
| AC7 | `ensureQueue` now passes `deadLetter` to `updateQueue` (`null` for `jobs.giveup`, which clears one an older start gave it). Two tests failed first, pass |
| AC8 | "a dead-letter copy of a queue this process does not define stays, is retried, and is alerted once": passes; mutant M4 (complete silently) killed |
| AC9 | "a web instance registers as neither supervising nor scheduling, and a worker as both" (reads `pgboss.instance`): passes; mutants M5 and M5b killed |

Runs on the final code: full `npm test` 344 tests, 343 pass, 1 fail: `start-up-database-app` AC4 "temporary folder is removed", the 05a test that sees other sessions' `ebook-app-pg-*` folders in the shared temp folder (round 1 of the parent card saw the same); alone it passes 4/4. `tests/f02-pay` hand run 68 tests, 54 pass, 14 fail, all `p6-f02-11`'s (`orders does not export ...`), as before. `tsc --noEmit` 0. `npm run build` 0. `git status` clean. No `tests/` file edited.

Mutants (12, each run through its own test file only, not the full suite): M1 jobs-owned queues not looked up: killed (4). M2 `updateQueue` without `deadLetter`: killed (2). M3 alert at every failure: killed (3). M4 missing source completed silently: killed (1). M5 web `supervise: true`: killed. M5b web `schedule: true`: killed. M6 billing swallows inside a caller's tx: killed. M7 amount check skipped when `failed`: killed. M8 `captured` open for capture: killed. M9 `poolMax` ignored: killed. M10 `inTx` always false: killed. M11 sweep sends no alert: killed. None survived.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: PASS, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 at `xhigh`). Verdict, verbatim:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/jobs/index.ts:18; src/modules/db/index.ts:17; callers: master 5fb0163 src/app/composition.ts:22 and p6-f02-11's worker entry | `alertOwner` and `poolMax` are built, but no caller passes them and no card is set to. `p6-f02-11`, which creates the worker entry and the web `jobs`, names neither. | Once p6-f02-11 lands as carded, the worker's `createJobs({now, role: 'worker'})` has no `alertOwner`. A `billing.events` last step that keeps failing is then only logged for about 31 days (parent Medium 8, still live in the running app). The web's `connect(url)` (composition.ts:22) and the worker's `connect` both take the default 50. That is 100, Postgres's default `max_connections`, so at full use a third client is refused (parent Medium 7). |
| 2 | Medium | projects/ebook-generator/architecture/module-map.md:55 (`billing` row); src/modules/billing/billing.ts:189-200 | The map says `handleProviderEvent` "never throws; may run inside a caller's `db.tx`". It now throws inside one. | p6-f02-11 builds the event route, and any in-tx caller, from the map. A caller that trusts "never throws" has no handler for the throw. Nothing tells it that it alone must roll back, so the next planner reads a contract the code no longer keeps. |
| 3 | Medium | projects/ebook-generator/architecture/module-map.md:39 (`db` row) | `db.inTx()` and `connect(url, {poolMax?})` are public but missing from the map. | A planner cannot learn that the web process must pass a smaller `poolMax` (row 1). `p6-f03-02`, now in review, already works around "db has no in-a-transaction call" with two `txid_current()` reads. |
| 4 | Medium | projects/ebook-generator/architecture/module-map.md:40 (`jobs` row) | `createJobs`'s `alertOwner(alert)` and `LastStepAlert {key, queue, owner, entryId, reason}` are missing from the map. So is the sender's duty to send once per `key`. | `jobs` remembers delivered alerts only in memory (pg-boss/index.ts:75). "Once per key" across worker restarts therefore holds only if the sender dedupes by `key`. A planner wiring row 1 from the map learns neither the hook nor that duty. A sender that does not dedupe emails the owner again after every restart, for every failing entry. |
| 5 | Low | src/modules/jobs/adapters/pg-boss/index.ts:85 | `updateQueue` changes only entries made after it. pg-boss copies `dead_letter` onto each job when it is inserted (`plans.js` `COALESCE("deadLetter", q.dead_letter)`). An entry already waiting when a start brings its queue to `jobs.giveup` keeps no dead letter. The AC7 tests read back only the queue row. | Reproduced: a queue with `dead_letter` null and one entry waiting, then a worker start with this code. The queue now reads `jobs.giveup`, but the entry still has `dead_letter` null. Its handler fails at retryLimit 0, and it ends `failed` with 0 copies and `giveUp` run 0 times. |
| 6 | Low | src/modules/billing/billing.ts:200 | `inTx()` calls `connected()`, which throws when no pool is open. Outside any tx, an event that arrives while `db` is not connected now throws instead of answering 500. | Reproduced: after `db.close()`, a valid fake capture makes the call reject with "The database is not connected". At e83ce0c the same call answered 500. Next turns the throw into a 500, so the provider still resends and no event is lost. |
| 7 | Low | test/jobs.test.ts:184, 203, 233 | No test asserts the alert's `entryId` on the dead-letter path, or its `owner` on the sweep path. | Mutant `entryId: job.id` (the copy's id, not the failed entry's) survives the full `npm test` and f02-pay. So does mutant sweep `owner: 'unknown'`. A regression like either would point the owner at the wrong row, or at no module. |

Notes: Diff e83ce0c..25ae40a, 8 files, all in modules; tests first (ea55075). AC1: both parent cases reproduced on e83ce0c and cleared on 25ae40a. AC2 sound: tx marker per async context; no savepoints, so only the outermost owner rolls back; a caller that lets the error out loses no event and gets no 200 with nothing written. AC6: once per key per process; across restarts only if the sender dedupes by key; retries bounded. AC7: null for jobs.giveup safe for in-flight queues. Mutants: 17, of which 15 were killed by the card's own tests and 2 survived (row 7). Trial merge onto 5fb0163: tsc 0, npm test 402 (400 pass, 1 skip, 1 = AC4 shared-tmpdir flake, alone 4/4), f02-pay 54/14 unchanged, build 0. Merge aborted.
````

- Follow-ups (a code card's Mediums and Lows become cards, `review-loop.md` §Follow-up cards): row 1 appended to `p6-f02-11-pay-accepts-order` as AC6 (coordinator decision 2026-12-30, owner-delegated); rows 2-4 are `todo/p6-f02-07-per-book-payment.m2-gathered`, which `p6-f02-11` now depends on; rows 5-7 are `todo/p6-f02-07-per-book-payment.m3-gathered`.

## Handoff log

- 2026-12-29: written from `p6-f02-07-per-book-payment` round 1, Mediums 3-8 and Lows 10, 12, 13. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2 (implementer, ready for review): branch above at `25ae40a`, pushed, not merged. Test files touched, all named in `modules:`: `test/jobs.test.ts`, `test/billing.test.ts`, `test/db.test.ts`. Choices and gaps: (1) interface additions to sync into `architecture/module-map.md` (not done here): `db.inTx()`, `db.connect(url, {poolMax?})`, `createJobs({..., alertOwner?(alert)})` and type `LastStepAlert {key, queue, owner, entryId, reason}`; `app` must pass `alertOwner` (messaging, one email per `key`) and a smaller `poolMax` for the web process, no card wires either yet; ADR 0002 §Queues may name the alert hook. (2) `billing.handleProviderEvent` now throws inside a caller's `db.tx` (module-map said "never throws"). (3) AC3 and AC4 needed tests only: the code was right. (4) Alerts carry ids and a reason, never an entry's payload; the account-deletion row says "contact included": left for the planner. (5) Mutants ran through the own test file of each change, not the full suite.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). ready for review: ebook-app branch card/p6-f02-07-per-book-payment.m1-gathered at 25ae40a, pushed, not merged
- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2 (closer): round 1 PASS. Row 1 appended to `p6-f02-11-pay-accepts-order` as AC6; rows 2-4 seeded as `todo/p6-f02-07-per-book-payment.m2-gathered` (a `depends_on` of `p6-f02-11`); rows 5-7 as `todo/p6-f02-07-per-book-payment.m3-gathered`. Merged `card/p6-f02-07-per-book-payment.m1-gathered` into ebook-app master at 6758e19 (`merge-card.sh`: the first run's only failure was `start-up-database-app` AC4, the shared-temp-folder flake; the second run, 5 minutes later, exit 0, full suite green).

## Closure

Passed round 1; round 1 Mediums/Lows are `p6-f02-11` AC6, `.m2-gathered` and `.m3-gathered`; merged at 6758e19
- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2: released to done/. Passed: round 1 VERDICT: PASS
