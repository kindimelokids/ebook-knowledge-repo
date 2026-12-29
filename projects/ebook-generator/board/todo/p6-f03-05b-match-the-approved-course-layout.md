---
id: p6-f03-05b-match-the-approved-course-layout
title: "The Course book's screen PDF follows the approved sample's arrangement, and the English sample makes its 26 pages"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/render, ebook-app/test/render.test.ts]
depends_on: [p6-f03-05-render-screen-pdf]
milestone: A
repo: ebook-app
severity: Medium
source: review of p6-f03-05-render-screen-pdf round 1, 2026-12-30, finding 3 (coordinator decision 2026-12-30)
claimed_by:
claimed_at:
branch:
created: 2026-12-30
---

# p6-f03-05b-match-the-approved-course-layout — Match the approved Course layout

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Milestone A, beside the critical path. The owner's first book should look like the Course theme they approved. Source:
review of `p6-f03-05-render-screen-pdf` round 1, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 high), Medium 3, copied word
for word below (`review-loop.md` §Follow-up cards). The coordinator decided on 2026-12-30 that it becomes its own milestone A
card.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | src/modules/render/adapters/typst/book.typ:55-57, 101-108, 124-137, 149-166, 204-207, 242-256 | The element library departs from the approved `design/book-themes/course-workbook/sample-screen.pdf`, compared page by page as PNG. Callouts are always in the right column, where the sample puts them on the outer side. There are no rules under headings. Write areas are lines instead of grey fields. MCQ options are in one column (sample: two). The answer key is in one column (sample: two). Contents has no leader rules and no extras line. The cover puts the picture first and the title at the bottom (sample: title first). | The owner's first book (milestone A) does not look like the theme they approved. The English sample makes 27 pages against the sample's 26: the answer key spills onto page 26. `p6-f03-04.m2-gathered` covers only the style-table mismatches, not these arrangement ones. |

The line numbers are those of `book.typ` at app commit `fbbace8`. Round 1's fixes on `p6-f03-05` (questions kept with their
options, tables kept whole or with a repeating header) moved them, and made the English sample 28 pages.

## Why these dependencies

`p6-f03-05-render-screen-pdf` creates `render`'s element library, `book.typ`, which this card changes, and the real-engine
tests in `test/render.test.ts` that this card extends.

## Acceptance criteria

- [ ] AC1 — Finding 3, verbatim: "The element library departs from the approved `design/book-themes/course-workbook/sample-screen.pdf`, compared page by page as PNG. Callouts are always in the right column, where the sample puts them on the outer side. There are no rules under headings. Write areas are lines instead of grey fields. MCQ options are in one column (sample: two). The answer key is in one column (sample: two). Contents has no leader rules and no extras line. The cover puts the picture first and the title at the bottom (sample: title first)." Each departure it names is gone: the screen PDF of the English sample, compared page by page as PNG with `sample-screen.pdf`, shows the sample's arrangement for each.
- [ ] AC2 — The English sample makes 26 pages as the approved sample does.
- [ ] AC3 — `p6-f03-05`'s criteria still hold: every test in `test/render.test.ts` passes, the real-engine ones included.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `projects/ebook-generator/design/book-themes/course-workbook/sample-screen.pdf`, `contact-sheet-screen.png` | the approved arrangement, page by page |
| `projects/ebook-generator/design/book-themes/course-workbook/style-spec.md` | the parts and their arrangement in words |
| `projects/ebook-generator/design/book-themes/course-workbook/tokens.md` | the values the arrangement uses |
| `projects/ebook-generator/board/done/p6-f03-05-render-screen-pdf.md` §Acceptance criteria, §Review | what this card must keep, and the finding |
| `ebook-app/src/modules/render/adapters/typst/book.typ`, `ebook-app/test/render.test.ts` | the element library and its tests |

The real-engine tests need Typst 0.15.1 and the theme fonts (milestones §A, the owner's step): `RENDER_TYPST_PATH` and
`RENDER_FONT_DIR`. No agent downloads or installs them.

## Out of scope

- The style-table mismatches (`p6-f03-04-compose-course-book.m2-gathered`, `layout`).
- Hindi (`p6-f03-05a-render-hindi`, D), print formats (feature 08).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Opus 5.5 at `high` (coordinator decision 2026-12-30).
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: seeded from `p6-f03-05-render-screen-pdf` round 1, Medium 3, by the
  coordinator's decision of 2026-12-30 (a new milestone A card beside the critical path; `p6-f03-05a` depends on it). Not claimed.
