---
id: p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words
title: "The first plan asks a chapter of 7 to 10 pages for the words that set it on that many pages, and counts the front matter past 12 chapters"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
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

- [ ] AC1 — Done when `MIDDLE_WORDS` for 7 to 10 pages comes from books of n equal chapters on the real render (Typst 0.15.1, the course
  fonts: the owner's setup, never downloaded), the figures recorded in the card, and the test at :1599 pins the new figures.
- [ ] AC2 — Done when a committed real-engine test shows N = 36 in 4 and N = 58 in 8, a writer that writes what it is asked, first render
  in N to N+2.
- [ ] AC3 — Done when `fixedPages` is measured for 13 to 45 chapters (chapters of 490, 880 and 1,335 words), the figures recorded in the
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: filed from round 1 of `p6-f03-10-attempt-makes-book.m8-first-plan-pages` (Medium 1,
  Low 3) by coordinator decision of 2026-12-31. Not claimed.
- 2027-01-01 s-Prashants-MacBook-Pro-c24486af: claimed.
