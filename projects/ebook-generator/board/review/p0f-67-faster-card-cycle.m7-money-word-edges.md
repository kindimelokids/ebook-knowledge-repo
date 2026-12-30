---
id: p0f-67-faster-card-cycle.m7-money-word-edges
title: "The money words the tier still misses (buyer, payer, purchase, checkout, debit, balance, paise, refundable...), the catalog and credited tests, and the two accepted false positives"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
modules: [factory/scripts/pre-review.sh, factory/scripts/tests/pre-review.sh]
depends_on: [p0f-67-faster-card-cycle.f1-money-words]
milestone: side
repo: knowledge-repo
severity: Low
source: review of p0f-67-faster-card-cycle.f1-money-words round 1, findings 3, 4 and 5, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-71328593
claimed_at: 2026-12-31T02:17:27+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-67-faster-card-cycle.m7-money-word-edges — the money words the tier still misses, two tests to pin, two false positives accepted

## INDEX
1. [Finding](#finding) — the contract
2. [Goal](#goal)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Finding

Source: review of `p0f-67-faster-card-cycle.f1-money-words` round 1, findings 3, 4 and 5 (Low), word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Low | factory/scripts/pre-review.sh:242 (`XHIGH_RE`) | Words that still give a light review: `buyer(s)`, `payer`, `prepaid`, `repaid`, `refundable`, `debit`, `checkout`, `purchase`, `balance`, `spend`, `dollar`, `paise`. Most of these sit inside modules that are now always full (`ledger`, `catalog`, `billing`), so I found no real card that gets a light review because of it. | `p6-f12-09-hindi-end-to-end` ("signed-in buyer"; it pays through the fake provider) is light, because neither "buyer" nor "signed-in" is matched. Its own card asks for a `high` reviewer, so the effort rule ("that effort or more") still covers it. |
| 4 | Low | factory/scripts/pre-review.sh:242 | False positives on the real board, out of 212 app cards: 2. `p6-f03-01-write-course-book.m2-gathered` ("quoted english...", a writer language check) and `p6-f12-04-theme-fonts-draw-every-character` (₹ as a glyph) go from light to full xhigh. | Two routine cards get a full xhigh review: extra cost only, never less review. The move of order-form cards (author name, topic refusal) to xhigh comes from the orders/new modules, as AC3 asks, and is not counted here. |
| 5 | Low | factory/scripts/tests/pre-review.sh (~l.609, "the languages catalogue is not the catalog module"; `MONEY_WORDS` ~l.77) | Two mutants of the 12 survive. (a) Changing `catalog` to `catalog[a-z]*` in `XHIGH_MODULES_RE`: the test uses `src/modules/languages/catalogue`, which the `src/modules/` anchor already rules out, so the boundary the test is named for is not pinned. (b) Removing `credited` from `XHIGH_RE`: no test uses that word. | A later change that loosens `catalog` or drops `credited` passes every self-test. Today neither changes any real tier: there is no `src/modules/catalogue`, and no card title uses "credited". |

## Goal

Close the money-word gaps the round-1 review found in `pre-review.sh`'s `XHIGH_RE`, pin the two boundaries no self-test
holds, and record that the two false positives on the real board are accepted. Factory script card; reviewer `reviewer-code`.

## Acceptance criteria

- [x] AC1 — `XHIGH_RE` also matches the missing money words, with their stems: buyer/buyers, payer/payers, prepaid,
      repaid, refundable, debit/debits/debited, checkout, purchase/purchases/purchased/purchasing, balance/balances,
      spend/spends/spent, dollar/dollars, paise, and any others the author finds in the module map and the app; each in a
      title, a module and a changed path, with a self-test naming each. Words near them that are not about money stay
      light, at least two as self-tests.
- [x] AC2 — The `catalog` boundary is pinned: a self-test where `src/modules/catalogue/x.ts` (no `languages/` above it)
      prints `REVIEW light`, so changing `catalog` to `catalog[a-z]*` in `XHIGH_MODULES_RE` fails a test.
- [x] AC3 — `credited` is pinned: a self-test with "credited" in a title prints `REVIEW full (effort xhigh)`, so removing
      it from `XHIGH_RE` fails a test.
- [x] AC4 — The card records that the 2 false positives of finding 4 (`p6-f03-01-write-course-book.m2-gathered`,
      "quoted"; `p6-f12-04-theme-fonts-draw-every-character`, `₹` as a glyph) are accepted: extra cost, never less review.
- [x] AC5 — Every file in `factory/scripts/tests/` exits 0 under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/pre-review.sh` §The review tier (`XHIGH_RE`, `XHIGH_MODULES_RE`) | the words and modules |
| `factory/scripts/tests/pre-review.sh` §p0f-67.f1 | the tier tests to extend |
| `projects/ebook-generator/board/done/p0f-67-faster-card-cycle.f1-money-words.md` §The class search, §Review | the round-1 verdict |

## Out of scope

- The always-full module list, beyond pinning `catalog` (settled by `p0f-67-faster-card-cycle.f1-money-words`).
- The documents' tier wording (folded in that card's round 1, M1).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script) on 2026-12-31, 0 items fixed.

| AC | Evidence | Met |
|----|----------|-----|
| AC1 | `XHIGH_RE` gains buyers?, payers?, prepaid, repaid, refundable, debit(s/ed), checkout, purchas(e/es/ed/ing), balances?, spen(d/ds/t/ding), dollars?, paise, and from the module map and the app: currenc(y/ies), usd, inr, costs?, owed, settl(e/es/ed/ing/ement), tax(es), subscriptions?, cents?. `tests/pre-review.sh` (`MONEY_WORDS_M7`, 39 words, plus `credited`) checks each in a title, a module and a changed path (120 tests), and 11 near titles stay light (balanced, costume, taxonomy, currently, settlers, Spenser, Paisley, subscript, centered, debt, Owedge) | yes |
| AC2 | `pf-cat2` (module `src/modules/catalogue`, no `languages/` above it) and a changed `src/modules/catalogue/x.ts` print `REVIEW light`; `src/modules/catalog/x.ts` prints `REVIEW full (effort xhigh)`. Mutant `catalog[a-z]*` matches `src/modules/catalogue`, so those two tests fail on it | yes |
| AC3 | `credited` is in `MONEY_WORDS`: title, module and changed path all print `REVIEW full (effort xhigh)`. Mutant without `credited` matches none of them (`credits?` needs a non-letter after it), so they fail | yes |
| AC4 | Recorded below, Accepted false positives | yes |
| AC5 | Under /bin/bash 3.2: `tests/pre-review.sh` 502 ok, 0 failures (117 failures before the change, tests committed first in `a8ff5a79`); `tests/chain.sh` 195 ok, 0 failures; `tests/any-tool.sh` 158 ok, 0 failures | yes |

### Accepted false positives (AC4)

Both from round 1 finding 4, accepted: each only costs a full xhigh review where light would have done, never less review.

- `p6-f03-01-write-course-book.m2-gathered`: "quoted" (a writer language check, not a price).
- `p6-f12-04-theme-fonts-draw-every-character`: `₹` as a glyph, not an amount.

The new words add more of the same kind, found by running the old and new `XHIGH_RE` over the 650 titles in `board/done/`: 20 cards go from light to xhigh. Most are about money or AI cost (`cost`, `debit`, `balance`); the incidental ones are `settle` (p0f-03, p0f-05, a process word) and `checkout` (a git checkout: bug-worktree-stale-base, p0f-23, p0f-64). Accepted on the same terms.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: filed from `p0f-67-faster-card-cycle.f1-money-words` round 1, Lows 3-5 (coordinator).
- 2026-12-31 s-Prashants-MacBook-Pro-71328593: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-71328593: tests first (`a8ff5a79`), then `XHIGH_RE` widened; the three test files green under /bin/bash 3.2; the always-full module list is unchanged (only `catalog` pinned). To review.
- 2026-12-31 s-Prashants-MacBook-Pro-71328593: released to review/ (round 1). 
