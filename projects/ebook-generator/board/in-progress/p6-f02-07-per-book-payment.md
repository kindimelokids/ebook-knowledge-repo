---
id: p6-f02-07-per-book-payment
title: "Take a per-book payment on the local fake provider and confirm it exactly once"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/package.json, ebook-app/src/modules/db, ebook-app/src/modules/jobs, ebook-app/src/modules/billing]
depends_on: [p6-f02-02-topic-check, p6-f02-04-pay-tests, p6-f02-06-catalog-quote, p6-f02-map-sync-2]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f577650c
claimed_at: 2026-12-29T17:55:30+0530
branch: card/p6-f02-07-per-book-payment
created: 2026-12-29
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

- [ ] AC1 — Given `p6-f02-04`'s billing and jobs tests, when this card ends, then each passes, unchanged.
- [ ] AC2 — Given `billing.pay` with the fake adapter (`billing/adapters/fake/`; no vendor type in `index.ts`, ADR 0001
  Decision 5), when the fake checkout is completed, failed or cancelled, then `handleProviderEvent` records the
  payment `captured` then `unclaimed` and publishes `PaymentConfirmed`, or records `failed` and publishes
  `PaymentFailed`; a capture after `failed` is still taken; an event id already recorded does nothing (map `billing` row).
- [ ] AC3 — Given a job a retry has moved while its first run is still going (ADR 0002 known issue 3's sleep), when the
  first run succeeds and `jobs` deletes its row, then the delete is fenced to the active attempt (pg-boss's
  `deleteJob` with the handler's attempt), nothing reaches `jobs_lost` and no `giveUp` runs, shown by a test
  (`adr/known-issues-adr.md` §ADR 0002 fix card .f1-retention-sweep, finding 1).
- [ ] AC4 — Given the `jobs` adapter, then it never calls `deleteAllJobs`, `deleteQueue`, `redrive`, `fail` on a
  waiting job or `complete` with `includeQueued`, and no queue is `partition: true`, checked by a test (finding 2); the
  sweep's skip of a re-inserted id runs in a test (finding 4); on a fresh database `jobs`' migration runs after
  pg-boss's schema install (finding 6).
- [ ] AC5 — Given each queue this card defines, when it is created, then its settings read back from pg-boss equal ADR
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 2): the map's `billing` and `jobs` rows now carry what this card builds: `billing.on` for events (`subscribe` is the plan), `setup()`, `createBilling({now, jobs, catalog, provider, messaging, config: {OWNER_ALERT_EMAIL}})`, a capture of another amount or currency held `captured` with an owner alert `capture-mismatch`, the fake's `webhook(..., {eventId, amount?, currency?})` and header `x-fake-event-id`, and the sweep's queue `jobs.lost` (see `architecture/known-issues-architecture.md` §p6-f02-map-sync rows 5-7, 15-18). Open, in §p6-f02-map-sync round 2: finding 1 (the alert needs `messaging`, which no card this one depends on builds) and finding 3 (`jobs.lost` has no row in ADR 0002's queue table, so AC5 has no ADR values to read back for it). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (coordinator edit): now depends on `p6-f02-map-sync-2` (the map rows for `createOrders`' content-policy instance, `listFor`, `refundUnclaimed`, and `jobs`/`db`); added to `depends_on`. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2`): `ebook-app/src/modules/db` added to `modules:`. This card adds `db.raw(sql, args?)` for the pg-boss adapter, and `jobs` may call `db` (map rows `db`, `jobs`, Allowed calls; choices A23): pg-boss built with `db: {executeSql}` over `db.raw`, `send` inside a `db.tx` with pg-boss's per-call `db` option over `db.query`. Size the pool or measure it (known-issues-architecture-part2.md open item 2). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05` AC4): **keep going; this card does not need `createOrders`.** Its share of `tests/f02-pay` (AC1: "billing and jobs tests") is `billing-pay`, `billing-events`, `billing-invariants` and `jobs.test.ts` (with `helpers/boot-entry.ts`). Each builds its world with `lazyWorld([... 'billing', 'jobs', 'catalog', 'db'])` or `{jobsOnly: true}`, never `{orders: true}`, so `support.ts` never loads `orders/index.ts` or `accounts`; the `ref` a payment carries is a plain string (`uid('order')`). `orders-pay.test.ts` and `worker-kill.test.ts` (with `helpers/worker-entry.ts`) build `{orders: true}` and fail with "orders ... is not implemented (p6-f02-11)": they are not this card's, and stay failing until the orders base card and `p6-f02-11` land. Record them in Pre-flight as "expected red, not in AC1", and do not touch `src/modules/orders`, `content-policy` or `tests/`. Billing's tests do need `catalog` (merged, `631e716`) and `db` (on master; this card adds `db.raw`). No criterion changed.
