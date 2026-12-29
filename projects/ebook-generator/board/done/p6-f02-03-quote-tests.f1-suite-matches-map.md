---
id: p6-f02-03-quote-tests.f1-suite-matches-map
title: "Fix the f02 quote suite: orders setup at module level, price history kept, INR with paise"
phase: 6
agent: test-writer
status: done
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
review_round: 1
review_lines: 1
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

- [x] AC1 (High 1) — Given a map-shaped `orders` (a module-level `setup()` and `createOrders` with `draft`, `summary`, `held`, `reopen`), when the `price-held` tests run, then none fails on `setup`: they call `orders.setup()` (`import * as orders`), never `o.setup()`.
- [x] AC2 (High 2) — Given a price change, when the test reads `catalog_tiers` and `catalog_prices` through `db.query`, then the earlier rows are still there, unchanged, and one row more exists per table.
- [x] AC3 (High 3) — Given an admin INR price with paise (2350), when a quote is given, then its price and the stored quote (`quoteById`) carry exactly 2350; `setTier` and `tierTerms` carry it too.
- [x] AC4 (class) — The same three shapes are checked across the suite: every instance method the map lists as a module export, every "adds, overwrites none" claim, every money value (INR and USD) with a fractional unit; result recorded in the handoff log.
- [x] AC5 (Medium 4, Low 6) — `VERIFY.md`'s Run line and the suite header give the ADR 0010 command; messages name the right cards; `VERIFY.md` no longer says the suite "waits on" `db`; the parent's evidence table and counts are corrected in this card's log.
- [x] AC6 — No correct implementation exists, so the new assertions are shown to kill the reviewer's mutants (the overwrite; INR rounded at `quote`; INR rounded at `setTier`), each run in an uncommitted scratch copy; results are in the handoff log. The full ADR 0010 run still fails only on the missing catalog.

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 0 items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`.
- Round 1: PASS, 2026-12-29 (fresh reviewer-code, Opus 5.5 high)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | tests/f02-quote/catalog-quote.test.ts:136-146 | The only price with a fractional minor unit is INR 2350. That is a multiple of 50 and of 10, and it survives a float round trip (2350/100*100 = 2350). Every other price in the suite also round-trips (2300, 96, 12200, 214, 3000, 120, 2500, 100, 6000). A catalog that loses minor units in a way that keeps these exact values passes. | I tried two mutants on a correct catalog, and both pass 31 of 31. (a) INR rounded to 10 paise at `quote`: the admin sets ₹23.99 (2399), and the user is quoted and charged 2400. (b) Price converted to major units and back with `Math.floor(x/100*100)`: the admin sets $1.15 (115), and the user is quoted 114 cents. Both break map rule 5 and f02 AC15 ("the price is the one the admin set"). This is narrower than parent High 3: whole-rupee rounding is now killed. |

Notes: Scope ebook-app 6808150, stacked on origin/card/p6-f02-03-quote-tests a4cb7bf. The diff touches only tests/f02-quote/ (VERIFY.md, catalog-quote.test.ts, support.ts), the declared module; no implementation. Base check `chain.sh --check-base`: exit 0, "ok: HEAD holds every closed card". `chain.sh --may-merge` (after pull): exit 0, "ok: no other card of chain 'p6-f02-03-quote-tests' is open". The branch still stays unmerged under the recorded coordinator decision (p0f-63 AC6: the implementer merges the suite). ADR 0010 command: 31 tests, 0 pass, 31 fail, each an assertion "catalog (tiers, prices, quote) is not implemented yet ... (p6-f02-06 makes this pass)". Correct implementation built to the map (module-level setup() in both modules, createCatalog({now}), seedLocal from a JSON seed, quotes stored on real embedded Postgres, createOrders({now, catalog, accounts}) with draft/summary/held/reopen): 31/31 pass. With the catalog present and orders missing, all 13 price-held tests fail on "orders does not export createOrders ... (p6-f02-09)". Killed, 1 test each unless noted: the overwrite; INR rounding at quote; INR rounding at the setter; an old price row's `since` changed; an old tier row's `since` changed; rounding only paise ending in 50, at quote and at the setter; a quoteById cache repriced by setTier; a stale quote cache (7 tests). Survived: #1 only. Parent findings: High 1 closed (setup with only an instance `setup` and no module-level one fails 13/13, and a map-shaped orders passes). High 2 closed. High 3 closed. Medium 4 closed (Run line, header and load message carry the ADR 0010 command; no "waits on", "m1-gathered" or bare `node --test` remains). Low 6 closed in this card's handoff log, as AC5 allows; the parent's table in done/ still shows e727163 and "23". I did not run `npm test`. Worktree and temp branch removed. The Postgres I started stopped with the runs; the one still running belongs to another session's p604r2 worktree, so I left it. No .env read, no paid call.
````

Closure: Passed. Finding 1 to `p6-f02-03-quote-tests.m1-gathered`; chain NOT merged (coordinator decision 2026-12-29: the test-first suite merges with its implementer, p0f-63 AC6)


## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p6-f02-03-quote-tests round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed; the worktree started from master, so I reset it to the chain's tip `origin/card/p6-f02-03-quote-tests` (`chain.sh --tip`), then fixed. ebook-app `card/p6-f02-03-quote-tests.f1-suite-matches-map` at 6808150, pushed, not merged (chain: merges with its parent once this passes).
- AC1: `support.ts` `newOrders` asserts and calls the module-level `setup()` of `orders/index.ts`, then `createOrders`; no `o.setup()` anywhere (`grep 'o.setup'` empty). AC2: `catalog-quote.test.ts` "a price change adds dated rows and overwrites none" reads `catalog_tiers` and `catalog_prices` through `db.query` (support `rows()`), asserts more rows after and every earlier row, as JSON, still there. AC3: new test "map rule 5: ... paise (Rs 23.50 = 2350)" checks the setter's read-back (`tierTerms`), the quote, `quoteById`, and USD unchanged. AC4 (class): other module-level exports: `catalog.setup` and `seedLocal` are called through the instance by design (map: `createCatalog` returns the functions; `seedLocal` in the list), `orders.setup` was the only one wrongly put on an instance; other "adds, overwrites none" claim: none (Standard is set once); other fractional money: USD 96 and 214 already; Premium INR 12200 is whole, so a paise check on the Premium and on the held price was not added (the rounding sits in the one `quote` and `setTier` path). AC5: `VERIFY.md` and the suite header carry the ADR 0010 command; the load message names it; "waits on db" gone. Parent's evidence, corrected: its table cites e727163 and "23 fail" (now a4cb7bf for round 2; 30, now 31 with the paise test), "INR and USD" held price was dropped (KI row 2), and `price-held` has 13 tests, not 8 (the change loop makes 5).
- AC6, mutants (scratch copy in the session scratchpad, never committed): a throwaway map-shaped catalog on the real embedded Postgres (`catalog_tiers`, `catalog_prices`, `catalog_quotes`; seed from a JSON data file) passes `catalog-quote.test.ts` 18/18 as written here. With `MUT=overwrite` (`setTier` deletes the tier's earlier rows first): the old suite (a4cb7bf) passes 17/17, the new suite fails 1, "a price change adds dated rows and overwrites none ... catalog_tiers: a change adds a row, 2 rows after 2". With `MUT=round-quote` (INR rounded to whole rupees at `quote`) and `MUT=round-setter` (rounded at `setTier`): the old suite passes 17/17 each, the new fails 1 each, the paise test. The `orders` side (High 1) has no mutant run: no `orders` exists, so the check is that the test now requires the module-level `setup`.
- Run (ADR 0010): `cd ebook-app && node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 tests/f02-quote/*.test.ts`: 31 tests, 0 pass, 31 fail, every one "catalog (tiers, prices, quote) is not implemented yet: src/modules/catalog/index.ts does not exist (p6-f02-06 makes this pass)". After p6-f02-06 the 13 `price-held` tests then fail on "orders does not export setup()/createOrders (p6-f02-09)". NOT MERGED AT CLOSURE for the whole chain (coordinator decision 2026-12-29): p0f-63 AC6 case. Released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 1 VERDICT: PASS
