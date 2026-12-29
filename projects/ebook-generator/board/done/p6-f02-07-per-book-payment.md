---
id: p6-f02-07-per-book-payment
title: "Take a per-book payment on the local fake provider and confirm it exactly once"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/package.json, ebook-app/src/modules/db, ebook-app/src/modules/jobs, ebook-app/src/modules/billing, ebook-app/test/billing.test.ts, ebook-app/test/jobs.test.ts, ebook-app/test/db.test.ts]
depends_on: [p6-f02-02-topic-check, p6-f02-04-pay-tests, p6-f02-06-catalog-quote, p6-f02-map-sync-2]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f577650c
claimed_at: 2026-12-29T17:55:30+0530
branch: card/p6-f02-07-per-book-payment
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f02-07-per-book-payment — Take a per-book payment on the local fake provider and confirm it exactly once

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

`billing.pay('book', orderId, quote)` takes a payment of exactly the quoted amount through the fake payment provider
(the local stand-in, chosen by setting), and the provider's answer is recorded once and published once as
`PaymentConfirmed` or `PaymentFailed` on `billing.events`, through `jobs`. A surface split (`task-sizing.md`
§Splitting, 3): verified by `p6-f02-04`'s billing and jobs tests; the pay screen and the order's acceptance are
`p6-f02-11`. It creates `jobs` from the job-runner prototype (pg-boss behind the port, ADR 0002) and `billing`'s
per-book part. If it will not finish in one day, split it by the drift protocol (plan Risk 12).

## Why these dependencies

`p6-f02-02-topic-check` (`db`; and it edits `package.json` before this card), `p6-f02-04-pay-tests` (the failing
tests), `p6-f02-06-catalog-quote` (the `Quote` type `pay` takes; `billing` may call `catalog`).

## Acceptance criteria

- [x] AC1 — Given `p6-f02-04`'s billing and jobs tests, when this card ends, then each passes, unchanged.
- [x] AC2 — Given `billing.pay` with the fake adapter (`billing/adapters/fake/`; no vendor type in `index.ts`, ADR 0001
  Decision 5), when the fake checkout is completed, failed or cancelled, then `handleProviderEvent` records the
  payment `captured` then `unclaimed` and publishes `PaymentConfirmed`, or records `failed` and publishes
  `PaymentFailed`; a capture after `failed` is still taken; an event id already recorded does nothing (map `billing` row).
- [x] AC3 — Given a job a retry has moved while its first run is still going (ADR 0002 known issue 3's sleep), when the
  first run succeeds and `jobs` deletes its row, then the delete is fenced to the active attempt (pg-boss's
  `deleteJob` with the handler's attempt), nothing reaches `jobs_lost` and no `giveUp` runs, shown by a test
  (`adr/known-issues-adr.md` §ADR 0002 fix card .f1-retention-sweep, finding 1).
- [x] AC4 — Given the `jobs` adapter, then it never calls `deleteAllJobs`, `deleteQueue`, `redrive`, `fail` on a
  waiting job or `complete` with `includeQueued`, and no queue is `partition: true`, checked by a test (finding 2); the
  sweep's skip of a re-inserted id runs in a test (finding 4); on a fresh database `jobs`' migration runs after
  pg-boss's schema install (finding 6).
- [x] AC5 — Given each queue this card defines, when it is created, then its settings read back from pg-boss equal ADR
  0002's (retry limit, retry delay, retention), checked by a test (`adr/known-issues-adr.md` §ADR 0002 round 1,
  finding 8).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks rows 11, 12 | where this card sits |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC16, AC26, AC28) | the behaviour it serves |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `jobs`, `billing`), §Allowed calls, §Ports the map does not decide, §Rules every module keeps (3, 4, 5, 8, 9) | boundaries |
| `projects/ebook-generator/architecture/account-deletion.md` §What every owned item becomes (the `billing_` and `jobs` rows) | rule 8 |
| `projects/ebook-generator/adr/0001-payment-provider.md` §Decision | payments and the adapter boundary |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision, §Queues, capacity and the scheduler | the runner, keys, steps, settings |
| `projects/ebook-generator/prototypes/job-runner/README.md` | the prototype and its P1-P9 cases (app branch `card/p4-06-hosting-jobs`) |
| `projects/ebook-generator/architecture/provider-calls.md` §The rule, §Every other provider call | no provider call inside a `db.tx` |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9; §ADR 0002 fix card .f1-retention-sweep, findings 1-6 | loaded by the rule (`jobs`); AC3-AC5 |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2; §risk-001…f1-close-note-intent round 1; §risk-001…m1 round 1 | loaded by the rule (`billing`); about refunds, not built here |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |

## Out of scope

- Razorpay test mode, receipts, refunds, the billing country → feature 09's plan (`p5-05`).
- The pay screen, the event route, the worker entry, the order's acceptance → `p6-f02-11`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 3 items fixed (own mutants found two untested money paths, a forged event signature and a capture or failure after the claim, each now has a test; `tsc` named pg-boss's `IDatabase` wrongly, now `Db`).

- Round 1 High 1, scratch route (`src/app/scratch-bundle/route.ts`, imports `billing`'s `setup` and `createFakeProvider` and `jobs`' `createJobs`; deleted, never committed). Before the fix, `npm run build`: `Error: Module not found: Can't resolve './migrations'` at `src/modules/billing/index.ts:10:34` and the same for `jobs/adapters/pg-boss/index.ts`, import trace `./src/app/scratch-bundle/route.ts`. After the fix (`04bb97c`), `npm run build`: `✓ Compiled successfully`, `✓ Generating static pages (4/4)`, route table `ƒ /scratch-bundle` listed, no "Can't resolve". Regression tests `test/billing.test.ts` and `test/jobs.test.ts` "finds its migrations folder in a form the bundler resolves" failed on the old code and pass now; each module's `setup()` / `start()` still applies its migrations (the unchanged AC suite, 54 passing).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code). Author: `implementer`, Sonnet 5.5 at `high`.
- **Accepted exception, High 2 (coordinator decision 2026-12-29, owner-delegated: recommended option; recorded, not reverted):** `ebook-app/test` is added to this card's `modules:`. `p6-f02-05a-order-draft-kept.f1-language-cas-proven` holds it too; the two branches share no file (the reviewer's trial merge is clean, 115/115 together). This card writes only `test/billing.test.ts`, `test/jobs.test.ts` and `test/db.test.ts`, and no other file under `test/`.
- Round 1: FAIL, 2026-12-29. Two Highs (1, 2); the money path itself found sound. Verdict, verbatim (fresh `reviewer-code`, Opus 5.5 xhigh):

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/billing/index.ts:10; src/modules/jobs/adapters/pg-boss/index.ts:8 | Both modules find their migrations folder with `new URL('<dir>', import.meta.url)`, which the Next bundler (Turbopack) cannot resolve. The board's `p6-f02-migrations-path-bundles` fixes this same problem for metering, catalog and content-policy only. | A scratch route that imports `billing` and `jobs` makes `next build` fail with 2 errors: "Module not found: Can't resolve './migrations'" (billing) and "Can't resolve '../../migrations'" (jobs). `p6-f02-11` has to import both (the event route, `billing.setup()` in `src/instrumentation.ts`, the web `jobs`) but holds neither module, so it would have to stop for a re-cut. Under `next dev` every page answers 500 (05a's finding). |
| 2 | High | card `modules:`; test/billing.test.ts, test/jobs.test.ts (new), test/db.test.ts:99-131 | The diff writes to `ebook-app/test`, which the card does not declare. claim-protocol §Module exclusivity says to stop and release the card for a re-cut. | `p6-f02-05a` claimed `ebook-app/test` at 18:36, after this card's 17:55 claim. claim.sh would have refused that claim if `test` had been declared. 05a still holds it, now in review. The plan's re-cut ran the two cards side by side because "05a shares no module with 07", so two sessions wrote `test/` with no lock between them. Not Critical: no file is shared (05a `7c32796` touches 11 other files), a trial merge of 07 then 05a has no conflict, and the two cards' test files pass together (115/115). These own tests are the only ones that kill the forged-signature mutant and the `raw`-joins-tx mutant. |
| 3 | Medium | src/modules/jobs/adapters/pg-boss/index.ts:97-98, 122-123, 154, 159 | `jobs.lost` and `jobs.giveup` are never added to `defs`, but the dead-letter worker and the sweep look queues up there. `jobs.lost` still dead-letters to `jobs.giveup`. | (a) Reproduced: a lost entry whose last step keeps failing through 5 retries (about 5 min) makes that slot's `jobs.lost` entry fail. Its `jobs.giveup` copy then throws "no queue of that name is defined" on each of up to 5,001 tries (about 31 days), and the failed rows are never deleted. (b) Reproduced: a waiting `jobs.giveup` copy deleted outside `jobs` (for example the owner clearing a listed copy, as account-deletion.md describes) becomes a `jobs_lost` row that no pass can clear. Every later pass then throws and every slot repeats (a): up to 2 junk rows per 10 minutes, flooding the owner's list of failed copies. |
| 4 | Medium | src/modules/billing/billing.ts:174, 194-197 | Inside a caller's `db.tx` (the map allows this), an error that is not an SQL error is answered 500, but the caller's transaction keeps the writes `apply` already made. | Reproduced: a mismatched capture, inside `db.tx`, whose owner alert (`messaging.send`) rejects. The answer is 500, yet the caller commits state `captured` and the spent event id. The provider's retry gets 200 "event already recorded", and the alert is never sent. No caller wraps this call in a tx yet. |
| 5 | Medium | billing.ts:169-171 (tests) | No test sends a capture of another amount to a `failed` payment (a late authorization). | The mutant "skip the amount check when the state is `failed`" survives the full `npm test` and f02-pay. A regression like that would mark an underpaid late capture `unclaimed` and publish `PaymentConfirmed` with nobody noticing. The code is correct today. |
| 6 | Medium | billing.ts:49 (tests) | No test sends a second capture event to a held (`captured`) payment. | The mutant that adds `captured` to `OPEN_FOR_CAPTURE` survives both suites. That regression would auto-confirm a held capture, which HANDOFF §Decisions 2026-12-29 forbids. The code is correct today. |
| 7 | Medium | src/modules/db/adapters/postgres.ts:11-17, 29 | The pool's `max: 50` applies per process, but the comment ("max_connections, 100 by default, must stay above it") counts only one process. | ADR 0002 Decision 1 runs web and worker on one Postgres, each with this pool: 2 x 50 = 100, which equals the default `max_connections` (embedded-postgres does not change it). At full use, any third client (psql, a migration) is refused with "too many clients". The pool size is not measured (open item 2 stays open). |
| 8 | Medium | pg-boss/index.ts:107-113, 127-131 | A last step that fails is retried and logged but never alerted. ADR 0002 §Queues requires an alert ("alerted at its first failure", "keeps it and alerts the owner"), and so does account-deletion.md's `jobs_lost` row. | A `giveUp` that keeps failing (for `billing.events` that is the owner alert itself) retries for up to about 31 days with nobody told. `jobs` has no alert path. No acceptance criterion names this. |
| 9 | Medium | src/modules/billing/migrations/001-payments.sql:25-30 | The new `billing_event_ids` table is sound, but it differs from the map and has no row in account-deletion.md (rule 8). | Sound: its primary key spends each event id once across all payments, inside the handling transaction. An id list on `billing_payments` (the map's wording) could not do that without a lock across payments. But the map's `billing` Owns cell and account-deletion.md still name only `billing_payments`, so a deletion or planning card would miss the table. It holds an event id, a payment id and a time, so there is nothing to erase. Needs a map sync. |
| 10 | Low | pg-boss/index.ts:69-73 | `ensureQueue` removes `deadLetter` before calling `updateQueue`, although pg-boss 12.43.0's `updateQueue` accepts it. | A queue that already exists with no dead letter, or a different one, keeps it (for example in a local `.tmp/postgres` kept from older code), and its failed entries end with no last step. The read-back test only covers queues this code created. |
| 11 | Low | pg-boss/index.ts:154, 160 | `jobs.lost` is sent by `boss.schedule` with no `jobs:lost:<slot>` key (ADR 0002 "Every timed duty", map `jobs` row), and its settings have no ADR row. | The missing key causes no failure: pg-boss sends once per slot (E5), and a sweep pass is idempotent. The settings (5 retries, 60 s, no backoff, concurrency 1, expiry 900 s, 10 years) are workable; the dead letter is the unsound part (row 3). The ADR 0002 queue row and the map need syncing (known-issues-architecture §p6-f02-map-sync r2 finding 3). |
| 12 | Low | pg-boss/index.ts:93-99 (tests) | No test covers a dead-letter copy of a queue that this process does not define. | The mutant "complete the copy silently" survives both suites. A regression like that would drop the entry's last step with no trace. |
| 13 | Low | pg-boss/index.ts:53 (tests) | No test pins the web role to `supervise: false` (ADR 0002 Decision 1, P9c). | The mutant `supervise: true` survives both suites. |

Notes: Diff 631e716..ed86ee3 (15 files). Branch npm test 264 (263 pass, 1 skipped). f02-pay 68: 54 pass, 14 fail (all p6-f02-11 createOrders). No tests/ file changed; db.raw tests failing first. Trial merge onto 7e3901b clean: npm test 270 (269 pass), tsc 0, build 0, f02-pay 54/14, f02-quote 18/13. Mutants 19, run through full npm test plus f02-pay: 14 killed (forged signature and raw-joins-tx only by own tests), 5 survived (rows 5, 6, 12, 13, and a 60 s monitor interval). Kill-to-resume 12.1 s, no loss. Sound: amount and currency from stored quote; HMAC-SHA256 over event id and raw body with timingSafeEqual after length check; event ids spent under row lock with a primary key (replays, ten at once, reuse across payments); double capture; provider throw leaves row created; rollback; db.raw never in db.tx; SQL parameterised; pg-boss pinned 12.43.0; no TODO, skip or dead code. Merge-time collision with 05a unlikely (row 2). Not verified: hosted pool limits, Razorpay.
````

- Round 2: PASS, 2026-12-29. Verdict, verbatim (fresh `reviewer-code`, Opus 5.5 xhigh):

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|

Notes: Fresh reviewer-code, Opus 5.5. Diff 631e716..04bb97c (15 files); fix ed86ee3..04bb97c (4 files). Round 1 Mediums and Lows not re-graded (.m1-gathered, known-issues-architecture-part2).
High 1 closed. A scratch route importing billing's setup and createFakeProvider, jobs' createJobs and db: `next build` at 04bb97c "Compiled successfully", `ƒ /scratch-bundle` listed, no "Can't resolve"; route deleted afterwards. At run time Turbopack turns import.meta.url into a file URL under the app root (worked out at run time as the parent of `.next`), so the path is <root>/src/modules/{billing,jobs}/migrations. On a fresh Postgres the route's setup() and jobs.start() applied 001-payments.sql and 001-keys-and-lost.sql under `next start`, under `next dev`, and from an `output: 'standalone'` build copied outside the checkout (Next's file tracing copied both .sql files into it). No route calls setup() on the branch or on master fb73e47; master's register loads modules through Node, not the bundle. The two regression tests check the source text: they fail on ed86ee3 and pass on 04bb97c.
High 2 closed. The test/ diff is only billing.test.ts, jobs.test.ts and db.test.ts; the exception is recorded on the card; no test file is shared with 05a.
Branch: npm test 266 (265 pass, 1 skipped); f02-pay 54 of 68 pass, the 14 failures all p6-f02-11's.
Mutants: 16 run (B4, an enqueue key outside the tx, skipped at the coordinator's request), each through the full npm test and the f02-pay hand run; all 16 killed. Killed only by own tests: signature check removed, signature not covering the body, length-only signature check, `unclaimed` or `delivered` open for capture, db.raw joining the tx. Killed only by f02-pay: capture amount check dropped, currency check dropped, currency hard-coded INR, spent event id ignored, row lock removed, event id spent per payment, `unclaimed` open for failure, handleProviderEvent without tx, enqueue on the runner's own connection. Killed by both: capture amount check dropped, claim without its state condition.
Trial merge onto 7e3901b: npm test 272 (271 pass, 1 skipped), tsc 0, build 0, f02-pay 54/14, f02-quote 18/13. Master moved to fb73e47 (05a, 05b merged) during review; re-merged with no conflicts: tsc 0; build 0 (its 4 warnings are 05a's Edge warnings in instrumentation.ts); npm test 311: 309 pass, 1 skipped, 1 fail. The fail is 05a's start-up-database-app "AC4 ... temporary folder is removed", which saw another session's ebook-app-pg-* folder in the shared temp folder; it passes 4/4 run alone. f02-pay 54/14 (all "orders does not export onPaymentConfirmed (p6-f02-11)"), f02-quote 18/13 (p6-f02-09). Merges aborted.
Not verified: a hosted deploy, Razorpay, mutant B4.
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 2): the map's `billing` and `jobs` rows now carry what this card builds: `billing.on` for events (`subscribe` is the plan), `setup()`, `createBilling({now, jobs, catalog, provider, messaging, config: {OWNER_ALERT_EMAIL}})`, a capture of another amount or currency held `captured` with an owner alert `capture-mismatch`, the fake's `webhook(..., {eventId, amount?, currency?})` and header `x-fake-event-id`, and the sweep's queue `jobs.lost` (see `architecture/known-issues-architecture.md` §p6-f02-map-sync rows 5-7, 15-18). Open, in §p6-f02-map-sync round 2: finding 1 (the alert needs `messaging`, which no card this one depends on builds) and finding 3 (`jobs.lost` has no row in ADR 0002's queue table, so AC5 has no ADR values to read back for it). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (coordinator edit): now depends on `p6-f02-map-sync-2` (the map rows for `createOrders`' content-policy instance, `listFor`, `refundUnclaimed`, and `jobs`/`db`); added to `depends_on`. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2`): `ebook-app/src/modules/db` added to `modules:`. This card adds `db.raw(sql, args?)` for the pg-boss adapter, and `jobs` may call `db` (map rows `db`, `jobs`, Allowed calls; choices A23): pg-boss built with `db: {executeSql}` over `db.raw`, `send` inside a `db.tx` with pg-boss's per-call `db` option over `db.query`. Size the pool or measure it (known-issues-architecture-part2.md open item 2). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05` AC4): **keep going; this card does not need `createOrders`.** Its share of `tests/f02-pay` (AC1: "billing and jobs tests") is `billing-pay`, `billing-events`, `billing-invariants` and `jobs.test.ts` (with `helpers/boot-entry.ts`). Each builds its world with `lazyWorld([... 'billing', 'jobs', 'catalog', 'db'])` or `{jobsOnly: true}`, never `{orders: true}`, so `support.ts` never loads `orders/index.ts` or `accounts`; the `ref` a payment carries is a plain string (`uid('order')`). `orders-pay.test.ts` and `worker-kill.test.ts` (with `helpers/worker-entry.ts`) build `{orders: true}` and fail with "orders ... is not implemented (p6-f02-11)": they are not this card's, and stay failing until the orders base card and `p6-f02-11` land. Record them in Pre-flight as "expected red, not in AC1", and do not touch `src/modules/orders`, `content-policy` or `tests/`. Billing's tests do need `catalog` (merged, `631e716`) and `db` (on master; this card adds `db.raw`). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c (implementer, round 1 ready): branch `card/p6-f02-07-per-book-payment` at `ed86ee3` (ebook-app, pushed, not merged), off `631e716`. Built `db.raw` (+ pool max 50), `jobs` (pg-boss 12.43.0 exact, ADR 0002), `billing` per-book part with the fake provider. Failing first: `tests/f02-pay` hand-run before any code 68 tests, 0 pass, 68 fail; `db.raw` tests committed failing (`82a4e62`) before the code (`72f3255`). After: `tests/f02-pay` 68 tests, **54 pass, 14 fail**; the 14 are all `p6-f02-11`'s and say so (`orders does not export createOrders(...)`): `orders-pay.test.ts` 12 and `worker-kill.test.ts` 2. Passing: `jobs.test.ts` 19, `billing-pay.test.ts` 26, `billing-events.test.ts` 6, `billing-invariants.test.ts` 3. `tests/PENDING` line for `tests/f02-pay` is kept for `p6-f02-11`. Full `npm test` 264 pass, 0 fail; `tsc` clean; `npm run build` ok; `git status` clean. No `tests/` file edited.
- AC to evidence (all in `tests/f02-pay` unless noted): AC1 the whole run above (jobs, billing-pay, billing-events, billing-invariants unchanged and green). AC2 `billing-pay.test.ts` (completed, failed, cancelled, capture after failed, event id twice/ten at once, racing events, id reused, unknown order, malformed, claim, capture mismatch), `billing-events.test.ts` (record and enqueue one tx, both ways), `billing-invariants.test.ts`; own `test/billing.test.ts` 11. AC3 `jobs.test.ts` two AC3 tests (retry waiting; retry already running), mutant "unfenced delete" killed by both. AC4 `jobs.test.ts` static ban test, no partition, sweep skip of a re-inserted id, fresh-database start twice, schedule row `jobs.lost` `*/10 * * * *` and an entry on `jobs.lost` run by the worker with no hand call. AC5 `jobs.test.ts` and `billing-pay.test.ts` read-back of `jobs.giveup` and `billing.events` against ADR 0002.
- Own mutants on the money paths (each applied alone to `billing.ts`, the fake or the runner, run against the billing and jobs suites, then reverted; script not committed). KILLED: amount sent +1; quote's price, currency, user or the whole quote comparison removed; capture amount, capture currency or whole mismatch check removed (a mismatch confirmed); signature check removed (killed **only by own test**, the AC suite does not reach it: its malformed bodies fail for other reasons); capture guard removed (double capture, killed by own test); failure guard removed; event id never spent; row lock removed (killed by the invariants test, a race, ran once); `claim` without its state predicate; runner: unfenced delete on success (both AC3 tests); no queue settings update on drift. SURVIVED: "recorded amount is the caller's price" (equivalent: `pay` refuses unless the caller's price equals the stored one, and each comparison mutant above is killed); a no-op rewrite I wrote for "publish outside the tx" (not a mutant; the rollback tests of `billing-events.test.ts` cover that path, not mutated).
- Choices and gaps for the reviewer and the planner (none changes a criterion): (1) the map's `billing_payments` "with the provider event ids seen" is a second table `billing_event_ids (event_id primary key, payment_id)`, so an id is unique across payments under concurrency; map text to sync. (2) The fake signs its events (`x-fake-signature`, HMAC per fake instance, beside the map's `x-fake-event-id`), so "not the provider's" is a real check; the Razorpay adapter's signature check stays `p5-05`'s. (3) `pay` makes the intent row, then the provider order outside any transaction; if the order call throws the row stays `created` with no provider order (not `failed`: the provider may have made it); `recheck` is later. (4) Not built, no criterion and no caller yet: `jobs.step`/`jobs_steps`, generic `jobs.schedule(name, cron, handler)` (only the `jobs.lost` schedule), `billing.unclaimed`, `billing.eraseUser`, `refundableNow`, `refund*`, receipts. (5) `jobs.lost` has no row in ADR 0002's queue table (open in known-issues-architecture-part2 §p6-f02-map-sync round 2, finding 3): defined as retry limit 5, delay 60 s, dead letter `jobs.giveup`, concurrency 1, expiry 900 s. (6) Pool: `db`'s pool is 50 connections, from the queue table (24 handler slots, a connection each for the handler's `db.tx` and the runner's settle: 48, plus supervision), not measured under load; open item 2 stays for `p4-07`'s M5. (7) The owner alert for a given-up event is `PaymentConfirmed-given-up` / `PaymentFailed-given-up`, key `alert:<paymentId>:<reason>`; `messaging` is the injected object (map-sync round 2, finding 1: no card builds it before this one). (8) Several workers on one database whose queue sets differ retry a dead-letter copy until the right one takes it; one worker stack per database, as the suite assumes. (9) The fake's event URL `http://localhost/api/billing/events` is a placeholder for `p6-f02-11`'s route. (10) The own tests (`test/jobs.test.ts`, `test/billing.test.ts`) were written after the code, for coverage the AC suite lacks; the AC suite and the `db.raw` tests were failing first.
- Next session: review round 1 (`reviewer-code`, Opus 5.5 xhigh); the branch is not merged. If the review passes, merge `card/p6-f02-07-per-book-payment` per `definition-of-done.md` §Closing order; `p6-f02-11` removes the `tests/f02-pay` PENDING line.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 1). implementer done: branch card/p6-f02-07-per-book-payment ed86ee3 pushed, not merged; f02-pay 54 of 68 pass, 14 are p6-f02-11 (orders)
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to in-progress/. round 1 FAIL: fix Highs 1 and 2

Round 1 fixes (Highs only; the Mediums and Lows are `p6-f02-07-per-book-payment.m1-gathered`, findings 9 and 11 are in `architecture/known-issues-architecture-part2.md`):

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | scratch route plus `npm run build`: 2 "Can't resolve" errors (Pre-flight) | `billing/index.ts` and `jobs/adapters/pg-boss/index.ts`: `join(dirname(fileURLToPath(import.meta.url)), ...)`, as `orders` does; two regression tests | same route, `npm run build` passes (Pre-flight); `npm test` 266 pass; f02-pay 68: 54 pass, 14 fail (all `p6-f02-11`'s `createOrders`) |
| 2 | by the claim record (05a claimed `test` at 18:36) | `ebook-app/test` in `modules:` (this log), restricted to three files | `git diff 631e716..HEAD --stat -- test` names only `db.test.ts`, `jobs.test.ts`, `billing.test.ts` |
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: round 2 prepared after round 1 FAIL. Coordinator decision 2026-12-29 (owner-delegated, recommended option): `ebook-app/test` added to `modules:` (High 2 accepted as a recorded exception; 05a holds it too, no shared file). High 1 fixed at `04bb97c` (pushed, not merged). Mediums 3-8 and Lows 10, 12, 13 seeded as `todo/p6-f02-07-per-book-payment.m1-gathered`; Medium 9 and Low 11 added to `architecture/known-issues-architecture-part2.md` (`known-issues-rule.sh` ok); the map is not edited. Checks: `npm test` 266 pass 0 fail; f02-pay hand run 68 tests, 54 pass, 14 fail (`p6-f02-11`); `tsc` clean; `build` ok; `git status` clean. `tests/PENDING` line kept for `p6-f02-11`. Note for round 2: the migrations folder is found the way `orders` does; whether the bundled output carries the `.sql` files at run time is the same question for every module (`p6-f02-migrations-path-bundles`), not tested here.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 2). round 2 ready: High 1 fixed 04bb97c, High 2 recorded exception; branch pushed, not merged

- 2026-12-29 coordinator: `modules:` narrowed from `ebook-app/test` to the three test files the round 1 exception allows, so prefix-aware claims (p0f-65) do not hold every test-file card behind this one. Branch diff touches only these three (round 1 and plan reviewers checked).
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: round 2 PASS; merged `card/p6-f02-07-per-book-payment` into ebook-app master at e83ce0c (`merge-card.sh` exit 0, full suite green in its own worktree). `tests/f02-pay` stays in `tests/PENDING` for `p6-f02-11` (14 tests, all `createOrders`/`onPaymentConfirmed`). Next: `p6-f02-07-per-book-payment.m1-gathered` (todo).

## Closure

Passed round 2; round 1 Mediums/Lows in `.m1-gathered` and known-issues-architecture-part2; merged at e83ce0c
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to done/. Passed: round 2 VERDICT: PASS
