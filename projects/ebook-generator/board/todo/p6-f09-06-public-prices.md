---
id: p6-f09-06-public-prices
title: "A visitor sees every per-book price in rupees and in dollars, as the admin set it"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/prices, ebook-app/src/modules/catalog, ebook-app/src/modules/languages/catalogue/f09]
depends_on: [p6-f01-07-refusals-and-sign-out, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f09-06-public-prices — A visitor sees every per-book price in rupees and in dollars, as the admin set it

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

Anyone, signed in or not, opens the public prices page (B01) and sees each tier for sale with its per-book price in ₹
and in $, each exactly as the admin set it in `catalog`, with no conversion (f09 AC1; owner Q6, Q9). `catalog` gives a
read of its current per-book prices; the page is a route.

## Why these dependencies

`p6-f01-07-refusals-and-sign-out`, which this text names, stays upstream as a direct edge (README §Edge list, ADR 0013);
through it this card follows `p6-f03-15`, and `p6-f02-06` (`catalog`, the prices and their setters) is done. `p6-f09-04`
no longer comes first: the two shared only `src/app`, and this card now holds `src/app/prices`, which `p6-f09-04` does not.
It runs beside `p6-f09-04` and `p6-f09-05`, which share no entry with it.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/prices`; `languages` is now `catalogue/f09`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f01-07-refusals-and-sign-out` (no shared entry: the need above); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given catalog's seeded tiers (Basic ₹23 / $0.96, Premium ₹122 / $2.14, `p6-f02-06` AC2), when a visitor
  opens the prices page, then each tier for sale shows its pages range, image count and both prices exactly as stored,
  and Standard, not for sale, is not shown (f09 AC1; `p6-f02-06` AC3).
- [ ] AC2 — Given `catalog.prices()`, when it runs, then it returns the current dated price rows per tier in both
  currencies, and a test finds no price in the route's or catalog's code.
- [ ] AC3 — Given an admin setter changes a price, when the page is next loaded, then the new price shows; a quote
  already given keeps its own (f02 AC16).
- [ ] AC4 — Given English or Hindi (the app's language) and a 360 px window, when the page shows, then its words come
  from `languages`, amounts are written with the digits 0-9 (f12 AC9), and the phone view has no sideways scroll, as
  `p6-f02-01` AC5.
- [ ] AC5 — Given the page, then it offers no pack or plan row and no "buy" that leads nowhere: packs and the plan come
  with their slices, and the order form is the way to buy a book (B01 `#s-success` without its pack and plan rows).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-09-payments.md` §Phase table, §Feature criteria covered | where this card sits |
| `projects/ebook-generator/specs/features/feature-09-payments.md` §Acceptance criteria (AC1) | the behaviour |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC9) | digits on screens |
| `projects/ebook-generator/board/done/p6-f02-06-catalog-quote.md` §Acceptance criteria | catalog's data and setters |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `catalog`), §Rules every module keeps (2, 5) | boundaries |
| `projects/ebook-generator/design/app/direction-2/b01-prices.html` (`#s-success`, `#s-phone`) | the screen |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1, findings 2-11, and round 2, findings 2-6 | loaded by the rule (`catalog`); accounted in the plan |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-11-cost-model round 1, findings 2-7; §p4-11-cost-model round 2, findings 1-3 | loaded by the rule (`catalog`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; round 2, findings 3-7 | loaded by the rule (tagged `app`; `catalog`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | loaded by the rule (tagged `languages`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | loaded by the rule (tagged `catalog` (round 1), `languages`, `app` (round 2)); finding 2 names this card; recorded issues, not this card's criteria |

## Out of scope

- A signed-in user's own currency on this page → `p6-f09-08`. Packs and the plan → later slices. The admin's price
  screen → `p5-09`'s plan.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (a read-only price page; no money moves). Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `p5-05-plan-f09-payments` round 2 (PASS, finding 14): Files to load gains `known-issues-f09.md` §round 1, findings 2-10 and §round 2, findings 11-15, the sections the rule selects for this card's modules. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-06`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/prices`; `catalogue/f09`. depends_on: − `p6-f09-04-refund-sweep-and-stop`, + `p6-f01-07-refusals-and-sign-out` (README §Edge list, ADR 0013); + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
