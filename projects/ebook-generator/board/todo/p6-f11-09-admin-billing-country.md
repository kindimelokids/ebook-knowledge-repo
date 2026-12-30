---
id: p6-f11-09-admin-billing-country
title: "Change a user's billing country from their order: later quotes in the new currency, quotes already held unchanged"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/admin/orders, ebook-app/src/modules/admin, ebook-app/src/modules/languages/catalogue/f11]
depends_on: [p6-f11-08-book-cost, p6-languages-catalogue-per-feature]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f11-09-admin-billing-country — Change a user's billing country from their order: later quotes in the new currency, quotes already held unchanged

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

Only the admin can change a user's billing country (f09 AC3; SPEC F11 step 1). On an order's page the admin sees the
user's country and changes it; later prices and payments follow the new currency, and a price already held does not
change. It calls `billing.setBillingCountry(userId, country, {by: 'admin'})` and `currencyFor(userId)` as `p6-f09-08`
built them for this screen (`plans/feature-09-payments.md` §Billing interface) and adds no `billing` code. Until the
users list (later), the admin reaches a user through their order.

## Why these dependencies

`p6-f11-08-book-cost`: the card before this one on `src/app`, `admin` and `languages`; through it this card follows `p6-f09-08` (`setBillingCountry` with `by: 'admin'`) and `p6-f11-04` (the order page).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/admin/orders`; `languages` is now `catalogue/f11`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f11-08-book-cost` (`admin`, `languages/catalogue/f11`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a user's order page, when the admin opens it, then it shows the user's billing country (or none); when
  the admin changes it (B14's country control), then `admin.act` calls `setBillingCountry(userId, country, {by: 'admin'})`,
  `currencyFor` then answers the new currency, and the user's next quote is in it (f09 AC2, AC3).
- [ ] AC2 — Given a quote the user was shown before the change, when they pay without changing the order, then they are
  charged that quote's amount and currency (f09 AC4; f02 AC16).
- [ ] AC3 — Given a country code not on the list B02 offers, when saved, then it is refused naming the field and nothing
  changes; the user's own account still offers no control and refuses `by: 'user'` once set (`p6-f09-08` AC3's tests pass).
- [ ] AC4 — Given the change, then its `admin_actions` row holds the action and the user id only, in the same `db.tx` as
  `billing`'s change.
- [ ] AC5 — Given English or Hindi and a 360 px window, when the page shows, then its words come from `languages` and the
  phone view has no sideways scroll (B14 `#s-phone`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-11-admin.md` §Admin interface (rows `admin.act`, Called, not changed), §Risks row 1 | the calls; why this card is here |
| `projects/ebook-generator/plans/feature-09-payments.md` §Billing interface (row `billing.currencyFor`, `setBillingCountry`) | the shapes |
| `projects/ebook-generator/board/done/p6-f09-08-billing-country.md` §Acceptance criteria | what the call does; B02's list |
| `projects/ebook-generator/specs/features/feature-09-payments.md` §Acceptance criteria (AC2-AC4) | the behaviour |
| `projects/ebook-generator/adr/0001-payment-provider.md` §Decision (2, 3) | ₹ in India, $ elsewhere |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `billing`, `admin`) | boundaries |
| `projects/ebook-generator/design/app/direction-2/b14-admin-users-and-books.html` (the country control) | the screen |
| `projects/ebook-generator/specs/features/known-issues-f11.md` whole; `known-issues-f12.md` whole | by the rule (`admin`, `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule (tagged `admin`, `languages`; recorded issues, not this card's criteria) |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; round 2, findings 11-15 | the payment list's sections (round 2 tagged `languages`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7; `known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6 and round 2, findings 3-6; `known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9 | by the rule (tagged `app`, `languages`); accounted in the plan |

## Out of scope

- Finding a user by email or phone (the users list, f11 AC13) → later (plan Risk 11). Packs and the plan in the new
  currency → their slices.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (the currency a user is charged; plan Risk 5). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-09-plan-f11-admin` (plan `plans/feature-11-admin.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator-delegated loading edit after `p5-09-plan-f11-admin` round 1 (PASS): Files to load gains `known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7, the section the rule selects for this card's modules. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f09-08`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on += `p6-f12-08` (D's last card on `src/app`, `languages`); `p6-f04-11` no longer waits on this card. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): depends_on back to `p6-f11-08` only (D is upstream through `p6-f11-01`). Why restored; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/admin/orders`; `catalogue/f11`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
