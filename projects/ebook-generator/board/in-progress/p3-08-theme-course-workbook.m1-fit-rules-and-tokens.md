---
id: p3-08-theme-course-workbook.m1-fit-rules-and-tokens
title: "Course theme: fit rules as flow, not a content cap; the last raw values as tokens"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: in-progress
modules: [projects/ebook-generator/design/book-themes/course-workbook]
depends_on: [p3-08-theme-course-workbook]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:23:07+0530
branch: 
created: 2026-12-23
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

- [ ] AC1 — style-spec.md says what happens when an extra is longer than the sample's (it flows on, as line 50 says), with no cap feature-05 does not set (finding 1).
- [ ] AC2 — line-height, radius, font weight and the guide offsets come from named tokens in tokens.md (finding 2).
- [ ] AC3 — INDEX.md records the sizes the committed PDFs have, and why Chrome rounds them (finding 3).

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

- [ ] Checked against `factory/agents/reviewer-design.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-08-theme-course-workbook` round 1 (findings 1 to 3).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
