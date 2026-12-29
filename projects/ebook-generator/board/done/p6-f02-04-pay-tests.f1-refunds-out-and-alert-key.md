---
id: p6-f02-04-pay-tests.f1-refunds-out-and-alert-key
title: Fix surviving finding — refunds-out-and-alert-key
phase: 6
agent: test-writer
reviewer: reviewer-code
status: done
modules: [ebook-app/tests/f02-pay]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f02-04-pay-tests
depth: 1
source: review of p6-f02-04-pay-tests round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T15:53:03+0530
branch: card/p6-f02-04-pay-tests.f1-refunds-out-and-alert-key
review_round: 1
review_lines: 1
---

# p6-f02-04-pay-tests.f1-refunds-out-and-alert-key — fix the two surviving Highs (refunds out of the suite, one alert key per payment) and Mediums 3-6

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Round 2 of `p6-f02-04-pay-tests` (verdict in full in the parent's `## Review`, `board/review/` or `board/done/`).
Rows 1 and 2 are the Highs that survived. Rows 3-6 are Mediums in the same files, and the coordinator put them in this
card (2026-12-29); Lows 7-10 are in `p6-f02-04-pay-tests.m1-gathered`.

> High 1:
> | 1 | High | tests/f02-pay/billing-pay.test.ts:194-220; VERIFY.md:53-55; against plans/feature-02-order.md:175 (Risk 11), p6-f02-07 §Out of scope, p6-f02-11 §Out of scope, this card's §Out of scope (card:85) | Two tests labelled "p6-f02-07 AC2" require `billing.refundUnclaimed`, and :206 requires the full refund decision: `refund-owed`, a refund row `owed` with attempt 1, and the entry `rf-<id>-1:decided` on `billing.refunds`. Plan Risk 11 says refundUnclaimed is "not built here, as it is a refund" and sends it to p5-05. Cards 07 and 11 and this card all put refunds out of scope. Round 1 Medium 13 already named this conflict, and the round-1 change widened it: a bare compare-and-set is no longer enough, the whole refund decision is needed. | Card 07's implementer follows the card and the plan and builds no `refundUnclaimed`. Both tests then fail with "refundUnclaimed is not a function", so 07 AC1 ("each passes, unchanged") can't be met. The only ways round it are to build p5-05's refund decision inside 07 (a `billing_refunds` table, plus a `billing.refunds` queue that `assertQueueSettings` holds to ADR 0002's limit of 20, with no refund handler for it to run), or to change the tests after this card closes, which AC1 forbids. This is the same kind of problem as round 1 High 9. |
>
> High 2:
> | 2 | High | tests/f02-pay/billing-pay.test.ts:338-347 | The capture-mismatch test checks the alert key's format (`/^alert:.*:capture-mismatch$/`) and that each payment gets one key. It never checks that the key differs from one payment to the next. The HANDOFF decision of 2026-12-29 says "one key per payment and reason". | I ran a mutant that uses the key `alert:capture:capture-mismatch` for every payment: billing-pay passes 28/28. The regex also accepts `alert::capture-mismatch`, which is exactly what `alert:${providerKey ?? ''}:…` produces. The map defines a provider key only for a refund attempt, not for a capture (KI §p6-f02-map-sync round 2 finding 1(b)), so an implementer is likely to hit this. `messaging` sends one email per key, so the owner hears about the first mismatched capture ever and none after it. Each later payment is held `captured` with no order, and nobody is told. |
>
> Medium 3:
> | 3 | Medium | tests/f02-pay/billing-pay.test.ts:333-337 | The test name says "nothing is … refunded", but this is checked only through the payment's state. | I ran a mutant that keeps the payment `captured` but also writes a refund row `owed` and enqueues `rf-<id>-1:decided` on `billing.refunds`: 28/28 pass. Once p5-05's refund worker reads that row, the held capture is refunded automatically, which the HANDOFF decision forbids ("never auto-refunded"). |
>
> Medium 4:
> | 4 | Medium | tests/f02-pay/billing-pay.test.ts:395-415; orders-pay.test.ts:17-31 | Map rule 9 (no provider call while a transaction is open) is probed only on `billing.pay` called directly. `orders.accept`, which reaches the provider through `pay`, is never probed. | I ran a mutant where `accept` locks the order row in a `db.tx` and calls `pay` inside it: orders-pay passes 11/11. With Razorpay, every pay start would then hold an order row lock and a pooled connection for as long as the provider's order-create call takes, and longer if it hangs. |
>
> Medium 5:
> | 5 | Medium | tests/f02-pay/jobs.test.ts:156-160 | The test is named "the jobs_lost sweep runs by itself", but it only checks that a `pgboss.schedule` row named `jobs.lost` exists. Round 1 Medium 15 is only partly closed. | I ran a mutant that keeps the schedule but never registers a worker for `jobs.lost`: jobs passes 18/18. The sweep then never runs, and a waiting entry deleted outside `jobs` never gets its `giveUp`. |
>
> Medium 6:
> | 6 | Medium | tests/f02-pay/orders-pay.test.ts:16-31; worker-kill.test.ts:37-47 | The helper calls these "priced, checked" orders, but the suite never runs or records a topic check. `createOrders` is given no `content-policy` instance. p6-f02-11 depends on p6-f02-10, whose AC5 stops every route to pay until the check's outcome is handled. | No certain failure identified. If p6-f02-10 makes `accept` fail closed on an order with no recorded check, all 13 orders tests fail for p6-f02-11 with "accept did not start a payment", and 11 AC1 ("pass unchanged") breaks. |

Decisions recorded for this card (coordinator, 2026-12-29, owner-delegated: recommended option): High 1 is fixed by
taking the two `refundUnclaimed` tests out of this suite; `refundUnclaimed` stays with `p5-05`'s refund cards, as plan
Risk 11 says.

## Reproduction

```sh
cd <app worktree>   # card/p6-f02-04-pay-tests.f1-refunds-out-and-alert-key
grep -n -i refund tests/f02-pay/*.ts tests/f02-pay/VERIFY.md          # High 1: refundUnclaimed, rf-<id>-1:decided
node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f02-pay/*.test.ts'
```

Observed 2026-12-29 (reviewer, scratch implementation, never committed): High 1, both tests need `billing.refundUnclaimed`
and the whole refund decision, which 07, 11 and this card put out of scope. High 2, a mutant using one alert key for every
payment passes 28/28 of billing-pay. Mediums 3-5, each mutant passes. See each row's concrete failure.

## Acceptance criteria

- [x] AC1 — High 1. Given `grep -n -i 'refundUnclaimed\|rf-' tests/f02-pay/*` , then it finds no test that calls
  `refundUnclaimed` or expects a refund row, a `refund-*` state or an entry on `billing.refunds` as a result of `accept`,
  `pay` or an event, and no test in the suite needs anything that `p6-f02-07` and `p6-f02-11` put out of scope
  (checked by reading `grep -n -i refund` hit by hit, listed in the handoff log). VERIFY.md :53-55 no longer lists it.
  The two removed tests, in full, are recorded here and on `p6-f09-02-duplicate-and-pending-tests` (AC note), the
  test-first card of `p5-05`'s refund work, so that card holds them.
- [x] AC2 — High 2. Given two different mismatched captures, then the capture-mismatch test asserts two alert calls
  with two different keys, each key contains that payment's own id (the provider payment id the alert carries), and the
  key pattern rejects an empty id segment (`alert::capture-mismatch` fails it).
- [x] AC3 — Medium 3. After a mismatch no refund row exists and nothing was enqueued on `billing.refunds`.
- [x] AC4 — Medium 4. Map rule 9 is probed through `orders.accept` (no provider call while a transaction is open),
  not only on `billing.pay` called directly.
- [x] AC5 — Medium 5. A test makes the `jobs.lost` sweep run by itself (a short test schedule or by triggering the
  worker), and shows it calls `giveUp` on a waiting entry deleted outside `jobs`; the schedule row alone is not enough.
- [x] AC6 — Medium 6. `createOrders` is given a topic-check outcome the way the map's `orders` row and `p6-f02-10`'s
  ACs expect, so a fail-closed `accept` still passes; or, if the map gives no seam, the gap and the smallest
  map-consistent setup are recorded in this card.
- [x] AC7 — Evidence per surviving mutant (findings 2-5): the new suite fails it. Either a throwaway scratch
  implementation, never committed, or a stated reason per mutant if none could be built.
- [x] AC8 — ADR 0010's command on `tests/f02-pay/*.test.ts`: every failure names a missing module, no import error;
  `tsc --noEmit` clean. The branch starts from the parent's (`chain.sh --tip`, `--check-base` ok).
- [x] AC9 — Not merged here. Per the `tests/PENDING` decision (HANDOFF §Decisions 2026-12-29) the chain merges after
  `p6-f02-pending-test-suites` lands.
- [x] AC10 — Closure note (coordinator, 2026-12-29): when the `p6-f02-04-pay-tests` chain merges to master, its merge
  commit must add this line to `ebook-app/tests/PENDING`, so `npm test` skips the suite until its implementers land:
  `tests/f02-pay  p6-f02-07-per-book-payment p6-f02-11-pay-accepts-order`. This card does not edit `tests/PENDING` (the
  file belongs to `p6-f02-pending-test-suites`, not yet on this branch); the merger does, in the merge commit.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `ebook-app/tests/f02-pay/` (billing-pay.test.ts, orders-pay.test.ts, jobs.test.ts, worker-kill.test.ts, support.ts, VERIFY.md) | the lines |
| `projects/ebook-generator/architecture/module-map.md` rows `billing`, `orders`, `jobs` | the interfaces |
| `projects/ebook-generator/board/todo/p6-f02-10-sensitive-tick-or-confirm.md` §Acceptance criteria | the topic-check outcome (Medium 6) |
| `projects/ebook-generator/plans/feature-02-order.md` Risk 11 | `refundUnclaimed` is p5-05's |
| `projects/ebook-generator/board/HANDOFF.md` §Decisions, 2026-12-29 rows (capture mismatch, `tests/PENDING`) | the rules |
| `projects/ebook-generator/board/review/p6-f02-04-pay-tests.md` (later `done/`) | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope: it passed and is closed. Lows 7-10 → `p6-f02-04-pay-tests.m1-gathered`.
- Writing `refundUnclaimed` or any refund test: `p5-05`'s cards (`p6-f09-02-duplicate-and-pending-tests`).
- Merging the branch (AC9).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (test-first card) on 2026-12-29, 0 items fixed after the scratch runs (every test written here was run against the scratch implementation and the failing suite before this line was ticked).

Evidence: app branch `card/p6-f02-04-pay-tests.f1-refunds-out-and-alert-key`, commit `3d3c543`, stacked on `card/p6-f02-04-pay-tests` (`2ab29a2`); `chain.sh --check-base` exit 0 ("HEAD holds every closed card of chain"); `npm ci` run. **Not merged** (AC9); the chain's merge commit adds `tests/f02-pay  p6-f02-07-per-book-payment p6-f02-11-pay-accepts-order` to `ebook-app/tests/PENDING` (AC10).

| AC | Evidence | Met? |
|---|---|---|
| AC1 High 1 | Both `refundUnclaimed` tests deleted from `billing-pay.test.ts` (a comment there says where they went); `grep -n -i refund tests/f02-pay/*` now hits only: the no-refund probe `assertNoRefundFor` and the mismatch test (they assert a refund does NOT exist), `support.ts` `billing.refunds` queue settings (read only if the queue exists), and `orders-pay.test.ts` :35-42 and :212-217 (below). VERIFY.md invariant 4, the Output contract and "Not covered" no longer name `refundUnclaimed`. The two tests are recorded on `p6-f09-02-duplicate-and-pending-tests` as its AC6 (that card is the test-first card of `p5-05`'s refund work; there is no card named after p5-05 itself, which is a done plan). **`orders-pay.test.ts` :212-213 checked against `p6-f02-11` §Out of scope** ("refunding a second payment (`billing.refundUnclaimed`) → p5-05"): the test needs only `unclaimed` (a handler that sees the order already accepted must not claim, so the second payment stays `unclaimed`); `refund-owed` is let through only so that p5-05's handler passes the test unchanged, and a comment says so. Not moved. :35-42 likewise accepts `refund*` as an allowance, never a requirement | yes |
| AC2 High 2 | `billing-pay.test.ts` capture-mismatch test: each of 5 mismatched payments' alert key must match `/^alert:(.+):capture-mismatch$/` (`.+` rejects `alert::capture-mismatch`), the id segment must contain that payment's own id, and after the loop all 5 keys are distinct. Killed in scratch: key `alert:capture:capture-mismatch` for every payment ("the key ... does not hold this payment's id"), key `alert::capture-mismatch` ("is not alert:<id>:capture-mismatch with an id") | yes |
| AC3 Medium 3 | Per case: `rec.refund` undefined, and `assertNoRefundFor`: no row in `billing_refunds` naming the payment (if the table exists), no `billing.refunds` entry naming it, no `jobs_keys` key `rf-<paymentId>…`. Killed in scratch: a refund row `owed` plus an entry keyed `rf-<id>-1:decided` ("a refund row exists for the held payment"); the entry alone ("an entry on billing.refunds names the held payment") | yes |
| AC4 Medium 4 | `orders-pay.test.ts` "map rule 9: orders.accept makes no provider call while a database transaction is open": a web-role stack with `onProviderCall` counting `idle in transaction` connections on a separate connection (`openProbe`), through `draft`, `summary`, `accept`; asserts the provider was reached and no call saw an open transaction. Killed in scratch: `accept` that locks the order row in a `db.tx` and calls `pay` inside ("accept called the provider with a transaction open", count 1) | yes |
| AC5 Medium 5 | `jobs.test.ts` "an entry on jobs.lost, as its schedule enqueues it, makes the worker run the sweep": a waiting entry is deleted outside `jobs`, `jobs_lost` records it, then `enqueue('jobs.lost', {}, {key: 'jobs:lost:test-…'})` (what an occurrence of the schedule does) and the test waits up to 30 s for `giveUp` to run once with the payload and for the record to go, with no `sweepLost()` call. The schedule-row test stays. Killed in scratch: schedule row kept, no worker registered for `jobs.lost` (the schedule-row test passes, the new one times out at 30 s) | yes |
| AC6 Medium 6 | **The map gives no seam**: `createOrders({now, catalog, accounts, billing?, ...})` leaves later cards' instances to `...`, `draft(form, {userId, orderId?})` takes no check result, and `p6-f02-05` AC4 / `p6-f02-10` do not name the instance. Smallest map-consistent setup chosen (`orders` calls `content-policy`, map §Allowed calls): `support.ts` `clearTopicCheck` builds the real `createContentPolicy({ai, now})` (master) over `ai-text`'s own `fakeAdapter` (no network; a placeholder key passed in the settings, nothing read from the environment; metering record stubbed) so every topic is clear with no sensitive kind, and `createOrders` is given it as `contentPolicy`; `draft` runs the check and keeps its outcome, so a fail-closed `accept` after `summary` passes. Reaches every orders-level test and the kill-test worker through `makeStack`. Written in VERIFY.md §Settled interfaces; **the name `contentPolicy` is this suite's assumption**: `p6-f02-05`, which builds the call, should take it (a line is on its handoff log) or amend `makeOrders` and say so. Sanity in scratch: with a scratch `orders.accept` that refuses an order with no recorded check, the orders tests start payments | yes (assumption recorded) |
| AC7 mutants | Scratch implementation, never committed: `/private/tmp/claude-501/s/911132847170/scratchpad/scratch-app` (a copy of the branch plus thin `jobs`, `catalog`, `billing`, `orders`; **not pg-boss**: `pgboss.job`, `pgboss.queue` and `pgboss.schedule` are my own tables with a guard trigger, because that is all the changed tests read; pg-boss 12.43.0 does install now (`npm pack` worked) but I did not build the adapter). Baseline: the 5 changed or touched tests pass (mismatch, rule 9 in billing-pay and in orders-pay, the new `jobs.lost` test, P9a). Mutants 2-5 each fail the new test with the message shown in AC2-AC5 above, 5 of 5 variants killed (one key, empty key, refund row plus entry, refund entry only, pay in a transaction, no `jobs.lost` worker = 6 runs). Not shown: the 59 other tests against the scratch (it is not a full implementation) | yes |
| AC8 | `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f02-pay/*.test.ts'`: 68 tests, 0 pass, 68 fail: 34 + 1 "billing ... is not implemented yet: src/modules/billing/index.ts does not exist (p6-f02-07 makes this pass)", 17 + 2 the same for `jobs`, 14 "orders does not export createOrders(...): orders (payment accepts the order) is not implemented (p6-f02-11)". No `ERR_MODULE_NOT_FOUND`, no syntax error, no import error. `tsc --noEmit` on the suite (the project's `tsconfig.json` leaves `tests/` out, so a copy of it including `tests/f02-pay/**`: `/private/tmp/claude-501/s/911132847170/scratchpad/tsconfig.suite.json`): no output, 9 suite files listed | yes |
| AC9 | Pushed, not merged; chain base check ok | yes |
| AC10 | Recorded here (AC10 above); the merger adds the `tests/PENDING` line in the merge commit | yes (the merger acts) |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code)
- Round 1: PASS, 2026-12-29 (fresh reviewer-code, Opus 5.5 xhigh)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | tests/f02-pay/support.ts:172-178, :246, :268-279; VERIFY.md:91, :121; p6-f02-05 handoff note (knowledge-repo ab94d0d8) | Open point (a). The suite fixes two public-interface choices that the map does not declare: the name `createOrders({..., contentPolicy})`, and the rule that `draft` itself runs `checkTopic` and keeps the outcome. Map rule 7 makes each a map change, and no card schedules one: 05's ACs did not change. This is a map-sync need. It is not High, unlike p6-f02-03 round 1 High 4: the map's `createOrders({now, catalog, accounts, billing?, ...})` with "later cards add the instances they call" expects such an addition, so nothing in the map is contradicted, and the assumption is written where 05 reads it. The note's second option ("or amend tests/f02-pay/support.ts makeOrders") points 05 at a module its `modules:` does not hold. | 05 picks another name (`policy`; `createContentPolicy` already calls its own instance `ai`), or has the route run the check and hand its result to `draft` (05 AC4: "stored by orders.draft with the form and the check's result"). Then `draft` stores no check, `accept` fails closed as 10 AC5 requires, and all 14 orders-level tests fail for 11 ("did not start a payment"). 11 AC1 breaks until `orders` is renamed. Or 05 follows the note and edits `tests/f02-pay`, an undeclared module, possibly while this chain is still open. |
| 2 | Medium | tests/f02-pay/billing-pay.test.ts:336-338; VERIFY.md:80 | The alert key must contain billing's own `paymentId`. This card's AC2 says "that payment's own id (the provider payment id the alert carries)". KI §p6-f02-map-sync round 2 finding 1 makes p6-f09-03 the card that defines "a key for a held capture". The check at :344-346, that the keys differ, is all the HANDOFF decision ("one key per payment and reason") needs. | Scratch run: the key `alert:<providerPaymentId>:capture-mismatch` is unique per payment and meets the decision, yet it fails "the key … does not hold this payment's id pay_…". If p6-f09-03 builds the key from the provider payment id, as AC2's wording suggests, this test fails on a billing that keeps the decision. 09-03 must then bend its key or edit a suite it does not hold. |
| 3 | Low | tests/f02-pay/jobs.test.ts:156-181 | Medium 5 is closed for "no worker", but nothing proves that the cron actually sends an occurrence. AC5 allowed triggering the worker by hand, so this is not against the card. | Mutant: pg-boss built with `schedule: false`. The schedule row is still written, the worker sweeps any entry it is given, and all 19 jobs tests pass (6 of 6 under the name filter). In the running app no `jobs.lost` occurrence is ever sent, so a waiting entry that retention deletes never gets its `giveUp`. |

Notes: Scope ebook-app 3d3c543 (parent 2ab29a2), the 5 files of tests/f02-pay/; test-first chain card. `chain.sh --check-base` exit 0; `--may-merge` exit 0, but AC9 and HANDOFF 2026-12-29 hold the merge until p6-f02-pending-test-suites lands and the merge commit adds the PENDING line. ADR 0010 command, committed suite: 68/68 fail, every one naming the missing module (billing 34+1, jobs 17+2, orders 14), no import error; tsc --noEmit on the suite is clean.
Throwaway implementation, never committed and now removed: jobs on pg-boss 12.43.0 (fenced deleteJob, dead letter to jobs.giveup, guard trigger and sweep, jobs.lost schedule and worker; scratch-only raw exports on db); catalog; billing with the fake provider; orders' payment half with a fail-closed accept. Embedded Postgres 17: 68/68 pass (171 s). worker-kill 6/6 (16-17 s). orders, jobs and billing-pay clean on 3 more runs. orders 12/12 also with master's ai-text and content-policy.
Mutants killed: one key, empty key, refund row with entry, entry alone, accept paying inside a db.tx, no jobs.lost worker; new ones on the money path: second payment claimed, second payment set to bare refund-owed. Survived: scheduler off (#3). A key built from the provider payment id is rejected (#2).
(b) Allowed: map `enqueue(name, …)` has no owner limit, jobs.lost is jobs' own queue, and pg-boss's cron sends the same `{}` entry on it. (c) Fine: 11 needs only `unclaimed`; refund-owed passes only with its `owed` row; read grep -i refund hit by hit, and every hit asserts a refund is absent or allows one, none requires one. The map's `orders` row still has 11's handler call refundUnclaimed, which 07 no longer builds; that is map-sync, not this card.
Parent scope, not this diff (Out of scope): `orders.listFor`, which orders-pay :33 and worker-kill :64, :101 use, is added by p6-f08-05 per its card, so 11 must build it early. Worktree removed; no Postgres or worker left running.
````
- Round 2: pending — fresh

Closure: Passed. Findings 2, 3 to `p6-f02-04-pay-tests.m1-gathered`; finding 1 to `p6-f02-map-sync-2`; chain merged at `ebe800b` (ebook-app master, `--no-ff`, with the `tests/PENDING` line `tests/f02-pay  p6-f02-07-per-book-payment p6-f02-11-pay-accepts-order`; `npm test` 165/165 green, printing `tests/PENDING: skipping tests/f02-quote/ tests/f02-pay/`; pay suite by ADR 0010's command 68 of 68 fail naming the missing module; `tsc --noEmit` clean; both remote chain branches deleted)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p6-f02-04-pay-tests round 2 (depth 1); filled in by the coordinator's test-writer.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (test-writer, Sonnet 5.5, high; board checkout `knowledge-repo-p4-10`): claimed; worktree stacked on `origin/card/p6-f02-04-pay-tests` (`chain.sh --tip`), `npm ci`. Fixed test-first: Highs 1-2, Mediums 3-6 (see the Pre-flight table); app commit `3d3c543`, pushed. **Run**: `cd ebook-app && node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f02-pay/*.test.ts'` (ADR 0010 Decision 4; needs `embedded-postgres` or `F02_PAY_DATABASE_URL`). **Expected today: 68 of 68 fail**, each naming the missing module (billing 35, jobs 19, orders 14); none an import error. Against the parent's 68 (billing 37 with its static check, jobs 18 with its two, orders 13): billing -2 (the `refundUnclaimed` tests), jobs +1 (the `jobs.lost` sweep test), orders +1 (rule 9 through `accept`) = 68; the by-message counts above are this run's. **Not merged here**: the chain merges after `p6-f02-pending-test-suites` lands (HANDOFF §Decisions 2026-12-29, `tests/PENDING`), and its merge commit adds `tests/f02-pay  p6-f02-07-per-book-payment p6-f02-11-pay-accepts-order` to `ebook-app/tests/PENDING` (coordinator, 2026-12-29). Lows 7-10 are in `p6-f02-04-pay-tests.m1-gathered` (it depends on this card). `p6-f09-02` AC6 holds the dropped `refundUnclaimed` tests. Open for the reviewer: (1) the `contentPolicy` name (AC6); (2) the scratch is a stand-in, not pg-boss; the jobs test relies on the map's "queue `jobs.lost`" meaning a queue whose worker runs the sweep and that `enqueue('jobs.lost', ...)` is allowed for it; (3) the `orders-pay.test.ts` :212 allowance of `refund-owed`. Released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). Highs 1-2 and Mediums 3-6 fixed test-first; 68 of 68 fail naming the missing module; app 3d3c543
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: round 1 PASS recorded. Findings 2, 3 appended to `p6-f02-04-pay-tests.m1-gathered` (AC5, AC6); finding 1 and four map points seeded as `p6-f02-map-sync-2` (07 and 11 depend on it). Chain merged to ebook-app master at `ebe800b` after `p6-f02-pending-test-suites` landed; remote branches `card/p6-f02-04-pay-tests` and `.f1-refunds-out-and-alert-key` deleted.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to done/. Passed: round 1 VERDICT: PASS
