---
id: p6-f11-05-admin-refunds-a-book
title: "Refund a delivered book paid in money: decided once with the order locked, issued after the commit, the user told"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/admin/orders, ebook-app/src/app/api/admin/orders, ebook-app/src/modules/admin, ebook-app/src/modules/orders, ebook-app/src/modules/billing, ebook-app/src/modules/languages/catalogue/f11, ebook-app/test/admin-refund-library.test.ts]
depends_on: [p6-f11-04-orders-and-order-page, p6-f11-02-admin-refund-tests, p6-languages-catalogue-per-feature]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f11-05-admin-refunds-a-book — Refund a delivered book paid in money: decided once with the order locked, issued after the commit, the user told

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

From a delivered order's page the admin refunds the book: exactly what its order cost goes back to the payment it came
from, the user is told with the bank's time, and the book stays in their library (f11 AC23). It is refused while the
order may still refund itself, once refunded, for the admin's own book and for a payment too old for the provider
(AC24, AC25, AC33, AC34; plan Risks 2, 3). It adds `orders.adminRefund(orderId, adminId, {now})` and
`billing.refundableNow(paymentId, now)` exactly as `plans/feature-11-admin.md` §Admin interface, and the `admin-refund`
notice's words. The provider call is `billing.refunds`' (`p6-f09-03`), after the commit (provider-calls.md §The rule).

## Why these dependencies

`p6-f11-04-orders-and-order-page`: the order page the action sits on; the card before this one on `src/app`, `admin`,
`orders` and `languages`, and through it after `p6-f09-10`, the last open card on `billing`. `p6-f11-02-admin-refund-tests`:
the failing tests this card makes pass.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/admin/orders`, `src/app/api/admin/orders`; `languages` is now `catalogue/f11`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f11-04-orders-and-order-page` (`admin`, `languages/catalogue/f11`, `orders`, `src/app/admin/orders`); `p6-f11-02-admin-refund-tests` (no shared entry: the need above); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f11-02`'s tests, when this card ends, then each passes, unchanged.
- [ ] AC2 — Given a delivered order paid in money, when the admin presses Refund on its page (B15) and confirms, then
  `admin.act` calls `orders.adminRefund`, which in one `db.tx` locks the order's row, gets `decided` from
  `billing.refund(paymentId)` and marks the order `refunded-by-admin` with the admin's id and time, beside the
  `admin_actions` row; no provider call runs in it; after the commit `billing.refunds` issues the refund once on the fake
  provider; the book and every version stay in the user's library (f11 AC23; map rule 9); then the user's book page
  (A12 `#s-refunded`, `p6-f08-05`) and My Library (`p6-f08-06`) mark that book "refunded" and every version still
  downloads, through `orders.listFor`'s new `refunded-by-admin` state, each shown by a test in
  `test/admin-refund-library.test.ts` (feature-08 AC6, D7; known-issues-f11 §4 finding 4; moved from `p6-f08-05` AC4
  and `p6-f08-06` AC3).
- [ ] AC3 — Given an order still being made, one refunded by F3 or the admin, the admin's own book, a payment past the age
  mark, or one never captured, when the admin refunds it, then it is refused with the reason (for `running`: "the order may
  still refund itself"; for `too-old`: the payment is too old for the provider, and a refund as credits comes later) and
  nothing changes; `billing.refundableNow` applies the same age mark as provider-calls.md Issuing step 3, held once in
  `billing` (f11 AC24 core part, AC25, AC33, AC34).
- [ ] AC4 — Given a refund decided, when the transaction commits, then the user is told once, by email (the local log) and
  in the app, in their app language: the book's topic, the amount, and how long their bank may take, in the words
  `p6-f02-15`'s refund notice uses, through `notifications.notify(userId, 'admin-refund', …, {key: 'admin-refund:<orderId>'})` (f11 AC23).
- [ ] AC5 — Given the order page afterwards, then it shows the refund's state from `billing.payment` (owed, pending,
  refunded) and the bank's time; Refund is offered only on a delivered order not refunded; the words, English and Hindi,
  come from `languages`, and a 360 px window has no sideways scroll (B15 `#s-success`, `#s-recov`; f11 States: partial).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-11-admin.md` §Admin interface (rows `orders.adminRefund`, `billing.refundableNow`, Notice `admin-refund`), §Risks rows 2-4, 12 | the shapes and choices; the split if it will not finish |
| `projects/ebook-generator/specs/features/feature-11-admin.md` §Acceptance criteria (AC23-AC25, AC33, AC34) | the behaviour |
| `projects/ebook-generator/architecture/provider-calls.md` §The rule, §Refunds: the billing.refunds queue (Issuing steps 1-3), §The stop and the failure bound (the 6-month limit) | the call outside the transaction; the age mark |
| `projects/ebook-generator/plans/feature-09-payments.md` §Billing interface (rows `billing.refund`, `billing.payment`, User notices) | the calls this card makes |
| `projects/ebook-generator/board/done/p6-f02-15-failed-order-refund.md` §Acceptance criteria | F3's refund and its notice's bank-time words |
| `projects/ebook-generator/board/done/p6-f08-05-book-page.md` §Acceptance criteria, `p6-f08-06-my-library-list.md` §Acceptance criteria | the book page and My Library AC2 marks; `listFor`, built by `p6-f08-05` |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (row 6) | `listFor`'s shape and states |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Acceptance criteria (AC6), §Open questions (D7) | how an admin-refunded book shows |
| `projects/ebook-generator/design/app/direction-2/a12-book-page.html` (`#s-refunded`) | the book page's mark |
| `projects/ebook-generator/adr/0001-payment-provider.md` §Decision (4) | normal refunds, from the balance |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `billing`, `admin`), §Allowed calls (rows `orders`, `admin`), §Rules every module keeps (2, 9) | boundaries |
| `projects/ebook-generator/design/app/direction-2/b15-admin-book.html` (the refund outcomes) | the screen |
| `projects/ebook-generator/specs/features/known-issues-f11.md` whole; `known-issues-f09.md` whole; `known-issues-f02.md` whole; `known-issues-f12.md` whole | by the rule (`admin`, `billing`, `orders`, `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule (tagged `admin`, `orders`, `notifications`, `billing`, `languages`; findings 1 (who sends the notice after the commit), 3 (only `delivered` proceeds), 4 (`refunded-by-admin` on earlier screens), 6 (the age mark's last 14 days) and 7 (a refusal's `admin_actions` row) bear on this card) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5; §risk-001…f1-close-note-intent round 1, findings 1-2; §risk-001…m1 round 1, findings 2-5 | by the rule (`billing`); `billing`'s issuing, carried by `p6-f09-04`, `-05` |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6 and round 2, findings 3-6; `known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9 and round 2, findings 3-7 | by the rule (tagged `app`, `orders`); accounted in the plan |

## Out of scope

- Credits back for credits spent (AC23) and credits for a payment too old (AC24) → the credits slice (plan Risk 11).
  Fix windows closed by a refund (AC25) → feature 10. The owner's call on a stopped refund → `p6-f11-06`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-09-plan-f11-admin` (plan `plans/feature-11-admin.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator-delegated loading edit after `p5-09-plan-f11-admin` round 1 (PASS): Files to load gains `known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7, the section the rule selects for this card's modules. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-15`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order` round 1, High 1; coordinator decision, owner-delegated 2026-12-30: recommended option; the coordinator re-cut that card's `modules:` to hold this file): AC2 extended with the `refunded-by-admin` mark on the book page and in My Library, moved from B's `p6-f08-05` AC4 and `p6-f08-06` AC3, since this card makes the state and both B cards are in its closure. `modules:` adds the new test file `ebook-app/test/admin-refund-library.test.ts` (no other card names it); four Files to load rows follow. Kept in AC2 so the card stays at five criteria. depends_on unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/admin/orders`, `src/app/api/admin/orders`; `catalogue/f11`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
