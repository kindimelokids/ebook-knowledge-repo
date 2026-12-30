---
id: p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme
title: "Fix surviving findings: the page fit works on the approved course theme, from its own renders"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/generation, ebook-app/test/generation.test.ts]
depends_on: []
repo: ebook-app
severity: High
milestone: A
parent: p6-f03-10-attempt-makes-book
depth: 1
source: review of p6-f03-10-attempt-makes-book round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-1f155ad0
claimed_at: 2026-12-30T08:01:35+0530
branch: card/p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme
review_round: 1
review_lines: 1
---

# p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme — fix surviving finding: fit-on-the-real-theme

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

Highs 1-2 of `p6-f03-10-attempt-makes-book` round 2 (FAIL, 2026-12-30, a fresh `reviewer-code`, Opus 5.5 at `high`), and
Mediums 3-4 folded in by coordinator decision of 2026-12-30 (owner-delegated; a recorded exception to rule 6, because they
waste AI calls), unedited. The whole verdict is on the parent's `## Review`.

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 1 | High | src/modules/generation/fit.ts:11-21, attempt.ts:110-113 | On current master (trial merge onto b15f7f7, which brings f03-05b's approved course layout), the fit fails the card's own committed real-engine test and many realistic books. The first plan's figures (269 body words a page, 6 front pages, 3 pages a chapter, from the Chrome prototype) no longer match the theme. The plan also counts only body words, while `targetWords` and `countWords` cover the whole chapter: the sample chapter's intro, summary and extras are about 340 words. The first render lands 7 to 14 pages short, and the ×4 growth cap or the secant (finding 2) cannot recover. | Merged tree, real Typst: `real engine, AC1-AC2: N = 40 in 4 chapters first written with 568 words` fails with "the book has 38 pages after 3 renders, and must have 40 to 42; no chapter has a regeneration left". In my matrix on the merged tree, 95 of 115 books fit. The misses include a writer that writes exactly what it is asked, at the outline's own suggested chapter count: N=44 in 6 chapters gives 47 pages after 5 renders (37, 39, 51, 47, 47), and N=50 in 7 gives 53 (43, 45, 58, 53, 53). A writer 30% short at the suggested count: N=33 in 5 gives 37. A writer that writes 568 words first: N=36 and 38 in 4 chapters give 35 (22, 26, 35); 42 in 5 gives 41; 44 in 5 gives 42; 50 in 6 gives 49. On the branch's own theme, 103 of the same 115 fit. |
  | 2 | High | src/modules/generation/fit.ts:31-35, 42-53; test/generation.test.ts:381 (case removed in cac8952) | The synthetic test dropped in round 2 (N=34 ends at 37) is a real regression. Each chapter starts a new page, so per-chapter page rounding misleads the secant: a change of many words moves only a few pages, the next change doubles several chapters, and the book overshoots with no regenerations left. The test was deleted instead of fixed. | Branch's own theme, real Typst, N=34 in 4 chapters (round(34/7) is 5), each first written with 568 words, the same writer as the committed real matrix. Renders 27, 30, 37: "37 pages after 3 renders; no chapter has a regeneration left" (+2120 words gave +3 pages, read as 707 words a page). Round 1's code (2780aeb) fits the same input at 35 pages in 4 renders (27, 28, 33, 35). The same mechanism hits a writer that follows the plan but writes 30% short: N=48 in 5 gives 52 (37, 39, 54, 52); N=50 in 5 gives 54; N=58 in 6 gives 63; N=60 in 8 gives 64. |
  | 3 | Medium | src/modules/generation/attempt.ts:181-194 | An outline with more chapters than the book can hold uses up every regeneration and up to 6 renders, though the page count never moves. Failing is right (AC2); the cost is not. | Branch's theme, N=33 in 7 chapters (cap 7, suggested 5): renders 36, 36, 36, 36, 36, 36, with 14 chapter rewrites, each up to 3 AI calls (writer MORE_CALLS=2), before the page-fit failure. Same for N=27 in 6 and N=24 in 5. |
  | 4 | Medium | src/modules/generation/fit.ts:14-21 | The 150-word floor is "one section's words", but `targetWords` counts the whole chapter. The sample chapter's extras alone are 296 words, so a chapter asked for 150 always misses the writer's 20% tolerance. | N=24 in 7 chapters: every first write is asked for 150 words and comes back with about 350 or more. The writer asks again twice per chapter: 21 AI calls instead of 7, and the same misses every time. |

## Reproduction

```sh
# in the chain branch, with origin/master (b15f7f7 or later: f03-05b's approved course theme) merged in
RENDER_TYPST_PATH=<scratchpad typst-verify>/typst-x86_64-apple-darwin/typst RENDER_FONT_DIR=<scratch fonts> \
  node --import ./test/helpers/tsx-register.ts --test --test-name-pattern='real engine' test/generation.test.ts
# the reviewer's matrix harness: /private/tmp/claude-501/s/911132847170/scratchpad/p310r2/h/matrix.test.ts
```

Observed 2026-12-30 (reviewer): on the merged tree `N = 40 in 4 chapters first written with 568 words` fails ("38 pages after
3 renders ... no chapter has a regeneration left"); 95 of 115 matrix books fit (103 of 115 on the branch's own theme);
N=34 / 4 chapters / 568 words first ends at 37 pages after 3 renders.

## Acceptance criteria

Coordinator decisions of 2026-12-30 (owner-delegated, recommended option) are written into these criteria.

- [x] AC1 — The chain branch has current origin/master (b15f7f7 or later, f03-05b's approved course theme, the theme the
      owner's book uses) in it before any fit number is measured, and every fit number below is measured on it.
      `chain.sh --check-base` exits 0.
- [x] AC2 — (H1, H2) The fit does not depend on prototype constants: words a page and the pages no word changes are taken
      from the book's own renders; pages are modelled per chapter, as each chapter starts a new page, not by one book-wide
      secant; and the words counted are the ones `targetWords` and `countWords` count (intro, summary and extras
      included). An extra early render is acceptable (renders cost no AI money). The mechanism is the implementer's,
      justified in Pre-flight.
- [x] AC3 — The acceptance: a committed real-Typst matrix, skipped when Typst is absent, run on the merged theme. Writers:
      exact, 30% short, 30% over, and "568 words first"; chapter counts: the outline's suggested count and one fewer;
      N = 24, 28, 33, 34, 36, 40, 44, 48, 50, 60. **Every case fits within 6 renders.** The full matrix is recorded in
      Pre-flight.
- [x] AC4 — The N=34 / 4 chapters / 568-words-first case is restored as a named test (finding 2), and fits.
- [x] AC5 — (M3) An outline whose chapter count cannot fit N fails early, after at most 2 renders, with no futile rewrites;
      a test shows it on the finding's inputs (N=33 in 7 chapters).
- [x] AC6 — (M4) The first-write floor is in whole-chapter words (the words `countWords` counts, extras included), so a
      minimum chapter is not asked for again; a test shows no chapter asked again for being off a floor target.
- [x] AC7 — A regression check fails without the fix (the matrix and the named tests), and the full `npm test`, `tsc`
      and `build` pass.

## Files to load

  | Path | Why |
  |---|---|
  | `factory/agents/implementer.md` | role |
  | `factory/standards/split-code-cards.md` §Starting a chain card, §The base check, §Closing a chain card | chain rules |
  | `ebook-app/src/modules/generation/fit.ts`, `attempt.ts` | the defect |
  | `ebook-app/test/generation.test.ts` | the tests |
  | `projects/ebook-generator/board/done/p6-f03-10-attempt-makes-book.md` §Review, §Handoff log | the parent's verdicts and its choices |
  | `projects/ebook-generator/prototypes/page-fit/README.md` §AC2: the fit loop | the loop and its stop rule |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Round 2 Medium 5 and Low 6 → `p6-f03-10-attempt-makes-book.m1-gathered`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card and chain card) on 2026-12-30, 3 items fixed
  (three surviving mutants: the regeneration order, the half limit on a change, the floor a change set; each now has a test).
- Branch `card/p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme`, from the chain tip `origin/card/p6-f03-10-attempt-makes-book`
  (`2e7f911`). **AC1:** origin/master `b15f7f7` (f03-05b's approved theme) merged in at `4e33905`: a merge, not a rebase, as a rebase
  would rewrite the parent's pushed commits and fail the base check. `chain.sh --check-base`: `ok: HEAD holds every closed card of chain
  'p6-f03-10-attempt-makes-book'` (exit 0). Then tests `72fbc77` (failing: 15 of them on the parent's code, and both real M3 tests, "36
  pages after 6 renders"), code `d3079e5`, tests for three survivors `8fb6e5c`.
- **AC2, the mechanism (implementer's choice, owner-delegated):** measured first on the merged theme with real Typst: a chapter takes 4
  pages up to about 800 of the writer's words, then a page for every 525 to 625; equal chapters round their last pages together (5
  chapters of 2,000 and of 2,400 words are both 42 pages). So the fit (a) takes **words a page from the renders**: least squares of
  each render's page change on its word change, the theme's measured 580 counting as one 1-page change, a render moving the figure at
  most threefold; (b) takes **the pages no word changes from the last render**: each change is aimed from its page count at N+1, so no
  fixed-pages figure is used after the first render; (c) models **pages per chapter**: it moves chapters by **whole pages of words**
  (d x words a page), so a chapter moves by d pages wherever its last page ends, and gives the pages to the **fewest chapters**, at most 3
  pages each (more only when every chapter is needed), those with most regenerations left first, then the shortest (or longest to lose
  pages), then the last: a writer's bias is learnt from few chapters before their regenerations are spent; (d) counts **whole-chapter
  words** (`Written.words`, the writer's `countWords`) everywhere, the floor 490 included. The start figures (580, 6, 3.5 a chapter) only
  make the first plan; synthetic themes of 300, 400 and 800 words a page and 2 to 3 pages a chapter fit with all four writers (12 tests).
  The extra early render was not needed: no case took more than 4 renders.
- **AC3, the real-Typst matrix** (Typst 0.15.1 from the scratchpad, scratch font copies; placeholder pictures, m = max(7, 1 + n), cap
  12), committed in `test/generation.test.ts`, skipped without Typst. **80 of 80 fit, at most 4 renders**; pages of each render:
  | N | n | exact | 30% short | 30% over | 568 first |
  |---|---|---|---|---|---|
  | 24 | 3 | 25 | 22,24 | 28,26 | 19,26 |
  | 24 | 2 | 25 | 22,23,24 | 29,27,25 | 16,24 |
  | 28 | 4 | 27,31,29 | 26,27,31,28 | 32,29 | 23,30 |
  | 28 | 3 | 28 | 25,28 | 35,29 | 19,30 |
  | 33 | 5 | 32,34 | 31,32,36,34 | 37,35 | 26,35 |
  | 33 | 4 | 35 | 30,33 | 39,35 | 23,35 |
  | 34 | 5 | 37,35 | 32,33,36 | 37,36 | 26,36 |
  | 34 | 4 | 36 | 30,34 | 40,36 | 23,36 |
  | 36 | 5 | 37 | 32,36 | 42,38 | 26,38 |
  | 36 | 4 | 39,36 | 32,35,37 | 43,38 | 23,38 |
  | 40 | 6 | 43,41 | 37,40 | 43,42 | 31,41 |
  | 40 | 5 | 42 | 37,39,41 | 47,42 | 26,43,41 |
  | 44 | 6 | 43,45 | 37,44 | 49,46 | 31,45 |
  | 44 | 5 | 47,45 | 37,43,45 | 52,46 | 26,47,45 |
  | 48 | 7 | 50 | 43,48 | 57,49 | 36,49 |
  | 48 | 6 | 49 | 43,47,49 | 56,49 | 31,49 |
  | 50 | 7 | 50 | 43,50 | 57,52 | 36,51 |
  | 50 | 6 | 49,51 | 43,49,51 | 56,52 | 31,51 |
  | 60 | 9 | 63,60 | 53,61 | 72,61 | 44,62 |
  | 60 | 8 | 65,61 | 56,59,62 | 73,62 | 40,62 |
- **AC4:** `real engine, review round 2 finding 2: N = 34 in 4 chapters, each first written with 568 words, fits` (23, 36). On the merged
  theme the parent's code also fits it (the reviewer's merged run: 22, 26, 35), so it guards; the case dropped in `cac8952`,
  `[20, 400, 600, 34]`, is restored and fails on the parent's code.
- **AC5:** real engine, N = 33 in 7 chapters: fails after 1 render, no rewrite (writer exact: 36) and after 2 renders, 7 rewrites
  (30% over: 36, 36), "its 7 chapters are as short as they can be"; the parent's code: 6 renders. Synthetic (the fake has no
  contents growth, so N = 27 in 6): 1, 1 and 2 renders. Rule: too long with every chapter that can change last asked for 490: those that wrote more than 490 x 1.2 are asked
  once more; then it fails.
- **AC6:** first plan and floor in whole-chapter words; on the real writer (fake AI answering the 568-word sample chapter), N = 24 in 7
  chapters: 7 chapter calls, none asked again (the reviewer measured 21 on the parent's code; the test fails on it).
- **AC7:** real run of `test/generation.test.ts`: 138 of 138 pass (606 s). Mutants on fit.ts and attempt.ts: 15 run, 15 killed. Full
  `npm test`: 794 tests, 692 pass, 0 fail, 102 skipped (the real-engine tests without Typst), 406 s; then `tsc --noEmit` exit 0,
  then `npm run build` exit 0.
- `pre-review.sh` output:
  ```
  pre-review p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-03/p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme: all checks passed
  ```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`
- Round 1: pending — **not** a reviewer who graded either round of `p6-f03-10-attempt-makes-book`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: created by split.sh from p6-f03-10-attempt-makes-book round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: built test-first in `card/p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme`
  (origin/master merged in, not rebased: the base check needs the parent's commits); matrix 80/80 on the merged theme within 4
  renders; pushed, not merged (chain rule 1). Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to review/ (round 1). fit on the approved theme: real matrix 80/80 within 4 renders
