---
id: p6-f11-08-book-cost
title: "See what a book cost to make, item by item and totalled, beside what its order paid"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/admin/costs, ebook-app/src/app/admin/orders, ebook-app/src/modules/admin, ebook-app/src/modules/metering, ebook-app/src/modules/languages/catalogue/f11]
depends_on: [p6-f11-07-overdue-orders, p6-languages-catalogue-per-feature]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f11-08-book-cost — See what a book cost to make, item by item and totalled, beside what its order paid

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

From an order's page the admin opens the book's cost: every AI call, picture and render `metering` recorded against the
book (every attempt, every check with AI), one per row and totalled in rupees, beside what the order paid (f11 AC16, core
part; A7; N1, C8). It adds to `metering` `itemsFor(bookId)` and `totalFor(bookId)` exactly as
`plans/feature-11-admin.md` §Admin interface, reading the rows `p6-f02-02`'s `record` and `p6-f03-10` AC5 wrote.

## Why these dependencies

`p6-f11-07-overdue-orders`: the card before this one on `src/app`, `admin` and `languages`; through it this card follows
`p6-f11-04` (the order page it links from), `p6-f02-02` (`metering`) and `p6-f03-10` (an attempt's metered items).

`src/app/admin/orders`: AC1 opens the cost from the order's page (B17), `p6-f11-04`'s, so this card adds that link there;
every other holder of `admin/orders` (`p6-f11-04`, `-05`, `-09`, `p6-f08-09`) is already ordered with this card on the f11 line.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/admin/costs`; `languages` is now `catalogue/f11`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f11-07-overdue-orders` (`admin`, `languages/catalogue/f11`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a book whose attempts were metered, when the admin opens its cost from the order's page (B17), then every
  item is listed one per row with its time, kind, attempt, units and cost in rupees, and the total is their sum (f11 AC16).
- [ ] AC2 — Given the order, then beside the total the page shows what it paid, in the currency it was paid in, with no
  conversion, and a refund if one was made (`billing.payment`).
- [ ] AC3 — Given the costs, then the page says they are as metered, at the list rate the text-AI settings name, not the
  off-peak price (`known-issues-adr.md` §ADR 0004 round 1, finding 9); a book with no item says so (B17 `#s-empty`).
- [ ] AC4 — Given `itemsFor` and `totalFor`, then they answer exactly as §Admin interface, read only `metering_usage`
  (map rule 2), and `totalFor` equals the sum of `itemsFor`'s costs in a test with several attempts and kinds.
- [ ] AC5 — Given English or Hindi and a 360 px window, when the page shows, then its words come from `languages`, amounts
  in 0-9, and the phone view has no sideways scroll (B17 `#s-phone`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-11-admin.md` §Admin interface (rows `metering.itemsFor`, `metering.totalFor`, `orders.order`) | the shapes |
| `projects/ebook-generator/specs/features/feature-11-admin.md` §Acceptance criteria (AC16), §Assumptions (A7) | the behaviour |
| `projects/ebook-generator/specs/SPEC.md` §Non-functional requirements (N1), §Constraints and decisions (C8) | why the cost is shown |
| `projects/ebook-generator/board/done/p6-f03-10-attempt-makes-book.md` §Acceptance criteria (AC5) | what is metered, with `costRef` |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `metering`, `admin`), §Rules every module keeps (2) | boundaries |
| `projects/ebook-generator/design/app/direction-2/b17-admin-costs.html` | the screen |
| `projects/ebook-generator/specs/features/known-issues-f11.md` whole; `known-issues-f12.md` whole | by the rule (`admin`, `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule (tagged `admin`, `languages`; recorded issues, not this card's criteria) |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1, findings 2-11, and round 2, findings 2-6 | by the rule (`metering`); round 1 finding 9 is AC3 |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-11-cost-model round 1, findings 2-7; round 2, findings 1-3; `specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; `.f1-image-count-per-chapter` round 1, findings 2-4 | by the rule (`metering`; `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7; `known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6 and round 2, findings 3-6; `known-issues-f09.md` §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule (tagged `app`, `languages`); accounted in the plan |

## Out of scope

- Previews', fixes', rewrites' and checks' costs → features 02, 10, 07 (their jobs meter under the same `costRef`). The
  off-peak price itself → ADR 0004's settings (adr KI §4 finding 9).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-09-plan-f11-admin` (plan `plans/feature-11-admin.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator-delegated loading edit after `p5-09-plan-f11-admin` round 1 (PASS): Files to load gains `known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7, the section the rule selects for this card's modules. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f03-10`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/admin/costs`; `catalogue/f11`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` round 1 Medium 1; coordinator exception to rule 6, owner-delegated 2026-12-30: recommended option): modules + `ebook-app/src/app/admin/orders` (the cost link on B17, AC1), so the builder need not stop and release. No `depends_on` or criterion changed.
