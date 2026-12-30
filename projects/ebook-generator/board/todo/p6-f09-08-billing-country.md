---
id: p6-f09-08-billing-country
title: "Pick the billing country once before the first price; pay in rupees in India, US dollars elsewhere"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/billing, ebook-app/src/app/new, ebook-app/src/app/prices, ebook-app/src/modules/billing, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f09]
depends_on: [p6-f09-07-receipt, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f09-08-billing-country — Pick the billing country once before the first price; pay in rupees in India, US dollars elsewhere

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

A signed-in user with no billing country is asked for it (B02) before the first price is shown to them; after India
every price and payment is in rupees, after any other country in US dollars, and only the admin can change it (f09
AC2, AC3; owner Q5, Q9). Until now every quote was in ₹ (`plans/feature-02-order.md` Risk 10); the fake provider takes
the US-dollar payment, standing in for Razorpay's PayPal route (ADR 0001 Decision 3).

## Why these dependencies

`p6-f09-07-receipt`: the card before this one on `src/app`, `billing`, `orders` and `languages`; through it this card
follows `p6-f02-09` (the price shown), `p6-f02-11` (paying) and `p6-f09-06` (the prices page).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/billing`, `src/app/new`, `src/app/prices`; `languages` is now `catalogue/f09`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f09-07-receipt` (`billing`, `languages/catalogue/f09`, `orders`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a signed-in user with no billing country, when the order summary (A08) is about to show a price, then
  they are first asked their country (B02); the answer is stored once by `billing.setBillingCountry(…, {by: 'user'})`,
  and `currencyFor` then returns `INR` for India, `USD` for any other (f09 AC2).
- [ ] AC2 — Given a user with a country, when `orders` asks for a quote, then it passes `currencyFor(userId)` to
  `catalog.quote`, and the pay screen charges that quote's amount and currency exactly, even if the admin changed the
  price after it was shown (f09 AC2, AC4; map rule 5); the receipt (`p6-f09-07`) states that currency.
- [ ] AC3 — Given a user with a country, when they look in their account, then no control changes it, and a request
  that sets it again with `by: 'user'` is refused and changes nothing; `by: 'admin'` changes it, for `p5-09`'s screen
  (f09 AC3; SPEC F11).
- [ ] AC4 — Given a signed-in user with a country, when they open the prices page (`p6-f09-06`), then they see their own
  currency only (B01 `#s-success`, F9.03); a visitor still sees both.
- [ ] AC5 — Given English or Hindi and a 360 px window, when B02 and the changed summary show, then their words come from
  `languages` and the phone view has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-09-payments.md` §Phase table, §Billing interface | `currencyFor`, `setBillingCountry` |
| `projects/ebook-generator/plans/feature-02-order.md` §Risks and open questions (row 10) | ₹ until this card |
| `projects/ebook-generator/specs/features/feature-09-payments.md` §Acceptance criteria (AC1-AC4), §Open questions (Q5, Q9) | the behaviour |
| `projects/ebook-generator/board/done/p6-f02-09-price-shown-and-held.md` §Acceptance criteria | the summary this card changes |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `billing`, `catalog`, `orders`), §Allowed calls (`orders` row), §Rules every module keeps (5, 8) | boundaries; `billing_country`'s deletion row |
| `projects/ebook-generator/adr/0001-payment-provider.md` §Decision (2, 3) | ₹ by Razorpay, $ by PayPal behind one adapter |
| `projects/ebook-generator/design/app/direction-2/b02-billing-country.html` (`#s-empty`, `#s-success`, `#s-phone`) | the screen |
| `projects/ebook-generator/design/app/direction-2/b01-prices.html` (`#s-success`) | one currency for a signed-in user |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5; §risk-001…f1-close-note-intent round 1; §risk-001…m1 round 1, findings 2-5 | loaded by the rule (`billing`); about refunds, not built here |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; round 2, findings 3-7 | loaded by the rule (tagged `app`; `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule (header: `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | loaded by the rule (tagged `billing`, `orders` (round 1), `languages`, `app` (round 2)); no finding names this card; recorded issues, not this card's criteria |

## Out of scope

- Asking it on the pack and plan pages → their slices. The admin's screen for it → `p5-09`'s plan. Razorpay's own
  currency handling → the switch-in card (plan Risk 2).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code: it sets what currency is charged). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `p5-05-plan-f09-payments` round 2 (PASS, finding 14): Files to load gains `known-issues-f09.md` §round 1, findings 2-10 and §round 2, findings 11-15, the sections the rule selects for this card's modules. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-09`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/billing`, `src/app/new`, `src/app/prices`; `catalogue/f09`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
