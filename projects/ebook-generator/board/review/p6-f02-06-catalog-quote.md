---
id: p6-f02-06-catalog-quote
title: "Quote a per-book price from the admin's prices for a tier and page range"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/catalog]
depends_on: [p6-f02-02-topic-check, p6-f02-03-quote-tests, p6-f02-map-sync]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f577650c
claimed_at: 2026-12-29T16:30:35+0530
branch: card/p6-f02-06-catalog-quote
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-06-catalog-quote — Quote a per-book price from the admin's prices for a tier and page range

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

`catalog` holds the tiers (maximum pages, image count and chapter cap), the per-book prices per tier and page range in ₹ and $, and gives a quote
that never changes once given. Prices are data the admin sets, seeded for local use with the owner's planning prices
(G5), never written into code. A surface split (`task-sizing.md` §Splitting, 3): verified by `p6-f02-03`'s catalog
tests; the summary shows it in `p6-f02-09`. The admin's screen is feature 11's (plan Risk 6); this card gives the
setters it will call.

## Why these dependencies

`p6-f02-02-topic-check` (`db` and its migration runner), `p6-f02-03-quote-tests` (the failing tests this card makes
pass).

## Acceptance criteria

- [ ] AC1 — Given `p6-f02-03`'s catalog tests, when this card ends, then each passes, unchanged.
- [ ] AC2 — Given the seed data file, when the local seed runs, then catalog holds Basic, 24 to 50 pages, image count 5, chapter
  cap 7, at ₹23 and $0.96, and Premium, 24 to 300 pages, image count 10, chapter cap 45, at ₹122 and $2.14 (owner G5; one
  price per tier, G6; Basic's 5 G6/D7; Premium's 10 and both caps owner-delegated 2026-12-28: recommended option); the
  count is a floor T, and a book gets max(T, R) pictures, R its type's required pictures (a Course book of at most K chapters: 1 + chapters; `plans/feature-05-book-types.md` §Type interface), which `writer` and
  `generation` apply, not `catalog` (`plans/feature-03-generation.md` Risk 18); `tier(id)` returns its maximum pages,
  image count and chapter cap, which the admin setters change like the page limits; and a test finds no price, page
  limit, image count or chapter cap in `catalog`'s code.
- [ ] AC3 — Given Standard has no maximum pages or price (SPEC §Left to Phase 4), when `tier` or `quote` is asked for
  it, then catalog answers that it is not for sale, until the admin setters give both (owner-delegated 2026-12-28:
  recommended option, plan Risk 2).
- [ ] AC4 — Given an admin setter call that changes a price, a page range, an image count or a chapter cap, when it runs, then it adds a dated row and
  overwrites none, quotes already given keep their price, and the next quote uses the new one (f02 AC15, AC16).
- [ ] AC5 — Given `quote(userId, orderSpec, currency)`, when it runs, then it stores in `catalog_quotes` the user, tier,
  page range, price `{minor, currency}` and time, and returns a quote that reads back unchanged by its id; extras and
  book language do not change the price (map rule 5; f02 AC15).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks rows 2, 3, 6 | Standard, planning prices, no admin screen yet |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC14-AC16), §Open questions (Q5) | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `catalog`), §Rules every module keeps (2, 5, 8) | boundaries |
| `projects/ebook-generator/architecture/account-deletion.md` §What every owned item becomes (the `catalog_` rows) | rule 8 |
| `projects/ebook-generator/architecture/cost-model.md` §Prices the owner could set, §Basic's image count and text budget | G5's figures; Basic's 5 images (G6) |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface (`imageCount`), §Risks row 18 | who reads the image count and chapter cap; Premium's 10; the caps 7 and 45; a book's pictures, max(T, 1 + chapters) |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1 (finding 8) | loaded by the rule (`catalog`); dropped in the plan (no tier takes real money locally) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-11-cost-model round 1 and round 2 | loaded by the rule (`catalog`); nothing in them is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | finding 6: AC2's "max(T, 1 + chapters)" is Course's rule; other types hold max(T, R), plan `feature-05-book-types.md` §Type interface |

## Out of scope

- Packs, the plan, sign-up credits, the price in credits → feature 09's plan (`p5-05`) and later.
- The admin's price screen → feature 11 (plan Risk 6). Which currency a user gets → `p5-05`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-29, 2 items fixed
  (tsc errors on untyped `db` rows; my own test file had `maxPages: <n>` literals that tripped the card's own
  "no limit in catalog code" test).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 tests/f02-quote/catalog-quote.test.ts`: 18 of 18 pass; no file under `tests/` changed (`git diff --stat 8e07e63..HEAD` lists only `src/modules/catalog`) | Yes |
| AC2 | `src/modules/catalog/seed.json` (Basic 24-50, 5, 7, 2300/96; Premium 24-300, 10, 45, 12200/214), `seedLocal` at `index.ts:169`; tests "seed: catalog holds..." and "seed: no app source file ... holds a price"; `tier()` at `index.ts:111`; `setTier` (`index.ts:157`) changes max pages, image count and chapter cap | Yes |
| AC3 | `index.ts:105-119`: a tier with no row (Standard) gives `forSale: false`, `prices: null`, `tier` and `quote` `{refused: 'not-for-sale'}`; tests "plan Risk 2: Standard ..." (both) | Yes |
| AC4 | `migrations/001-tiers-prices-quotes.sql` (rows only added), `addTerms` `index.ts:57`; tests "f02 AC16: a price change adds dated rows...", "...an admin change to maximum pages, image count and chapter cap...", "a stored quote reads back unchanged..." | Yes |
| AC5 | `quote` `index.ts:116-141`, `quoteById` `index.ts:143`; tests "a stored quote holds the user, tier, page range, price and time", "a quote is stored with its user", "f02 AC15: ... extras / language ... same price" | Yes |

Run: `npm test` 165 pass, 0 fail (`tests/f02-quote` skipped by `tests/PENDING`); the quote suite by hand 31 tests, 18 pass (every catalog
test), 13 fail, all 13 the `price-held` tests, each on `orders does not export createOrders` (p6-f02-09); `npx tsc --noEmit` 0; `npm run build` 0;
catalog's own `src/modules/catalog/catalog.test.ts` 6 of 6.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: amended under the coordinator's authority (p5-02 round 1, High 1): each tier's image count is admin-set catalog data (AC2, AC4; Goal); feature 03's `jobSpec.imageCount` reads it.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f1-image-count-per-chapter`: AC2 seeds the count as a floor T; a book gets max(T, 1 + chapters) (plan Risk 18 (c)).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f1-image-count-per-chapter` round 1 fix: AC2 and AC4 add each tier's chapter cap K (Basic 7, Premium 45; plan Risk 18 (e)).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-04-plan-f05-book-types` round 1: Files to load gains `known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 (finding 6). No criterion changed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC2's picture rule stated per type, max(T, R) (`plans/feature-05-book-types.md` Risk 9 and §Type interface; known-issues-f05 §p5-04 round 1 finding 6). No other criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: implemented in `ebook-app` branch `card/p6-f02-06-catalog-quote` (commit `05fb8d9`, based on `8e07e63`), pushed, not merged. Only `src/modules/catalog` changed; `tests/` and `tests/PENDING` untouched (the line stays for p6-f02-09). Failing-first for `tests/f02-quote`: the suite is p6-f02-03's, which fails at `8e07e63` by design; the module's own `catalog.test.ts` was written after the code, so it has no failing-first run.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: choices the map does not state, for the reviewer. (1) The lowest page count (24) is not in the setter's five fields: `catalog_tiers` holds `min_pages`, seeded from `seed.json`'s `minPages`; `setTier` carries it forward from the tier's latest row, else the lowest of the other tiers' (Standard's first set), and refuses `{field: 'minPages', reason: 'missing'}` with none. The map's `setTier` has no `minPages` field; the admin cannot change it yet. (2) The tier ids are the fixed list basic, standard, premium; any other id is `tier` / `quote` not-for-sale and `setTier` `{field: 'tierId', reason: 'out-of-range'}`. (3) `reason: 'out-of-range'` also covers a maximum below the lowest page count. (4) `eraseUser(userId, bookIds)` is implemented (rule 8: `catalog_quotes` erased by `userId`), though no AC names it. (5) Not built, other cards': `prices()` (p6-f09-06), `packs`, `plan`, `signUpCredits`, `typeForSale`, `setTypeForSale` (p6-f05-11). (6) `npm test` runs only `test/` and `tests/`, so `src/modules/catalog/catalog.test.ts` does not run in it; run by hand with ADR 0010's command. A follow-up card could move it under `test/`.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 1). implemented on card/p6-f02-06-catalog-quote (05fb8d9), pushed unmerged
