---
id: p6-f03-05b-match-the-approved-course-layout.m1-gathered
title: "Course layout follow-ups: the sample's side notes and answer-key line from layout, its line heights, extras label, bold numbers, table lead and title breaks"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/test/render.test.ts, ebook-app/test/layout.test.ts, ebook-app/src/modules/languages/catalogue/f03]
depends_on: [p6-f03-05b-match-the-approved-course-layout, p6-f04-02-disclaimer-page-drawn, p4-render-speed-theme-dict]
milestone: side
repo: ebook-app
severity: Medium
source: review of p6-f03-05b-match-the-approved-course-layout round 1, 2026-12-30, findings 3-8
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-30T22:40:51+0530
branch: card/p6-f03-05b-match-the-approved-course-layout.m1-gathered
created: 2026-12-30
---

# p6-f03-05b-match-the-approved-course-layout.m1-gathered — Course layout follow-ups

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

Source: review of `p6-f03-05b-match-the-approved-course-layout` round 1, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 high),
Mediums 3-4 and Lows 5-8, copied word for word below (`review-loop.md` §Follow-up cards). Its Mediums 1-2 were fixed on that
card, in-loop, by the coordinator's decision.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | book.typ:328-334 (input from `layout`) | Author's gap, confirmed: the side notes for tips, quiz, Q&A and checklist ("How to use these", "Answers", "Your own words", "Next step"), the worksheet note's second sentence and the answer key's opening line are not in `RenderInput`. I checked the chapter, extras and answer-key keys in the composed JSON. Follow-up for `layout`. Not one of AC1's named departures. | Pages 7, 8, 9 and 25 (and the same pages in chapters 2-4) have no note where `sample-screen.pdf` has one, so the owner's book differs from the approved theme there. |
| 4 | Medium | book.typ:29-30 (`span`: top-edge 0.8em, bottom-edge -0.2em) | Single-line boxes are 1em tall, so pages are denser than the sample and interior pages drift from its page map. The page count and the openers and answer key still match, so AC2 holds. This is inside `render`. | Pages 9, 14, 19 and 24 hold only the self-check table and are about 3/4 blank, where the sample's pages are full. Section 1.3 starts on page 6, not 7; the quiz and Q&A share page 8 where the sample has worksheet and quiz there. |
| 5 | Low | book.typ:200 (input from `layout`) | Author's gap, confirmed: the extras line joins the extras headings with " · ", because the sample's short label is not in the input. | The extras line wraps onto two lines in every chapter of the contents (page 4) and on every opener; the sample has one short line ("Tips, worksheet, quiz, questions, self check"). |
| 6 | Low | book.typ:320, 417, 452 | Author's gap, confirmed: tip numerals use the `calloutLabel` style, and the opener-list numbers and model-answer numbers are regular weight because they have no styles of their own. Belongs with `p6-f03-04-compose-course-book.m2-gathered`. | Opener lists (pages 5, 10, 15, 20) and the answer key (page 25) show "1.1" and "1." in regular weight where the sample sets them bold. |
| 7 | Low | book.typ:339 | `lead` counts the side note's height, but the table sits in the main column beside the note, so the lead is overstated by about the note's height minus the heading's. AC3 still holds: the header repeats and no heading is left alone. | A titled worksheet table of 34 or 35 rows is split across pages 7-8, although it fits whole below its heading. The same table without a title moves whole to page 8. |
| 8 | Low | book.typ:162-166, 370-371 | Smaller arrangement differences not named in AC1. | The cover and title-page titles use the full width ("Organise Your Home in Small / Steps") where the sample breaks after "Your". Quiz numbers run inline ("1. How long…") where the sample hangs them in their own column. |

## Why these dependencies

`p6-f03-05b-match-the-approved-course-layout` made the element library (`book.typ`) and the real-engine tests these findings
are about. Findings 3 and 5 need text `layout` does not yet put in `RenderInput` (the side notes, the answer key's opening
line, a short extras label); finding 6 needs styles of its own (`layout`'s style table). `layout`'s own tests are
`test/layout.test.ts` (module map: `layout` row 3).

## Acceptance criteria

- [ ] AC1 — round 1 Medium 3, verbatim (book.typ:328-334 (input from `layout`)): "Author's gap, confirmed: the side notes for tips, quiz, Q&A and checklist ("How to use these", "Answers", "Your own words", "Next step"), the worksheet note's second sentence and the answer key's opening line are not in `RenderInput`. I checked the chapter, extras and answer-key keys in the composed JSON. Follow-up for `layout`. Not one of AC1's named departures." Concrete failure: "Pages 7, 8, 9 and 25 (and the same pages in chapters 2-4) have no note where `sample-screen.pdf` has one, so the owner's book differs from the approved theme there." A test with the real engine shows it gone.
- [ ] AC2 — round 1 Medium 4, verbatim (book.typ:29-30 (`span`: top-edge 0.8em, bottom-edge -0.2em)): "Single-line boxes are 1em tall, so pages are denser than the sample and interior pages drift from its page map. The page count and the openers and answer key still match, so AC2 holds. This is inside `render`." Concrete failure: "Pages 9, 14, 19 and 24 hold only the self-check table and are about 3/4 blank, where the sample's pages are full. Section 1.3 starts on page 6, not 7; the quiz and Q&A share page 8 where the sample has worksheet and quiz there." A test with the real engine shows it gone.
- [ ] AC3 — round 1 Low 5, verbatim (book.typ:200 (input from `layout`)): "Author's gap, confirmed: the extras line joins the extras headings with " · ", because the sample's short label is not in the input." Concrete failure: "The extras line wraps onto two lines in every chapter of the contents (page 4) and on every opener; the sample has one short line ("Tips, worksheet, quiz, questions, self check")." A test with the real engine shows it gone.
- [ ] AC4 — round 1 Low 6, verbatim (book.typ:320, 417, 452): "Author's gap, confirmed: tip numerals use the `calloutLabel` style, and the opener-list numbers and model-answer numbers are regular weight because they have no styles of their own. Belongs with `p6-f03-04-compose-course-book.m2-gathered`." Concrete failure: "Opener lists (pages 5, 10, 15, 20) and the answer key (page 25) show "1.1" and "1." in regular weight where the sample sets them bold." A test with the real engine shows it gone.
- [ ] AC5 — round 1 Low 7, verbatim (book.typ:339): "`lead` counts the side note's height, but the table sits in the main column beside the note, so the lead is overstated by about the note's height minus the heading's. AC3 still holds: the header repeats and no heading is left alone." Concrete failure: "A titled worksheet table of 34 or 35 rows is split across pages 7-8, although it fits whole below its heading. The same table without a title moves whole to page 8." A test with the real engine shows it gone.
- [ ] AC6 — round 1 Low 8, verbatim (book.typ:162-166, 370-371): "Smaller arrangement differences not named in AC1." Concrete failure: "The cover and title-page titles use the full width ("Organise Your Home in Small / Steps") where the sample breaks after "Your". Quiz numbers run inline ("1. How long…") where the sample hangs them in their own column." A test with the real engine shows it gone.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f03-05b-match-the-approved-course-layout.md` §Review, §Handoff log | the findings, and what was left for `layout` |
| `projects/ebook-generator/design/book-themes/course-workbook/sample-screen.pdf`, `sample-screen.html`, `theme.css`, `style-spec.md` | the approved notes, labels, line heights and weights |
| `ebook-app/src/modules/layout/types.ts`, `ebook-app/src/modules/layout/templates/course.ts`, `ebook-app/src/modules/layout/themes/course.ts` | what `RenderInput` carries |
| `ebook-app/src/modules/languages/catalogue/f03/en.ts`, `hi.ts` (the `book.*` keys only) | fixed text in each language |
| `ebook-app/src/modules/render/adapters/typst/book.typ`, `ebook-app/test/render.test.ts`, `ebook-app/test/layout.test.ts` | the library and its tests |

The real-engine tests need Typst 0.15.1 and the theme fonts (milestones §A, the owner's step): `RENDER_TYPST_PATH` and
`RENDER_FONT_DIR`. No agent downloads or installs them. New fixed text goes into the language catalogue: if that module must
change and is not declared here, stop and release to `todo/` for the planner (implementer §Scope discipline).

## Out of scope

- The style-table values `p6-f03-04-compose-course-book.m2-gathered` holds (AC4 here adds styles only where a number needs a
  weight of its own; if that card is open, coordinate through it).
- Hindi (`p6-f03-05a-render-hindi`), print formats (feature 08).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Opus 5.5 at `high`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: seeded from `p6-f03-05b-match-the-approved-course-layout` round 1, findings
  3-8 verbatim (finding 3 first), by the coordinator's instruction (milestone side). It shares `test/render.test.ts` and
  `render` with `p6-f03-05-render-screen-pdf.m1-gathered`; the claim guard keeps the two apart. Not claimed.
- 2026-12-30 coordinator: depends_on gained `p6-f04-02-disclaimer-page-drawn` (milestone B, same layout and render modules) so this side card cannot block B.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-30 implementer (s-Prashants-MacBook-Pro-f3ccb5d7): **stopped before any edit, scope discipline (implementer §Scope
  discipline; this card's §Files to load).** AC1 and AC3 need new fixed text in the book's language, which lives only in
  `ebook-app/src/modules/languages/catalogue/f03/en.ts` and `hi.ts` (ADR 0011: a card names its words as
  `…/languages/catalogue/<fNN>`), and that folder is not in `modules:`. Checked on `cbb7091` (origin/master): no catalogue
  folder holds any of the wordings (`grep -rn` over `src/`). The wordings `sample-screen.html` needs, eight or more new
  `book.*` keys in English and Hindi: the side-note label and text of tips ("How to use these" / "Pick one tip and try it this
  week. Come back to the others next week."), quiz ("Answers" / "Check your answers in the answer key at the back of the
  book."), Q&A ("Your own words" / "Write two or three sentences for each. A model answer is in the answer key.") and
  checklist ("Next step" / "Any “Not yet”? Read that section again before you move on.", a `key` callout); the answer key's
  opening line ("Quiz answers are letters. The questions and answers section shows a model answer; your own words may
  differ."); the worksheet note's second sentence ("Write straight onto the page, or copy it into a notebook."); and AC3's short extras names (contents: "Tips, worksheet, quiz, questions,
  self check"; opener list: "Tips, worksheet, quiz, questions and self check"), built from the ordered extras only. Nothing
  was edited; worktree removed, branch `card/…m1-gathered` had no commits. Recommended re-cut (owner-delegated 2026-12-30:
  recommended option): add `ebook-app/src/modules/languages/catalogue/f03` to `modules:` and keep the six ACs on one card
  (AC2, AC4-AC6 are inside `layout` and `render` and need no catalogue change; splitting them off would put two cards on
  `book.typ` and `test/render.test.ts` at once). Watch: `p6-f12-08`, `p6-f03-13`, `-14`, `-15` in `todo/` also name
  `catalogue/f03`, so the claim guard will serialise with them. Released to `todo/` for the planner.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: released to todo/. scope: AC1 and AC3 need new book.* keys in languages/catalogue/f03, not in modules; planner to re-cut (add the folder)
- 2026-12-30 coordinator: `modules:` widened with `ebook-app/src/modules/languages/catalogue/f03` for the AC1/AC3 wording; all six ACs stay on this card (owner-delegated 2026-12-30: recommended option).
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: paused for the render-speed fix (owner asked 2026-12-30); resume from the same branch or cut fresh after it merges. No commits were made; worktree and local branch removed. Design notes for the resumer (owner-delegated 2026-12-30: recommended option): AC1 as `note: Callout | null` on each `Extra` (checklist's a key-point note; the worksheet's text is its instructions plus the fixed second sentence) and a `note: Run` on the answer-key part built from one sentence per kind present (quiz, Q&A); AC3 as two runs on the chapter part (contents list joined with ", ", opener list with ", " and a catalogue " and "), from per-extra short-name keys; AC4 as new styles for the opener-list and quiz numbers, tip numerals and model-answer numbers; AC2 by giving each line box its style's line height (half-leading on `top-edge`/`bottom-edge`, leading 0); AC6 by balancing titles (narrowest width with the same line count, as `text-wrap: balance`) and hanging quiz numbers in their own column, which changes the two parent tests that find a question as `"N. question"`. Hindi wording is to be machine-made and marked for review.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: released to todo/. paused: render speed fix first
- 2026-12-30 coordinator: if this card makes render draw the contents extras row from `ContentsEntry.extras` (layout, merged with p6-f03-04.m1), also label each extra by its `id` (`chapter-N-extras-<kind>`); render today labels only `<chapter-N-extras>`, so a link to `entry.extras.target` would point at a missing label (p6-f03-04.m1 round 1 Low 1).
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: claimed.
