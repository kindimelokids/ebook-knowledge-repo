---
id: p6-f03-05b-match-the-approved-course-layout
title: "The Course book's screen PDF follows the approved sample's arrangement, and the English sample makes its 26 pages"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/render, ebook-app/test/render.test.ts]
depends_on: [p6-f03-05-render-screen-pdf]
milestone: A
repo: ebook-app
severity: Medium
source: review of p6-f03-05-render-screen-pdf round 1, 2026-12-30, finding 3 (coordinator decision 2026-12-30)
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-30T05:43:04+0530
branch: card/p6-f03-05b-match-the-approved-course-layout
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
- [ ] AC3 — `p6-f03-05` round 2, Medium 4, verbatim (src/modules/render/adapters/typst/book.typ:187-188 (with :193)): "`fits` compares the table with an empty page, not with the room left after the sticky heading, title and instructions that come before it. A worksheet table almost a page tall is kept whole and moved on, and the heading block is left alone on a page. The schema allows `blankRows` up to 20. Measured: a table of 1 row and 16 blank rows. With no title or instructions, page 8 holds only "Worksheet" and the table is on page 9, so the book is 30 pages where 17 blank rows gives 29. With a title, page 7 ends with the heading, title and instructions over an empty half-page. There is no overflow." Concrete failure: "A worksheet whose table has about 14-16 blank rows prints a page with only a heading, then the table without it, and the book gets a page longer." A test shows it gone: a worksheet table that fits on a page but not in the room left below its heading moves with its heading, or breaks with its header repeated, and no page holds a heading alone.
- [ ] AC4 — `p6-f03-05` round 2, Medium 5, verbatim (src/modules/render/adapters/typst/book.typ:172 (`together`)): "A group kept together that is taller than a page runs off the bottom of the page, and that is not reported. Tested with a tip of about 1,600 words (the schema sets no length limit; a user edit could do it): page 8 holds "Tips" alone, page 9's text runs over the folio and off the page, and `overflows` is `[]`. The same happens for a Q&A question that long. Before this round the text broke across pages." Concrete failure: "Text is silently lost from the PDF. Generated tips are 1-2 sentences, so this needs an unusual edit; hence Medium." A test shows it gone: a kept-together group taller than a page breaks across pages, or is reported, and no text runs off the page.
- [ ] AC5 — `p6-f03-05`'s criteria still hold: every test in `test/render.test.ts` passes, the real-engine ones included.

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
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: AC3 and AC4 added, `p6-f03-05` round 2 Mediums 4 and 5 verbatim (coordinator decision 2026-12-30, owner-delegated); the former AC3 is now AC5. This card is in the `p6-f03-05` chain's held scope (`render`) until `p6-f03-05-render-screen-pdf.f1-stable-tests` passes and the chain merges.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed.
