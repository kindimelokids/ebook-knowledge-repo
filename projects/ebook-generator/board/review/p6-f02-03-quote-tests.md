---
id: p6-f02-03-quote-tests
title: "Write failing tests for a quote's price by tier and page range, and how long it holds"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: review
modules: [ebook-app/tests/f02-quote]
depends_on: [p6-f02-01-order-form.f1-no-word-outside-t, p6-f02-02-topic-check, p6-f02-01-order-form.m1-gathered]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T15:05:10+0530
branch: card/p6-f02-03-quote-tests
created: 2026-12-29
review_round: 2
review_lines: 2
---

# p6-f02-03-quote-tests — Write failing tests for a quote's price, and how long it holds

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

A test-first card: a failing suite in `ebook-app/tests/f02-quote/` that pins down the price a user sees and pays,
before `catalog` (`p6-f02-06`) and the summary (`p6-f02-09`) exist. The invariants are not obvious (a seen price
holds only while the order is open and unchanged; extras and language never change it), so they are written first.

## Why these dependencies

`p6-f02-01-order-form`: it sets up the app's test runner. The suite is written against module-map's interfaces of
`catalog` and `orders`, which do not exist yet; that is the point.

## Acceptance criteria

- [ ] AC1 — Given the criteria of `p6-f02-06` and `p6-f02-09`, when the suite runs, then each has a test named after
  it and the f02 AC it checks (AC14, AC15, AC16, AC17), and each fails with a message naming the missing behaviour,
  not an import error.
- [ ] AC2 — Given fixtures of two orders differing only in extras or only in book language, page counts at each range's
  lower and upper bound and one past, a tier change, and both currencies, when the suite runs, then they assert one
  price per tier and page range, the same for the first two, and a new one across a range or tier (f02 AC15).
- [ ] AC3 — Given the invariants, then the suite states and asserts them: a stored quote never changes after an admin
  price change; a price is `{minor, currency}` with whole minor units (map rule 5); a quote is stored with its user;
  Standard has no quote while catalog has no maximum pages or price for it (plan Risk 2); the seed holds G5's prices
  (Basic ₹23 / $0.96, Premium ₹122 / $2.14) and no app source file contains them.
- [ ] AC4 — Given an order priced and unchanged, when the admin changes the price and the user goes on to pay, then the
  held quote is the one seen; given the order changed, or the form left and reopened, then a new quote at the current
  price is shown first (f02 AC16, AC17; integration tests for `p6-f02-09`, with an injected clock).
- [ ] AC5 — Given the finished suite, then the exact command to run it and the expected failures are in this card's
  handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks rows 2, 3 | the cards these tests are for |
| `projects/ebook-generator/board/todo/p6-f02-06-catalog-quote.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC14-AC17), §Open questions (Q5, Q6) | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `catalog`, `orders`), §Rules every module keeps (4, 5) | the interfaces under test |
| `projects/ebook-generator/architecture/cost-model.md` §Prices the owner could set | G5's planning prices |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1 (finding 8 only) | loaded by the rule (`catalog`); dropped in the plan, read for context |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |

## Out of scope

- Making them pass → `p6-f02-06`, `p6-f02-09`. The price in credits and the $ quote by billing country → later (plan
  §Feature criteria covered, AC14).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29 (round 2), 0 items fixed (no implementation written; AGENTS.md untouched; no paid call, no key read).

### AC to evidence

| AC | Evidence (ebook-app `card/p6-f02-03-quote-tests` e727163) |
|---|---|
| AC1 | `tests/f02-quote/catalog-quote.test.ts`, `price-held.test.ts`: tests named by f02 AC14-AC17; all 23 fail with `X is not implemented yet: src/modules/... does not exist (p6-f02-06/09 makes this pass)`, an assertion, not an import error |
| AC2 | extras-only, language-only, bounds 23/24/50/51 and 24/300/301, tier change, INR and USD, malformed pages |
| AC3 | invariants: stored quote immutable, whole minor `{minor,currency}`, user stored, Standard not for sale, seed G5 and no price in source |
| AC4 | `price-held.test.ts` with injected clock: held after admin change, reshown after change or leave |
| AC5 | handoff log below; contract in `tests/f02-quote/VERIFY.md` |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`, Sonnet 5.5 at `medium`.
- Round 1: FAIL, 2026-12-29 (verdict below)
- Round 2: FAIL, 2026-12-29 (ebook-app a4cb7bf)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | tests/f02-quote/support.ts:103-105 | The suite expects `setup` on the instance that `createOrders(...)` returns: it asserts `typeof o.setup === 'function'` and then calls `o.setup()`. The map puts `orders`' `setup()` beside `createOrders` as a module export ("`setup()`, `createOrders(...)` → the functions below"). A17 says "each module with tables exports `setup()`". KI row 1 says "`orders.setup()`, then `createOrders(...)`". `metering` and `content-policy` both export it from the module. This is the same pattern as round 1 High 4: a seam the map does not declare. | I wrote a correct `orders` that follows the map, with a module-level `setup` and `createOrders` with `draft`/`summary`/`held`/`reopen`. All 13 `price-held` tests fail with "orders.setup is not implemented (p6-f02-09)". p6-f02-09 AC1 requires these tests to pass unchanged. So the implementer must either add an undeclared instance `setup`, which is a map change under rule 7, or edit tests outside its module. When I added `setup` to the instance as well, all 30 tests passed. |
| 2 | High | tests/f02-quote/catalog-quote.test.ts:116-125 | The test "a price change adds a dated row and overwrites none" never checks that a row was added or that none was overwritten. It only checks that `tierTerms` shows a new `since` and new prices, and any setter produces that. Nothing counts or reads the earlier `catalog_tiers`/`catalog_prices` rows. By the agent file's default this is Critical (a test that passes without asserting what it is named for). I graded it High because stored quotes are tested separately, so the charged amount is still protected. | I mutated `setTier` to delete the tier's earlier tier and price rows before inserting the new ones, which is an overwrite. The full suite stays at 30 of 30 passing. A p6-f02-06 that updates prices in place, losing the admin's price history against 06 AC4, would pass. |
| 3 | High | catalog-quote.test.ts:37, 49, 107, 121, 157; price-held.test.ts:10-12 | Every INR price in the suite is a whole number of rupees (2300, 12200, 3000, 2500, 6000 paise). No test quotes an admin price with paise in it, so rupee rounding is caught only in USD. | I tested two mutants: INR rounded to whole rupees at `quote`, and INR rounded at `setTier`. Both pass all 30 tests. Scenario: the admin sets Basic to ₹23.50 (`prices.INR: 2350`), the quote shows ₹24 (2400), and the user is charged that. This breaks f02 AC15 ("the price is the one the admin set") and map rule 5. A both-currency rounding is killed only because USD 96 becomes 100. |
| 4 | Medium | tests/f02-quote/VERIFY.md:29-30; catalog-quote.test.ts:1; support.ts:32; VERIFY.md:25 | VERIFY.md's Run line and the file header both give `node --test tests/f02-quote/*.test.ts` without ADR 0010's hook. The load-failure message still blames "p6-f02-01-order-form.m1-gathered AC(b)". VERIFY.md:25 still says the suite "waits on" `db` "(p6-f02-02)". | With a correct implementation, that documented command gives 17 pass and 13 fail. Every `price-held` failure says "orders cannot be loaded by node --test (Unknown file extension ".tsx")…m1-gathered AC(b)". p6-f02-09's implementer is sent after a closed card, not the missing `--import`. |
| 5 | Low | catalog-quote.test.ts:143 | `assert.equal(q.at, clock.now())` requires `Quote.at` to be a number of milliseconds. The map gives `at` no type (compare KI p6-f02-map-sync finding 7 on `metering`'s `at`). | An implementer who returns the `timestamptz` as a `Date` fails "a stored quote holds the user, tier, page range, price and time". The value agrees with rule 4's `now: () => number`, so this is about wording. |
| 6 | Low | card §Pre-flight "AC to evidence"; card handoff log, round 2 entry | Several records are stale. The evidence table cites e727163 and "all 23 fail", and lists "INR and USD" for the held price, which was dropped (KI row 2). The round 2 log says "the 8 `price-held` tests", but there are 13: the change loop makes 5 of them. | A reader checks the wrong commit and test count against the run, which now gives 30 tests at a4cb7bf. |

Notes: Scope ebook-app a4cb7bf (base c750d6a); only tests/f02-quote/*; not a chain card. ADR 0010 command: 30 tests, 0 pass, 30 fail, all assertions. npm test: 139, 109 pass, 30 fail (exactly this suite). Throwaway map-shaped catalog on real embedded Postgres passes 17/17; map-shaped orders hold 0/13 (#1), 30/30 with an instance setup added. Mutants killed: rounding both currencies 3, stored quote repriced 2, Standard sold 1 (as Basic 3), hold kept through topic/extras/language 1 each, 10-minute expiry 1, admin max pages not read back 1. Survived: overwrite (#2), INR-only rupee rounding at quote and setter (#3). Round 1: Critical 1, Highs 2, 3, 5 closed; High 4 closed for catalog and priceHold but repeated by #1 for orders. Map match, accounts stand-in, not-merged record all fine. No paid call, no key read.
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `depends_on` now names `p6-f02-01-order-form.f1-no-word-outside-t`, the open card of the split chain, in place of the closed `p6-f02-01-order-form` (split-code-cards.md §The held scope step 2). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: tests written, ebook-app e727163 on `card/p6-f02-03-quote-tests` (pushed, not merged). Command: `cd ebook-app && node --test tests/f02-quote/*.test.ts` (`npm test` globs `test/` only). Expected now: 23 tests, 0 pass, 23 fail, each "catalog ... is not implemented yet: src/modules/catalog/index.ts does not exist (p6-f02-06 makes this pass)". After p6-f02-06 the `price-held` tests then fail on "orders does not export priceHold" until p6-f02-09. Assumed interfaces (createCatalog({now}), seedLocal, quoteById, priceHold) are in `tests/f02-quote/VERIFY.md`; the card's db is not yet in the app, so the implementer may adapt the factory shape with a note. The seed data file location is not fixed; the source scan allows no price in any .ts/.tsx/.js file. Released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1).
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-03 round 1): `depends_on` gains `p6-f02-02-topic-check` and `p6-f02-01-order-form.m1-gathered`; round 1 verdict pasted under Review; Map additions needed listed there.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 1 fixes Highs 2, 4, 5 and Mediums 7-9 (and 8, 10, 11) in the tests (ebook-app 0543cf7): calls awaited, read-back checked against fixed values, every order change driven (pages, tier, topic, extras, language), a reopened form pays the price shown with no second showing, tier limits read back, Premium 23 pages, a 3-hour hold; no invented interface beyond the Map additions list. 29 tests, 0 pass, 29 fail on "catalog ... is not implemented yet". Critical 1 (real Postgres through `db`) and High 3 wait on p6-f02-02 and m1 AC(b). Released to todo.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to todo/. round 1 FAIL: re-planned, waits on p6-f02-02 and f02-01.m1
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 1): the module map changed what this card builds or calls; see `architecture/known-issues-architecture.md` §p6-f02-map-sync rows 1-4 and 12: `priceHold` replaced by `draft`/`summary`/`held`/`reopen` on `createOrders({now, catalog, accounts})` with no `billing`; the suite connects a real `db` (embedded Postgres) and `seedLocal()` runs `catalog.setup()`. No criterion changed.
- 2026-12-29 coordinator: coordinator note (p6-f02-01-order-form.m1-gathered round 1, finding 5; decision recorded in HANDOFF §Decisions): this card's branch is NOT merged to master when the card closes. `npm test` now globs `tests/**`, so a merged failing suite turns master red. The implementer card that makes it pass (p6-f02-06 and the cards after it) starts its branch from this branch and merges both together. Rule to be written into the standards by `p0f-63-test-first-branches-merge-with-implementer`.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3 (round 2): reclaimed, rebased onto master c750d6a (ebook-app a4cb7bf on `card/p6-f02-03-quote-tests`, pushed). Suite adapted to known-issues-architecture §p6-f02-map-sync rows 1-4, 12 and ADR 0010: no `priceHold`; `createOrders({now, catalog, accounts})` with no `billing`, `draft` / `summary` / `held` / `reopen`; no currency argument (₹); Standard is `{refused: 'not-for-sale'}` at `summary`; `createCatalog({now})` with `seedLocal()`; a real embedded Postgres (`test/helpers/pg.ts`), `db.connect` once, the schema reset before each test, `stopDb()` in `after`; the USD held-price test is dropped (waits for f09's billing country). All round 1 fixes kept. `accounts` is a one-line stand-in (`isClosing` false), as it is not under test and `createAccounts` does not exist yet. Command (ADR 0010, one file at a time, hook carried): `cd ebook-app && node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 tests/f02-quote/*.test.ts` (or `npm test`, which now globs `tests/**`). Expected now: 30 tests, 0 pass, 30 fail, each "catalog (tiers, prices, quote) is not implemented yet: src/modules/catalog/index.ts does not exist (p6-f02-06 makes this pass)", before any Postgres starts. After p6-f02-06 the 8 `price-held` tests fail on "orders does not export createOrders ... (p6-f02-09)". `orders/index.ts` loads under the hook (checked: exports `OrderFormScreen`). Not run past the missing catalog: the Postgres path is unexercised until p6-f02-06.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: NOT MERGED AT CLOSURE (coordinator decision 2026-12-29): this branch stays unmerged; the p0f-63 AC6 case applies: this suite is made to pass by both p6-f02-06 (catalog tests) and p6-f02-09 (price-held tests). Released to review for round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 2). 
