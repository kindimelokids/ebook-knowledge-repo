---
id: p6-f02-06-catalog-quote.m1-gathered
title: "Catalog tests that npm test runs: USD price, stored quote price, page-range ends, a maximum of 24, a not-positive price"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/catalog, ebook-app/test/catalog.test.ts]
depends_on: [p6-f02-06-catalog-quote]
milestone: side
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-30T15:08:04+0530
branch: card/p6-f02-06-catalog-quote.m1-gathered
review_round: 1
review_lines: 1
---

# p6-f02-06-catalog-quote.m1-gathered — Catalog tests that npm test runs

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the Medium and the two Lows of `p6-f02-06-catalog-quote` round 2 (PASS), findings 1-3, verbatim on that
card's §Review. The code is right today (the reviewer's probe); what is missing is `npm test` catching a later change,
because `tests/f02-quote` stays skipped by `tests/PENDING` until `p6-f02-09`, and `p6-f11-03`, `p6-f09-06` and
`p6-f05-11` all change `catalog` without depending on it.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium): three price behaviours are checked only by `tests/f02-quote`, which `npm test` skips until p6-f02-09: a USD quote carrying the USD price, `quoteById` keeping the stored price after a change (f02 AC16, map rule 5), and the top of the page range. Mutants N09 (`quote` reads `t.prices.INR`), N11 (`quoteById` returns the tier's current price) and N08 (`pages >= t.maxPages`) each pass the full `npm test`. The AC is that `test/catalog.test.ts` itself kills N08, N09 and N11: each of the three mutants fails `npm test` (`tests/f02-quote` untouched).
- [ ] AC2 — Finding 2 (Low): a maximum of exactly 24 pages is not tested. 23 refused is tested; 24 accepted is not. Mutant N06 (`maxPages <= MIN_PAGES` refused) passes `npm test` and `tests/f02-quote`.
- [ ] AC3 — Finding 3 (Low): `not-positive` is tested only for `maxPages`, never for a price. Mutant M05p (the check skipped for `prices.INR` and `prices.USD`) passes `npm test` and `tests/f02-quote`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-06-catalog-quote.md` §Review (round 2) | the verdict these rows come from, with the mutants' meaning |
| `ebook-app/src/modules/catalog/index.ts` | what the mutants change |
| `ebook-app/test/catalog.test.ts` | the tests to extend |

## Out of scope

- `tests/f02-quote` and `tests/PENDING`: untouched (`p6-f02-09` removes the line).
- A maximum above 300 (`p6-f11-03` AC2 owns it).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `test/catalog.test.ts:138` (USD and INR quote carry their own price; the tier maximum is quoted, one above refused), `:154` (`quoteById` equals the quote after `setTier` changes the tier to 90 pages, 7777 INR, 888 USD). Mutants applied one at a time to `src/modules/catalog/index.ts`, source restored by `git checkout` after each: N08 (`pages >= t.maxPages`) fails 2 tests; N09 (`t.prices.INR` in `quote`) fails the USD test; N11 (`quoteById` reads the tier's current price) fails the stored-price test | Met |
| AC2 | `test/catalog.test.ts:165` (`setTier` accepts maxPages 24, the tier reads back 24, a 24-page quote has range [24, 24]). Mutant N06 (`<= MIN_PAGES` refused) fails it | Met |
| AC3 | `test/catalog.test.ts:175` (0 and -5 for `prices.INR` and for `prices.USD` each give exactly `not-positive` for that field, nothing written). Mutant M05p (`not-positive` skipped for the two prices) fails it | Met |

Runs (head `2dc5ab3`, rebased on origin/master `f96ba0a`): `test/catalog.test.ts` 14 tests, 14 pass, 0 fail (was 10). `tsc --noEmit` 0. `npm run build` 0. `pre-review.sh`: PASS (a)-(e), "all checks passed". `tests/f02-quote`, `tests/PENDING` and `src/` untouched (diff is `test/catalog.test.ts`, +49 lines).

Full `npm test` could not be run as one command on this machine: load average 600-960 from about 15 parallel sessions. Evidence instead: the whole suite minus `test/explore.test.ts`, honouring `tests/PENDING`, in one run: 885 tests, 768 pass, 103 skipped (real-Typst and similar), 14 fail. The 14 were a cascade from a leaked `next dev` ("Another next dev server is already running") in `test/rendered-words.test.ts` and `test/server-helper.test.ts` plus `test/worker-entry.test.ts` AC4 (a 1 s SIGTERM race). Rerun alone: `rendered-words` and `server-helper` all pass; `worker-entry` AC4 passes. `test/explore.test.ts` printed every test as passing, then its process did not exit for 14+ minutes, twice (the same on 30 to 60 minute runs of other sessions). None of these touch catalog.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| - | - | - | No Critical, High, Medium or Low findings. | - |

Notes:
- Implementation card, test-only diff: `git diff f96ba0a..2dc5ab3` touches only `test/catalog.test.ts` (+49 lines, 4 tests). No failing-first commit, because the code was already right; the mutant kills are accepted as the evidence.
- `npx tsc --noEmit` exits 0. `test/catalog.test.ts` 14 of 14.
- Mutants, applied by hand: N06, N08, N09, N11 and M05p each fail at least one of the 4 new tests.
- Test quality: exact assertions; the USD test first asserts that the seed's INR and USD prices differ, so N09 cannot slip through. No skipped or `.only` tests, dead code or TODOs.
- Not verified: the author's full-suite run, `pre-review.sh` and `npm run build`.
````

Closure: Passed; no findings; merged at a99ea0b

## Handoff log

- 2026-12-29: written from `p6-f02-06-catalog-quote` round 2 PASS, findings 1-3. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: three tests added to `test/catalog.test.ts` (the code was already right, so they pass at once; each of N08, N09, N11, N06, M05p was applied by hand and failed a test). Branch `card/p6-f02-06-catalog-quote.m1-gathered`, head `2dc5ab3`, pushed. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). 
- 2026-12-30 coordinator: closed. Round 1 PASS. Merged `--no-ff` at `a99ea0b` with `npm ci --offline`, AI keys emptied, narrow merge suite (`tsc --noEmit` and `test/catalog.test.ts`, 14 of 14): coordinator 2026-12-30: narrow merge suite under host load.
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: released to done/. round 1 PASS
