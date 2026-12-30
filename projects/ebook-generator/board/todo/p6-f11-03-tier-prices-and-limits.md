---
id: p6-f11-03-tier-prices-and-limits
title: "Set a tier's rupee and dollar price, maximum pages, image count and chapter cap together; Standard goes on sale once set"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/admin/prices, ebook-app/src/app/api/admin/prices, ebook-app/src/app/admin/page.tsx, ebook-app/src/modules/admin, ebook-app/src/modules/catalog, ebook-app/src/modules/languages/catalogue/f11]
depends_on: [p6-f11-01-admin-gate, p6-languages-catalogue-per-feature]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f11-03-tier-prices-and-limits — Set a tier's rupee and dollar price, maximum pages, image count and chapter cap together; Standard goes on sale once set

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

The admin opens the prices page and sets, per tier, the per-book price in rupees and in dollars, the maximum pages, the
image count T and the chapter cap K, all saved together; the order form and every later quote follow, and quotes already
given keep their price (f11 AC5-AC7). Standard, which has no terms, goes on sale only once the admin sets them (f02 plan
Risk 2). It adds to `catalog` `tierTerms(tierId)` and `setTier(tierId, {maxPages, prices: {INR, USD}, imageCount,
chapterCap}, {by})`, written as `p6-f02-06`'s dated rows (`plans/feature-11-admin.md` §Admin interface), the "setters for
the admin" the map names.

## Why these dependencies

`p6-f11-01-admin-gate`: the guard, `admin.act` and the admin routes; the card before this one on `src/app`, `admin` and
`languages`. Through it this card follows `p6-f09-06` (the last open card on `catalog`) and `p6-f02-06`'s dated rows.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/admin/prices`, `src/app/api/admin/prices`, `src/app/admin/page.tsx`; `languages` is now `catalogue/f11`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f11-01-admin-gate` (`admin`, `languages/catalogue/f11`, `src/app/admin/page.tsx`, `src/app/admin/prices`, `src/app/api/admin/prices`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given the admin on the prices page (B12), when they save a tier's ₹ and $ amounts, maximum pages, image count
  and chapter cap, then `admin.act` calls `catalog.setTier` once, the page shows the terms as current with their date
  (`tierTerms`), the order form opened afterwards shows the new price and page range, and a quote given before keeps its
  price; `p6-f02-03`'s quote tests pass unchanged (f11 AC5, AC6).
- [ ] AC2 — Given an amount missing, zero, negative, not a number or with more than two decimals, maximum pages not whole
  or outside 24-300, or an image count or chapter cap not a whole number of at least 1, when saved, then the save is
  refused naming each field and its reason, nothing is written and the old terms stay in force; an amount or number typed
  in Devanagari digits is read as that number and shown back in 0-9 (f11 AC7; `known-issues-f12.md` m4; f02 plan Risk 14).
- [ ] AC3 — Given Standard with no terms, when the page opens, then Standard shows "not for sale" with empty fields, and a
  save that leaves out its price or maximum pages is refused naming the field; once all five are saved,
  `tierTerms('standard').forSale` is true and the order form offers Standard within its range and quotes it (`p5-09` card
  AC6; f02 plan Risk 2).
- [ ] AC4 — Given `setTier`, then it writes only `p6-f02-06`'s dated rows, inside the caller's `db.tx`, all five or none,
  committed with `admin.act`'s row; no row is overwritten; `catalog`'s code still holds no price, page limit, image count
  or chapter cap (`p6-f02-06` AC2's test passes).
- [ ] AC5 — Given the image count field, then it says the book gets at least T pictures, max(T, R), R its type's required pictures (1 + chapters for a Course book; `plans/feature-05-book-types.md` §Type interface)
  (`known-issues-f09.md` §p5-05 round 1, finding 2; `known-issues-f03.md` §…f1-image-count-per-chapter round 1, finding 3);
  the page's words come from `languages` in English and Hindi, and a 360 px window has no sideways scroll (B12 `#s-phone`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-11-admin.md` §Admin interface (rows `catalog.tierTerms`, `catalog.setTier`, `admin.act`), §Risks rows 6, 9 | the shapes; `p5-04`'s K; the release bar |
| `projects/ebook-generator/specs/features/feature-11-admin.md` §Acceptance criteria (AC5-AC7), §Data in / data out | the behaviour |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC15-AC17) | the price the form shows and holds |
| `projects/ebook-generator/board/done/p6-f02-06-catalog-quote.md` §Acceptance criteria | the dated rows, the seed, Standard not for sale |
| `projects/ebook-generator/plans/feature-03-generation.md` §Risks row 18 | T as a floor, max(T, 1 + chapters); K per tier |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `catalog`, `admin`), §Rules every module keeps (2, 5) | boundaries; money in whole minor units |
| `projects/ebook-generator/architecture/cost-model.md` §Prices the owner could set | G5's planning prices, the seed |
| `projects/ebook-generator/design/app/direction-2/b12-admin-prices-packs-and-plan.html` (`#s-success`, `#s-recov`, `#s-phone`; the per-book part only) | the screen |
| `projects/ebook-generator/specs/features/known-issues-f11.md` whole; `known-issues-f12.md` whole | by the rule (`admin`, `languages`); m4 is AC2 |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule (tagged `admin`, `languages`; recorded issues, not this card's criteria) |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; round 2, findings 3-7; `.f1-image-count-per-chapter` round 1, findings 2-4; round 2, findings 1-3 | by the rule (`app`; `catalog`); round 1 f1 finding 3 is AC5 |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; round 2, findings 11-15 | by the rule (`catalog`; `languages`, `app`); finding 2 is AC5 |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1, findings 2-11, and round 2, findings 2-6; `architecture/known-issues-architecture.md` §p4-11-cost-model round 1, findings 2-7; round 2, findings 1-3 | by the rule (`catalog`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7; `known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6 and round 2, findings 3-6 | by the rule (`app`, `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | finding 6: AC5's image-count text is Course's rule; other types hold max(T, R) |

## Out of scope

- Packs, the plan and sign-up credits on the same page → the credits and plan slices (plan Risk 11). Prices per type or
  language → not chosen (G6: one price per tier). A chapter cap per type → `p5-04`'s choice (plan Risk 6).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (catalog data, as `p6-f02-06`; plan Risk 5). Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-09-plan-f11-admin` (plan `plans/feature-11-admin.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator-delegated loading edit after `p5-09-plan-f11-admin` round 1 (PASS): Files to load gains `known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7, the section the rule selects for this card's modules. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-04-plan-f05-book-types` round 1: Files to load gains `known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 (finding 6). No criterion changed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC5's picture rule stated per type, max(T, R) (`plans/feature-05-book-types.md` Risk 9; known-issues-f05 §p5-04 round 1 finding 6). No other criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-06`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/admin/prices`, `src/app/api/admin/prices`, `src/app/admin/page.tsx`; `catalogue/f11`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
