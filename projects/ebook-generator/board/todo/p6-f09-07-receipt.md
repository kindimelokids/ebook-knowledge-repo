---
id: p6-f09-07-receipt
title: "Get a receipt on screen, in the app and by email for a confirmed per-book payment"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/receipts, ebook-app/src/app/pay, ebook-app/src/modules/billing, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f09]
depends_on: [p6-f09-05-owner-resolves-refund, p6-f09-06-public-prices, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f09-07-receipt — Get a receipt on screen, in the app and by email for a confirmed per-book payment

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

When a per-book payment is confirmed, the user gets a receipt: on screen after paying, in the app if they left, and by
email (the local log), in the app's language, naming the book's topic and tier, the amount, the currency and the date
(f09 AC5, AC6; A8). `billing` sends it when it records the capture, from what `orders` gave it at pay time (plan Risks
4, 5); the receipt page (B06) is a route.

## Why these dependencies

`p6-f09-05-owner-resolves-refund` (`billing`, the card before this one on it) and `p6-f09-06-public-prices` (`src/app`,
`languages`); through them it follows `p6-f01-06`, `p6-f03-15` (`orders`) and `p6-f02-11` (the pay screen and acceptance).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/receipts`, `src/app/pay`; `languages` is now `catalogue/f09`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f09-05-owner-resolves-refund` (`billing`); `p6-f09-06-public-prices` (`languages/catalogue/f09`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given an order paid with its per-book price, when `orders` calls `billing.pay('book', orderId, quote, {item:
  {topic, tierId}})`, then the payment keeps the item; when `handleProviderEvent` records the capture, then in the same
  `db.tx` `billing` calls `notifications.notify(userId, 'payment-receipt', …, {key: 'receipt:<paymentId>'})`, and a
  redelivered capture sends no second receipt.
- [ ] AC2 — Given the receipt, then it names the topic and tier, the amount and currency charged (the quote's, f09 AC4),
  and the date, in the user's app language, by email to the local log and as an in-app notice; the email attaches
  nothing and links to the receipt page (ADR 0008 §Consequences: "never attaches a book or a receipt file").
- [ ] AC3 — Given the receipt page `/receipts/<paymentId>` (B06), when its owner opens it, then it shows the same facts,
  with amounts in the digits 0-9 (f12 AC9); anyone else is refused; English or Hindi, and the 360 px view has no
  sideways scroll, as `p6-f02-01` AC5.
- [ ] AC4 — Given the user who stays on screen, when the payment is confirmed and the order accepted, then the accepted
  order's page links to its receipt (f09 AC6 "on screen"); one who left finds it through the notice (A18).
- [ ] AC5 — Given a second payment captured for the same order (refunded by `p6-f09-09`), then it gets its own receipt
  too, as AC6 reads "any confirmed payment" (plan Risk 4).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-09-payments.md` §Phase table, §Billing interface, §Risks rows 4, 5 | `pay`'s item, the notice key |
| `projects/ebook-generator/specs/features/feature-09-payments.md` §Acceptance criteria (AC4-AC6), §Assumptions (A8) | the behaviour |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC9) | digits on screens |
| `projects/ebook-generator/board/done/p6-f02-11-pay-accepts-order.md` §Goal, §Acceptance criteria | the pay call this card extends |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `billing`, `notifications`, `orders`), §Allowed calls (`billing` row) | boundaries |
| `projects/ebook-generator/adr/0008-email-and-sms.md` §Consequences | email links, attaches nothing |
| `projects/ebook-generator/design/app/direction-2/b06-receipt.html` (`#s-success`, `#s-phone`) | the screen |
| `projects/ebook-generator/design/app/direction-2/a18-notices.html` (`#s-catalogue`) | the notice |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5; §risk-001…f1-close-note-intent round 1; §risk-001…m1 round 1, findings 2-5 | loaded by the rule (`billing`); about refunds, not built here |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; round 2, findings 3-7 | loaded by the rule (tagged `app`; `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule (header: `orders`; §4 tagged `billing`, `languages`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | loaded by the rule (tagged `billing`, `orders` (round 1), `languages`, `app` (round 2)); finding 6 names this card; recorded issues, not this card's criteria |

## Out of scope

- Receipts for a pack, a plan month or a renewal → their slices. The list of payments and receipts (B07) → the plan
  slice. A text-message receipt for a phone-only account → feature 01's phone sign-in.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code: it runs in the capture's transaction). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `p5-05-plan-f09-payments` round 2 (PASS, finding 14): Files to load gains `known-issues-f09.md` §round 1, findings 2-10 and §round 2, findings 11-15, the sections the rule selects for this card's modules. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-11`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/receipts`, `src/app/pay`; `catalogue/f09`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
