---
id: p3-08-theme-course-workbook
title: "The course / workbook theme, rendered as a sample book"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/course-workbook]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T15:43:07+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-08-theme-course-workbook — The course / workbook theme, rendered as a sample book

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Each book type has one fixed theme: its fonts, colours and spacing (feature-05 Q12, designed in Phase 3). This card designs the course / workbook theme and proves it by rendering a real sample book: a 24-page course on a practical everyday topic for adults, with every extra the order form offers (MCQs, QnA, checklist, tips, worksheets). The content is the designer's own sample text, not the generation pipeline's; images are placeholder art drawn in SVG, sized and placed where the template puts them.

## Acceptance criteria

- [x] AC1 — `design/book-themes/course-workbook/tokens.md` names the theme's fonts (system or embedded, no web fonts), colours, type scale, spacing, margins and image frames; the sample's HTML uses only those tokens.
- [x] AC2 — A screen PDF of the sample at A4 (feature-05 D5), rendered with headless Chrome, has 24 to 26 pages and every section the course / workbook template requires, in order and non-empty: front cover, title page, copyright page (D8), with no disclaimer page (the topic is not medical, legal or financial), contents page, the chapters with the extras ordered in D4's numbers, the answer key when there are MCQs or QnA, images with captions as D7 says, and the back cover with title, description and author (D1).
- [x] AC3 — The print interior PDF (a title page in the front cover's place, a blank page in the back cover's; feature-08 AC15, D3) and the wrap cover PDF (back, spine, front, with D1's spine text rule applied to the page count) are rendered too.
- [x] AC4 — Every page of the rendered PDFs was looked at (page images or a contact sheet made from the PDFs); the theme's INDEX records the page counts and that type, spacing, running heads and margins hold on every page, not only the first.
- [x] AC5 — `design/book-themes/course-workbook/INDEX.md` opens with a priority-sorted INDEX and lists the style spec, the tokens, the source HTML and the committed PDFs as evidence.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `factory/standards/definition-of-done.md` | §Per-card-kind gates: "Design — a themed document card" |
| `factory/agents/reviewer-design.md` | the checklist this card is graded against |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` | the four templates, page sizes (D5), extras per chapter (D4), captions (D7), copyright page (D8), back cover (D1) |
| `projects/ebook-generator/specs/features/feature-08-library.md` | print interior (AC15, D3), wrap cover and spine (D1, AC19) |
| `projects/ebook-generator/research/book-design.md` | conventions: words per page, page sizes, print rules (cite only what research/INDEX.md allows) |
| `projects/ebook-generator/specs/features/feature-04-validator.md` | what the validator checks on every page (the sample must pass it) |

## Out of scope

- Other book types' themes.
- The nine languages beyond English → `p3-12`.
- Choosing the production renderer → Phase 4 (headless Chrome here is for samples only).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 6 items fixed (worksheet and quiz page past the bottom margin, four cropped or badly placed images, orphan title lines, overlapping tip numerals).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 2 Low), reviewer-design, 2026-12-23, pinned 719cf2d
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | style-spec.md:84-86 | the fit rules turn the sample's page map into a content cap (worksheet at most 5 rows and 3 fields) that feature-05 does not set, and clash with line 50's flow rule |
  | 2 | Low | theme.css:88, 130, 141, 162; sample-wrap-cover-guides.html:207 | a few values are not tokens (line-height 1, radius 50%, font weights, guide offsets) |
  | 3 | Low | INDEX.md:21 | recorded wrap size differs from the PDF by 0.07 mm (Chrome rounds page sizes) |
  Every page of 26/26/1/1 viewed; order, extras, answer key, captions, back cover, mirrored margins, interior and wrap all hold.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Sample "Organise Your Home in Small Steps": 26-page A4 screen PDF and interior, wrap cover with a 1.49 mm spine and no spine text under 80 pages, contact sheets as evidence. Author's choices, not the owner's: topic, 4 chapters of 5 pages, physical page numbers, copyright page on a right-hand page (no blank pages allowed), margins, worksheet capped at 3 fields and 5 rows. UNVERIFIED: the spine rate and barcode area; RGB, so CMYK, 300 ppi and the font licence are Phase 4's.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). output written; round 1 next
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 PASS; findings 1 to 3 filed as `.m1-fit-rules-and-tokens`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
