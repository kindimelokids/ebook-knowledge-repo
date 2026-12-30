---
id: p6-f02-06-catalog-quote.m1-gathered
title: "Catalog tests that npm test runs: USD price, stored quote price, page-range ends, a maximum of 24, a not-positive price"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/catalog, ebook-app/test/catalog.test.ts]
depends_on: [p6-f02-06-catalog-quote]
milestone: side
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-30T15:08:04+0530
branch: card/p6-f02-06-catalog-quote.m1-gathered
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: pending

## Handoff log

- 2026-12-29: written from `p6-f02-06-catalog-quote` round 2 PASS, findings 1-3. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: claimed.
