---
id: p6-f02-03-quote-tests.f1-suite-matches-map
title: "Fix the f02 quote suite: orders setup at module level, price history kept, INR with paise"
phase: 6
agent: test-writer
status: in-progress
modules: [ebook-app/tests/f02-quote]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f02-03-quote-tests
depth: 1
source: review of p6-f02-03-quote-tests round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T15:22:17+0530
branch: card/p6-f02-03-quote-tests.f1-suite-matches-map
---

# p6-f02-03-quote-tests.f1-suite-matches-map — fix surviving finding: suite-matches-map

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p6-f02-03-quote-tests`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> Highs 1, 2 and 3 of `p6-f02-03-quote-tests` round 2 (2026-12-29), rows copied unedited:
>
> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | tests/f02-quote/support.ts:103-105 | The suite expects `setup` on the instance that `createOrders(...)` returns: it asserts `typeof o.setup === 'function'` and then calls `o.setup()`. The map puts `orders`' `setup()` beside `createOrders` as a module export ("`setup()`, `createOrders(...)` → the functions below"). A17 says "each module with tables exports `setup()`". KI row 1 says "`orders.setup()`, then `createOrders(...)`". `metering` and `content-policy` both export it from the module. This is the same pattern as round 1 High 4: a seam the map does not declare. | I wrote a correct `orders` that follows the map, with a module-level `setup` and `createOrders` with `draft`/`summary`/`held`/`reopen`. All 13 `price-held` tests fail with "orders.setup is not implemented (p6-f02-09)". p6-f02-09 AC1 requires these tests to pass unchanged. So the implementer must either add an undeclared instance `setup`, which is a map change under rule 7, or edit tests outside its module. When I added `setup` to the instance as well, all 30 tests passed. |
> | 2 | High | tests/f02-quote/catalog-quote.test.ts:116-125 | The test "a price change adds a dated row and overwrites none" never checks that a row was added or that none was overwritten. It only checks that `tierTerms` shows a new `since` and new prices, and any setter produces that. Nothing counts or reads the earlier `catalog_tiers`/`catalog_prices` rows. By the agent file's default this is Critical (a test that passes without asserting what it is named for). I graded it High because stored quotes are tested separately, so the charged amount is still protected. | I mutated `setTier` to delete the tier's earlier tier and price rows before inserting the new ones, which is an overwrite. The full suite stays at 30 of 30 passing. A p6-f02-06 that updates prices in place, losing the admin's price history against 06 AC4, would pass. |
> | 3 | High | catalog-quote.test.ts:37, 49, 107, 121, 157; price-held.test.ts:10-12 | Every INR price in the suite is a whole number of rupees (2300, 12200, 3000, 2500, 6000 paise). No test quotes an admin price with paise in it, so rupee rounding is caught only in USD. | I tested two mutants: INR rounded to whole rupees at `quote`, and INR rounded at `setTier`. Both pass all 30 tests. Scenario: the admin sets Basic to ₹23.50 (`prices.INR: 2350`), the quote shows ₹24 (2400), and the user is charged that. This breaks f02 AC15 ("the price is the one the admin set") and map rule 5. A both-currency rounding is killed only because USD 96 becomes 100. |
>
> Medium 4 and Low 6 of the same verdict are in this card's files and are fixed here; Low 5 goes to `p6-f02-03-quote-tests.m1-gathered`.

## Reproduction

```sh
cd ebook-app && node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 tests/f02-quote/*.test.ts
```

Observed 2026-12-29 (the reviewer, base a4cb7bf): 30 tests, 0 pass, 30 fail on the missing catalog. A map-shaped `orders` fails all 13 `price-held` tests on `o.setup()`; the overwrite and INR-rounding mutants pass all 30. No correct implementation exists yet, so the reproduction is the mutants (below).

## Acceptance criteria

- [ ] AC1 (High 1) — Given a map-shaped `orders` (a module-level `setup()` and `createOrders` with `draft`, `summary`, `held`, `reopen`), when the `price-held` tests run, then none fails on `setup`: they call `orders.setup()` (`import * as orders`), never `o.setup()`.
- [ ] AC2 (High 2) — Given a price change, when the test reads `catalog_tiers` and `catalog_prices` through `db.query`, then the earlier rows are still there, unchanged, and one row more exists per table.
- [ ] AC3 (High 3) — Given an admin INR price with paise (2350), when a quote is given, then its price and the stored quote (`quoteById`) carry exactly 2350; `setTier` and `tierTerms` carry it too.
- [ ] AC4 (class) — The same three shapes are checked across the suite: every instance method the map lists as a module export, every "adds, overwrites none" claim, every money value (INR and USD) with a fractional unit; result recorded in the handoff log.
- [ ] AC5 (Medium 4, Low 6) — `VERIFY.md`'s Run line and the suite header give the ADR 0010 command; messages name the right cards; `VERIFY.md` no longer says the suite "waits on" `db`; the parent's evidence table and counts are corrected in this card's log.
- [ ] AC6 — No correct implementation exists, so the new assertions are shown to kill the reviewer's mutants (the overwrite; INR rounded at `quote`; INR rounded at `setTier`), each run in an uncommitted scratch copy; results are in the handoff log. The full ADR 0010 run still fails only on the missing catalog.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/tests/f02-quote/support.ts`, `catalog-quote.test.ts`, `price-held.test.ts`, `VERIFY.md` | the defect |
| `projects/ebook-generator/architecture/module-map.md` rows `catalog`, `orders` | the interfaces |
| `projects/ebook-generator/adr/0010-test-tooling.md` §Decision | the run command |
| `projects/ebook-generator/board/done/p6-f02-03-quote-tests.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed. Low 5 (`Quote.at` type) → `p6-f02-03-quote-tests.m1-gathered`. Making the suite pass → `p6-f02-06`, `p6-f02-09`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`.
- Round 1: pending — **not** a reviewer who graded either round of `p6-f02-03-quote-tests`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p6-f02-03-quote-tests round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
