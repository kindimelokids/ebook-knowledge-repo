---
id: p6-f02-06-catalog-quote
title: "Quote a per-book price from the admin's prices for a tier and page range"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/catalog, ebook-app/test]
depends_on: [p6-f02-02-topic-check, p6-f02-03-quote-tests, p6-f02-map-sync]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f577650c
claimed_at: 2026-12-29T16:30:35+0530
branch: card/p6-f02-06-catalog-quote
created: 2026-12-29
review_round: 2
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-29 for round 2, 3 items fixed
  (the unused `id` read in `current()`; the `changed_by` comment order; a first draft of the seed edit that truncated `seed.json`, caught by `git diff`). Walked: full suite run; each AC has a
  named test; red-first for the round-1 fixes (commit `5b10f7e`: 3 of the new tests fail, then `15df89e` makes them pass; the original
  `tests/f02-quote` suite is p6-f03's test-first work); only `src/modules/catalog` and `test/catalog.test.ts` changed (`tests/` and the map untouched);
  no vendor type; errors surface as named refusals or throws, none swallowed; no dead code (`TierId` and `id` removed), no skipped or `.only` test, no `TODO`; no dependency.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 tests/f02-quote/catalog-quote.test.ts`: 18 of 18 pass; `git diff --stat 8e07e63..HEAD -- tests` is empty | Yes |
| AC2 | `src/modules/catalog/seed.json`; `seedLocal` `index.ts:159`; `tier()` `index.ts:103`; `setTier` `index.ts:149`; tests "seed: catalog holds...", "seed: no app source file ... holds a price", "seedLocal twice adds nothing" (`test/catalog.test.ts`). The lowest page count is the constant `MIN_PAGES` (`index.ts:28`), not data and not in the seed | Yes |
| AC3 | `index.ts:97-110`: a tier with no row gives `forSale: false`, `prices: null`, `{refused: 'not-for-sale'}` from `tier` and `quote`; both "plan Risk 2: Standard" tests; `test/catalog.test.ts` "an unseeded database ..." sets each tier from nothing but `setup()` (round 1 High 1) | Yes |
| AC4 | `migrations/001-tiers-prices-quotes.sql` (rows only added), `addTerms` `index.ts:60`; "f02 AC16: a price change adds dated rows...", "...an admin change to maximum pages, image count and chapter cap...", "a stored quote reads back unchanged..." | Yes |
| AC5 | `quote` `index.ts:108`, `quoteById` `index.ts:135`; "a stored quote holds the user, tier, page range, price and time", "a quote is stored with its user", the extras and language tests; `test/catalog.test.ts` "a quote carries the exact page range ... equal to what was returned" (round 1 Medium 3) | Yes |

Round 1 findings: High 1 fixed (one `MIN_PAGES = 24`, no column; `setTier` needs no seed; test on an unseeded database, red then green). High 2 fixed (`test/catalog.test.ts`, run by `npm test`). Medium 3 fixed (exact `pageRange`; `quoteById` deep-equals the returned quote). Low 4 fixed (`TierId` removed). Low 5 fixed by nulling (see the handoff log).
Mutants run by hand against `test/catalog.test.ts` alone (my own versions of the reviewer's, numbers not matched to its list): zero price accepted, unknown tier id accepted, maximum below the minimum accepted, `seedLocal` re-adding, `eraseUser` a no-op, `eraseUser` deleting every quote, `pageRange` returned `[0, 0]`, stored min and max swapped, currency guard removed, `setTier` refusing on an unseeded database: all 10 fail it.
Run: `npm test` 175 pass, 0 fail, 0 skipped (`tests/f02-quote` skipped by `tests/PENDING`; `test/catalog.test.ts` runs in it); the quote suite by hand 31 tests, 18 pass, 13 fail (the `price-held` tests, each `orders does not export createOrders`); `npx tsc --noEmit` 0; `npm run build` 0.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: FAIL, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/catalog/index.ts:96-102, :160-161; seed.json:2 | `setTier` can only get a tier's lowest page count from rows already in `catalog_tiers`: the tier's own row, or else another tier's. The only first source is `seed.json`, through `seedLocal`. The map's `catalog` row (module-map.md:44) says `seedLocal` never runs at production start-up, and the map's five-field `setTier` cannot pass the value. The map says nothing about where the lowest page count lives: neither the `catalog` row nor module-map-surface.md:57 mentions it. So this is also a map change (rule 7), and none of map-sync-2's AC1-AC6 covers it. | On a fresh database where only `setup()` has run (production's state), `setTier('basic', {maxPages: 50, prices: {INR: 2300, USD: 96}, imageCount: 5, chapterCap: 7}, {by: 'owner'})` returns `{refused: [{field: 'minPages', reason: 'missing'}]}`. `premium` and `standard` get the same refusal (probe run). So no tier can ever go on sale in production, through this setter or through p6-f11-03's screen, which has no `minPages` field to send. Every `quote` answers `not-for-sale`. On that state AC3 and AC4 ("until the admin setters give both") fail. No test covers an unseeded database: mutant M24, which removes the refusal, survives both suites. |
| 2 | High | src/modules/catalog/catalog.test.ts:1 | The module's own tests are under `src/`, which `npm test` never runs: it collects `test/*.test.ts` and `tests/**`, and every other module keeps its tests in `test/`. `tests/f02-quote` stays skipped by `tests/PENDING` until p6-f02-09, so today `npm test` runs no catalog test at all (merged run: 169 pass, none of them catalog). Some behaviour is tested only by this file: the not-positive, `tierId` and max-below-min refusals, `seedLocal` adding nothing on a second run, the currency guard, and `eraseUser`. Mutants M05, M08, M09, M14, M15, M16 and M21 are killed only by this file, so each passes `npm test` now and will still pass after p6-f02-09. | Say a later catalog card (p6-f09-06, p6-f05-11, p6-f11-03) turns `eraseUser`'s `where user_id = $1` into a no-op (M15) or a delete of every row (M16). `npm test` stays green. In the first case a closed account keeps its quotes (user id, price, time), against account-deletion.md:34 (AC30). In the second, every other user's quote disappears, `quoteById` returns null, and `billing.pay` refuses their payments as `'quote'`. Likewise, a zero price would pass `setTier`'s checks (M05) and fail as a database error instead of a named refusal. |
| 3 | Medium | tests/f02-quote/catalog-quote.test.ts:157-165, :100-114 (p6-f02-03's; AC1 keeps them unchanged); src/modules/catalog/catalog.test.ts | No test checks AC5's page range or that a quote "reads back unchanged by its id". The suite only checks `assert.ok(q.pageRange)`, and its read-back compares only price, user and tier. The card's own tests add nothing here. Mutants M18 (returned `pageRange` `[0, 0]`) and M19 (stored min and max swapped) survive both suites. The code is right today: in the probe, `quote()` deep-equals `quoteById()` at 2399, 115, 1 and 2^53-1 minor units, in both currencies. | A change that returns or stores the range wrongly passes every test, and the order record and receipt then show the wrong page range. Only a returned quote that differs from its stored row would be caught, and only later, by tests/f02-pay's tamper check through `quoteById`. |
| 4 | Low | src/modules/catalog/index.ts:9 | `export type TierId` is used nowhere: dead code. | No failure scenario identified. |
| 5 | Low | src/modules/catalog/migrations/001-tiers-prices-quotes.sql:10; index.ts:62 | `catalog_tiers.changed_by` stores the admin's user id. account-deletion.md:35 says `catalog_tiers` holds no user, so `eraseUser` leaves it alone. | Only if the owner's own account is erased: their id then stays in every row of terms they set. |

Notes: Worktree at 05fb8d9, real npm ci, Node 24.14.0. Hand run 'tests/f02-quote/**/*.test.ts': 31 tests, 18 pass (all catalog), 13 fail (all price-held, missing createOrders); same on the merge. npm test 165/165, tsc 0, build 0, own file 6/6, tests/ unchanged. Merge onto 721b23a clean: npm test 169/169, tsc 0; tests/f02-pay 68 fail, none on catalog. Money path: bigint minor units read back exactly (2399, 115, 1, 1e11, 2^53-1); 2^53 and 1e300 refused out-of-range; nothing rounded; old quotes kept price through 5 changes; 30 concurrent setTier vs 300 quotes consistent; quote at exactly since takes new price; rows picked by id; SQL/case/whitespace tier ids parameterised and refused; lowercase currency throws. Mutation: 25 mutants, 13 killed by the suite, 7 only by the unrun file, 5 survive (M07, M17, M18, M19, M24). Not raised: maxPages above 300 accepted (p6-f11-03 AC2 owns it); eraseUser required by the map and rule 8, correct; failing-first met for AC tests; not a chain card.
````

- Round 2: PASS, 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/catalog.test.ts:109-125; tests/PENDING:8 | Three price behaviours are checked only by `tests/f02-quote`, which `npm test` skips until p6-f02-09: a USD quote carrying the USD price, `quoteById` keeping the stored price after a change (f02 AC16, map rule 5), and the top of the page range. Mutants N09 (`quote` reads `t.prices.INR`), N11 (`quoteById` returns the tier's current price) and N08 (`pages >= t.maxPages`) each pass the full `npm test` (174 pass, 0 fail). By hand, `tests/f02-quote/catalog-quote.test.ts` kills them: 4, 1 and 3 failures. | p6-f11-03, p6-f09-06 and p6-f05-11 all change `src/modules/catalog`, and none of them depends on p6-f02-09. Suppose one of them makes `quote` read the INR price. Basic in USD is then quoted 2300 cents ($23.00, not $0.96) and `billing.pay` charges that stored amount. Or `quoteById` returns today's price, and a held quote is charged at a price changed after it was shown. `npm test` stays green in both cases. The code is right today (probe). |
| 2 | Low | test/catalog.test.ts:43-51 | A maximum of exactly 24 pages is not tested. 23 refused is tested; 24 accepted is not. Mutant N06 (`maxPages <= MIN_PAGES` refused) passes `npm test` and `tests/f02-quote`. | An off-by-one makes `setTier('basic', {maxPages: 24, ...})` refuse with `out-of-range`, although module-map-surface.md:57 allows 24-300, and no test notices. The code is right today: on an unseeded database 23 is refused, 24 is accepted, and the quote's range is [24, 24]. |
| 3 | Low | test/catalog.test.ts:28-41 | `not-positive` is tested only for `maxPages`, never for a price. Mutant M05p (the check skipped for `prices.INR` and `prices.USD`) passes `npm test` and `tests/f02-quote`. | A zero or negative price would reach the database. `setTier` would then throw a check-constraint error instead of returning `{refused: [{field: 'prices.INR', reason: 'not-positive'}]}`, so p6-f11-03's screen gets an exception instead of a named field. No bad price is stored: the `minor > 0` check stops it and the transaction rolls back. |
| 4 | Low (document, not code) | knowledge-repo architecture/account-deletion.md:35 | The `catalog_tiers` row says "nothing to erase ... no user or book in them". But `catalog_tiers.changed_by` holds the admin's id (migration :10), and `eraseUser` now nulls it (index.ts:172). The handoff log routed this edit to p6-f02-map-sync-2, which is in `done/` and did not make it. The code meets the rule's intent: no user id is left after erasure. | Someone writing account-closure tests reads :35, asserts that `eraseUser` leaves `catalog_tiers` untouched, and that test fails against correct code. Or a reviewer flags the update as a breach of rule 8. |

Notes: Round 1 checked in files: H1 one MIN_PAGES = 24 (index.ts:28), no min_pages column, setTier needs no seed; H2 test/catalog.test.ts runs in npm test (10 tests); M3 exact pageRange and read-back deep-equal; L4 TierId removed; L5 changed_by nulled on erase. Red-first: at 5b10f7e 3 of 10 fail; all pass at 15df89e. Mutants through full npm test at 95b8909: killed M05, M08, M09, M14, M15, M16, M18, M19, M21, M24, N01, N02, N04, N05, N07, N10; surviving N06 and M05p (both suites), N08, N09, N11 (npm test only). Unseeded production probe: all three tiers set and quoted in INR and USD, ranges [24, max], 23 refused, 24 accepted. Money path: 1, 115, 2350, 2399, 1e11, 2^53-1 exact; 2^53, 1e300 out-of-range; 0, -0, -5 not-positive; 23.5 not-whole; held quotes unchanged through five changes; quote at since gets new price; 30 concurrent setTier vs 300 quotes consistent. eraseUser joins caller tx, rolls back together, touches only that user's quotes and changed_by. Tip npm test 175 (174 pass, 1 skipped: book-schema copy check). Merge onto 4a73c11 clean: 241 tests, 240 pass, 1 skipped; tsc 0; build 0; f02-quote 18 pass, 13 price-held pending; f02-pay 68 fail, none from catalog. Only catalog and test/catalog.test.ts changed. Not a chain card. Process note: Medium 3 and Lows 4-5 were fixed inside the loop (review-loop.md step 5); the Low 5 fix graded here and sound.
````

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
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: coordinator edit after round 1 (High 2): `ebook-app/test` added to `modules:`, for `test/catalog.test.ts`. `p6-f03-01-write-course-book` (in review) also holds `ebook-app/test`, but touches other files there (`book-model`, `writer`, `ai-text` and their tests); this card adds one new file, `test/catalog.test.ts`, so the two do not collide.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to in-progress/. round 1 FAIL: fixing High 1-2, Medium 3, Lows 4-5
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: round 1 fixes on `card/p6-f02-06-catalog-quote`, test-first (red `5b10f7e`, code `15df89e`, `95b8909`). The earlier log line's choice (1), a per-tier `min_pages`, is withdrawn: by the coordinator's decision of 2026-12-29 (owner-delegated, recommended option) the lowest page count is one constant, `MIN_PAGES = 24`, in `catalog`, so `setTier` needs no seed; the map side (module-map-surface.md:57, the `catalog` row) goes to `p6-f02-map-sync-2`, not edited here. High 2: the module's tests moved to `test/catalog.test.ts`, which `npm test` runs. Low 5, picked: `eraseUser` sets `catalog_tiers.changed_by` to null for that user, inside one `db.tx` with the quote delete; the terms and prices stay. Why: account-deletion.md:35 says `catalog_tiers` holds "no user or book", and the owner's id there would make that false once the owner's account is erased; this is the same anonymise-and-keep as `metering_usage`. account-deletion.md's `catalog_tiers` row should say "`changed_by` set to null": a map-side edit for `p6-f02-map-sync-2`, not made here. Choices (2) to (6) stand, except (6): the own tests now run in `npm test`.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 2). round 1 fixes on card/p6-f02-06-catalog-quote (95b8909), pushed unmerged
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: closed. Round 2 PASS. Merged by hand in a throwaway worktree of `origin/master` (`4a73c11`): `--no-ff` merge `631e716`, clean; `npm ci`, `npm test` 241 tests, 240 pass, 0 fail, 1 skipped (the book-schema copy check, as the reviewer saw), `tsc` 0, `build` 0; pushed at the first try; remote branch deleted; shared `../ebook-app` fast-forwarded. Findings 1-3 to `p6-f02-06-catalog-quote.m1-gathered` (todo); finding 4 to `architecture/known-issues-architecture-part2.md`.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to done/. Passed: round 2 VERDICT: PASS. Findings 1-3 to `p6-f02-06-catalog-quote.m1-gathered`; finding 4 to `known-issues-architecture-part2.md`; merged at 631e716
