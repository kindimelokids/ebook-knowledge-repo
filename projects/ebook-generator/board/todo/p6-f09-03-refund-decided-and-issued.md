---
id: p6-f09-03-refund-decided-and-issued
title: "A refund decided inside the caller's transaction is sent after the commit, once, and recorded refunded when processed"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/api/payments, ebook-app/src/app/composition.ts, ebook-app/src/worker, ebook-app/src/modules/billing, ebook-app/src/modules/languages/catalogue/f09]
depends_on: [p6-f09-01-refund-tests, p6-f02-14-deadlines-and-delay-notice, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f09-03-refund-decided-and-issued — A refund decided inside the caller's transaction is sent after the commit, once, and recorded refunded when processed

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

`billing.refund(paymentId)` decides a whole-payment refund inside its caller's `db.tx` and makes no provider call; the
`billing.refunds` entry then reads the fake provider, sends the refund once under its provider key, and records the
answer, so a failed order's money goes back (SPEC F3, N4). A surface split (`task-sizing.md` §Splitting, 3): verified by
`p6-f09-01`'s tests; `p6-f02-15` calls it for a failed order. It also builds the owner alert every refund card raises
(plan §Billing interface, Risk 8): an email to the owner's address setting through `messaging`, worded in `languages`.
The sweep and the stop are `p6-f09-04`, the owner's call `p6-f09-05`.

## Why these dependencies

`p6-f09-01-refund-tests` (the failing tests). `p6-f02-14-deadlines-and-delay-notice`: this card edits `src/app` and `src/worker` (the
worker entry registers `billing.refunds`) and `languages` (the alert's words), which `p6-f02-14` edits; through it this card
follows `p6-f02-07` (`billing`) and `p6-f03-09` (`messaging`'s email to the local log).
`p6-f02-15` depends on this card once the coordinator swaps its interim gate (plan Risk 1).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/api/payments`, `src/app/composition.ts`; `languages` is now `catalogue/f09`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f09-01-refund-tests` (done); `p6-f02-14-deadlines-and-delay-notice` (`src/app/composition.ts`, `src/worker`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f09-01`'s tests for this card, when it ends, then each passes, unchanged.
- [ ] AC2 — Given a `captured`, `unclaimed` or `delivered` payment, when `refund(paymentId)` runs in a caller's `db.tx`,
  then it moves the payment to `refund-owed` by compare-and-set, inserts a row `owed`, attempt 1, of the whole amount,
  enqueues `rf-<paymentId>-1:decided` and returns `decided`; a second call returns `already`; no provider call runs; a
  rollback leaves nothing (provider-calls.md §Refunds, Deciding; map rule 9); `billing.payment(paymentId)` returns the
  §Billing interface shape `p6-f02-15` AC4 shows.
- [ ] AC3 — Given the entry after the commit, when it runs, then it reads the payment and its refunds, records a refund
  of ours (`receipt` one of its attempt keys) found `pending` or `processed`, and otherwise, on a payment the provider
  shows `captured`, sends the refund with header and `receipt` the current attempt's key, the attempt raised past every
  `failed` receipt; `pending` → row `pending`, payment `refund-pending`; `processed` → `processed`, `refunded` (§Issuing
  steps 1, 2 for refunds found, 4, 5; §Keys).
- [ ] AC4 — Given `refund.processed` or `refund.failed` from the fake provider's event route, when `handleProviderEvent`
  gets it, then the row is settled by `receipt` once per event id; `failed` → `owed`, next attempt, owner alerted at the
  row's first failure only; low balance → `refused`, next attempt, alerted at the first refusal; a timeout, unnamed 5xx
  or 409 in progress → `owed`, same key; the other non-stop rows of §What each provider answer does as written there.
- [ ] AC5 — Given an owner alert, when `billing` raises one, then it calls `messaging.send` with the address in the
  setting `OWNER_ALERT_EMAIL` (refused at start-up when unset), language `en`, kind `owner-alert` and key
  `alert:<provider key>:<reason>`, so the local log holds one email per key; this card adds to `languages` the words of
  every reason 03-05 raise (first failure, first refusal, `owner-fix`, `stopped`, `owed` 24 hours, `closing` 24 hours,
  close note found); the worker registers `billing.refunds`, its settings read back equal to ADR 0002's row (adr KI
  §ADR 0002 round 1, finding 8); ~~two entries for one row at once send one refund (finding 3)~~ (moved to `p6-f09-04` AC6, coordinator 2026-12-30).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-09-payments.md` §Phase table, §Billing interface, §Risks rows 1, 6, 8, 10 | where this card sits; the shapes; the owner alert's route and the map edit it needs |
| `projects/ebook-generator/architecture/provider-calls.md` §The rule, §Refunds: the billing.refunds queue, §Keys, attempts and job keys, §What each provider answer does | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `billing`, `messaging`, `languages`), §Allowed calls (`billing` row, with Risk 10's `messaging`), §Rules every module keeps (2, 3, 4, 5, 8, 9) | boundaries |
| `projects/ebook-generator/adr/0008-email-and-sms.md` §Decision | email through `messaging`; the local log stand-in |
| `projects/ebook-generator/architecture/account-deletion.md` §What every owned item becomes (the `billing_refunds` row) | rule 8 |
| `projects/ebook-generator/adr/0001-payment-provider.md` §Decision (4, 5) | refunds; the adapter boundary |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Queues, capacity and the scheduler (the `billing.refunds` row) | queue settings |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5; §risk-001…f1-close-note-intent round 1; §risk-001…m1 round 1, findings 2-5 | loaded by the rule (`billing`); 04, 05 carry them |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9 | findings 3, 8 (AC5) |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | loaded by the rule (tagged `billing`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9 | loaded by the rule (tagged `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | loaded by the rule (tagged `billing` (both), `languages`, `app` (round 2)); findings 7 (AC3) and 11-15 (AC5, Files to load) name this card; recorded issues, not this card's criteria |

## Out of scope

- The sweep, the daily jobs, the stop and the failure bound → `p6-f09-04`. The owner's call → `p6-f09-05`.
- The failed order's decision and its notice → `p6-f02-15`. Razorpay itself → the switch-in card (plan Risk 2).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed. The card `p6-f02-15` waits for (plan Risk 1).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `p5-05-plan-f09-payments` round 2 (PASS, finding 14): Files to load gains `known-issues-f09.md` §round 1, findings 2-10 and §round 2, findings 11-15, the sections the rule selects for this card's modules. Not claimed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 2): see `architecture/known-issues-architecture.md` §p6-f02-map-sync round 2, finding 1: the owner alert gains the reason `capture-mismatch` (a capture of another amount or currency, held `captured`), which needs its words and a key of its own, as a held capture has no refund attempt for `alert:<provider key>:<reason>`. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-generation-interface-decisions` round 1 finding 1; coordinator decision D1 of 2026-12-30, owner-delegated): the worker entry is `ebook-app/src/worker/index.ts` (map row `app`), not in `src/app`; this card registers `billing.refunds` there, so `ebook-app/src/worker` is added to `modules:`; §Why corrected. No criterion's behaviour changed.
- 2026-12-30 coordinator (via s-Prashants-MacBook-Pro-f266b915): AC5's clause "two entries for one row at once send one refund (finding 3)" moves to `p6-f09-04` (its AC6): its test in `tests/f09-refund/invariants.test.ts` is named for `p6-f09-04` and needs the sweep's second entry, so it cannot pass at this card's end (`p6-f09-01-refund-tests` round 2, Medium 1). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/api/payments`, `src/app/composition.ts`; `catalogue/f09`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
