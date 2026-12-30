---
id: p6-f09-09-duplicate-payment-refunded
title: "A second payment confirmed for a paid order is refunded in full at once, and the user told"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/billing, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f09]
depends_on: [p6-f09-02-duplicate-and-pending-tests, p6-f09-08-billing-country, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f09-09-duplicate-payment-refunded — A second payment confirmed for a paid order is refunded in full at once, and the user told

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

When a payment for an order is confirmed after another payment for it already applied, the later one is refunded in
full at once with no action from the user, adds nothing, and the user is told with how long their bank may take (f09
AC22, A9, A11; delegated Q12). `orders`' `PaymentConfirmed` handler calls `billing.refundUnclaimed`, which decides the
refund as `p6-f09-03` does (deletion-payments.md §The handoff to orders).

## Why these dependencies

`p6-f09-02-duplicate-and-pending-tests` (the failing tests). `p6-f09-08-billing-country`: the card before this one on
`billing`, `orders` and `languages`; through it this card follows `p6-f09-03` (the refund) and `p6-f02-11` (the handler).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `languages` is now `catalogue/f09`. Where a sentence above says `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f09-02-duplicate-and-pending-tests` (no shared entry: the need above); `p6-f09-08-billing-country` (`billing`, `languages/catalogue/f09`, `orders`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f09-02`'s tests for this card, when it ends, then each passes, unchanged.
- [ ] AC2 — Given an order already accepted, when `PaymentConfirmed` arrives for another of its payments, then in one
  `db.tx` `orders` calls `billing.refundUnclaimed(paymentId)`, which moves it out of `unclaimed` by compare-and-set
  under its row lock and decides its refund; no second order, nothing added; a redelivery does nothing (f09 AC22).
- [ ] AC3 — Given that refund decided, when the transaction commits, then the user is told by email (the local log) and
  in the app, once (`extra-refund:<paymentId>`), that this extra payment is refunded in full and how long their bank
  may take, as the provider publishes it (f09 AC22, A9; F9.18).
- [ ] AC4 — Given a capture after `failed` (late authorization, owner G10), when its order has no confirmed payment, then
  it is claimed and the order accepted as `p6-f02-11` does; when its order is already paid, then it is refunded as AC2.
- [ ] AC5 — Given two payments for one order confirmed close together, in either order, when both are handled, then the
  first claimed is never refunded by this rule and the other is refunded once.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-09-payments.md` §Phase table, §Billing interface | `refundUnclaimed`, the notice key |
| `projects/ebook-generator/specs/features/feature-09-payments.md` §Acceptance criteria (AC21, AC22), §Assumptions (A9, A11) | the behaviour |
| `projects/ebook-generator/architecture/deletion-payments.md` §The handoff to orders | claim or refundUnclaimed; the first commit decides |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `billing`, `orders`), §Allowed calls (`orders` row) | boundaries |
| `projects/ebook-generator/board/done/p6-f02-11-pay-accepts-order.md` §Acceptance criteria | the handler this card extends |
| `projects/ebook-generator/design/app/direction-2/a18-notices.html` (`#s-catalogue`) | the notice |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5; §risk-001…f1-close-note-intent round 1; §risk-001…m1 round 1, findings 2-5 | loaded by the rule (`billing`); the refund's own, built in 03-05 |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 2, findings 3-7 | loaded by the rule (tagged `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule (header: `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | loaded by the rule (tagged `billing`, `orders` (round 1), `languages` (round 2)); finding 8 (a same-order duplicate) bears on this card; recorded issues, not this card's criteria |

## Out of scope

- A duplicate pack or plan-month payment → their slices. A payment confirmed while the account is closing → feature 01's
  deletion slice (`account-closure` not in the core). Pending and failed extra payments → `p6-f09-10`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `p5-05-plan-f09-payments` round 2 (PASS, finding 14): Files to load gains `known-issues-f09.md` §round 1, findings 2-10 and §round 2, findings 11-15, the sections the rule selects for this card's modules. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-11`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `languages` → `catalogue/f09`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
