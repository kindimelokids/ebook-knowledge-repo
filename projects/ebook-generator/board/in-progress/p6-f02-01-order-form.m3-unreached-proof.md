---
id: p6-f02-01-order-form.m3-unreached-proof
title: "Rendered check: an unreached conditional names a test that reads its words, and the draws cache survives mutual recursion"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/helpers/conditionals.ts, ebook-app/test/conditionals.test.ts, ebook-app/src/modules/orders/conditionals.known.ts]
depends_on: [p6-f02-01-order-form.m2-gathered]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-999d211c
claimed_at: 2026-12-31T02:44:57+0530
branch: card/p6-f02-01-order-form.m3-unreached-proof
created: 2026-12-31
---

# p6-f02-01-order-form.m3-unreached-proof — An unreached conditional's reason is proof, and the draws cache is sound

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f02-01-order-form.m2-gathered` (PASS, round 1, 2026-12-31): its findings 1 (Medium) and 2 (Low), copied word for
word below. An `unreached` entry must carry a proof, not only a sentence, so it cannot silence a conditional the way R2-2 could; and
`draws` must not keep a wrong `false` for a function visited in the middle of a cycle.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/helpers/conditionals.ts:24, 402-404; test/rendered-words.test.ts:172, 210-212; test/conditionals.test.ts:140 | The `unreached` mark brings back the hole that R2-2 / AC2 was meant to close ("a listed conditional is proved reached"). An entry with `unreached` is dropped from the must-be-seen check. The only guard is that the reason is at least 40 characters long. Nothing checks that the test the reason names exists, or that it reads the words on a page. The card's own test at :140 accepts a reason that cites `test/x.test.ts`, which does not exist. The other guard (fail if the words are seen after all) only works for a conditional the drive can reach. | I tested this on a scratch copy. I added `const quoteError = Number(form.pages) > 100000;` and `{quoteError && <Notice title={t('form.error.tier.notForSale', lang)}>Could not price your book, try again later</Notice>}` to `order-form.tsx`. I listed it in `orders/conditionals.known.ts` with `reaches: ['form.error.tier.notForSale']` and `unreached: 'only a quote the server refuses gets this; test/nope.test.ts reads its words'`. `conditionals.test.ts` passed 8/8. `test/nope.test.ts` does not exist. The drive cannot reach >99999 pages (the card's own explore "Limits" test asserts this), so the rendered check never reads the English body either. This is R2-2's failure again, plus one sentence. I rated it Medium to match R2-2's own rating. If the orchestrator holds AC2's wording "proved reached" to the letter, it could be High (see Notes). |
| 2 | Low | test/helpers/conditionals.ts:226-247 (`drawsCache`) | `draws` caches `false` before it computes. With mutual recursion, an inner function that is visited mid-cycle keeps `false` for good, even when it draws through the outer function. | Function A calls B and then returns JSX; B calls A. `{c && B()}` is not found. No current screen does this, so it is hypothetical. |

## Acceptance criteria

- [ ] AC1 — Finding 1: `listProblems` fails an `unreached` entry whose reason names no test file, names one that does not exist under
  the app repo, or names one that does not read the words of each of the entry's `reaches` keys (by key, or by its words). The
  reviewer's probe (`quoteError`, `test/nope.test.ts`) fails `test/conditionals.test.ts`; the two current entries (`problem-words.ts`
  `not-offered`, `not-for-sale`) pass, with a test that reads their words.
- [ ] AC2 — Finding 2: `draws` gives the same answer whatever order a cycle of functions is visited in: with A calling B then returning
  JSX and B calling A, `{c && B()}` is found.
- [ ] AC3 — Mutants prove both: each check is reverted alone in a scratch copy and the new test that covers it fails; the runs are
  recorded on the card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-01-order-form.m2-gathered.md` §Review round 1, §AC evidence | the findings and the `unreached` design |
| `ebook-app/test/helpers/conditionals.ts` | `listProblems`, `draws` |
| `ebook-app/test/conditionals.test.ts` | the fixtures |
| `ebook-app/src/modules/orders/conditionals.known.ts` | the two `unreached` entries, to repoint their reasons at the new words test |

## Out of scope

- A complete state explorer; the drive (`explore.ts`) is unchanged.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer of `p6-f02-01-order-form.m2-gathered`, at the coordinator's request): seeded at that card's closure from its round 1 findings 1 and 2. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c (implementer): STOPPED before any code, scope discovery. AC1 says the two current `unreached` entries (`orders/conditionals.known.ts`, `not-offered` and `not-for-sale`) must pass the new check "with a test that reads their words". They name `test/languages.test.ts`, which holds neither key (`form.error.language.notOffered`, `form.error.tier.notForSale`) nor their English or Hindi words (it only walks the whole catalogue for Devanagari). No other test reads those two words either (`orders-form.test.ts` reads `form.error.author` and the page-count messages only). So a strict AC1 turns `test/conditionals.test.ts` line 8 (the real lists) red unless an entry's reason is repointed at a test that reads the words. That file, `ebook-app/src/modules/orders/conditionals.known.ts`, is not in the card's `modules`. Re-cut needs: add `ebook-app/src/modules/orders/conditionals.known.ts` to `modules` and `Files to load`; the new test that reads the two messages (`problemText({field:'language',reason:'not-offered'}, lang)` and `{field:'tier',reason:'not-for-sale'}` against `t(...)`, en and hi) goes in `test/conditionals.test.ts` (declared), and both entries' reasons then name `test/conditionals.test.ts`. The worktree was created and removed with nothing committed. Released to todo.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: released to todo/. scope: needs src/modules/orders/conditionals.known.ts (undeclared); see handoff log
- 2026-12-31 coordinator: re-cut per the stop above (owner-delegated 2026-12-31: recommended option). Added `ebook-app/src/modules/orders/conditionals.known.ts` to `modules` and Files to load; the new en/hi words test for the two messages goes in `test/conditionals.test.ts` and both reasons name it. No clash: no open card holds that file.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: claimed.
