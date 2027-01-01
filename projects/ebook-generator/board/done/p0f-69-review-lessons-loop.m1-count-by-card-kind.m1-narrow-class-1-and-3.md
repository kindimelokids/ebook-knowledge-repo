---
id: p0f-69-review-lessons-loop.m1-count-by-card-kind.m1-narrow-class-1-and-3
title: "Review lessons: narrow classes 1 and 3 so the Doc column is not overstated"
phase: 0
agent: implementer
reviewer: reviewer-spec
status: done
modules: [factory/standards/review-lessons.md]
depends_on: []
milestone: side
repo: knowledge-repo
severity: Low
source: review of p0f-69-review-lessons-loop.m1-count-by-card-kind round 1, 2027-01-02 (findings 4 and 5)
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2027-01-02T03:33:39+0530
branch: 
created: 2027-01-02
review_round: 1
review_lines: 1
---

# p0f-69-review-lessons-loop.m1-count-by-card-kind.m1-narrow-class-1-and-3 — Narrow classes 1 and 3

## INDEX
1. [Goal](#goal)
2. [Findings](#findings)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Narrow the patterns of class 1 and class 3 in `review-lessons.md` §How the counts were made, hand-check the rows again,
and recount both classes' Code and Doc columns. Keep the file within its INDEX line count.

## Findings

Round 1 of `p0f-69-review-lessons-loop.m1-count-by-card-kind`, verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | review-lessons.md:24-37 (class 3 Doc = 54) | The narrowed class 3 pattern still has `board/todo/p[0-9]`. It matches any plan-card row that cites a todo card in the File column. Of 5 rows I read, 3 are in class (p5-05-plan-f09-payments:152, p5-07-plan-f01-accounts.f1:147, p0f-67 m10.f1:43). 2 are arguable or out: p5-08-plan-f12-languages:170 is a wrong rule, and p5-11-planning-gate:129 is an AC2-not-met row. The file's round B reported 11 rows and 0 out. | Class 3 Doc is mildly overstated, and a count is a size. The hand check would have narrowed the pattern further had it caught these. |
| 5 | Low | review-lessons.md:26 (class 1 Doc = 11) | Class 1 was not narrowed (round A 5 checked, 1 out). Its Doc count still includes p2-01-spec:99 ("N6 ... it cannot fail"). The parent's round 1 gave that row as a false match. | The Doc column still contains the parent's own example of a false match. Its only effect is that the Doc column for class 1 is not read as a code-test class. |

## Acceptance criteria

- [x] AC1 — Class 3's pattern no longer matches a row only because it cites a `board/todo/p...` file; at least 10 rows of
  the new class 3 are read and the out-of-class count recorded.
- [x] AC2 — Class 1's pattern no longer matches "cannot fail" in a spec row such as `p2-01-spec:99`; at least 10 rows read.
- [x] AC3 — Both classes recounted (Code and Doc); `factory/scripts/tests/board-scripts.sh` and `pre-review.sh` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/review-lessons.md` | the patterns and the hand check |

## Pre-flight

Commit ed6ad494. `any-tool.sh` 0 failures, `board-scripts.sh` 0 failures, `pre-review.sh` (tests) 0 failures; the file is 113 lines (INDEX says ~106, within 10%).

| AC | Evidence | Met |
|---|---|---|
| AC1 | class 3 no longer has `board/todo/p[0-9]`, `signature` or a bare `later card`; Doc 54 to 7, Code 10 to 6; rows read: old Code 10 (4 out), narrowed Code 6 (0 out), Doc 7 (0 out), in §The hand check round C | yes |
| AC2 | class 1 no longer has `cannot fail` (p2-01-spec leaves the Doc rows, checked by grep), bare `untested`, `without a check`; Doc 11 to 8, Code 49 to 53 (done/ grew); rows read: Code 14 (0 out), Doc 9 (1 out, then dropped) | yes |
| AC3 | both classes recounted for Code and Doc on 711 cards; board-scripts.sh and the pre-review.sh test 0 failures | yes |

- [x] Checked against the checklist on 2027-01-02, 0 items fixed.

## Review

- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | review-lessons.md:112 ("narrowed 1 Code 14/0") | The hand check says 0 of 14 class 1 Code rows were out of class. I found 2 false matches among about 6 rows of `p6-f03-01-write-course-book.m1-gathered*`. `m1-gathered.md:98` (also `f2-code-in-extras.md:42`) matches `still pass` only through "running text still passes", which is a product defect about Hindi text and has nothing to do with a surviving mutant. The duplicate of that row in the `f1-all-caps-code-only` card is the same false match. | AC2 asks for "at least 10 rows read" with the out-of-class count recorded. The recorded 0 out is wrong, so a reader takes the narrowed class 1 pattern as cleaner than it is. Class 1 Code 53 is slightly overstated. The pattern still has a bare `still pass`. |
| 2 | Low | review-lessons.md:85 and :113 (class 3 Doc 7) | My run of the class 3 pattern over done/ finds 8 matching Doc-looking rows, not 7: `p0f-67 m2`, `p0h-02:139`, `p4-01 m1-round-1-mediums:72`, `p5-02 f2:184`, `p5-03:168`, `p5-generation-interface-decisions:99`, `p6-f02-map-sync` and `map-sync-2`. I had no shell, so I could not apply the kind split or the `## Review` section filter. One row may be filtered out by those. `p0h-02:139` is arguably not a clash with the module map: it is about a gate's wording. | A closer re-running the count may get 7 or 8. The file already says a count is a size, so this does not block. |

Notes:
- AC1, AC2 and AC3 are met in substance; both classes narrowed and recounted; the file is 113 lines.
- The patterns are exact enough to reproduce; the kind split is defined but not scripted.
- Class 3 Doc and Code samples are in class (p0h-02:139 borderline). Class 1 Code sample: three in class, m1-gathered:98 and f2-code-in-extras:42 out.
- All 12 class rows are intact: class 2 Code 24, Doc 8; class 4 present (1/0).
````

PASS. Closer folded M1 and L2 (coordinator exception to rule 6, 2027-01-02): class 1 `still pass` narrowed to a mutant, test, check or AC id in its cell, recounted Code 51, Doc 8, the hand-check line corrected (16 read, 2 out); class 3 Doc confirmed 7 with the kind split and Review filter.

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-ab3cb2d4: filed from round 1 of its parent, on the coordinator's instruction.
- 2027-01-02 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 1). classes 1 and 3 narrowed, recounted, hand-checked
- 2027-01-02 s-Prashants-MacBook-Pro-8ed7bbeb: released to done/. round 1 PASS; M1 L2 folded
