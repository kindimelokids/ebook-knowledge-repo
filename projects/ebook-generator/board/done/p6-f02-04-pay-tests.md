---
id: p6-f02-04-pay-tests
title: "Write failing tests for a per-book payment confirmed once accepting its order once"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: done
modules: [ebook-app/tests/f02-pay]
depends_on: [p6-f02-01-order-form.f1-no-word-outside-t, p6-f02-02-topic-check, p6-f02-01-order-form.m1-gathered, p6-f02-map-sync]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T15:05:37+0530
branch: card/p6-f02-04-pay-tests
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f02-04-pay-tests — Write failing tests for a payment confirmed once accepting its order once

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Interfaces for map-sync to rule on](#interfaces-for-map-sync-to-rule-on)
9. [Handoff log](#handoff-log)

## Goal

A test-first card: a failing suite in `ebook-app/tests/f02-pay/` for the money path, before `jobs`, `billing`
(`p6-f02-07`) and the order's acceptance (`p6-f02-11`) exist. Its invariants are not obvious: provider events come
more than once, a capture can follow a failure, and a crash can fall between the capture and the acceptance.

## Why these dependencies

`p6-f02-01-order-form`: it sets up the test runner. The suite is written against module-map's interfaces of `jobs`,
`billing` and `orders` and ADR 0001's fake provider, which do not exist yet.

Added after round 1 (coordinator edit 2026-12-29 (p6-f02-04 round 1)): `p6-f02-02-topic-check` (it built `db`, which the
suite connects to), `p6-f02-01-order-form.m1-gathered` (the test glob and the `.tsx` loader) and `p6-f02-map-sync` (the
interfaces the suite follows).

## Acceptance criteria

- [ ] AC1 (round 2 High 1: two tests need `refundUnclaimed`, out of 07 and 11's scope; fixed in `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key`) — Given the criteria of `p6-f02-07` and `p6-f02-11`, when the suite runs, then each has a test named after it,
  and each fails with a message naming the missing behaviour, not an import error.
- [x] AC2 — Given the invariants, then the suite states and asserts them: a provider event whose event id is recorded
  does nothing; a `PaymentConfirmed` published in a `db.tx` that rolls back is never delivered (ADR 0002 Decision 3);
  `billing.claim` returns true once per payment; the amount sent to the provider is the quote's, never the current
  price (f02 AC16; map rule 5).
- [ ] AC3 (round 2 High 2, Mediums 3-4: the capture-mismatch fixture does not tell two payments' alerts apart; fixed in `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key`) — Given the fixtures (fake checkout completed, failed, cancelled; a confirmation delivered twice; a capture
  after `failed`, Razorpay's late authorisation; the worker killed between the capture and the acceptance), when the
  suite runs, then each ends with one accepted order or none, and no payment is captured without its order accepted
  or held `unclaimed` (f02 AC26, AC28).
- [x] AC4 — Given a job whose first run is still going when a retry of it starts (ADR 0002 prototype case P9b), when the
  first run succeeds, then the suite expects no `giveUp` and no `jobs_lost` row, so `p6-f02-07` AC3 has its test
  (`adr/known-issues-adr.md` §ADR 0002 fix card .f1-retention-sweep, finding 1).
- [x] AC5 — Given the finished suite, then the exact command to run it (with the local Postgres it needs) and the
  expected failures are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks rows 11, 12 | the cards these tests are for |
| `projects/ebook-generator/board/todo/p6-f02-07-per-book-payment.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC16, AC26, AC28) | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `jobs`, `billing`, `orders`), §Allowed calls (`orders` row) | the interfaces under test |
| `projects/ebook-generator/adr/0001-payment-provider.md` §Decision | payments and the boundary |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision, §The core-first slice, traced | enqueue in the tx, restarts |
| `projects/ebook-generator/prototypes/job-runner/README.md` | P1-P9: the cases already shown |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9; §ADR 0002 fix card .f1-retention-sweep, findings 1-6 | loaded by the rule (`jobs`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2; §risk-001…f1-close-note-intent round 1; §risk-001…m1 round 1 | loaded by the rule (`billing`); about refunds, which these tests do not cover |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |

## Out of scope

- Making them pass → `p6-f02-07`, `p6-f02-11`. Refunds of any kind → `p5-05`'s plan; receipts → `p5-05`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (test-first card) on 2026-12-29: 3 items fixed in
  the first pass (an import error reworded as a missing-behaviour message; 5 type errors; a worker-down test in a file with
  its own worker), and again after round 1 FAIL and the map-sync rulings, with Criticals 1-3 and Highs 4-8 fixed and no
  further item: each test fails naming the missing module (68 of 68; not an import error), `tsc --noEmit` on the suite is
  clean, fixtures include empty, maximum, malformed and the middle case, invariants are stated (VERIFY.md), nothing passes
  against no implementation.

Evidence: app branch `card/p6-f02-04-pay-tests`, rebased onto ebook-app master `c750d6a`: tests `a518ef0`, round 1 fixes
`a850600`, the map-sync rulings `2ab29a2`; pushed. **Not merged at closure** (coordinator decision 2026-12-29): the branch
merges with its implementer, `p6-f02-07`, and with `p6-f02-11` if `p0f-63` AC6 applies. 68 tests in six files under
`tests/f02-pay/`. Run, expected failures and the table below are in the handoff log. The SQL the suite relies on was
checked against a real pg-boss 12.43.0 on a throwaway Postgres 17 in scratch (not committed): `forceRetry` makes a second
run start while the first still runs, with `retry_count` 1; the delete-and-insert of one id in one statement fires the
guard trigger and leaves the row; an insert trigger on `pgboss.job` makes `send` fail, also in a transaction; the
`pgboss.queue` and `pgboss.schedule` columns and `create database` work. No reference implementation was written, so the
passing side of each test is unproven until `p6-f02-07` and `p6-f02-11` run it.

| AC | Evidence (test file, test name prefix) | Met? |
|---|---|---|
| AC1 each criterion of `p6-f02-07` and `p6-f02-11` has a test named after it, failing with a message naming the missing behaviour | 07 AC2: `billing-pay.test.ts` "p6-f02-07 AC2: ..." (about 24 tests: completed, failed, cancelled, capture after failed, failure after capture, event id recorded, racing events, reused id, unknown order, malformed events, claim x3, tampered quote, bad amounts, retry, record shape, no network, no vendor type). 07 AC3-AC5: `jobs.test.ts` "p6-f02-07 AC3/AC4/AC5: ..." (8). 11 AC2-AC4: `orders-pay.test.ts` "p6-f02-11 AC2/AC3/AC4: ..." (8); 11 AC5 kill half: `worker-kill.test.ts`. 07 AC1 and 11 AC1 ("tests pass unchanged") are for the implementers. Failure messages (68 of 68 today): "billing ... is not implemented yet: src/modules/billing/index.ts does not exist (p6-f02-07 makes this pass)", the same for `jobs`, and "orders does not export createOrders(...): orders (payment accepts the order) is not implemented (p6-f02-11)" | yes (11 AC5's "run command starts a new worker" has no test: no such command exists; see VERIFY.md) |
| AC2 invariants stated and asserted: recorded event id does nothing; a rolled-back `PaymentConfirmed` never delivered; `claim` true once; amount is the quote's | VERIFY.md §Invariants 1-10. `billing-pay.test.ts` "an event id already recorded does nothing"; `billing-events.test.ts` "ADR 0002 Decision 3: ... rolls back is never delivered" (+3); `billing-pay.test.ts` "billing.claim returns true once per payment, even when many callers race"; "f02 AC16: the amount sent to the provider is the quote" (+2); `billing-invariants.test.ts` (5 seeds x 6 payments, six orders of capture/failure/cancel, 25 random quotes) | yes |
| AC3 fixtures: completed, failed, cancelled, confirmation twice, capture after failed, worker killed between capture and acceptance; one accepted order or none, no capture without an accepted order or held unclaimed | `orders-pay.test.ts` "p6-f02-11 AC2" (completed), "AC4" failed / cancelled / late capture / delivered twice (event twice and handler twice) / second payment, and `assertNoStrayCapture` after each; `worker-kill.test.ts` "a capture while no worker runs" and "a worker killed while it holds the confirmation" (real child process, SIGKILL) | yes |
| AC4 first run still going when a retry starts: no `giveUp`, no `jobs_lost` row | `jobs.test.ts` "p6-f02-07 AC3: a first run that succeeds while its retry is waiting ..." and "... while its retry is already running does not delete the retry's row" (the second also asserts the row stays `active`, `retry_count` 1) | yes |
| AC5 exact command and expected failures in the handoff log | handoff log below | yes |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: FAIL, 2026-12-29 (reviewer-code, Opus 5.5 xhigh, a fresh reviewer; the verdict as recorded by the coordinator, coordinator edit 2026-12-29 (p6-f02-04 round 1)):

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Critical | tests/f02-pay/billing-pay.test.ts:322-340 | The map rule 9 test counts open transactions by running a `pg_stat_activity` query through `w.db.query` from the fake provider's `onCall`. `db` (app main 14e521c, from p6-f02-02) joins an open `db.tx` through AsyncLocalStorage. So inside a transaction the query runs on that transaction's own connection, which is busy running it and not idle. | Scratch run with main's `db` and a real embedded Postgres. A provider call made inside `db.tx` counts 0 open transactions, also when `onCall` runs after `setImmediate`. The same query on a separate connection counts 1. A `pay` that calls the provider with the payment's transaction open therefore passes, which breaks map rule 9. |
| 2 | Critical | billing-events.test.ts:72-90 | The test is named "a handler that fails once is run again". It asserts only that the failing subscriber ran once (`thrown`) and that the suite's own `seen` subscriber got the event. It never asserts that the failing subscriber ran a second time. | A dispatcher that catches a subscriber's error and moves on passes: `thrown` true, `seen` 1, claim true once. Suppose the subscriber that fails is `orders`' handler, for example on a deadlock or a dropped connection. Its event is never retried, the payment stays `unclaimed` and the order is never accepted, yet the user was charged. orders-pay.test.ts:146-163 also passes this broken dispatcher. |
| 3 | Critical | orders-pay.test.ts:184-200 | The test is named "the order's acceptance and its claim are one transaction". It only checks that claim and acceptance agree after a run with no failure. Nothing makes acceptance fail after the claim. worker-kill.test.ts:55 kills the worker before `orders`' handler starts, because the hanging subscriber is registered first (helpers/worker-entry.ts:13). | Mutant: an `orders` handler that claims in one transaction and accepts in a second passes all 8 orders tests and both kill tests. A crash or error between the two leaves the payment claimed and the order not accepted. Every redelivery then finds the payment out of `unclaimed` and does nothing (map `orders` row). The user is charged, gets no book, and `billing.unclaimed` does not list the payment. |
| 4 | High | support.ts:256-260 | `quoteFor` does not await `catalog.quote`. In the map the quote is stored (`catalog_quotes`, "stored with userId"). p6-f02-03's suite awaits every catalog call, and VERIFY.md:79 says catalog calls may be async. | Take an async catalog, the kind p6-f02-06 builds for p6-f02-03's suite. `quoteFor` returns a Promise and `!q.refused` passes. Then `q.price.minor` throws a TypeError, or `billing.pay` receives a Promise and refuses. 30 of the 32 billing tests fail against a correct billing, so p6-f02-07 cannot meet its AC1 ("pass unchanged"). |
| 5 | High | billing-pay.test.ts:257-286 vs :244-255; VERIFY.md:52-54 | The bad-amount test requires `pay` to refuse a quote whose caller-side `price` was changed to 0, -2300, NaN, `"2300"`, EUR, a missing price and so on. The tampered-quote test next to it accepts "refused or charged as stored". | Take a correct `pay` that reads the stored quote by `quoteId` and never trusts the caller's copy (map rule 5). It charges 2300 in all 11 cases, so it passes :244 and fails :257 with "zero: pay must refuse" and on the provider-order and row counts. The test forces one design that the map does not require. |
| 6 | High | billing-events.test.ts:12-46; VERIFY.md:50-51 (invariant 5) | The rule that the event is enqueued in the same transaction that records it is tested in one direction only: a rolled-back transaction delivers nothing. Nothing checks the other direction, that a recorded capture always has its event. Each rollback test wraps the call in a caller's `db.tx`, so even an enqueue made after billing's own commit joins that transaction. | Mutant: `handleProviderEvent` commits its own `db.tx` and calls `jobs.enqueue` afterwards. It passes all 5 billing-events tests and jobs.test.ts:224. On the event route there is no caller transaction. An enqueue error after the commit returns 500, the provider redelivers, the event id is already recorded, and nothing happens. `PaymentConfirmed` is never published and the order is never accepted. |
| 7 | High | worker-kill.test.ts:55-85 (:73); card handoff log ("22 s") | The test waits 90 s for redelivery after the SIGKILL, based on ADR 0002's 22 s restart bound. That bound comes from P3a, measured on a queue with no retry delay. A job whose heartbeat lapses goes through `failJobsBody`, which applies the queue's retry delay. Here `billing.events` has ADR 0002's settings, which jobs.test.ts:193 enforces: 60 s with backoff, so the first retry comes 60-120 s after the lapse is seen (known-issues-adr §ADR 0002 round 2 finding 2). P9b measured 76.2 s on a 60 s delay without backoff. | From kill to redelivery takes about 60-140 s, against a 90 s wait. A correct `jobs` and `orders` fails in roughly 2 runs out of 3 with "timed out after 90000 ms waiting for: the confirmation to be handled by a new worker after the kill". Not run: the suite stops before the kill. |
| 8 | High | billing-events.test.ts:75-82; orders-pay.test.ts:147-157; support.ts:178,188,284-296 | Each of these tests starts a second worker-role stack (`mine`) beside the file's worker-role world. Both use one database, so both take jobs from `billing.events`. The subscriber that fails exists only on `mine`. Also, `drain` counts only `created` and `active` jobs, so it does not see a job waiting in `retry`. | With subscribers held per stack, which the factory interfaces imply, the world's worker takes `mine`'s job in about half of runs. `thrown`/`threw` then stays false, and the tests fail a correct implementation with "the failing subscriber never ran". Separately, if `retryDelaySecondsForTests` does not change a queue that already exists, `drain` returns while the retry waits 60 s, and the `seen` assertion fails. |
| 9 | High | VERIFY.md:4-6, 76-80; support.ts:189,199,202-209; orders-pay.test.ts:18,65 | Some assumed interfaces do more than add to the map: they contradict it or a sibling suite. (a) The suite registers event handlers with `billing.subscribe(eventName, handler)`, but the map's `subscribe` is the monthly plan's (account-deletion.md:98). (b) `createOrders` registers `orders`' handlers itself, while the map has `app` wire every subscription, and so does p6-f02-11's Goal. (c) `orders.summary(orderId)` duplicates p6-f02-03's `priceHold`, which p6-f02-map-sync AC3 proposes. (d) `createCatalog({now})` conflicts with AC3's `createCatalog({db, now})`. (e) `draft(form, {userId})` does not match the map's `draft(form)`. VERIFY.md also lets the implementer change tests "with a note", while p6-f02-07 AC1 and p6-f02-11 AC1 say "unchanged". | Grading p6-f02-map-sync AC4 must reject (a) and (c) or keep two shapes: f09's plan needs the name `subscribe`, and p6-f02-09 and p6-f02-11 would build two APIs for one price hold. So either these tests change after this card closes, which 07 and 11 forbid, or the app ships both shapes. This is the same kind of finding as p6-f02-03 round 1 High 4. |
| 10 | High | support.ts:66-70; VERIFY.md:80; worker-kill.test.ts:17 | The 10 orders tests fail because `orders/index.ts` re-exports a `.tsx` file. That is an import error, reworded as "does not export createOrders". VERIFY.md requires "no .tsx re-export", the opposite of the fix p6-f02-01-order-form.m1-gathered AC20 chose. The worker child process is started with `spawn(process.execPath, [file])` and no `execArgv`. | m1-gathered (branch b030e25, in progress) loads `.tsx` with `node --import ./test/helpers/tsx-register.ts --test ...`. In a scratch run, an `--import` loader reached the test file's process, but a process spawned this way got empty `execArgv` and no loader. So once p6-f02-11 is done, worker-kill test 2's worker cannot import `orders`, exits before "ready", and the test fails. Together with #12, `npm test` then never exits. This is the same kind of finding as p6-f02-03 round 1 High 3. |
| 11 | Medium | VERIFY.md:97-99; card handoff log | Both name p6-f02-07 as the card that widens the `npm test` glob. 07 does hold `package.json`, so that would not be an undeclared edit, but m1-gathered AC19 now owns the glob (`'tests/**/*.test.ts'` on b030e25). Once AC19 and this card are both on main, `npm test` runs this suite, which stays red until 07 and 11 are done. | 07's implementer, following VERIFY.md, edits a glob that is already widened. Cards 05, 06, 08, 09, 10, and 07 itself, see up to 59 failures in `npm test` and cannot meet "Full test suite passes locally". This is the same kind of finding as p6-f02-03 round 1 Medium 6. |
| 12 | Medium | worker-kill.test.ts:24-27 | When the worker child exits before "ready", `startWorker` rejects but leaves its 100 ms `setInterval` running. | Scratch run: a test file that leaves the same interval running prints its failure, then keeps the process alive until it is killed (I killed it at 15 s). Any failure to start the worker, #10 for example, makes `node --test` and `npm test` hang. |
| 13 | Medium | billing-pay.test.ts:192-202; orders-pay.test.ts:180 | The tests make p6-f02-07 build `billing.refundUnclaimed`. 07's Out of scope sends refunds to p5-05, and the f09 plan defines this call as "decided as `refund`": a `billing_refunds` row plus a `billing.refunds` entry. :180 accepts any `refund*` state for a second payment. | 07 can pass with a bare compare-and-set that writes no refund row. Suppose 11 then follows the map's `orders` row and calls it for a second payment. That payment sits in a `refund-*` state that no refund sweep reads, and the user's money is kept. |
| 14 | Medium | billing-pay.test.ts:142-166; VERIFY.md:84-88; support.ts:277-281 | ADR 0001 and the map give no rule for (a) a capture whose amount or currency is not the payment's, or (b) checking the provider's signature on the event route. The fake's `webhook(providerOrderId, outcome, {eventId})` can express neither. The malformed-event case "no event id header" also assumes the fake's header name contains `event-id`, which VERIFY.md does not say. | Once the route is reachable, a forged `completed` POST accepts an order with no money paid. A short or foreign-currency capture is confirmed as if paid in full. Neither can happen with the fake provider; Razorpay (p5-05) needs both rules. The owner question is below. |
| 15 | Medium | jobs.test.ts:42,79,92,108-111,125 | Every sweep test calls the invented `jobs.sweepLost()` by hand. Nothing checks that the `jobs_lost` sweep runs on its own (ADR 0002: schedule `*/10 * * * *`, key `jobs:lost:<slot>`). The map has p6-f09-04 add `schedule` "unless p6-f02-07 built one". | A `jobs` that never schedules the sweep passes. A waiting job that retention deletes then never gets its last step, which is the case the guard exists for. |
| 16 | Medium | jobs.test.ts:12; support.ts:182-192; helpers/boot-entry.ts:7 | Every jobs test builds `billing`, the fake provider and a seeded `catalog`, and :153 asserts that `billing.events` exists. | Plan Risk 12 allows p6-f02-07 to split into "jobs-and-events, then pay". The jobs half cannot pass its own tests unchanged: they fail with "billing ... is not implemented". |
| 17 | Medium | support.ts:15-18,164; billing-pay.test.ts:211-220; orders-pay.test.ts:67-78 | The fake clock never advances. Seeding a tier's price, raising it and restoring it therefore create dated rows with the same timestamp, and the map gives no tie-break. billing-pay.test.ts:205 also restores the price outside any `finally`. | A catalog that picks the latest `since` with no tie-break can keep quoting 3000 after the restore, and then :233 fails (expects 2300). If the assertion at :215 fails, Basic stays at 3000 for the rest of the file. |
| 18 | Low | billing-pay.test.ts:92; worker-kill.test.ts:55; tsconfig.json:29-36; support.ts:50 | :92 is named "claimed once" but makes no claim. No test is named after p6-f02-11 AC5. tsconfig leaves out `tests/`. `db.connect` and `db.close` are used but missing from VERIFY.md's Assumed table. | A reader thinks the claim and 11 AC5 are covered. A type error in the suite still passes the project's `tsc --noEmit`. |

Notes: Scope ebook-app 21470bb from 75e3e5a; only tests/f02-pay/* (10 files); not a chain card. Documented command: 59 tests, 0 pass, 59 fail (billing 31, jobs 15, orders .tsx 10, static 3), same on main 14e521c. Main npm test 74/74. Scratch-verified #1, #10, #12. Not verified: pg-boss behaviour (not installed); SIGKILL path never reached, #7 rests on ADR 0002 P9b and known-issues-adr round 2 finding 2. The db contract the suite expects matches main exactly. Sonnet 5.5 co-author line noted, not a defect. Worktrees and Postgres stopped.
````

- Round 2: FAIL, 2026-12-29 (reviewer-code, Opus 5.5 xhigh, a fresh reviewer; the verdict as recorded by the coordinator):

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | tests/f02-pay/billing-pay.test.ts:194-220; VERIFY.md:53-55; against plans/feature-02-order.md:175 (Risk 11), p6-f02-07 §Out of scope, p6-f02-11 §Out of scope, this card's §Out of scope (card:85) | Two tests labelled "p6-f02-07 AC2" require `billing.refundUnclaimed`, and :206 requires the full refund decision: `refund-owed`, a refund row `owed` with attempt 1, and the entry `rf-<id>-1:decided` on `billing.refunds`. Plan Risk 11 says refundUnclaimed is "not built here, as it is a refund" and sends it to p5-05. Cards 07 and 11 and this card all put refunds out of scope. Round 1 Medium 13 already named this conflict, and the round-1 change widened it: a bare compare-and-set is no longer enough, the whole refund decision is needed. | Card 07's implementer follows the card and the plan and builds no `refundUnclaimed`. Both tests then fail with "refundUnclaimed is not a function", so 07 AC1 ("each passes, unchanged") can't be met. The only ways round it are to build p5-05's refund decision inside 07 (a `billing_refunds` table, plus a `billing.refunds` queue that `assertQueueSettings` holds to ADR 0002's limit of 20, with no refund handler for it to run), or to change the tests after this card closes, which AC1 forbids. This is the same kind of problem as round 1 High 9. |
| 2 | High | tests/f02-pay/billing-pay.test.ts:338-347 | The capture-mismatch test checks the alert key's format (`/^alert:.*:capture-mismatch$/`) and that each payment gets one key. It never checks that the key differs from one payment to the next. The HANDOFF decision of 2026-12-29 says "one key per payment and reason". | I ran a mutant that uses the key `alert:capture:capture-mismatch` for every payment: billing-pay passes 28/28. The regex also accepts `alert::capture-mismatch`, which is exactly what `alert:${providerKey ?? ''}:…` produces. The map defines a provider key only for a refund attempt, not for a capture (KI §p6-f02-map-sync round 2 finding 1(b)), so an implementer is likely to hit this. `messaging` sends one email per key, so the owner hears about the first mismatched capture ever and none after it. Each later payment is held `captured` with no order, and nobody is told. |
| 3 | Medium | tests/f02-pay/billing-pay.test.ts:333-337 | The test name says "nothing is … refunded", but this is checked only through the payment's state. | I ran a mutant that keeps the payment `captured` but also writes a refund row `owed` and enqueues `rf-<id>-1:decided` on `billing.refunds`: 28/28 pass. Once p5-05's refund worker reads that row, the held capture is refunded automatically, which the HANDOFF decision forbids ("never auto-refunded"). |
| 4 | Medium | tests/f02-pay/billing-pay.test.ts:395-415; orders-pay.test.ts:17-31 | Map rule 9 (no provider call while a transaction is open) is probed only on `billing.pay` called directly. `orders.accept`, which reaches the provider through `pay`, is never probed. | I ran a mutant where `accept` locks the order row in a `db.tx` and calls `pay` inside it: orders-pay passes 11/11. With Razorpay, every pay start would then hold an order row lock and a pooled connection for as long as the provider's order-create call takes, and longer if it hangs. |
| 5 | Medium | tests/f02-pay/jobs.test.ts:156-160 | The test is named "the jobs_lost sweep runs by itself", but it only checks that a `pgboss.schedule` row named `jobs.lost` exists. Round 1 Medium 15 is only partly closed. | I ran a mutant that keeps the schedule but never registers a worker for `jobs.lost`: jobs passes 18/18. The sweep then never runs, and a waiting entry deleted outside `jobs` never gets its `giveUp`. |
| 6 | Medium | tests/f02-pay/orders-pay.test.ts:16-31; worker-kill.test.ts:37-47 | The helper calls these "priced, checked" orders, but the suite never runs or records a topic check. `createOrders` is given no `content-policy` instance. p6-f02-11 depends on p6-f02-10, whose AC5 stops every route to pay until the check's outcome is handled. | No certain failure identified. If p6-f02-10 makes `accept` fail closed on an order with no recorded check, all 13 orders tests fail for p6-f02-11 with "accept did not start a payment", and 11 AC1 ("pass unchanged") breaks. |
| 7 | Low | tests/f02-pay/VERIFY.md:82-93, :124 | §Output contract is stale. It still lists `createBilling({now, jobs, catalog, provider})` and `webhook(..., {eventId})`, while §Settled interfaces and support.ts use the map's `messaging`/`config` and `amount`/`currency`. :124 says the event payload is "not in the map", but the map's `billing` row states `PaymentConfirmed {paymentId, ref}`. | An implementer who reads §Output contract builds the old signatures and has to find the right ones in support.ts. |
| 8 | Low | card p6-f02-04-pay-tests.md:108 (Pre-flight AC table) | The per-file test counts are round 1's numbers. | The table says "about 24", "(8)" and "(8)". The files have 28 (billing-pay), 18 (jobs) and 11 (orders-pay). A reader checking AC1 coverage is given the wrong totals. |
| 9 | Low | tests/f02-pay/jobs.test.ts:201-204, :217-222, :239-242 | These tests count every row of `jobs_keys`. The map's `jobs.lost` schedule enqueues keys `jobs:lost:<slot>` every 10 minutes. | If a slot key is written while one of these counts is being taken (around a :x0 boundary), P1, P2 or the payload test fails on a correct `jobs`. Rare. |
| 10 | Low | tests/f02-pay/billing-events.test.ts:83; billing-pay.test.ts:340-345 | Two checks are looser than the map. The enqueue-fault test accepts a thrown error ("an error is an answer too"), but the map says `handleProviderEvent` "never throws". The alert test doesn't check `lang` `'en'` or the params `providerPaymentId` and `rowState`. | A `handleProviderEvent` that throws on an enqueue failure, or an alert without `providerPaymentId` or `rowState`, passes. |

Notes: Scope: ebook-app `card/p6-f02-04-pay-tests` (a518ef0, a850600, 2ab29a2 on master c750d6a), only `tests/f02-pay/*`, 10 files. Test-first card, not a chain card (`chain.sh` exit 3). On the branch as committed, 68/68 fail naming the missing module (36 billing, 18 jobs, 13 orders), no import error; `tsc --noEmit` on the suite is clean.
I wrote a throwaway, never-committed implementation in scratch: `jobs` on pg-boss 12.43.0 with ADR 0002's settings (fenced delete on success, dead letter to `jobs.giveup`, guard trigger and sweep, `jobs.lost` schedule), a `catalog`, `billing` with the fake provider, and `orders`' payment handlers, all on embedded Postgres 17. Against it, 68/68 pass (171 s). worker-kill passed 5 of 5 runs: the kill test takes about 16 s, the whole file about 24 s, no flakiness.
Mutants caught: double capture on a redelivered event, provider call inside pay's transaction, swallowed subscriber error, claim and accept in two transactions, enqueue after commit, tampered quote charged, mismatch auto-confirmed, mismatch auto-refunded by state, sweep never scheduled. Mutants that survived: findings 2-5. Round 1 Criticals 1-3 and Highs 4-10 are closed in the files.
The alert call shape and the event payload `{paymentId, ref}` agree with the `messaging` row and module-map-surface. The card records "Not merged at closure".
Not this card's defect: `db.query` returns nothing for a multi-statement query, and pg-boss's supervision needs those results, so the throwaway needed a scratch-only raw export on `db`. The map also says `jobs` may call no module, yet `enqueue` must join `db.tx`. Card 07 will hit both.
````

## Interfaces for map-sync to rule on

Coordinator edit 2026-12-29 (p6-f02-04 round 1). The interfaces the first draft assumed (finding 9, the table that was
`tests/f02-pay/VERIFY.md` §Assumed at `21470bb`), and where each stands after `p6-f02-map-sync` (map commit `b955a566`),
whose round 1 failed. The suite follows the map as written and keeps the two open names behind helpers in `support.ts`.

| # | Assumed | Status |
|---|---|---|
| 9a | `billing.subscribe(eventName, handler)` for events | ruled by map-sync: `billing.on(eventName, handler)` (`subscribe` is the plan); KI §p6-f02-map-sync row 6. Suite: `support.ts` `onBillingEvent` |
| 9b | `createOrders` registers orders' handlers itself | ruled by map-sync: `app` wires them; `orders` exports `onPaymentConfirmed`/`onPaymentFailed` and `makeOrders` adds the two `billing.on` lines; KI rows 5, 19 |
| 9c | `orders.summary(orderId)` beside `priceHold` | settled by map-sync: `priceHold` rejected; `draft`, `summary`, `held`, `reopen`, `accept` (A18). Suite uses `summary` before `accept` |
| 9d | `createCatalog({now})` against `{db, now}` | settled by map-sync (A16): `createCatalog({now})`, `db` never passed |
| 9e | `draft(form, {userId})` against `draft(form)` | settled by map-sync: `draft(form, {userId, orderId?}) → {orderId} | {refused}` |
| 9f | the fake's `webhook(..., {eventId, amount?, currency?})` | open, new: the map's `webhook` takes `{eventId}` only; needed to express decision 14a (HANDOFF §Decisions 2026-12-29) |
| 9g | `createBilling({..., messaging: {send}, config: {OWNER_ALERT_EMAIL}})` | open, new: the owner alert's injection (f09 plan Risk 8) is not in the `createBilling` signature |
| 9h | the sweep's schedule is a `pgboss.schedule` row named `jobs.*`, cron `*/10 * * * *` | open, new: the queue's name is not in the map |
| 9i | the fake's event-id header name contains `event-id` | open, new: the header is the fake's own |
| 9j | the map's `createOrders` takes `billing` | ruled by map-sync: `createOrders({now, catalog, accounts, billing?})`, `billing` needed only by `accept` and the handlers; KI rows 5, 19 |

Also open: `tsconfig.json` leaves `tests/` out of `tsc --noEmit` (finding 18); not this card's module.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (test-writer, Sonnet 5.5, high): tests written, branch `card/p6-f02-04-pay-tests` commit `21470bb`
  pushed to `ebook-app`, not merged. **Run** (from the worktree or the merged tree, `ebook-app`):
  `node --test --test-concurrency=1 tests/f02-pay/*.test.ts`. It needs a local Postgres 17: the `embedded-postgres`
  package (`p6-f02-02` adds it; `support.ts` starts it on a free port in a temp folder) or any Postgres 17 in
  `F02_PAY_DATABASE_URL`; no key, no network, fake provider only. `npm test` globs `test/` only, so `p6-f02-07` must
  widen it. `worker-kill.test.ts` waits out the 22 s restart bound (about a minute). **Expected failures today: 59 of 59
  fail, 0 pass** (59 = `billing-pay` 24, `jobs` 17, `orders-pay` 8, `billing-events` 5, `billing-invariants` 3,
  `worker-kill` 2): 31 with "billing (per-book payment on the fake provider) is not implemented yet:
  src/modules/billing/index.ts does not exist (p6-f02-07 makes this pass)"; 15 with the same for `jobs`; 10 with
  "orders does not export createOrders(...) in a form this suite can load (p6-f02-11): src/modules/orders/index.ts reaches a
  .tsx file, which plain Node cannot import"; 3 static checks name `jobs` or `billing` the same way. None is an import
  error. As each module lands the failures move to the next missing piece (the fake provider, the migrations, the
  behaviour); the DB-dependent tests have not run yet and were checked only as SQL against a real pg-boss (see Pre-flight).
- **Interface assumptions the map does not fix** (VERIFY.md §Output contract, one table): `createJobs/createBilling/
  createOrders` factories with injected `now`; `jobs` roles `web`/`worker`, `start/stop/sweepLost`, a test-only
  `retryDelaySecondsForTests`; `billing.subscribe`, `pay` returning `{paymentId}` or `{refused}`, `handleProviderEvent(request)
  → Response`; the fake provider's `createFakeProvider({now,onCall})` with `orders()` and `webhook(...)`; `orders.draft/
  summary/accept/order/listFor`; `orders/index.ts` must load under plain Node (today it re-exports a `.tsx` screen). The
  implementer of `p6-f02-07`/`-11` meets them or amends test and VERIFY.md together, with a note here. **Reviewer, check
  these first.**
- **Gaps found, not decided** (no rule in ADR 0001, the map or f02 says): what a capture whose amount differs from the
  payment's must do (only "the recorded amount never changes" is asserted); how the sweep and `jobs_lost` columns are named
  (only counts are used). `p6-f02-11` AC5's "the run command starts a new worker" cannot be tested until the command
  exists: the end-to-end walk of `p6-f02-11` must do it.
- Note on attribution: the brief asked for a `Claude Opus 5.5` co-author trailer; the commits carry the harness's
  `Claude Sonnet 5.5` line, the model that wrote them.

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `depends_on` now names `p6-f02-01-order-form.f1-no-word-outside-t`, the open card of the split chain, in place of the closed `p6-f02-01-order-form` (split-code-cards.md §The held scope step 2). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). tests committed 21470bb on card/p6-f02-04-pay-tests; 59 of 59 fail naming the missing module
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb, **coordinator edit 2026-12-29 (p6-f02-04 round 1)**: round 1 FAIL recorded above. Dependencies re-planned:
  `depends_on` now also names `p6-f02-02-topic-check` (done: `db`), `p6-f02-01-order-form.m1-gathered` (AC19 owns the
  `npm test` glob, #11; AC20's `--import ./test/helpers/tsx-register.ts` loader is how `orders/index.ts` loads, #10) and
  `p6-f02-map-sync`. Branch `card/p6-f02-04-pay-tests` rebased onto ebook-app main `14e521c` (tests `1daf35e`, fixes
  `1da538a`, pushed). **Fixed in the tests** (the suite still fails 68 of 68 naming the missing module; with the m1
  loader on `/…/p6-f02-01-order-form.m1-gathered/test/helpers/tsx-register.ts`; `tsc --noEmit` on the suite clean): #1 open
  transactions counted on a separate connection (`openProbe`); #2 the failing subscriber must run a second time; #3 a
  trigger refuses the write to `orders_orders` after the claim, and the payment must stay `unclaimed` until the retry
  accepts it; #4 every `catalog` call awaited; #5 `pay` answers `{refused: 'quote'}` for every tampered or malformed
  quote (map A21); #6 the other direction: a trigger refuses the enqueue with no caller transaction, the capture must
  stay unrecorded and its retry deliver once; #7 the kill test's wait is derived from the queue's `retry_delay`
  (`retryDelaySecondsForTests` set in every process) with the heartbeat, monitor and poll bounds, 240 s timeout; #8 one worker
  stack per database (a `faults` subscriber on the world replaces the second stack; `drain` counts `retry`); #11 VERIFY
  names AC19 as the glob's owner; #12 the worker's timer is cleared on exit; #13 `refundUnclaimed` must give
  `refund-owed`, a refund row `owed` attempt 1 and the entry `rf-<id>-1:decided` (the second payment of an accepted
  order likewise); #15 a test that a `jobs.*` schedule `*/10 * * * *` exists; #16 the jobs tests use `jobs` alone
  (`jobsOnly`); `billing.events`' settings are read in `billing-pay.test.ts`; #17 the fake clock moves a minute before
  each price change and prices are restored in `finally`; #18 "claimed once" now claims, the kill test carries the name
  `p6-f02-11 AC5`, `db.connect/close` are in VERIFY. #14 decisions recorded in `board/HANDOFF.md` (§Decisions: a
  capture for another amount or currency is held and the owner alerted, owner-delegated; Known gaps: the provider's
  signature, carrier a new ADR before `p5-05`'s adapter), and the tests assert (a) through the fake's `amount` and
  `currency` options. Map rulings followed (A16-A21): `createOrders({now, catalog, billing, accounts})` with no `jobs`;
  `summary` before `accept`, which answers `{paymentId, quote}` or `{reshow}`; `createFakeProvider` from
  `billing/index.ts`; `setup()` before use. **Waits on**: `p6-f02-map-sync` (final names of `subscribe` and the wiring,
  9a, 9b, 9j) and `m1-gathered`. The reviewer's invented-interfaces table and the 9a-9j list are above. Released to
  `todo/` for the author to adapt to those rulings and run again before review round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to todo/. round 1 FAIL: tests fixed; waits on map-sync and f02-01.m1
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 1 fix): items 9a-9j ruled; see `architecture/known-issues-architecture.md` §p6-f02-map-sync rows 5-11 and 15-19: `billing.on` for events, `app`-style wiring of `orders.onPaymentConfirmed`/`onPaymentFailed` in `makeOrders`, `billing.setup()`/`orders.setup()`, `createOrders({now, catalog, accounts, billing})`, `webhook(..., {eventId, amount?, currency?})`, `createBilling({..., messaging, config: {OWNER_ALERT_EMAIL}})`, schedule `jobs.lost`, header `x-fake-event-id`. No criterion changed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 2): see `architecture/known-issues-architecture.md` §p6-f02-map-sync row 12 and §round 1 finding 11: run the suite with the project's `node --test` command, which since `p6-f02-01-order-form.m1-gathered` AC20 carries `--import ./test/helpers/tsx-register.ts`, not the bare `node --test` this card documents. Items 9a, 9b and 9j in this card's table are marked ruled (round 2 finding 4). No criterion changed.
- 2026-12-29 coordinator: coordinator note (p6-f02-01-order-form.m1-gathered round 1, finding 5; decision recorded in HANDOFF §Decisions): this card's branch is NOT merged to master when the card closes. `npm test` now globs `tests/**`, so a merged failing suite turns master red. The implementer card that makes it pass (p6-f02-06 and the cards after it) starts its branch from this branch and merges both together. Rule to be written into the standards by `p0f-63-test-first-branches-merge-with-implementer`.
- 2026-12-29 coordinator correction (m1 round 2 finding 6): the implementer card of this card's branch is p6-f02-07, not "p6-f02-06 and the cards after it" in the note above (kept as written): f02-07's `depends_on` names f02-04 and f02-06's does not. An f02-06 author must not branch from the pay tests.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (test-writer, Sonnet 5.5, high), round 2 attempt: re-claimed; branch rebased onto ebook-app
  master `c750d6a`; the suite adapted to the final rulings (map rows `billing`, `orders`, `jobs`, `app`; KI §p6-f02-map-sync
  rows 5-19; ADR 0010). **Run** (from the app root; ADR 0010 Decision 4):
  `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f02-pay/*.test.ts'` (`npm test` runs it
  with everything else). Needs the `embedded-postgres` package or `F02_PAY_DATABASE_URL`. Spawned workers get the hook through
  `execArgv` (`support.ts` `childExecArgv`). **Expected failures today: 68 of 68 fail, 0 pass**: 36 "billing (per-book
  payment on the fake provider) is not implemented yet: src/modules/billing/index.ts does not exist (p6-f02-07 makes this
  pass)" (one a static check), 18 the same for `jobs` (two static), 13 "orders does not export createOrders(...): orders
  (payment accepts the order) is not implemented (p6-f02-11)". None is an import error, and `tsc --noEmit` on the suite is
  clean. Changes made now: event registration is `billing.on` (`support.ts` `onBillingEvent`); `makeOrders` runs
  `orders.setup()`, `createOrders({now, catalog, accounts, billing})` and the two `billing.on` lines `app` will run, before
  `jobs.start()`; `billing.setup()` and `orders.setup()` are required; the fake's event id header is `x-fake-event-id` and its
  `webhook` takes `amount` and `currency`; a capture mismatch is recorded `captured`, never claimable, no `PaymentConfirmed`,
  and the owner alert has reason `capture-mismatch` and key `alert:<provider key>:capture-mismatch`; the sweep is the queue
  `jobs.lost` scheduled at `*/10 * * * *`. Every round 1 fix kept. **This branch is not merged at closure** (coordinator
  decision 2026-12-29): it merges with its implementer `p6-f02-07`, and with `p6-f02-11` if `p0f-63` AC6 applies. The
  `tsconfig.json` exclusion of `tests/` from `tsc --noEmit` (round 1 finding 18) is still not this card's module. Released
  to `review/` for round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 2). adapted to map-sync and ADR 0010; app 2ab29a2; 68 of 68 fail naming the missing module
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: coordinator note (tests/PENDING decision, 2026-12-29): at closure this card's branch merges normally, after `p6-f02-pending-test-suites` lands; its PENDING line (`tests/f02-pay  p6-f02-07-per-book-payment p6-f02-11-pay-accepts-order`) is already planned there. This supersedes any "not merged at closure" note on this card.

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| refunds-out-and-alert-key | `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3 (coordinator): closed by split (round 2 FAIL, Highs 1-2) into `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key`, which also carries Mediums 3-6; Lows 7-10 are in `p6-f02-04-pay-tests.m1-gathered`. AC1 and AC3 unticked with the fix card beside them. Branch `card/p6-f02-04-pay-tests` is pushed, not merged (split-code rule 1); the chain merges after `p6-f02-pending-test-suites` lands (the `tests/PENDING` decision).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to done/. round 2 split into 1 fix card(s)
