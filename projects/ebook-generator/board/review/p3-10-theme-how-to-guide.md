---
id: p3-10-theme-how-to-guide
title: "The how-to / guide theme, rendered as a sample book"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: review
modules: [projects/ebook-generator/design/book-themes/how-to-guide]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T15:43:22+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-10-theme-how-to-guide — The how-to / guide theme, rendered as a sample book

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Each book type has one fixed theme: its fonts, colours and spacing (feature-05 Q12, designed in Phase 3). This card designs the how-to / guide theme and proves it by rendering a real sample book: a 24-page how-to guide for teens on a hands-on topic, with numbered steps, common mistakes and how to check. The content is the designer's own sample text, not the generation pipeline's; images are placeholder art drawn in SVG, sized and placed where the template puts them.

## Acceptance criteria

- [x] AC1 — `design/book-themes/how-to-guide/tokens.md` names the theme's fonts (system or embedded, no web fonts), colours, type scale, spacing, margins and image frames; the sample's HTML uses only those tokens.
- [x] AC2 — A screen PDF of the sample at 6 × 9 in (feature-05 D5), rendered with headless Chrome, has 24 to 26 pages and every section the how-to / guide template requires, in order and non-empty: front cover, title page, copyright page (D8), with no disclaimer page (the topic is not medical, legal or financial), contents page, the chapters with the extras ordered in D4's numbers, the answer key when there are MCQs or QnA, images with captions as D7 says, and the back cover with title, description and author (D1).
- [x] AC3 — The print interior PDF (a title page in the front cover's place, a blank page in the back cover's; feature-08 AC15, D3) and the wrap cover PDF (back, spine, front, with D1's spine text rule applied to the page count) are rendered too.
- [x] AC4 — Every page of the rendered PDFs was looked at (page images or a contact sheet made from the PDFs); the theme's INDEX records the page counts and that type, spacing, running heads and margins hold on every page, not only the first.
- [x] AC5 — `design/book-themes/how-to-guide/INDEX.md` opens with a priority-sorted INDEX and lists the style spec, the tokens, the source HTML and the committed PDFs as evidence.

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

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 6 items fixed (two chapter first pages overflowing, small coloured text against AC18, raw calc and em values, every MCQ answer B in two chapters, sparse pages and widowed titles).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Sample "Fix a Flat": 25-page screen PDF and interior at 6 × 9 in, wrap cover with 0.125 in bleed and no spine text under 80 pages, 8 contact sheets as evidence. Author's choices, not the owner's: physical page numbers, 6-page chapters, mirrored margins, sample content. UNVERIFIED: the spine width and barcode block. A 25-page colour interior needs KDP premium colour (book-design C6.1). The generator was not committed; the HTML is the source.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). output written; round 1 next
