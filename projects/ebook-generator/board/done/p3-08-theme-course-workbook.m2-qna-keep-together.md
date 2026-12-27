---
id: p3-08-theme-course-workbook.m2-qna-keep-together
title: "Course theme: a QnA question never splits from its writing lines"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/course-workbook]
depends_on: [p3-08-theme-course-workbook.m1-fit-rules-and-tokens]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:45:20+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-08-theme-course-workbook.m2-qna-keep-together — Course theme: a QnA question never splits from its writing lines

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The review of `p3-08-theme-course-workbook.m1-fit-rules-and-tokens` found a Low: theme.css:163 `.qna` lacks `break-inside: avoid`, which `.mcq` has and the flow rule (style-spec.md:88, "Only a question never splits across a page") relies on.

## Acceptance criteria

- [x] AC1 — `.qna` keeps a question with its writing lines across a page break, as `.mcq` does; the rendered PDFs are unchanged or re-rendered and looked at.
- [x] AC2 — INDEX line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-08-theme-course-workbook.m1-fit-rules-and-tokens.md` | the finding |
| `projects/ebook-generator/design/book-themes/course-workbook/` | the theme |

## Out of scope

- Anything else in the theme.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 findings), reviewer-design, 2026-12-23, pinned 059f5c6
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | (none) | | | |
  .qna has break-inside: avoid as .mcq does; every QnA and MCQ page rendered and looked at (12 questions with their writing areas, 20 with their options); PDFs pixel-identical to before; line counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-08-theme-course-workbook.m1-fit-rules-and-tokens` round 1 (finding 2).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. .qna has break-inside: avoid (theme.css:163), as .mcq does; the four HTML files regenerated and the PDFs re-rendered (26/26 pages, unchanged). The author could not view the pages: the reviewer must.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
