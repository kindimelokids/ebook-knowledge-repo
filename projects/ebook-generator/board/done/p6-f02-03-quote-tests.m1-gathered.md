---
id: p6-f02-03-quote-tests.m1-gathered
title: "Quote tests follow-ups: the type of a quote's time, prices that do not round-trip"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: done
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
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | tests/f02-quote/catalog-quote.test.ts:171-180 | The AC1 type check reads `at` only from `quoteById`. The `at` that `quote()` returns is not asserted anywhere in the suite (grep for `.at` finds only lines 178-179). The card did not ask for it, and it is not a new gap. | A catalog whose `quote()` returned `at: undefined`, or a different instant from the stored one, would pass the suite as long as `quoteById` was right. Nothing blocks the card. |

Notes:
- Scope: the diff is `tests/f02-quote/catalog-quote.test.ts` and `tests/f02-quote/VERIFY.md` only, which matches `modules: [ebook-app/tests/f02-quote]`. No source file was touched.
- Run on a trial merge of the branch onto origin/master (no commit):
  - `tsc --noEmit` exited 0.
  - `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 tests/f02-quote/catalog-quote.test.ts` gave 19 pass, 0 fail.
  - I did not run the full `npm test`, as you instructed. `tests/PENDING` skips `tests/f02-quote`, so `npm test` would not run this file anyway.
  - `npm run build` is not needed, because no `src` file changed.
- Mutants, each applied to `src/modules/catalog/index.ts` on the scratch copy. Each run is the same single-file command as above:
  - (a) INR rounded to 10 paise in `quote` (only INR changed): 18 pass, 1 fail. Only the new test fails ("the INR quote is not the price the admin set"). The existing suite alone would not catch this.
  - (a') Both currencies rounded to 10: 5 fail, including the new test.
  - (b) `Math.floor(x/100*100)`: 1 fail, the new test ("the USD quote is not the price the admin set"). USD 115 comes back as 114.
  - Both mutants pass the old suite 19 of 19, as the card claims. The new test kills both.
- AC1 leniency, tested with `quoteById` returning a different `at`:
  - A `Date` of the same instant passes (19 of 19).
  - An ISO string fails ("must be a number of milliseconds or a Date, got string").
  - A `Date` one second off fails.
  - So the test pins the contract tightly enough. The module map row for `catalog` gives `at` no type, so accepting a number or a `Date` of the same instant is the card's allowed "test accepts either" option. The `typeof` check rules out strings, null and undefined. The instant comparison rules out wrong units and wrong times.
- AC2 is met: the new test sets INR 2399 and USD 115, then reads `tierTerms`, the `quote` and `quoteById` for each currency. The VERIFY.md edits match the tests.
- Not checked: the full-suite state, which the card itself says it could not evidence under load. The files `test/orders-not-offered-yet.test.ts` and later were not run by me or evidenced green by the author. This card cannot affect them.
- Cleanup: my scratch worktree and its `node_modules` clone are removed, and the source edits were reverted before removal. The other `p6-f02-17` and `p6-f03-02` scratch worktrees belong to other reviewers and were left alone.
````
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written from `p6-f02-03-quote-tests` round 2 Low 5. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: AC2 added from `p6-f02-03-quote-tests.f1-suite-matches-map` round 1 finding 1.
- 2026-12-30 coordinator: after `p6-f02-18`, `orders` refuses a form with a blank author. When this suite is turned back on, its form builders (`tests/f02-quote/support.ts` `formOf`, `tests/f02-pay/orders-pay.test.ts` `form`) must fill `author`.
- 2026-12-30 s-Prashants-MacBook-Pro-164243b2: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-164243b2: test-writer. Branch `card/p6-f02-03-quote-tests.m1-gathered`, commit 6238f5e (tests/f02-quote: catalog-quote.test.ts, VERIFY.md). Run the command above: expected 19 pass against the present catalog; the new test fails on the two mutants described. Did not edit the module map: AC1 took the test-side option. The coordinator's note on `author` in `formOf` is not in this card's ACs and was not touched.
- 2026-12-30 s-Prashants-MacBook-Pro-164243b2: released to review/ (round 1). 
- 2026-12-30 coordinator: exception to rule 6, one assertion: the Low (round 1 finding 1) is folded in this card, not filed as a card. The test also asserts that `quote()`'s returned `at` is the same instant as the stored one.
- 2026-12-30 coordinator 2026-12-30: narrow merge suite under host load; the diff is tests/f02-quote only, which tests/PENDING keeps out of npm test.
- 2026-12-30 s-Prashants-MacBook-Pro-164243b2: Low folded in `5aad467` (the test now asserts `quote()`'s returned `at` is the stored instant; a scratch mutant adding 1000 ms to the returned `at` fails it; 19 of 19 pass otherwise). Merged by `merge-card.sh` as `9156ba0` on the app's master (`tsc --noEmit` exit 0; `catalog-quote.test.ts` 19 pass, 0 fail; first attempt).
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Low 1 folded in the card (coordinator exception to rule 6). Merged as `9156ba0`.
- 2026-12-30 s-Prashants-MacBook-Pro-164243b2: released to done/. round 1 PASS; Low folded
