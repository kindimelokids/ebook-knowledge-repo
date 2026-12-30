---
id: p6-f03-05b-match-the-approved-course-layout.m3-chapter-title-balance
title: "A chapter title that wraps is balanced as the sample's h1, and its PDF bookmark still reads the title"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/render, ebook-app/test/render.test.ts]
depends_on: [p6-f03-05b-match-the-approved-course-layout.m1-gathered]
repo: ebook-app
severity: Medium
source: p6-f03-05b-match-the-approved-course-layout.m1-gathered handoff (AC6 residual), carried by rounds 1-2, 2026-12-31
created: 2026-12-31
milestone: side
---

# p6-f03-05b-match-the-approved-course-layout.m3-chapter-title-balance — Chapter titles balanced

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f03-05b-match-the-approved-course-layout.m1-gathered` (AC6, its handoff log's residual, reported to the coordinator after
rounds 1 and 2, 2026-12-31): that card balances the cover, title-page and back-cover titles (`balanced` in `book.typ`, CSS
`text-wrap: balance`), but not the chapter opener's title, although `theme.css` sets `h1 { text-wrap: balance }`. The chapter title is
a heading whose body is the PDF bookmark's text, and `balanced` wraps it in `layout(...)`, which may leave the bookmark empty; the
sample's chapter titles are one line, so nothing shows there.

Concrete failure: a chapter title of two lines on the opener (a longer title than the sample's) breaks greedily, its last line short
("… / Home"), where the approved theme balances it.

## Acceptance criteria

- [ ] AC1 — A real-engine test: a chapter title that wraps to two lines at full width is drawn on two lines of near-equal width (the
  narrowest width that keeps two lines, as the cover's), and a one-line title is unchanged.
- [ ] AC2 — The PDF's bookmark for that chapter reads its whole title (outline entry `/Title`), checked by the same test; the
  contents' page numbers and the recorded PDF hashes (re-pinned only if the sample's drawing changes, with a reason) still pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (`balanced`, `marked`, `opener`) | the title and its bookmark |
| `ebook-app/test/render.test.ts` (the p6-f03-05b.m1 AC6 test, `DRAWN`) | the tests |
| `projects/ebook-generator/design/book-themes/course-workbook/theme.css` (`h1`) | the rule |

The real-engine tests need Typst 0.15.1 and the theme fonts (`RENDER_TYPST_PATH`, `RENDER_FONT_DIR`); no agent installs them.

## Out of scope

- Other headings (h2, h3), which the theme does not balance.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`. Author: `implementer`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f03-05b-match-the-approved-course-layout.m1-gathered`'s AC6 residual,
  by the coordinator's instruction (Medium follow-up). Not claimed.
