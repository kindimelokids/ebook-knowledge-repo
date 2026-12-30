---
id: p6-f02-04-pay-tests.m1-gathered
title: "Pay tests follow-ups: stale output contract, wrong counts, a row count the sweep can disturb, two loose checks"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: done
modules: [ebook-app/tests/f02-pay]
depends_on: [p6-f02-04-pay-tests.f1-refunds-out-and-alert-key]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-99bafb33
claimed_at: 2026-12-30T15:13:01+0530
branch: card/p6-f02-04-pay-tests.m1-gathered
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-04-pay-tests.m1-gathered — Pay tests follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f02-04-pay-tests` round 2, 2026-12-29 (Lows 7-10, verbatim below), and of `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` round 1, 2026-12-29 (findings 2 and 3, AC5-AC6). The Mediums 3-6 of the same
review are fixed in `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key`, which this card follows (it edits the same files).
Finding 8 is in the parent card's Pre-flight AC table: the parent is closed, so fix the count in the fix card's table or
in `tests/f02-pay/VERIFY.md`, and state which.

## Acceptance criteria

- [ ] AC1 — Low 7, as the reviewer wrote it:
  > | 7 | Low | tests/f02-pay/VERIFY.md:82-93, :124 | §Output contract is stale. It still lists `createBilling({now, jobs, catalog, provider})` and `webhook(..., {eventId})`, while §Settled interfaces and support.ts use the map's `messaging`/`config` and `amount`/`currency`. :124 says the event payload is "not in the map", but the map's `billing` row states `PaymentConfirmed {paymentId, ref}`. | An implementer who reads §Output contract builds the old signatures and has to find the right ones in support.ts. |
- [ ] AC2 — Low 8, as the reviewer wrote it:
  > | 8 | Low | card p6-f02-04-pay-tests.md:108 (Pre-flight AC table) | The per-file test counts are round 1's numbers. | The table says "about 24", "(8)" and "(8)". The files have 28 (billing-pay), 18 (jobs) and 11 (orders-pay). A reader checking AC1 coverage is given the wrong totals. |
- [ ] AC3 — Low 9, as the reviewer wrote it:
  > | 9 | Low | tests/f02-pay/jobs.test.ts:201-204, :217-222, :239-242 | These tests count every row of `jobs_keys`. The map's `jobs.lost` schedule enqueues keys `jobs:lost:<slot>` every 10 minutes. | If a slot key is written while one of these counts is being taken (around a :x0 boundary), P1, P2 or the payload test fails on a correct `jobs`. Rare. |
- [ ] AC4 — Low 10, as the reviewer wrote it:
  > | 10 | Low | tests/f02-pay/billing-events.test.ts:83; billing-pay.test.ts:340-345 | Two checks are looser than the map. The enqueue-fault test accepts a thrown error ("an error is an answer too"), but the map says `handleProviderEvent` "never throws". The alert test doesn't check `lang` `'en'` or the params `providerPaymentId` and `rowState`. | A `handleProviderEvent` that throws on an enqueue failure, or an alert without `providerPaymentId` or `rowState`, passes. |
- [ ] AC5 — `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` round 1 finding 2 (Medium), as the reviewer wrote it:
  > | 2 | Medium | tests/f02-pay/billing-pay.test.ts:336-338; VERIFY.md:80 | The alert key must contain billing's own `paymentId`. This card's AC2 says "that payment's own id (the provider payment id the alert carries)". KI §p6-f02-map-sync round 2 finding 1 makes p6-f09-03 the card that defines "a key for a held capture". The check at :344-346, that the keys differ, is all the HANDOFF decision ("one key per payment and reason") needs. | Scratch run: the key `alert:<providerPaymentId>:capture-mismatch` is unique per payment and meets the decision, yet it fails "the key … does not hold this payment's id pay_…". If p6-f09-03 builds the key from the provider payment id, as AC2's wording suggests, this test fails on a billing that keeps the decision. 09-03 must then bend its key or edit a suite it does not hold. |
- [ ] AC6 — `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` round 1 finding 3 (Low), as the reviewer wrote it:
  > | 3 | Low | tests/f02-pay/jobs.test.ts:156-181 | Medium 5 is closed for "no worker", but nothing proves that the cron actually sends an occurrence. AC5 allowed triggering the worker by hand, so this is not against the card. | Mutant: pg-boss built with `schedule: false`. The schedule row is still written, the worker sweeps any entry it is given, and all 19 jobs tests pass (6 of 6 under the name filter). In the running app no `jobs.lost` occurrence is ever sent, so a waiting entry that retention deletes never gets its `giveUp`. |
- [ ] AC7 — Run with ADR 0010's command on `tests/f02-pay/*.test.ts`: every failure names a missing module, no import
  error; `tsc --noEmit` on the suite is clean.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/tests/f02-pay/` (VERIFY.md, jobs.test.ts, billing-events.test.ts, billing-pay.test.ts) | the lines |
| `projects/ebook-generator/architecture/module-map.md` rows `billing`, `jobs` | `PaymentConfirmed {paymentId, ref}`, "never throws", the `jobs.lost` schedule |

## Out of scope

- Anything else in the suite. Making it pass.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s test-first checklist on 2026-12-30, 0 items fixed (the checks were
      run as mutants: see the table).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `tests/f02-pay/VERIFY.md` §Output contract: `createBilling({now, jobs, catalog, provider, messaging, config: {OWNER_ALERT_EMAIL}})`, `webhook(..., {eventId, amount?, currency?})`, `on(eventName, handler)`, `PaymentConfirmed {paymentId, ref}` and `PaymentFailed {paymentId, ref}` (the "not in the map" line is replaced), the alert's `messaging.send(...)` shape; invariant 12 and §Settled interfaces say the same | yes |
| AC2 | Fixed in `tests/f02-pay/VERIFY.md` §Test counts (the closed cards' tables stay as they were): billing-pay 26, billing-events 6, billing-invariants 3, jobs 20, orders-pay 12, worker-kill 2 = 69, with what moved since round 1 (`.f1` took two `refundUnclaimed` tests out and added a `jobs.lost` test and a rule 9 test; this card adds one jobs test). Re-counted with `grep -c "^test("` | yes |
| AC3 | `jobs.test.ts:19` `keysOf(w, queue)` counts `jobs_keys` rows of one test's own queue (`<queue>:%`); used at the three places (rollback P1, one entry per key P2, payload kept P2). The schedule's `jobs:lost:<slot>` keys cannot move them. Run: the three tests pass | yes |
| AC4 | `billing-events.test.ts:82-87`: `handleProviderEvent` is awaited with no `try`; a throw fails with "threw on an enqueue failure", and the answer must be a `Response` that is not 2xx. `billing-pay.test.ts:333-338`: `lang` is `'en'`, `providerPaymentId` a non-empty string, `rowState` `'captured'`. Mutants: `inTx()` guard removed in `billing.ts` -> the enqueue-fault test fails "handleProviderEvent threw ... test fault: write refused"; `providerPaymentId: null` -> the mismatch test fails "the alert carries no providerPaymentId" | yes |
| AC5 | `billing-pay.test.ts:343`: the key must match `^alert:.+:capture-mismatch$` (non-empty provider key) and differ per payment (`:351`); the check that it holds billing's `paymentId` is gone. VERIFY.md invariant 12 and §Settled interfaces say why. Against the implementation (key `alert:<paymentId>:...`) the test passes; a key of `alert:<providerPaymentId>:...` would meet it | yes |
| AC6 | `jobs.test.ts` "the schedule itself sends an occurrence ...": a lost entry, `pgboss.schedule` cron for `jobs.lost` brought to `* * * * *` (restored in `finally`), no enqueue on `jobs.lost` and no `sweepLost()`, giveUp must run once within 150 s. Passes on the implementation (100 s); **mutant** `schedule: false` in `jobs/adapters/pg-boss/index.ts` (reverted) -> fails "timed out after 150000 ms waiting for: the schedule to send an occurrence and the worker to call giveUp" | yes |
| AC7 | `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f02-pay/*.test.ts'`: 69 tests, 55 pass, 14 fail; all 14 fail with "orders does not export onPaymentConfirmed(event) (p6-f02-11)" (orders' payment handlers are not built); no import error. `tsc --noEmit` exit 0. (The task's own premise "every failure names a missing module" changed because `jobs` and `billing` now exist from `p6-f02-07`: their 55 tests pass.) | yes |

Other: `orders-pay.test.ts:14` `form` now fills `author` (coordinator's note in the Handoff log, `p6-f02-18`); `tests/f02-quote/support.ts` `formOf` has the same need but is outside this card's module. `tsc --noEmit` 0, `npm run build` 0, `factory/scripts/pre-review.sh` all PASS. Full `npm test` did **not** finish: see the Handoff log.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | tests/f02-pay/VERIFY.md:90 (§Output contract); billing-events.test.ts:82,85 | The text says `handleProviderEvent` "never throws outside a caller's `db.tx`". The map's `billing` row is narrower: outside a `db.tx` it answers 500, and it "throws only when `db` is not connected" (`p6-f02-07-per-book-payment.m3-gathered`). The test's assertion is right for its case, because `db` is connected and no tx is open. Only the wording is wrong. | Someone who reads VERIFY.md or the failure message expects no throw even with `db` closed. The map allows that throw, so they could file a wrong bug or write a wrong test from it. |

Notes:
- Graded: card AC1-AC7, diff `63b30b1` against its parent, and the merge `5f82de7` against `origin/master`'s `2abf4eb`. Only the 5 files under `tests/f02-pay/` change. Not a chain card.
- Run: `npx tsc --noEmit` exits 0. `tests/f02-pay/*.test.ts` gave 69 tests, 55 pass, 14 fail, all with "orders does not export onPaymentConfirmed(event) (p6-f02-11)". The new schedule test passed in 48.6 s.
- Counts (AC2): 26/6/3/20/12/2 = 69, matching VERIFY.md §Test counts.
- `keysOf` (AC3) is sound: queue names contain no `_` or `%`, and P2 asserts `keys0 + 1`.
- Mutants re-run: (a) `inTx` guard removed, (b) wrong `rowState`, (c) catch answers 200, and (e) `schedule: false` each fail the named test. (d) the alert key built from `providerPaymentId` passes, as AC5 requires.
- The new schedule test is sound: pg-boss 12.43.0 re-reads schedules on every pass, and the cron is restored in `finally`.
- Environment: Postgres failed to start once (`shmget`); re-run alone, it passed.
````

- Round 2: pending — fresh

Closure: Passed. Round 1 PASS; the one Low folded in the card (coordinator exception to rule 6): `VERIFY.md` and the failure message reworded to the map's throw rule. Merged at `2153d5a` (ebook-app master, `--no-ff`; narrow suite `npx tsc --noEmit` + `pending-rule.sh`, both clean; `npm test` skips `tests/f02-pay` by `tests/PENDING`; `tests/PENDING` line for `tests/f02-pay` unchanged).

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written from `p6-f02-04-pay-tests` round 2 Lows 7-10. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: AC5 and AC6 added from `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` round 1 findings 2 and 3 (verbatim).
- 2026-12-30 coordinator: after `p6-f02-18`, `orders` refuses a form with a blank author. When this suite is turned back on, its form builders (`tests/f02-quote/support.ts` `formOf`, `tests/f02-pay/orders-pay.test.ts` `form`) must fill `author`.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33 (test-writer, Sonnet 5.5; board checkout `knowledge-repo-p4-21`): AC1-AC7 done in `ebook-app` branch `card/p6-f02-04-pay-tests.m1-gathered` (tests commit `63b30b1`, then `origin/master` merged in, head `5f82de7`, pushed). **Run**: `cd ebook-app && node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f02-pay/*.test.ts'` (needs `embedded-postgres`, no key, no network). **Expected today**: 69 tests, 55 pass and 14 fail, every failure "orders does not export onPaymentConfirmed(event) (p6-f02-11)" (jobs and billing exist since `p6-f02-07`, so their tests pass; the suite stays in `tests/PENDING` until `p6-f02-11`). Mutants run and reverted (nothing of `src/` is changed): `schedule: false` fails the new jobs test; `if (inTx()) throw e` -> `throw e` fails the enqueue-fault test; `providerPaymentId: null` fails the mismatch test. AC2: the counts live in VERIFY.md §Test counts. **Residual**: (1) the new jobs test takes about 100 s and edits the schedule row's cron for its length, so it relies on `pgboss.schedule.cron` being re-read by pg-boss's timekeeper every pass (true in 12.43.0) and on one worker per database; (2) `jobs.test.ts` lost-entry tests (P9a and the re-insert one) still assume no real sweep runs in their few milliseconds (a sweep at a :x0 boundary would take the entry): the card named only the key counts, so left; (3) `tests/f02-quote/support.ts` `formOf` still needs `author` (p6-f02-03's module); (4) full `npm test` on this machine (many agents at once): `test/order-form-app.test.ts` had ~20 failures of the headless-browser kind and `test/orders-local-make.test.ts` sat idle 22 minutes, so I stopped my run (SIGTERM, my own process group) before its summary; neither file is touched by this card, `tests/f02-pay` is skipped by `tests/PENDING`, and another agent's full run of the same master was clean earlier (763 pass, 0 fail). `tsc` and `build` pass on the merged head. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: released to review/ (round 1). AC1-AC7 done; app branch pushed, head 5f82de7
- 2026-12-30 coordinator (exception to rule 6, cheap fold): round 1 Low 1 folded in this card, not a new card. `VERIFY.md` §Output contract and the failure message in `billing-events.test.ts:85` now say what the map says: outside a caller's `db.tx` `handleProviderEvent` answers 500 and does not throw while `db` is connected, and throws only when `db` is not connected. App commits `56ffa5d`, `ae944ab` (quoting fix), pushed; `tsc --noEmit` 0.
- 2026-12-30 coordinator: narrow merge suite (suite is skipped by PENDING; host load).
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: released to done/. round 1 PASS; Low folded
