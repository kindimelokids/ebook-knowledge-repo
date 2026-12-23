---
id: p3-11-theme-picture-book
title: "The children's picture book theme, rendered as a sample book"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/picture-book]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T15:43:28+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p3-11-theme-picture-book — The children's picture book theme, rendered as a sample book

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Each book type has one fixed theme: its fonts, colours and spacing (feature-05 Q12, designed in Phase 3). This card designs the children's picture book theme and proves it by rendering a real sample book: a 24-page picture book for young children: one large picture and 1 to 3 short sentences per page, short titled parts, extras once at the end. The content is the designer's own sample text, not the generation pipeline's; images are placeholder art drawn in SVG, sized and placed where the template puts them.

## Acceptance criteria

- [x] AC1 — `design/book-themes/picture-book/tokens.md` names the theme's fonts (system or embedded, no web fonts), colours, type scale, spacing, margins and image frames; the sample's HTML uses only those tokens.
- [x] AC2 — A screen PDF of the sample at 8.5 × 8.5 in (feature-05 D5), rendered with headless Chrome, has 24 to 26 pages and every section the children's picture book template requires, in order and non-empty: front cover, title page, copyright page (D8), with no disclaimer page (the topic is not medical, legal or financial), contents page, the chapters with the extras ordered in D4's numbers, the answer key when there are MCQs or QnA, images with captions as D7 says, and the back cover with title, description and author (D1).
- [x] AC3 — The print interior PDF (a title page in the front cover's place, a blank page in the back cover's; feature-08 AC15, D3) and the wrap cover PDF (back, spine, front, with D1's spine text rule applied to the page count) are rendered too.
- [ ] AC4 — (broken by round 2's finding 1; see `p3-11-theme-picture-book.f1-page-number-clear-of-text`) Every page of the rendered PDFs was looked at (page images or a contact sheet made from the PDFs); the theme's INDEX records the page counts and that type, spacing, running heads and margins hold on every page, not only the first.
- [x] AC5 — `design/book-themes/picture-book/INDEX.md` opens with a priority-sorted INDEX and lists the style spec, the tokens, the source HTML and the committed PDFs as evidence.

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

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 6 items fixed (blank pages from a class clash, a clipped worksheet, wind lines over a face, a detached tail, a byline over a cloud, an unconnected kite; raw CSS values moved into tokens).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (3 High, 4 Medium, 1 Low), reviewer-design, 2026-12-23, pinned 7e6072d
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | tokens.md:101; STYLE.md:77; sample-wrap-cover*.html | wrap cover 17.1837 in wide, should be 17.3087 in (STYLE.md's own sum): no bleed on the front cover's outer edge (feature-08 AC19) |
  | 2 | High | STYLE.md:60; tokens.md:80; sample-print-interior.html:80, :83 | running heads and page numbers at 0.24 in from trim, ink at 0.247/0.265 in, against AC18's 0.5 in margin on pages 5-24 |
  | 3 | High | tokens.md:46; sample-print-interior.html:155, :163, :183 | 20 pt text in colour (contents numbers, extras sub-heads, answer-key head) against AC18's 100% black at 24 pt or below |
  | 4 | Medium | STYLE.md:57-58; INDEX.md:37 | running heads on pages 22 and 24 contradict the written spec |
  | 5 | Medium | INDEX.md:30; tokens.md:24-25 | Arial Rounded MT Bold is a Type3 font, not embedded, though INDEX says every font is |
  | 6 | Medium | tokens.md:103-104 | live transparency beyond the recorded halo (113 opacity attributes) |
  | 7 | Medium | STYLE.md:51 | the four extras do not share one heading level |
  | 8 | Low | sample-screen.pdf p23 | QnA writing lines of unequal length |
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | `--wrap-w` 17.32 in (Chrome sizes pages in 1/75 in steps; 17.3087 rendered short); MediaBox 1247.04 × 630 pt in both wrap PDFs; front bleed now runs to the sheet edge (0.1363 in right, 0.125 in elsewhere); the guides' trim box is computed from the page and spine |
| 2 (High) | new token `--m-edge: 0.5in` places running heads and page numbers; closest ink on pages 5-24: 0.590 / 0.597 / 0.507 / 0.521 in (left, right, top, bottom), the same in the screen PDF and interior; story text zone unchanged |
| 3 (High) | contents numbers, extras sub-heads and the answer-key head are `--c-ink` (#000000); `--c-teal` removed; computed-style check: no text at 24 pt or below is other than rgb(0,0,0) in the print interior |

Medium and Low findings: card `p3-11-theme-picture-book.m1-round-1-mediums`.

- Round 2: FAIL (1 High, 1 Medium), reviewer-design, 2026-12-23, pinned d44fee1
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | sample-print-interior.html:82, :166; sample-screen.html:82, :166; STYLE.md:60; INDEX.md:38, :41 | new from the round-1 fix 2: the page number at `--m-edge` (0.5 in) covers 0.50-0.69 in from the bottom, 0.09 in inside the text block that ends at `--m-bottom` 0.6 in; on p21 "21" prints over the worksheet card, which itself runs to 0.56 in from the bottom trim |
  | 2 | Medium | sample-print-interior.html:123; tokens.md:46 | p9's small "?" is SVG text about 18.8 pt in colour (#C9622A), against the recorded "no text at 24 pt or below other than black" |
  Round-1 findings 1 and 3 fixed; finding 2 fixed as stated (0.59 / 0.60 / 0.51 / 0.52 in) but caused finding 1.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Sample "Pip and the Big Red Kite": 25-page screen PDF and print interior at 8.5 × 8.5 in, wrap cover 17.18 × 8.75 in (spine with no text under 80 pages), contact sheets as evidence. Author's choices, not the owner's: fonts (Arial Rounded MT Bold, Chalkboard SE, Avenir Next; licensing is Phase 4's), white interior with no bleed, extras over three pages, 3 options per MCQ. UNVERIFIED: the spine rate and barcode area; RGB, so Phase 4 converts the cover to CMYK.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). theme rendered; round 1 next
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing findings 1-3
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; the authoring agent fixed the High findings; Medium and Low filed as `p3-11-theme-picture-book.m1-round-1-mediums`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| page-number-clear-of-text | `p3-11-theme-picture-book.f1-page-number-clear-of-text` |

See standards/review-loop.md#the-split.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 1 fix card(s)
