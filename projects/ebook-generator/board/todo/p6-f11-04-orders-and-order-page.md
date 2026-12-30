---
id: p6-f11-04-orders-and-order-page
title: "List every accepted order and open one: its record, state, payment and refund, its version and check record, read-only"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/admin/orders, ebook-app/src/app/admin/page.tsx, ebook-app/src/modules/admin, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f11]
depends_on: [p6-f11-03-tier-prices-and-limits, p6-languages-catalogue-per-feature]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f11-04-orders-and-order-page — List every accepted order and open one: its record, state, payment and refund, its version and check record, read-only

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

The admin lists every accepted order and opens any one: what the order recorded (f02 AC29, the admin's view), its user,
its state, its payment and refund, and for a delivered order its version with the check record, all read-only (f11 AC14,
core part). It adds to `orders` `list({before, limit})` and `order(orderId) → OrderView | null` with the fields of
`plans/feature-11-admin.md` §Admin interface (extending `p6-f02-12`'s read), and reads `billing.payment`,
`library.version` and `accounts.profile`, as the map lets `admin` do.

## Why these dependencies

`p6-f11-03-tier-prices-and-limits`: the card before this one on `src/app`, `admin` and `languages`; through it this card
follows every open card on `orders` (`p6-f09-10`), `p6-f02-12` (the order record), `p6-f02-15` (a failed order's refund)
and `p6-f03-02` (`library.version`).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/admin/orders`, `src/app/admin/page.tsx`; `languages` is now `catalogue/f11`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f11-03-tier-prices-and-limits` (`admin`, `languages/catalogue/f11`, `src/app/admin/page.tsx`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given accepted orders of several users, when the admin opens the orders list (B14, the books part), then each
  is listed newest first, 50 a page, with the user's contact, topic, tier, state and accepted time, through
  `orders.list`; with none, the list says so (B14 `#s-empty`; f11 States: empty).
- [ ] AC2 — Given an accepted order, when the admin opens it (B15), then the page shows the record as `p6-f02-12` shows it
  to its owner (f02 AC29), the user's contact, the order's state, and from `billing.payment` the amount, currency and
  state of its payment and of any refund row, with times (f11 AC15, core part).
- [ ] AC3 — Given a delivered order, then the page shows its version's number, date, origin "order" and check record from
  `library.version(versionId)`, and status delivered; an order being made shows "being made" and its attempt; a failed one
  shows its refund; no control on the page changes the book or the order (f11 AC14; owner Q11: read-only).
- [ ] AC4 — Given `orders.list` and `orders.order`, then they answer exactly as §Admin interface, times as ISO 8601 UTC
  strings, `versionId` read through `generation.status(jobId)`; an unknown order id gives the not-found page and nothing
  of any order; `p6-f02-12`'s tests pass unchanged.
- [ ] AC5 — Given English or Hindi and a 360 px window, when the list and the page show, then their words come from
  `languages` and the phone view has no sideways scroll (B15 `#s-phone`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-11-admin.md` §Admin interface (rows `orders.list`, `orders.order`, Called, not changed), §Risks row 11 | the shapes; downloads later |
| `projects/ebook-generator/specs/features/feature-11-admin.md` §Acceptance criteria (AC14, AC15), §States and edge cases | the behaviour |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC29) | the record |
| `projects/ebook-generator/board/done/p6-f02-12-order-record.md` §Acceptance criteria | the owner's view this extends |
| `projects/ebook-generator/plans/feature-09-payments.md` §Billing interface (row `billing.payment`) | the payment and refund fields |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface (row `generation.status`) | `versionId`, attempt |
| `projects/ebook-generator/board/done/p6-f03-02-first-version-in-library.md` §Acceptance criteria (AC4) | `library.version` |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `admin`), §Allowed calls (rows `orders`, `admin`), §Rules every module keeps (2) | boundaries |
| `projects/ebook-generator/design/app/direction-2/b14-admin-users-and-books.html` (the books part), `b15-admin-book.html` | the screens |
| `projects/ebook-generator/specs/features/known-issues-f11.md` whole; `known-issues-f12.md` whole; `known-issues-f02.md` whole | by the rule (`admin`, `languages`, `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule (tagged `admin`, `languages`, `orders`; recorded issues, not this card's criteria) |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6 and round 2, findings 3-6; `known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9 and round 2, findings 3-7; `known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10 and round 2, findings 11-15 | by the rule (tagged `app`, `orders`, `languages`); accounted in the plan |

## Out of scope

- Downloading a version's files → after `p5-06`'s download card (plan Risk 11). Versions made by edits, rewrites or fixes
  → features 07 and 10. The user's credits and plan → the credits and plan slices. Refunding → `p6-f11-05`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-09-plan-f11-admin` (plan `plans/feature-11-admin.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator-delegated loading edit after `p5-09-plan-f11-admin` round 1 (PASS): Files to load gains `known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7, the section the rule selects for this card's modules. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f02-12`, `p6-f03-02`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (coordinator, closing `p6-f02-07-per-book-payment.m2-gathered`, round 1 finding 3, folded as a coordinator exception to rule 6): once `p6-f02-17-local-order-makes-the-book.m1-gathered` merges (branch head `0b091c1`), `orders.order(orderId, {userId})` is owner-only: it answers `null` for another user's order, and the order page `/orders/<orderId>` relies on that check. So the admin's read of any user's order needs its own call in `orders`, not `order(orderId)` as this card's Goal and `plans/feature-11-admin.md` §Admin interface say. Do not drop the `{userId}` check, and do not add a second `order` signature. The map's `orders` row records this (`architecture/module-map.md`). The f11 plan is not edited here. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/admin/orders`, `src/app/admin/page.tsx`; `catalogue/f11`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
