---
id: p6-f03-10-attempt-makes-book.m2-long-chapter-cuts
title: "Page loss per cut for a chapter over 800 words matches the real theme"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/generation, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.m1-gathered]
milestone: side
repo: ebook-app
severity: Medium
source: review of p6-f03-10-attempt-makes-book.m1-gathered round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-31T04:16:13+0530
branch: card/p6-f03-10-attempt-makes-book.m2-long-chapter-cuts
review_round: 0
review_lines: 1
---

# p6-f03-10-attempt-makes-book.m2-long-chapter-cuts — Page loss per cut for a chapter over 800 words matches the real theme

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: finding 1 (Medium) of `p6-f03-10-attempt-makes-book.m1-gathered` round 1 (PASS, 2026-12-30), verbatim. The code is on that
card's branch `card/p6-f03-10-attempt-makes-book.m1-gathered`, merged by its closer; the sweep below ran base `20cd46d` against
head `d307b81`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app src/modules/generation/fit.ts:64 (`pagesOver`), :70 (`canLose`) | AC6's new page model fixes the finding's input. But for chapters over 800 words it counts fewer pages lost per cut than the real theme loses. A cut that loses pages is then spread over more chapters, and the book drops far past N+1. The author has no evidence for "no regression" beyond the committed matrix, which passes. | I ran a real Typst 0.15.1 sweep of 48 books (N from 26 to 58; the suggested chapter count +1 and +2; writers exact, +30% and -30%), base 20cd46d against head d307b81. Worse at head: N=58 in 10 chapters, +30%: renders 69,59 at base and 69,49,57,60 at head, with 5 rewrites at base and 15 at head. N=42 in 7, +30%: 2 renders and 4 rewrites at base, 4 renders (50,37,41,43) and 10 rewrites at head. N=52 in 8, exact: 2 renders and 2 rewrites at base, 4 renders (56,50,51,52) and 5 rewrites at head. Better at head: N=34 in 6, exact: 5 renders and 7 rewrites, down to 3 and 3. N=46 in 9, +30%: failed at base after 6 renders, fits at head in 3. N=58 in 10, -30%: 4 renders down to 3. No book fails at head that fit at base. The cost is extra AI chapter writes, and fewer regenerations left for a chapter the checks then fail. |

## Acceptance criteria

- [ ] AC1 — Done when the pages a cut loses for a chapter over 800 words match the real theme's (`fit.ts` `pagesOver`, `canLose`),
  and the reviewer's three regressed cases (N=58 in 10 chapters, +30%; N=42 in 7, +30%; N=52 in 8, exact) use no more renders and
  no more rewrites than at base `20cd46d`, while the improved cases (N=34 in 6 exact; N=46 in 9 +30%; N=58 in 10 -30%) stay improved.
  Measured by a committed real-Typst sweep (needs Typst 0.15.1 and the course fonts: the owner's setup; never downloaded here).
  Chapters of 800 words or fewer are still never cut for pages.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/generation/fit.ts`, `attempt.ts` | the page model and where it is used |
| `ebook-app/test/generation.test.ts` §p6-f03-10-attempt-makes-book.m1-gathered | the tests this must keep passing |
| `projects/ebook-generator/board/done/p6-f03-10-attempt-makes-book.m1-gathered.md` §Review | the sweep's findings |

## Out of scope

Any module but `generation`; the first plan's figures; the bias learning (m1 AC7).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: filed from `p6-f03-10-attempt-makes-book.m1-gathered` round 1, finding 1 verbatim, by coordinator decision of 2026-12-30. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: claimed.
