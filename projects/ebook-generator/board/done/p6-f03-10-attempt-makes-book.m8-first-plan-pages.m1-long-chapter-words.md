---
id: p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words
title: "The first plan asks a chapter of 7 to 10 pages for the words that set it on that many pages, and counts the front matter past 12 chapters"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/generation/fit.ts, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.m8-first-plan-pages]
milestone: C
repo: ebook-app
severity: Medium
source: review round 1 of p6-f03-10-attempt-makes-book.m8-first-plan-pages, 2026-12-31 (Medium 1, Low 3)
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2027-01-01T23:45:31+0530
branch: card/p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words
review_round: 1
review_lines: 1
---

# p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words — Long chapters' planned words, and the front matter past 12 chapters

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Findings](#findings)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Re-measure `MIDDLE_WORDS`'s entries for 7 to 10 pages (`ebook-app/src/modules/generation/fit.ts`) on books whose chapters are all the
same length, and change the unit test at `test/generation.test.ts:1599` (`firstPlan(36, 4)`) to match. Add a real-engine check at the
suggested chapter count (N = 36 in 4, N = 58 in 8). Measure `fixedPages` past 12 chapters (up to 45, the premium cap) and correct it
where it is off by more than the N to N+2 margin allows.

## Acceptance criteria

- [x] AC1 — Done when `MIDDLE_WORDS` for 7 to 10 pages comes from books of n equal chapters on the real render (Typst 0.15.1, the course
  fonts: the owner's setup, never downloaded), the figures recorded in the card, and the test at :1599 pins the new figures.
- [x] AC2 — Done when a committed real-engine test shows N = 36 in 4 and N = 58 in 8, a writer that writes what it is asked, first render
  in N to N+2.
- [x] AC3 — Done when `fixedPages` is measured for 13 to 45 chapters (chapters of 490, 880 and 1,335 words), the figures recorded in the
  card, and `fixedPages` is within a page of them; m8's 48-book grid test still passes.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/generation/fit.ts` (`fixedPages`, `MIDDLE_WORDS`, `firstPlan`) | the figures to measure again |
| `ebook-app/test/generation.test.ts` §p6-f03-10-attempt-makes-book.m8-first-plan-pages | the theme tables, `realPages`, `realAttempt`, the grid |
| `projects/ebook-generator/board/done/p6-f03-10-attempt-makes-book.m8-first-plan-pages.md` §Pre-flight, §Review | the measures and the findings |

## Out of scope

- The 4-, 5- and 6-page entries (490, 895, 1,335), measured on m8's grid.
- The fit's changes after the first render (`wordTargets`, `canLose`, `wordsPerPage`), and any module but `generation`.

## Findings

Pasted verbatim from the round 1 verdict of `p6-f03-10-attempt-makes-book.m8-first-plan-pages`:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app src/modules/generation/fit.ts `MIDDLE_WORDS` (the 1,625 / 1,900 / 2,400 / 2,900 entries); test/generation.test.ts:1599 | The words planned for chapters of 7 to 10 pages are one page short on the real render. The Pre-flight's probe put one long chapter among 490-word chapters, and that book's contents grew by a page, which was counted as a page of the chapter (30 pages at 490 words → 33 at 1,625). I rendered books whose chapters all have the same length (Typst 0.15.1): 4, 6, 7 and 13 chapters of 1,625 words give 6 pages a chapter, not 7. 1,550, 1,600 and 1,650 also give 6. 1,705 and 1,900 both give 7, so 1,900 is 7 pages, not 8. The unit test at :1599 pins `firstPlan(36, 4) = [1625, 1625, 1900, 1900]` as N+1, and the one mutant that sets 1,625 to 1,705 fails only that test. The AC1 grid never plans a chapter of 7 pages or more, so nothing on the real render checks these four entries. | At the chapter count the outline prompt suggests (`round(N/7)`), a writer that writes exactly what it is asked renders its first book under N. N = 36 in 4: 34 pages. N = 58 in 8: 57 (aimed at 59). N = 100 in 14: 95. N = 120 in 17: 114. N = 300 in 43: 281. Each costs an extra render and 1 to 2 rewrites. On these same books m8 still beats m2's head (2984c20), so this is not a regression. |
| 3 | Low | ebook-app src/modules/generation/fit.ts `fixedPages` | The front and back matter was measured only for 4 to 12 chapters. Premium books allow up to 45. | With 880-word chapters (rendered): right for 1 to 4, 9, 10, 12, 13, 15, 16, 18, 24 and 30 chapters, and one page short at 21, 36 and 45. With 1,335-word chapters: one page short from 13 chapters on. With 490-word chapters: one page too many at 13 and 18 chapters, two at 30. These errors are mostly within the N to N+2 margin. |

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2027-01-02, 1 item fixed: the 7 to 10
  pages unit test checked its own figures against the measured ranges, not `firstPlan`'s (the 7- and 8-page mutants were then killed by
  one test only); it now reads `firstPlan`.
  Diff: `src/modules/generation/fit.ts` and `test/generation.test.ts`, both under `modules:`. `fixedPages` is now exported from `fit.ts`
  (for the AC3 test) and takes the chapters' pages as a second argument; `generation/index.ts` re-exports neither it nor `firstPlan`
  (no public interface changes; the module map names neither). No dependency, no TODO, no dead code; `tests/PENDING` names no m8 card;
  `npx tsc --noEmit` exits 0. No todo card depends on this one or names `firstPlan`/`fixedPages`.
  Failing first: at `9aa8d88` and `1e23bc8` (tests only, on master `6053688`) the unit tests failed (`firstPlan(36, 4)` was
  `[1625, 1625, 1900, 1900]`; `fit.fixedPages` was not exported) and, on the real render, N = 36 in 4 first rendered **34** pages and
  N = 58 in 8 **57** (the reviewer's figures), both under N.
  Full suite: CI run https://github.com/kindimelokids/ebook-app/actions/runs/53193272899 on `387ed77`: Success (tsc, `npm test` tests
  1492, pass 1343, fail 0, skipped 149, build). Real engine: Typst 0.15.1 from the session scratchpad and the course fonts (`Charter.ttc`,
  `Avenir Next.ttc`, with links to the system's Georgia, Kohinoor and Devanagari Sangam MN) in a scratch folder; nothing downloaded; AI
  keys emptied, fake writer and placeholder pictures only; one book at a time. `test/generation.test.ts --test-name-pattern "real engine"`
  at `5b62904` (src as at `387ed77` but for the no-op guard removed at `2c89c00`): **94 tests, 94 pass** (m1's 83, m2's 7, m8's grid, the
  3 of this card); this card's 3 again at `387ed77`: 3 pass. Base: app master `6053688`; master has moved since (`cb63c4d`) with no
  change under `generation`, `layout`, `render` or the test's helpers.

**How it was measured.** `realPages` (the test's own writer, `chapterOf`, and placeholder pictures) on books of n chapters all written
with the same words, the PDF kept and its outline read: each chapter's pages are the pages between its start and the next chapter's
(the last one's, to the answer key), and the front and back matter is the book's pages less n x the chapters' pages (the most common
count; a book of fewer than 6 chapters has m = max(7, 1 + n) pictures, the extra ones in its first chapters, whose page is counted as
front and back matter). Chapters were uniform in every book of 4 chapters or more but the pictures' page.

**AC1: met.** Chapter pages by words, books of 6 chapters (1,400 to 3,400 by 50 words) and of 4, 7 and 13 (1,650 to 3,925 at each edge
and middle), and 3,750 to 3,850 in 6: 6 pages up to 1,650 (1,550, 1,600, 1,625 and 1,650 are all 6); **7 from 1,700 to 2,150**; **8 from
2,200 to 2,650**; **9 from 2,700 to 3,150**; **10 from 3,200 to 3,750**; 11 from 3,800 (3,925 is 11). The same in 4, 6, 7 and 13
chapters. So `MIDDLE_WORDS` for 7 to 10 is **1,625 / 1,900 / 2,400 / 2,900 -> 1,925 / 2,425 / 2,925 / 3,475** (the middle of each range);
500 words a page past 10 is kept (3,975 for 11, inside 3,800 up). m2's 8 at 1,700 and 7 at 1,600 were its mixed book's contents page.
`test/generation.test.ts:1613` pins `firstPlan(36, 4) = [1925, 1925, 2425, 2425]`; `:1624` pins 9, 10 and 11 pages and checks each
of 7 to 10 is the middle of the measured range. Real render (`:1694`), 6 chapters planned at p pages each: N = 49 at 1,925 words: 49
pages; N = 55 at 2,425: 56; N = 61 at 2,925: 62; N = 67 at 3,475: 68 (before: 1,625 words were 6 pages, so N = 49 would have been 43).

**AC2: met.** `:1707`, a writer that writes what it is asked, real render: **N = 36 in 4: first render 34 -> 37** (plan `[1925, 1925, 2425,
2425]`, 1 render); **N = 58 in 8: 57 -> 60** (plan 5 x 1,335 and 3 x 1,925, 1 render). Outside the test, the reviewer's other books at
round(N/7), first render only: N = 100 in 14: 95 -> **101**; N = 120 in 17: 114 -> **121**; N = 300 in 43: 281 -> **302**.

**AC3: met.** The front and back matter (pages), measured, n = 13 to 45:

| n | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 | 26 | 27 | 28 | 29 | 30 | 31 | 32 | 33 | 34 | 35 | 36 | 37 | 38 | 39 | 40 | 41 | 42 | 43 | 44 | 45 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 490 words (4 pages) | 9 | 9 | 10 | 10 | 10 | 10 | 11 | 11 | 11 | 11 | 12 | 12 | 13 | 13 | 13 | 13 | 13 | 13 | 15 | 15 | 15 | 15 | 15 | 15 | 16 | 16 | 17 | 17 | 17 | 17 | 18 | 18 | 18 |
| 880 words (5 pages) | 10 | 10 | 10 | 11 | 11 | 11 | 12 | 12 | 13 | 13 | 13 | 13 | 14 | 15 | 15 | 15 | 15 | 15 | 17 | 17 | 17 | 17 | 17 | 18 | 19 | 19 | 19 | 19 | 19 | 20 | 21 | 21 | 21 |
| 1,335 words (6 pages) | 11 | 11 | 11 | 11 | 11 | 12 | 13 | 13 | 13 | 14 | 14 | 14 | 15 | 15 | 16 | 16 | 16 | 16 | 18 | 18 | 18 | 18 | 18 | 19 | 20 | 20 | 20 | 21 | 21 | 21 | 22 | 22 | 23 |

And n = 1 to 12: 490: 6 x6, then 8 x6; 880: 7 x6, 8 x3, 9 x3; 1,335: 7 x6, 8, 8, 9 x4; and 1 to 13 of 7 to 10 pages (1,925, 2,425,
2,925 and 3,425 words; the 10-page row was measured at 3,425, the 10-page middle later set at 3,475, both 10 pages): all in the test's `FIXED_MEASURED` (`test/generation.test.ts:1720`). At 45 chapters the rows are 18, 21 and 23: no
count of chapters alone is within a page of all three, so `fixedPages` now takes the chapters' pages too:
`max(7, ceil(4.6 + (3 x chapters + chapter pages) / 23))`, and `firstPlan` gives the chapters the most pages that N+1 holds with the
front and back matter they make (N where one page more makes that matter a page longer: 44 in 6). Against all 187 measures (counted -
measured): **m8's count: -3 once, -2 26 times, -1 54, 0 65, +1 26, +2 15** (13 to 45 only: 29 off by 2 or 3); **this card's: -1 22, 0 136,
+1 29**, none off by 2. The m8 grid (`:1672`, real render, at `5b62904`): landed 18 -> 30, fit 45 -> 45, renders 77 -> 67, rewrites
106 -> 46: the same as at m8's head. The `AC7: a one-chapter book of N = 50` unit test's first ask moves 19,900 -> 20,475 (3,475 for 10
pages, 500 a page past them); its renders and later asks are unchanged.

**Mutants** (each run on the m8, m8.m1 and first-plan unit tests of `test/generation.test.ts`, then restored; 11 of 11 killed):
- Mutant: src/modules/generation/fit.ts:43 7 pages asked 1,625 (m8's), killed by test/generation.test.ts:1613 and :1624
- Mutant: src/modules/generation/fit.ts:43 8 pages asked 1,900 (m8's), killed by test/generation.test.ts:1613 and :1624
- Mutant: src/modules/generation/fit.ts:43 9 pages asked 2,400 (m8's), killed by test/generation.test.ts:1624
- Mutant: src/modules/generation/fit.ts:43 10 pages asked 3,425, killed by test/generation.test.ts:1624 and :1040
- Mutant: src/modules/generation/fit.ts:34 `fixedPages` back to m8's `7 + ceil((chapters - 6) / 3)`, killed by test/generation.test.ts:1730 and :1745
- Mutant: src/modules/generation/fit.ts:34 no least of 7, killed by test/generation.test.ts:1730 and 3 others
- Mutant: src/modules/generation/fit.ts:34 chapters and chapter pages swapped, killed by test/generation.test.ts:1730 and 9 others
- Mutant: src/modules/generation/fit.ts:34 chapter pages ignored (5 a chapter), killed by test/generation.test.ts:1730 and :1745
- Mutant: src/modules/generation/fit.ts:64 no loop (the front matter of no chapter pages), killed by test/generation.test.ts:1594 and 4 others
- Mutant: src/modules/generation/fit.ts:64 `>` to `>=` (aims at N), killed by test/generation.test.ts:1594 and 8 others
- Mutant: src/modules/generation/fit.ts:64 `pagesOrdered + 2` (aims at N+2), killed by test/generation.test.ts:1594 and 4 others

**Residual risks.**
- Measured with the test writer's chapters (`chapterOf`: a section for every 350 words, 8 at most) in English. A real writer's sections
  per chapter set the contents' length, so the front and back matter may differ by its habits; Hindi is not measured here.
- 7 to 10 pages past 13 chapters are not measured (the plan asks them only where N is well over 7 a chapter).
- The m1 real fit matrix's -30% writer still first renders under N more often than at m2's head (as m8 recorded); not changed here.


<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants))
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend
- [x] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card
- [x] 5. No layout changed; page counts read from the real render's PDF outline. Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently
- [x] 6. Not applicable (no text or layout changed; the plan's figures are measured in English, a residual risk above). Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves
- [x] 11. Not applicable (no external source cited; every figure is this card's own render). A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED`
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a)
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words at `387ed77` (base `cb63c4d`), 2027-01-02: OK, all checks passed. Review tier: light (effort medium): 32 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 16 file(s), 16 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/generation.test.ts:1613` m8 AC1: the real fit matrix's books ... 7 and 8 pages a chapter (pins `firstPlan(36, 4) = [1925, 1925, 2425, 2425]`, pass); `test/generation.test.ts:1624` m8.m1 AC1: a chapter of 7 to 10 pages is asked for the middle of the words the course theme sets on that many pages, then 500 a page (pass, 9aa8d88); `test/generation.test.ts:1694` real engine, m8.m1 AC1: books of 6 chapters planned at 7, 8, 9 and 10 pages a chapter first render in N to N+2 (pass, 5b62904) | yes |
  | AC2 | `test/generation.test.ts:1707` real engine, m8.m1 AC2: N = ${pages} in ${chapters} chapters, the outline's suggested count, a writer that writes what it is asked, first renders in N to N+2 (pass, 5b62904): N = 36 in 4: 34 -> 37, N = 58 in 8: 57 -> 60 | yes |
  | AC3 | `test/generation.test.ts:1730` m8.m1 AC3: the fit counts the front and back matter within a page of the theme's, for 1 to 45 chapters of 4 to 6 pages and 1 to 13 of 7 to 10 (pass, 1e23bc8); `test/generation.test.ts:1745` m8.m1 AC3: the front and back matter the fit counts grows with the chapters and with their pages, 7 pages at the least (pass, 1e23bc8); `test/generation.test.ts:1672` real engine, m8 AC1 grid (pass, 5b62904: landed 30, fit 45, renders 67, rewrites 46) | yes |

  ```
  pre-review p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-39/p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (9aa8d88) precedes the first commit that touches src/ (6cec8d7)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  WARN (m) the card changes code (src/ or factory/scripts/) and its Pre-flight lists no mutant: break your own code, then list each as '- Mutant: <file:line> <change>, killed by <test>' (factory/standards/review-lessons.md, Self-run mutants)
  TESTS (t) 16 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts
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
  PASS (t) test/orders-order-words.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  REVIEW light (effort medium): 32 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | ebook-app test/generation.test.ts:1727 (`FIXED_MEASURED`, 10-page row) | The 10-page row was measured at 3,425 words. `MIDDLE_WORDS` asks for 3,475, and the card's Pre-flight says the 7-to-10 rows were measured at "1,925, 2,425, 2,925, 3,475 words". | No wrong behaviour, because both word counts set a chapter on 10 pages. Someone re-measuring the row at the planned words would render a different book from the one recorded. |
| 2 | Low | ebook-app src/modules/generation/fit.ts, the `CHAPTER` comment (unchanged) | m2's figures are still stated there ("7 at 1,600, 8 from 1,700 to 2,100"). The new `MIDDLE_WORDS` comment a few lines above says those same figures were a page over. | No failure scenario identified. `canLose` is out of scope, and for a cut in a mixed book the contents page may really move. The two comments in one file now disagree. |

Notes:
- Light tier reviewed at high; not a chain card; pre-review a-e pass; tsc clean; generation unit tests 149 pass; this card's real-Typst tests 6 of 6.
- The author's figures reproduce exactly under real Typst, including 12 books of 13-45 chapters all landing in N to N+2.
- The formula leans on the test writer's section counts: roughly one page per 30 contents rows; the fit's later renders correct it; already a recorded residual risk.
- m8's 48-book grid still passes with the same figures.
- firstPlan always stops and never plans below N (checked N 1-600 with 1-45 chapters).
- Mutants: 13 run, 12 killed; the survivor is equivalent.
````

  Folded (coordinator exception to rule 6, 2027-01-02), app `8749dbb`, comments only: Low 1, `FIXED_MEASURED`'s comment and the
  Pre-flight say the 10-page row was measured at 3,425 words (not re-measured); Low 2, `CHAPTER`'s comment in `fit.ts` says m2's figures
  are a mixed book's, a page over equal chapters from 1,600 words (m8.m1), and why a cut keeps them.

- Closure: Passed (round 1 `VERDICT: PASS`; Lows 1 and 2 folded as comments, app `8749dbb`), 2027-01-02. Merged by `merge-card.sh` as
  `bcc49a8` on the app's master (coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run
  https://github.com/kindimelokids/ebook-app/actions/runs/53202091096 on the merge commit, and run
  https://github.com/kindimelokids/ebook-app/actions/runs/53200546490 on the branch head `46d6f97`; the narrow suite was
  `test/generation.test.ts`, 90 pass, 0 fail, 94 skipped without the real Typst).

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: filed from round 1 of `p6-f03-10-attempt-makes-book.m8-first-plan-pages` (Medium 1,
  Low 3) by coordinator decision of 2026-12-31. Not claimed.
- 2027-01-01 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-c24486af: pre-review at `387ed77`: OK, all checks passed; the card's tests 16 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 1). AC1-AC3 met; CI 53193272899 Success at 387ed77; real engine 94/94
- 2027-01-02 s-Prashants-MacBook-Pro-c24486af: released to done/. round 1 PASS; 2 Lows folded
