---
id: p3-08-theme-course-workbook.m1-fit-rules-and-tokens
title: "Course theme: fit rules as flow, not a content cap; the last raw values as tokens"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/course-workbook]
depends_on: [p3-08-theme-course-workbook]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:23:07+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-08-theme-course-workbook.m1-fit-rules-and-tokens — Course theme: fit rules as flow, not a content cap; the last raw values as tokens

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-08` passed with one Medium and two Low findings (quoted on `board/done/p3-08-theme-course-workbook.md`). style-spec.md's fit rules cap the worksheet at 5 rows and 3 fields, which feature-05 does not do and which clashes with its own flow rule; a few CSS values are not tokens; INDEX records the wrap size 0.07 mm off the PDF.

## Acceptance criteria

- [x] AC1 — style-spec.md says what happens when an extra is longer than the sample's (it flows on, as line 50 says), with no cap feature-05 does not set (finding 1).
- [x] AC2 — line-height, radius, font weight and the guide offsets come from named tokens in tokens.md (finding 2).
- [x] AC3 — INDEX.md records the sizes the committed PDFs have, and why Chrome rounds them (finding 3).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-08-theme-course-workbook.md` | the findings |
| `projects/ebook-generator/design/book-themes/course-workbook/` | the theme |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` | the template |

## Out of scope

- Changing the theme's look.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 3 items fixed (findings 1-3).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 1 Low), reviewer-design, 2026-12-23, pinned 90e63dd
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | course-workbook/theme.css-E | a stray `sed -i -E` backup of the old stylesheet was committed and is tracked |
  | 2 | Low | course-workbook/theme.css:163 | `.qna` lacks `break-inside: avoid`, which the new flow rule relies on (pre-existing) |
  Findings 1-3 closed; build.py reproduces the HTML byte for byte; PDFs differ only in dates; line counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-08-theme-course-workbook` round 1 (findings 1 to 3).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Fit rules now flow (no worksheet cap); raw values tokenised (--lh-solid, --fw-bold, --fw-heavy, --radius-round, guide offsets); INDEX records the committed PDF sizes. PDFs re-rendered, byte-different only in Chrome's ID and date. The 1/300 in page-size snapping is observed, tagged UNVERIFIED.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS. Finding 1 (stray theme.css-E) removed in this commit as cleanup; finding 2 filed as `p3-08-theme-course-workbook.m2-qna-keep-together`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
