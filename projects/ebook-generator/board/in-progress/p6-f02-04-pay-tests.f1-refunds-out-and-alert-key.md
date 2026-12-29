---
id: p6-f02-04-pay-tests.f1-refunds-out-and-alert-key
title: Fix surviving finding — refunds-out-and-alert-key
phase: 6
agent: test-writer
reviewer: reviewer-code
status: in-progress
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

- [ ] AC1 — High 1. Given `grep -n -i 'refundUnclaimed\|rf-' tests/f02-pay/*` , then it finds no test that calls
  `refundUnclaimed` or expects a refund row, a `refund-*` state or an entry on `billing.refunds` as a result of `accept`,
  `pay` or an event, and no test in the suite needs anything that `p6-f02-07` and `p6-f02-11` put out of scope
  (checked by reading `grep -n -i refund` hit by hit, listed in the handoff log). VERIFY.md :53-55 no longer lists it.
  The two removed tests, in full, are recorded here and on `p6-f09-02-duplicate-and-pending-tests` (AC note), the
  test-first card of `p5-05`'s refund work, so that card holds them.
- [ ] AC2 — High 2. Given two different mismatched captures, then the capture-mismatch test asserts two alert calls
  with two different keys, each key contains that payment's own id (the provider payment id the alert carries), and the
  key pattern rejects an empty id segment (`alert::capture-mismatch` fails it).
- [ ] AC3 — Medium 3. After a mismatch no refund row exists and nothing was enqueued on `billing.refunds`.
- [ ] AC4 — Medium 4. Map rule 9 is probed through `orders.accept` (no provider call while a transaction is open),
  not only on `billing.pay` called directly.
- [ ] AC5 — Medium 5. A test makes the `jobs.lost` sweep run by itself (a short test schedule or by triggering the
  worker), and shows it calls `giveUp` on a waiting entry deleted outside `jobs`; the schedule row alone is not enough.
- [ ] AC6 — Medium 6. `createOrders` is given a topic-check outcome the way the map's `orders` row and `p6-f02-10`'s
  ACs expect, so a fail-closed `accept` still passes; or, if the map gives no seam, the gap and the smallest
  map-consistent setup are recorded in this card.
- [ ] AC7 — Evidence per surviving mutant (findings 2-5): the new suite fails it. Either a throwaway scratch
  implementation, never committed, or a stated reason per mutant if none could be built.
- [ ] AC8 — ADR 0010's command on `tests/f02-pay/*.test.ts`: every failure names a missing module, no import error;
  `tsc --noEmit` clean. The branch starts from the parent's (`chain.sh --tip`, `--check-base` ok).
- [ ] AC9 — Not merged here. Per the `tests/PENDING` decision (HANDOFF §Decisions 2026-12-29) the chain merges after
  `p6-f02-pending-test-suites` lands.
- [ ] AC10 — Closure note (coordinator, 2026-12-29): when the `p6-f02-04-pay-tests` chain merges to master, its merge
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (test-first card) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code)
- Round 1: pending — **not** a reviewer who graded either round of `p6-f02-04-pay-tests`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p6-f02-04-pay-tests round 2 (depth 1); filled in by the coordinator's test-writer.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
