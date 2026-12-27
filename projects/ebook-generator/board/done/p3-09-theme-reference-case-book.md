---
id: p3-09-theme-reference-case-book
title: "The reference / case book theme, rendered as a sample book"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/reference-case-book]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T15:43:14+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p3-09-theme-reference-case-book — The reference / case book theme, rendered as a sample book

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Each book type has one fixed theme: its fonts, colours and spacing (feature-05 Q12, designed in Phase 3). This card designs the reference / case book theme and proves it by rendering a real sample book: a 24-page case book on a medical topic, ordered with the "medical, legal or financial" tick, so it carries the disclaimer page (the one sample that shows it). The content is the designer's own sample text, not the generation pipeline's; images are placeholder art drawn in SVG, sized and placed where the template puts them.

## Acceptance criteria

- [x] AC1 — `design/book-themes/reference-case-book/tokens.md` names the theme's fonts (system or embedded, no web fonts), colours, type scale, spacing, margins and image frames; the sample's HTML uses only those tokens.
- [x] AC2 — A screen PDF of the sample at A4 (feature-05 D5), rendered with headless Chrome, has 24 to 26 pages and every section the reference / case book template requires, in order and non-empty: front cover, title page, copyright page (D8), with the disclaimer page in its place, checked by content against feature-04's wording rules, contents page, the chapters with the extras ordered in D4's numbers, the answer key when there are MCQs or QnA, images with captions as D7 says, and the back cover with title, description and author (D1).
- [x] AC3 — The print interior PDF (a title page in the front cover's place, a blank page in the back cover's; feature-08 AC15, D3) and the wrap cover PDF (back, spine, front, with D1's spine text rule applied to the page count) are rendered too.
- [x] AC4 — Every page of the rendered PDFs was looked at (page images or a contact sheet made from the PDFs); the theme's INDEX records the page counts and that type, spacing, running heads and margins hold on every page, not only the first.
- [x] AC5 — `design/book-themes/reference-case-book/INDEX.md` opens with a priority-sorted INDEX and lists the style spec, the tokens, the source HTML and the committed PDFs as evidence.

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

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 4 items fixed (a cover image frame too small, case text too small, raw max-width values outside tokens, mismatched author line heights on the wrap cover).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (2 High, 1 Low), reviewer-design, 2026-12-23, pinned 51c6e83
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | print-interior.html:64, :121, :124, :69-70; tokens.md:21-33; style-spec.md:105-106 | no print colour rule: the interior keeps the screen colours, so text at 24 pt or below is not 100% black (feature-08 AC18, book-design C6.5); nothing says what the dose and complication colour roles become in print |
  | 2 | High | tokens.md:79-80; print-interior.html:41-42, :69-70 | running head 0.42 in and page number 0.38 in from the trim, inside AC18's 0.5 in margin on pages 6-23 |
  | 3 | Low | sample-a4.pdf p1, p24 | a 0.3 pt white hairline at the bottom of both covers (page box 841.92 pt, page 841.68 pt) |
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | print token `--p-black` (#000000): every text colour in print-interior.html maps to it; dark bars become tint bars with black text and a heavy black top rule; doses bold and underlined; complications keep the tint box with heavy black left and top rules; "Print rule (interior only)" written in tokens.md and style-spec.md; DOM check: 705 text nodes, all rgb(0,0,0) |
| 2 (High) | print tokens `--p-rh-top` and `--p-pn-bottom` place the running head and page number 0.6 in from the trim; closest ink over all 24 pages 0.616 / 0.644 / 0.787 / 0.787 in (top, bottom, left, right); margins justified against feature-08 AC18's 0.5 in |

Medium and Low findings: card `p3-09-theme-reference-case-book.m1-round-1-low`.

- Round 2: PASS (0 Critical, 0 High, 1 Medium), reviewer-design, 2026-12-23, pinned d6f5ca6
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | source/build.py:263; print-interior.html:146 | new from fix 1: the print worksheet intro still says "The grey line is an example", but the example row is now black (pages 10, 16, 21) |
  Round-1 findings 1 and 2 fixed: all 14,748 text-drawing operators in the interior at 0 0 0 rg; closest ink 0.622 / 0.646 / 0.788 in on pages 6-23.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Sample "Everyday Medicine": 24-page A4 screen PDF and interior, 11 cases in 3 chapters, disclaimer page 4 (sample wording, marked), wrap cover with no spine text, evidence PNGs. Author's choices, not the owner's: sample size, page numbers as file positions, a tint band on later case pages, fonts. Not drawn: the overflow continuation page (feature-05 D3, AC30), written as a rule only. UNVERIFIED: the spine rate and barcode area.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). output written; round 1 next
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing findings 1-2
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; the authoring agent fixed the High findings; Medium and Low filed as `p3-09-theme-reference-case-book.m1-round-1-low`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; its Medium added to `.m1-round-1-low` as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
