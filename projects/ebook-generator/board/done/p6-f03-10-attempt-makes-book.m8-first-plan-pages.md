---
id: p6-f03-10-attempt-makes-book.m8-first-plan-pages
title: "The first plan's chapter pages match today's course theme, so the first render lands in N to N+2 more often"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/generation, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.m2-long-chapter-cuts, p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test]
milestone: A
repo: ebook-app
severity: Medium
source: found by the implementer of p6-f03-10-attempt-makes-book.m2-long-chapter-cuts, 2026-12-31 (its Pre-flight, residual risks)
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-31T09:12:25+0530
branch: card/p6-f03-10-attempt-makes-book.m8-first-plan-pages
review_round: 1
review_lines: 1
---

# p6-f03-10-attempt-makes-book.m8-first-plan-pages — The first plan's chapter pages match today's theme

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`firstPlan` in `ebook-app/src/modules/generation/fit.ts` asks each chapter for `((N+1) - (6 + 3.5n)) x 580 / n` words (`START`), figures
measured on the course theme before p6-f03-05b.m1 (`f7a11bf`) made chapters longer. On today's theme (measured 2026-12-31 by m2, Typst
0.15.1, a 6-chapter book):

| Chapter words | Pages |
|---|---|
| up to 640 | 4 |
| 650 to 1,150 | 5 |
| up to 1,550 | 6 |
| 1,600 | 7 |
| 1,700 to 2,100 | 8 |
| up to 2,600 | 9 |
| up to 3,100 | 10 |

A chapter is therefore 4.5 to 5 pages where `START.chapterPages` says 3.5. The first render overshoots N+1: N = 34 in 6 chapters (773
words each) renders 37 pages, aimed at 35; N = 38 in 7 renders 43; N = 42 in 8 renders 48; N = 46 in 9 (a writer 30% over) renders 53.
Each overshoot costs a fit change: chapter rewrites (AI writes) and a render.

The m2 card's 48-book sweep (N = 26, 30, 34, 38, 42, 46, 52, 58; the suggested chapter count +1 and +2; writers exact, +30%, -30%) is the
grid to measure on; its per-book first renders were not kept, so this card measures m2's head first.

## Acceptance criteria

- [x] AC1 — Done when, on the same grid on the real render (Typst 0.15.1 and the course fonts: the owner's setup, never downloaded),
  more books' first render lands in N to N+2 than at m2's head, and no book that fits at m2's head fails, with no more renders or rewrites
  in all. Measured by a committed real-Typst test or sweep, and the figures recorded in the card.
- [x] AC2 — The m1 and m2 tests of `test/generation.test.ts` pass; any figure a test pins that this card changes is named in the Pre-flight
  with its reason.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/generation/fit.ts` (`START`, `firstPlan`, `CHAPTER`) | the first plan and the theme's measured chapter |
| `ebook-app/test/generation.test.ts` §p6-f03-10-attempt-makes-book.m2-long-chapter-cuts | the measured table, `realAttempt`, the six books |
| `projects/ebook-generator/board/done/p6-f03-10-attempt-makes-book.m2-long-chapter-cuts.md` §Pre-flight | the sweep and its numbers |

## Out of scope

- The cut count (`canLose`, m2) and the fit's order of chapters.
- How rewrites run (m7, `p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test`, goes first: this card depends on it).
- Any module but `generation`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-31, 1 item fixed: the plan's
  7-page chapter (below). Diff: `src/modules/generation/fit.ts`, `src/modules/generation/attempt.ts` and `test/generation.test.ts`, all
  under `modules:`. `firstPlan` now returns a target a chapter (`number[]`, was one `number`); `generation/index.ts` does not re-export
  it and `attempt.ts` is its one caller: no public interface changes. `START.fixedPages` and `START.chapterPages` are gone with their
  only user; `START.wordsPerPage` (580, the fit's prior words a page) is unchanged. No dependency, no TODO, no dead code;
  `tests/PENDING` names no m8 card; `npx tsc --noEmit` exits 0.
  Failing first: at `2db3b6e` (tests only, on master `2984c20`) the two m8 unit tests failed (`firstPlan` returned a number) and so did
  `tsc`. At `1a6cbd6` (test only) the third failed: N = 33 in 4 was planned at 37 pages, the plan's 1,705 words for 7 pages being 8.
  Full suite: CI run https://github.com/kindimelokids/ebook-app/actions/runs/52903668816 on `16700b8`: Success (tsc, `npm test` tests
  1446, pass 1308, fail 0, skipped 138, build). Real engine: Typst 0.15.1 and the English theme fonts (`Charter.ttc`, `Avenir Next.ttc`)
  already in the session scratchpad; nothing was downloaded; AI keys emptied, fake writer and placeholder pictures only.
  `test/generation.test.ts --test-name-pattern "real engine"` at `16700b8`: 91 tests, 91 pass (the m1 real fit matrix and its 3 others,
  83; m2's 7; m8's grid, 1).

**What changed.** `firstPlan(N, n)`: N+1 less the theme's front and back matter (`fixedPages`: 7 up to 6 chapters, a page more for each
3 chapters past 6), split into whole chapter pages as evenly as they divide, the pages over to the last chapters; a chapter of 4 pages
is asked for the least words (490: a writer 30% over, 637, stays on 4), 5 for 895, 6 for 1,335, 7 for 1,625, 8 for 1,900, 9 for 2,400,
10 for 2,900, then 500 a page. `attempt.ts` writes each chapter's first draft with its own target.

**Measured on 2026-12-31 (real render, `realPages`).** Front and back matter, books of n chapters of W words (pages - n x the chapter's
pages):

| n | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|---|
| W = 490 (4 pages) | 6 | 6 | 6 | 8 | 8 | 8 | 8 | 8 | 8 |
| W = 880 (5 pages) | 7 | 7 | 7 | 8 | 8 | 8 | 9 | 9 | 9 |
| W = 1,335 (6 pages) | 7 | 7 | 7 | 8 | 8 | 9 | 9 | 9 | 9 |

`fixedPages` follows the 880 row. A 6-chapter book, 5 chapters of 490 words and one of W (any of chapters 1, 3, 6): 30 pages at 490,
32 at 1,550, 33 at 1,625, 34 at 1,705 and at 2,075. So 1,705 words, the middle of `CHAPTER`'s 7 pages, is 8: 7 to 10 pages take m2's
measured middles instead (`MIDDLE_WORDS`).

**AC1: met.** m2's 48-book grid (N = 26, 30, 34, 38, 42, 46, 52, 58; round(N/7) +1 and +2 chapters; writers exact, +30%, -30%), on the
real render, committed as `real engine, m8 AC1: on the 48-book grid ...` with m2's head pinned as `GRID_AT_M2` (run at `2984c20`'s src):

| | First render in N..N+2 | Books that fit | Renders | Rewrites |
|---|---|---|---|---|
| m2's head `2984c20` | 18 | 45 | 77 | 106 |
| This card `16700b8` | 30 | 45 | 67 | 46 |
| - writer exact | 8 -> 15 | 15 -> 15 | 23 -> 16 | 20 -> 0 |
| - writer +30% | 3 -> 12 | 15 -> 15 | 29 -> 21 | 73 -> 15 |
| - writer -30% | 7 -> 3 | 15 -> 15 | 25 -> 30 | 13 -> 31 |

- Every book that fit at m2's head fits (the 3 that do not, in both, are N = 26 in 6 chapters: 6 chapters of 4 pages and 6 fixed pages
  are 30). The m8 grid figures are the same at `3d9374e` and `16700b8` (two runs, same 48 rows): the grid's plans are all 4 to 6 pages.
- The exact writer's first render lands on all 15 books it can, with no rewrite: N+1 on 11; N on 2 (N = 26 in 5, 30 in 6: chapters of
  490 words, whose fixed pages are 6, not 7); N+2 on 2 (N = 34 in 7, whose 7 chapters of 4 pages are 36 at least; N = 58 in 9, whose
  6-page chapters make 9 fixed pages, not 8).
- The -30% writer is worse: the plan aims at N+1, so a writer 30% short first renders under N (N = 58 in 10: 48 pages). At m2's head
  the plan overshot N+1 (the exact writer: 37 pages for N = 34 in 6, 48 for 42 in 8, 63 for 58 in 9), which met the writer's 30% by
  chance. In all, fewer renders and rewrites, as AC1
  asks. The writer's bias at its first write is not knowable to the plan (AC7 of m1: it is not learnt, on purpose).
- Unit tests on CI: `m8 AC1: the first plan sets the chapters on whole pages ...` (each grid book n chapters can hold is planned at
  N+1 on m2's measured chapter table and the fixed pages above), `m8 AC1: N = 34 in 6 ...` (pins `[490, 490, 895, 895, 895, 895]` and
  N = 52 in 8), `m8 AC1: the real fit matrix's books of 4 chapters or more ...` (7 and 8 pages a chapter, N = 36 in 4 pinned).

**AC2: met.** The m1 and m2 tests of `test/generation.test.ts` pass, on CI and on the real render (91 of 91 above). Figures this card
changes, each with its reason:
- `AC1: an attempt writes the outline ...` (`:207`): the first writes' target 1,643 -> 1,335 (25 - 7 = 18 pages, 6 a chapter).
- `AC2: a change moves as few chapters ...` (`:366`): the first plan 1,643 -> 1,335; the targets keep their +3, +2, +2 pages of 580.
- `AC2: a fit change that leaves the page count unchanged ...` (`:406`): the plan is `[895, 895, 1335, 1335]`, so the changes take the
  shorter chapters 2 then 1, not 4 then 3: `[[1, 895 + 2 x 580], [0, 895 + 2 x 1740]]`. The words-a-page figures tested are unchanged.
- `AC2: N = ... lands in N to N+2 from the first plan` (`:420`): each first write asks for its own chapter's plan; the 3 books still land.
- `AC6: a change that loses pages never rewrites a chapter of 800 words or fewer` (`:1004`): the finding's input was the old plan's
  773 words a chapter, which the new plan no longer asks (it lands on this theme: no cut to test). The writer now writes 773 at each
  first write; `assert.equal(plan(34, 6), 773)` is gone. The cut assertions are unchanged.
- `AC7: a one-chapter book of N = 50 ...` (`:1040`): likewise the first write is the finding's (30% over 24,070) and the first ask
  is pinned at the new plan's 19,900; renders 66, 62, 53 and the later asks 22,591, 18,464 are unchanged.
- m2 `real engine, m2 AC1: N = 58 in 10 chapters, a writer that writes 30% short` (`:1557`): 1 -> 3 renders (48, 62, 60; base
  `20cd46d` on the old theme: 4), and the rewrites bound is now the pages the first render is off N+1 (`Math.abs`), not over it: 5
  rewrites for 11 pages under. The test name says "off" for "over"; the other five books keep their bounds and pass.
- The test helper `plan` (the old formula) is gone: tests call `fit.firstPlan`.

**Residual risks.**
- Measured with the test writer's chapters (`chapterOf`) in English; the Hindi fonts are not on this Mac.
- A writer that writes short at its first write now starts under N more often (-30%: 3 of 15 land, 7 at m2's head).
- `fixedPages` is one page off for some books (490-word chapters: 6 up to 6 chapters; 1,335-word chapters at 9: 9): a first render then
  lands at N or N+2, still in N..N+2 for a writer that writes what it is asked.
- Past 10 pages a chapter (500 words a page) is not measured, and the theme cards still in todo (p6-f03-05b m2, m3) may move every
  figure: the unit tests pin the theme's figures, and the real grid test then fails and says by how much.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-10-attempt-makes-book.m8-first-plan-pages at `16700b8` (base `426a91a`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 52 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 15 file(s), 15 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/generation.test.ts:1557` real engine, m2 AC1: N = ${pages} in ${chapters} chapters, a writer that ${writer}, fits in ${renders} renders at most, a rewrite a page off N+1 at most (pass, 3aeccb7); `test/generation.test.ts:1579` m8 AC1: the first plan sets the chapters on whole pages of the course theme, so each book of the grid that n chapters can hold is planned at N+1 (pass, 2db3b6e); `test/generation.test.ts:1592` m8 AC1: N = 34 in 6 chapters is planned as 2 chapters of 4 pages and 4 of 5, each in the middle of the words the theme sets on them (pass, 2db3b6e); `test/generation.test.ts:1599` m8 AC1: the real fit matrix's books of 4 chapters or more, at fewer chapters than the grid's, are planned at N+1 too: 7 and 8 pages a chapter (pass, 1a6cbd6); `test/generation.test.ts:1634` real engine, m8 AC1: on the 48-book grid, more first renders land in N to N+2 than at m2's head, no book that fit there fails, no more renders or rewrites in all (pass, 2db3b6e) | yes |
  | AC2 | `test/generation.test.ts` on CI, run 52903668816 at `16700b8` (pass 1308, fail 0), and `--test-name-pattern "real engine"` at `16700b8` on Typst 0.15.1 (91 of 91: m1's 83, m2's 7, m8's 1); the figures this card changes are listed above with their reasons | yes |

  ```
  pre-review p6-f03-10-attempt-makes-book.m8-first-plan-pages: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-39/p6-f03-10-attempt-makes-book.m8-first-plan-pages
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (2db3b6e) precedes the first commit that touches src/ (d815d51)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 15 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  REVIEW light (effort medium): 52 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f03-10-attempt-makes-book.m8-first-plan-pages: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app src/modules/generation/fit.ts `MIDDLE_WORDS` (the 1,625 / 1,900 / 2,400 / 2,900 entries); test/generation.test.ts:1599 | The words planned for chapters of 7 to 10 pages are one page short on the real render. The Pre-flight's probe put one long chapter among 490-word chapters, and that book's contents grew by a page, which was counted as a page of the chapter (30 pages at 490 words → 33 at 1,625). I rendered books whose chapters all have the same length (Typst 0.15.1): 4, 6, 7 and 13 chapters of 1,625 words give 6 pages a chapter, not 7. 1,550, 1,600 and 1,650 also give 6. 1,705 and 1,900 both give 7, so 1,900 is 7 pages, not 8. The unit test at :1599 pins `firstPlan(36, 4) = [1625, 1625, 1900, 1900]` as N+1, and the one mutant that sets 1,625 to 1,705 fails only that test. The AC1 grid never plans a chapter of 7 pages or more, so nothing on the real render checks these four entries. | At the chapter count the outline prompt suggests (`round(N/7)`), a writer that writes exactly what it is asked renders its first book under N. N = 36 in 4: 34 pages. N = 58 in 8: 57 (aimed at 59). N = 100 in 14: 95. N = 120 in 17: 114. N = 300 in 43: 281. Each costs an extra render and 1 to 2 rewrites. On these same books m8 still beats m2's head (2984c20), so this is not a regression. |
| 2 | Medium | ebook-app src/modules/generation/attempt.ts:124 | Nothing tests that each chapter's `aims` starts at its own plan. A mutant that starts every chapter's aim at chapter 0's plan (`aims = planned.map(() => planned[0])`) passes generation, generation-one-attempt and generation-rewrite. | When a check asks for a chapter to be rewritten, it uses `aims[c]`. Under the mutant, in N = 52 in 8 (`[895×3, 1335×5]`), a rewrite of chapter 7 would ask for 895 words instead of 1,335, which loses a page. The too-long guard at :266 (`aims <= 490`) would also misfire when chapter 0 is planned at 490. No failure scenario identified on today's code. |
| 3 | Low | ebook-app src/modules/generation/fit.ts `fixedPages` | The front and back matter was measured only for 4 to 12 chapters. Premium books allow up to 45. | With 880-word chapters (rendered): right for 1 to 4, 9, 10, 12, 13, 15, 16, 18, 24 and 30 chapters, and one page short at 21, 36 and 45. With 1,335-word chapters: one page short from 13 chapters on. With 490-word chapters: one page too many at 13 and 18 chapters, two at 30. These errors are mostly within the N to N+2 margin. |

Notes:
- High effort, full checklist; light tier (52 lines); not a chain card; no PENDING line.
- tsc clean; generation tests without the engine 151 pass, 0 fail; real engine m2/m8 8 of 8 pass; the grid reproduces the card's 48 rows exactly.
- 12 books outside the grid at the suggested chapter count: renders 31 → 20, rewrites 36 → 13 versus m2's head.
- Loosening the m2 pin is legitimate. Real writers run long: p4-08 units.csv, 99 chapters, median 1.16 of the words asked; the app re-asks outside ±20%. The 30%-short loss is not High.
- Front-matter model holds within one page from 1 to 45 chapters at 880 words; drifts with chapter length (finding 3).
- Mutants: 11 of 12 killed; the survivor is finding 2.
````

  Folded (coordinator exception to rule 6, 2026-12-31): Medium 2, test only, app `acc1743`: `m8 round 1, Medium 2: a check's rewrite
  asks each chapter for its own first plan` (N = 52 in 8: a rewrite of chapter 8 asks 1,335, of chapter 1 895). The mutant
  `aims = planned.map(() => planned[0])` fails it (run 2026-12-31, then reverted); src unchanged. Medium 1 and Low 3 go to the follow-up
  `p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words` (todo/).

- Closure: Passed (round 1 `VERDICT: PASS`; Medium 2 folded as a test, Medium 1 and Low 3 to the follow-up
  `p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words`), 2027-01-01. Merged by `merge-card.sh` as `6053688` on the
  app's master (coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53058184261
  on the merge commit, and run https://github.com/kindimelokids/ebook-app/actions/runs/52958865013 on the branch head `bc1ca82`; the
  narrow suite was `test/generation.test.ts`, 87 pass, 0 fail, 91 skipped without the real Typst).

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: filed from `p6-f03-10-attempt-makes-book.m2-long-chapter-cuts` (residual risk in its
  Pre-flight) by coordinator decision of 2026-12-31. Depends on m7 so that m7, next on `generation`, is not held up. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: pre-review at `16700b8`: OK, all checks passed; the card's tests 15 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 1). app head 16700b8, CI run 52903668816 Success; tier light
- 2027-01-01 s-Prashants-MacBook-Pro-c24486af: round 1 PASS; Medium 2 folded (app `acc1743`, test only; the mutant `aims = planned.map(() => planned[0])` fails it); follow-up `p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words` filed in todo/. origin/master merged into the branch (`bc1ca82`, CI run 52958865013 Success). merge-card.sh: 3 attempts failed before any merge was pushed, all on the local pre-check, whose Postgres did not come up (this Mac slept on battery and its clock jumped past the 90 s start deadline); the 4th, under `caffeinate -i`, merged as `6053688` (merge commit CI run 53058184261 Success); closed done.
- 2027-01-01 s-Prashants-MacBook-Pro-c24486af: released to done/. round 1 PASS; M2 folded; 1 follow-up
