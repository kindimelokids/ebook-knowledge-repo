---
id: p6-f02-03-quote-tests.m1-gathered
title: "Quote tests follow-ups: the type of a quote's time, prices that do not round-trip"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: review
modules: [ebook-app/tests/f02-quote]
depends_on: [p6-f02-03-quote-tests.f1-suite-matches-map]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-164243b2
claimed_at: 2026-12-30T15:01:17+0530
branch: card/p6-f02-03-quote-tests.m1-gathered
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-03-quote-tests.m1-gathered — Quote tests follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f02-03-quote-tests` round 2, 2026-12-29 (Low 5).

## Acceptance criteria

- [ ] AC1 — Low 5, `catalog-quote.test.ts:143` (`assert.equal(q.at, clock.now())`): "requires `Quote.at` to be a number of milliseconds. The map gives `at` no type (compare KI p6-f02-map-sync finding 7 on `metering`'s `at`)." Concrete failure: "An implementer who returns the `timestamptz` as a `Date` fails 'a stored quote holds the user, tier, page range, price and time'. The value agrees with rule 4's `now: () => number`, so this is about wording." Done when either the map states `at`'s type (an architect row), or the test accepts a number or a `Date` of the same instant.
- [ ] AC2 — `p6-f02-03-quote-tests.f1-suite-matches-map` round 1 finding 1 (Medium), tests/f02-quote/catalog-quote.test.ts:136-146: "The only price with a fractional minor unit is INR 2350. That is a multiple of 50 and of 10, and it survives a float round trip (2350/100*100 = 2350). Every other price in the suite also round-trips (2300, 96, 12200, 214, 3000, 120, 2500, 100, 6000). A catalog that loses minor units in a way that keeps these exact values passes." Concrete failure: "I tried two mutants on a correct catalog, and both pass 31 of 31. (a) INR rounded to 10 paise at `quote`: the admin sets ₹23.99 (2399), and the user is quoted and charged 2400. (b) Price converted to major units and back with `Math.floor(x/100*100)`: the admin sets $1.15 (115), and the user is quoted 114 cents. Both break map rule 5 and f02 AC15 (\"the price is the one the admin set\"). This is narrower than parent High 3: whole-rupee rounding is now killed." Done when a test sets INR 2399 and USD 115 and reads them back exactly through the quote and the stored quote.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/tests/f02-quote/catalog-quote.test.ts` | the line |
| `projects/ebook-generator/architecture/module-map.md` row `catalog` | what `at` is |

## Out of scope

- Anything else in the suite.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s test-first checklist on 2026-12-30, 0 items fixed. (The suite already passes against `catalog`, which exists: the new test is shown to fail by mutants below, not by a missing implementation.)

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `tests/f02-quote/catalog-quote.test.ts` 'a stored quote holds the user, tier, page range, price and time': accepts `at` as a number or a `Date`, then compares the instant to `clock.now()`. Scratch mutant with `quoteById` returning `at` as a `Date`: 19 of 19 pass (the old assertion would have failed). VERIFY.md output contract states it | Yes |
| AC2 | new test 'map rule 5 and f02 AC15: prices that do not survive a float or a round-to-ten (INR 2399, USD 115) ...' sets INR 2399 and USD 115, reads `tierTerms`, then the quote and `quoteById` for each currency. Scratch mutant (a) INR rounded to 10 paise: fails, got 2400 for 2399. Mutant (b) `Math.floor(x/100*100)`: fails (USD 115 gives 114). Correct catalog: 19 of 19 pass | Yes |

Commands: `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 tests/f02-quote/catalog-quote.test.ts` (19 pass, 0 fail). `tsc --noEmit` exit 0. `pre-review.sh`: all five checks pass. `npm test`: 527 pass, 0 fail until `test/orders-not-offered-yet.test.ts` (alone: 13 of 13 pass) sat at 0% CPU for 8 minutes while the machine's load average was over 900, and I stopped the run; the 18 files after it were then rerun by hand and also stalled under that load (Postgres start-up), so they are not evidenced green here. `tests/f02-quote`, `tests/f02-pay` and `tests/f03-generation` are skipped by `tests/PENDING`, so `npm test` does not run this card's file; the command above does. `npm run build` not run: no app code changed. The `tests/f02-quote` directory stays in `tests/PENDING` (its `price-held` file still waits on `p6-f02-09`).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written from `p6-f02-03-quote-tests` round 2 Low 5. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: AC2 added from `p6-f02-03-quote-tests.f1-suite-matches-map` round 1 finding 1.
- 2026-12-30 coordinator: after `p6-f02-18`, `orders` refuses a form with a blank author. When this suite is turned back on, its form builders (`tests/f02-quote/support.ts` `formOf`, `tests/f02-pay/orders-pay.test.ts` `form`) must fill `author`.
- 2026-12-30 s-Prashants-MacBook-Pro-164243b2: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-164243b2: test-writer. Branch `card/p6-f02-03-quote-tests.m1-gathered`, commit 6238f5e (tests/f02-quote: catalog-quote.test.ts, VERIFY.md). Run the command above: expected 19 pass against the present catalog; the new test fails on the two mutants described. Did not edit the module map: AC1 took the test-side option. The coordinator's note on `author` in `formOf` is not in this card's ACs and was not touched.
- 2026-12-30 s-Prashants-MacBook-Pro-164243b2: released to review/ (round 1). 
