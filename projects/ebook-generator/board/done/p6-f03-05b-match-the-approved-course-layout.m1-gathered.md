---
id: p6-f03-05b-match-the-approved-course-layout.m1-gathered
title: "Course layout follow-ups: the sample's side notes and answer-key line from layout, its line heights, extras label, bold numbers, table lead and title breaks"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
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
review_round: 2
review_lines: 1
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

- [x] AC1 — round 1 Medium 3, verbatim (book.typ:328-334 (input from `layout`)): "Author's gap, confirmed: the side notes for tips, quiz, Q&A and checklist ("How to use these", "Answers", "Your own words", "Next step"), the worksheet note's second sentence and the answer key's opening line are not in `RenderInput`. I checked the chapter, extras and answer-key keys in the composed JSON. Follow-up for `layout`. Not one of AC1's named departures." Concrete failure: "Pages 7, 8, 9 and 25 (and the same pages in chapters 2-4) have no note where `sample-screen.pdf` has one, so the owner's book differs from the approved theme there." A test with the real engine shows it gone.
- [x] AC2 — round 1 Medium 4, verbatim (book.typ:29-30 (`span`: top-edge 0.8em, bottom-edge -0.2em)): "Single-line boxes are 1em tall, so pages are denser than the sample and interior pages drift from its page map. The page count and the openers and answer key still match, so AC2 holds. This is inside `render`." Concrete failure: "Pages 9, 14, 19 and 24 hold only the self-check table and are about 3/4 blank, where the sample's pages are full. Section 1.3 starts on page 6, not 7; the quiz and Q&A share page 8 where the sample has worksheet and quiz there." A test with the real engine shows it gone.
- [x] AC3 — round 1 Low 5, verbatim (book.typ:200 (input from `layout`)): "Author's gap, confirmed: the extras line joins the extras headings with " · ", because the sample's short label is not in the input." Concrete failure: "The extras line wraps onto two lines in every chapter of the contents (page 4) and on every opener; the sample has one short line ("Tips, worksheet, quiz, questions, self check")." A test with the real engine shows it gone.
- [x] AC4 — round 1 Low 6, verbatim (book.typ:320, 417, 452): "Author's gap, confirmed: tip numerals use the `calloutLabel` style, and the opener-list numbers and model-answer numbers are regular weight because they have no styles of their own. Belongs with `p6-f03-04-compose-course-book.m2-gathered`." Concrete failure: "Opener lists (pages 5, 10, 15, 20) and the answer key (page 25) show "1.1" and "1." in regular weight where the sample sets them bold." A test with the real engine shows it gone.
- [x] AC5 — round 1 Low 7, verbatim (book.typ:339): "`lead` counts the side note's height, but the table sits in the main column beside the note, so the lead is overstated by about the note's height minus the heading's. AC3 still holds: the header repeats and no heading is left alone." Concrete failure: "A titled worksheet table of 34 or 35 rows is split across pages 7-8, although it fits whole below its heading. The same table without a title moves whole to page 8." A test with the real engine shows it gone.
- [x] AC6 — round 1 Low 8, verbatim (book.typ:162-166, 370-371): "Smaller arrangement differences not named in AC1." Concrete failure: "The cover and title-page titles use the full width ("Organise Your Home in Small / Steps") where the sample breaks after "Your". Quiz numbers run inline ("1. How long…") where the sample hangs them in their own column." A test with the real engine shows it gone.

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card; not a chain card: `chain.sh` exit 3) on
  2026-12-30, 3 items fixed before release: `lines` kept two parameters it no longer read (dropped, its five callers updated);
  the AC5 test was checked to fail with the old lead (`calc.max(head, note) + s3` put back locally: "28 rows: whole beside the tall
  note true, beside the short one false"), so it pins the fix and not only the keep-whole rule; a misworded comment.
- Real engine (the (t) run below had no `RENDER_TYPST_PATH`, so its real-engine tests skipped): at `f7a11bf`, Typst 0.15.1 (sha256
  `a6fb5786…6b46`) and the four theme font files whose sha256 `DRAWN.fonts` lists, `test/render.test.ts` +
  `test/layout.test.ts` + `test/languages-catalogue.test.ts` 124 tests, 124 pass, 0 fail, 0 skipped (the recorded PDFs
  included); `test/generation.test.ts --test-name-pattern "real engine"` 83 tests, 83 pass (the whole real fit matrix,
  N = 24 to 60, and the two N = 33 / 7-chapter refusals), so `generation.test.ts`, which imports `layout` and `render` and is
  outside this card's modules, needed no edit.
- Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52803835345 on `f7a11bf`: Success
  (tsc, `npm test` tests 1110, pass 992, fail 0, skipped 118, build).
- Round 1 fixes (High 1, Low 2), at `2ba407c` (origin/master `45090ba` merged in): real engine as above, render + layout +
  languages-catalogue 126 tests, 126 pass (the recorded PDFs included, re-pinned); generation real engine 83/83. Mutants of the
  fix checked locally: `room = 0pt` and the old zero-width `measure(block(width: 100%, head))` each fail the new High 1 test.
  Full suite: https://github.com/kindimelokids/ebook-app/actions/runs/52812196903 on `2ba407c`: Success (tsc, `npm test` tests
  1158, pass 1038, fail 0, skipped 120, build).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-05b-match-the-approved-course-layout.m1-gathered at `2ba407c` (base `fb9681f`), 2026-12-31: OK, all checks passed. Review tier: full (effort high): 280 changed source lines, over 200.
  The card's tests (`pre-review.sh --tests`): 3 file(s), 3 pass, 0 fail: `test/generation.test.ts` pass, `test/layout.test.ts` pass, `test/render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/layout.test.ts:1045` p6-f03-05b.m1 AC1: each extra carries the side note the sample gives it, in the book's language; the checklist's is a key point (pass, f6fcef1); `test/layout.test.ts:1068` p6-f03-05b.m1 AC1: the answer key opens with the sample's line, a sentence for each kind of answer it holds (pass, f6fcef1); `test/render.test.ts:954` real engine, AC1 (p6-f03-05b): the cover sets its title first, then its subtitle and picture, and the author at the foot (pass, 0df2f74); `test/render.test.ts:970` real engine, AC1 (p6-f03-05b): callouts are in the side column on the outer side of their page, the text beside them (pass, 0df2f74); `test/render.test.ts:989` real engine, AC1 (p6-f03-05b): the contents title, each section heading and each extras heading has an accent rule under it (pass, 0df2f74); `test/render.test.ts:1008` real engine, AC1 (p6-f03-05b): writing areas are grey fields, one write line high in a worksheet and three under a question (pass, 0df2f74); `test/render.test.ts:1032` real engine, AC1 (p6-f03-05b): quiz options are in two columns, and so is the answer key (pass, 0df2f74); `test/render.test.ts:1053` real engine, AC1 (p6-f03-05b): the contents have dotted leaders and, after each chapter's sections, an extras line with its page (pass, 0df2f74); `test/render.test.ts:1147` real engine, AC1 (p6-f03-05b): a block is at least as tall as its side column, so the next callout starts below it (pass, 0df2f74); `test/render.test.ts:1530` real engine, p6-f03-05b.m1 AC1: each extra's note is in the side column level with its heading, and the answer key opens with its line (pass, f6fcef1) | yes |
  | AC2 | `test/render.test.ts:942` real engine, AC2 (p6-f03-05b): the English sample makes the approved 26 pages, on the sample's page map (pass, 0df2f74); `test/render.test.ts:1553` real engine, p6-f03-05b.m1 AC2: a line box is its style's line height, and the English sample is on the sample's page map, page by page (pass, f6fcef1) | yes |
  | AC3 | `test/layout.test.ts:1085` p6-f03-05b.m1 AC3: the extras line is the sample's short one: commas in the contents, "and" before the last on the opener (pass, f6fcef1); `test/render.test.ts:1092` real engine, AC3 (p6-f03-05b): a worksheet table that fits on a page but not below its heading moves with the heading, or breaks with its header (pass, 0df2f74); `test/render.test.ts:1578` real engine, p6-f03-05b.m1 AC3: each chapter's extras line is the sample's short one, on one line in the contents and on its opener (pass, f6fcef1) | yes |
  | AC4 | `test/layout.test.ts:1107` p6-f03-05b.m1 AC4: a chapter in a theme with no opener, tip or quiz number style, or an answer key with no answer number style, fails at compose, naming it (pass, f6fcef1); `test/render.test.ts:1123` real engine, AC4 (p6-f03-05b): a tip, a question or a callout taller than a page breaks across pages, and none of its text runs off the page (pass, 0df2f74); `test/render.test.ts:1590` real engine, p6-f03-05b.m1 AC4: opener-list, tip, quiz and model-answer numbers are set bold, each in its own style (pass, f6fcef1) | yes |
  | AC5 | `test/render.test.ts:1615` real engine, p6-f03-05b.m1 AC5: a worksheet table that fits below its heading is kept whole, however tall the note beside it (pass, f6fcef1) | yes |
  | AC6 | `test/render.test.ts:1648` real engine, p6-f03-05b.m1 AC6: the cover and title page titles are balanced as the sample breaks them, and quiz numbers hang in their own column (pass, f6fcef1) | yes |

  ```
  pre-review p6-f03-05b-match-the-approved-course-layout.m1-gathered: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-31/p6-f03-05b-match-the-approved-course-layout.m1-gathered
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (f6fcef1) precedes the first commit that touches src/ (f7a11bf)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 3 test file(s) are this card's: test/generation.test.ts test/layout.test.ts test/render.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/render.test.ts
  REVIEW full (effort high): 280 changed source lines, over 200
  OK pre-review p6-f03-05b-match-the-approved-course-layout.m1-gathered: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Opus 5.5 at `high`.
- Round 1:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/render/adapters/typst/book.typ:493 (`answer-key`: `let room = text-height(theme) - measure(block(width: 100%, head)).height - step(theme, 3)`) | Regression this card introduced. With no width given, `measure` lays out `block(width: 100%)` at almost zero width, so every word goes on a line of its own. The base measured only the two-word title that way. Now `head` also holds the new 18-word note, so the measured head is 314pt where the real head is 69.7pt, and `room` drops from about 657pt (base) to 380.43pt (about 625pt if measured at the text width). The key's "balanced when the chapters fit on one page" rule therefore switches off for any key whose best split lies between 380pt and about 625pt. The English sample only just passes (split 360.95pt), and no test covers balancing: setting `room = 0pt` fails none of the 16 p6-f03-05b tests. Only the byte-hash test would notice. | Input: the English sample with one sentence ("Keep a short note of it on the fridge door.") added to the first model answer of chapters 1 and 2. Group heights are 208/180/180/180pt and the split is 388.95pt, over 380.43. Page 25 is set 3+1: chapters 1-3 in the left column, chapter 4 alone at the top of the right one, which is about three-quarters empty. At base c036cb0 the same content is balanced 2+2 (room 657pt, after: 2), and with `head` measured at the text width it is 2+2 again. The sample's `.key2` is balanced (`column-count: 2`). A 3-chapter book whose groups are 190-213pt each gets all three chapters in the left column and an empty right one. |
| 2 | Low | book.typ:520-522 (`back-cover` title) | The same kind of gap as finding 8, on a page its concrete failure did not name: the back-cover title is not balanced, and the sample's `.back .btitle` has `text-wrap: balance`. | Page 26 shows "Organise Your Home in Small / Steps" where `sample-screen.pdf` page 26 breaks "Organise Your / Home in Small Steps". |

Notes:
- Real engine Typst 0.15.1; render, layout and languages-catalogue 124/124 (hash test included); generation real-engine 83/83; pre-review all PASS, full tier. Clean trial merge with c6cbc2b; tsc clean.
- Tests first (f6fcef1 fails 10 layout tests on behaviour). Boundaries respected.
- AC1-AC6 match the approved sample page by page (pages rasterised side by side).
- Changes to existing tests are legitimate (hash re-pins, quiz lookups, short names, subtitle helper, fixture notes).
- Mutants: 15 tried, 14 killed; survivors: `ruled` inset, the note's key ground (byte-hash only), room = 0pt (finding 1).
- Hindi wording needs a Hindi speaker's review.
````

- Round 2:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| — | — | — | No findings. | — |

Notes:
- Card and tier: implementation card, not a chain card (`chain.sh` exits 3); no `tests/PENDING` line. `pre-review.sh --tests` at head `2ba407c`: all checks passed, full tier (280 source lines); generation, layout and render pass.
- CI: run 52812196903 on `2ba407c86d80`, completed, success (GitHub API).
- Real engine (Typst 0.15.1, the four theme fonts): render + layout + languages-catalogue 126 tests, 126 passed, 0 failed, 0 skipped, including the round 1 High 1 and Low 2 tests and the byte-hash test.
- High 1 resolved: `book.typ:494` measures `measure(head, width: width * 2 + gutter)`. Measured head 69.66pt (old 314.06pt); `room` 624.83pt (English) and 638.83pt (Hindi); best split 360.95pt (sample) and 388.95pt (fridge-door case); three-chapter case splits 1+2. Both mutants (`room = 0pt`; old `measure(block(width: 100%, head))`) fail the High 1 test.
- Low 2 resolved: back cover uses `balanced(theme, part.title)` (`book.typ:514`); page 26 reads "Organise Your / Home in Small Steps".
- Hash re-pins legitimate: comparing `f7a11bf` with the new head for the English sample, the 24-page order and longCourse(56), only the back cover differs (title line break; same x, y and size); answer key unchanged; Hindi hash unchanged.
- No new defects: the fix touches only `book.typ` and `test/render.test.ts`; the merge of `45090ba` changes none of the card's files; balancing is stricter than at the base; `spacing: 0pt` kept.
- Not verified: full `npm test` locally (CI covers it); the Hindi wording still needs a Hindi speaker's review.
````

- coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52830399715 (at `d37ac62`, the branch head with origin/master `4b2f181` merged in). The narrow suite was `tsc`, `test/layout.test.ts` and `test/render.test.ts`: 119 tests, 84 pass, 0 fail, 35 skipped (the real-engine tests, as no Typst is installed in the merge worktree; they passed locally at `2ba407c`, 126 of 126). Before that head: run 52827017036 at `888dff8` failed only `test/pg-shared.test.ts:313` ("timed out waiting for the orphaned second test to answer", a timing test outside the card's modules), so an empty commit `50a6a78` on the same tree re-ran CI (run 52828767102, success); master moved twice while CI ran, and each move was merged in normally.
- Open after closure (owner-delegated 2026-12-30: recommended option): the Hindi wording review is `p6-f03-05b-match-the-approved-course-layout.m2-hindi-wording-review`, and the chapter-title balancing (AC6 residual) is `p6-f03-05b-match-the-approved-course-layout.m3-chapter-title-balance`. Both are Medium cards in `todo/`.
- Closure: Passed (round 2 `VERDICT: PASS`, no findings), 2026-12-31. Merged by `merge-card.sh` as `2ff128b` on the app's master (coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52830399715 at `d37ac62`).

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
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: pre-review at `f7a11bf`: OK, all checks passed; the card's tests 3 pass, 0 fail; review tier full (effort high).
- 2026-12-30 implementer (s-Prashants-MacBook-Pro-54179e75): built at `f7a11bf` (tests first at `f6fcef1`), branch
  `card/p6-f03-05b-match-the-approved-course-layout.m1-gathered`, base `c036cb0`. Choices (each owner-delegated 2026-12-30:
  recommended option):
  - AC1: `note: Callout` on every `Extra` (never null: the sample gives every extra one), labels and texts in `catalogue/f03`
    (`book.note.*`); the worksheet's note is labelled with its heading and opens with its instructions, so `Extra.instructions`
    is gone; the checklist's is a key point. `note: Run` on the answer key, one sentence for each kind it holds
    (`book.answerKey.note.mcqs`, `.qna`). Hindi wordings machine-made, marked in `hi.ts` for a Hindi speaker's review.
  - AC2: `span` gives each line box its style's line height (half the leading on each edge), `lines` adds nothing between lines.
    That alone left 1.3 on page 6 and the worksheet starting under the tips on page 7, so two more CSS heights: the h2 rule and the
    h3 chip now take their box's height (`ruled`, the chip's inset), a quiz question has no gap above its options (`.mcq .q` has
    none), a table that ends a worksheet has nothing under it; and an extra that fits on a page is kept on one (the sample sets
    every extra so; style-spec's fit rules: one that does not fit "takes the next page"), a longer one flows on as before.
    Result: 26 pages on the sample's map, page by page (x.1-x.2, x.3 + summary + tips, worksheet + quiz, questions + self check).
  - AC3: `ContentsEntry.extras.text` and a new `openerExtras: Run | null` on the chapter part, from short-name keys
    (`book.extras.short.*`), joined with ", " (the opener's last with `book.list.and`), first letter capitalised in the book's
    locale. The two parent tests of p6-f03-04.m1 AC2 that pinned the " · " join now expect the short names. `render` draws the
    contents' extras row from the entry itself and labels every extra by its `id` (the coordinator's note), so `book` no longer
    builds `chapters` for the contents: the p4-render-speed allowlist shrank by those two lines, none added.
  - AC4: styles `openerNumber`, `tipNumber`, `quizNumber`, `answerKeyNumber` (theme.css `.inthis b`, `.tips li::before`,
    `.mcq .q span.n`, `.key2 p b`), read by `render` without a run, so `checkStyles` requires them on chapter and answer-key parts.
  - AC5: the first table's lead is the heading and its gap; the note beside it no longer counts.
  - AC6: `balanced` (narrowest width with the same line count) on the cover and title-page titles only; chapter titles are
    headings whose body is the PDF bookmark, and one line in the sample, so they are left as they were. Quiz numbers hang in a
    column of their own (s4 + s2 gap); questions-and-answers numbers stay inline, as the sample sets them.
  - Parent tests adapted: two find a quiz question by its text (its number is a run of its own), the subtitle-room helper counts
    half the leading under a line, the contents' extras line is found by its entry's text, the layout fixtures give an answer
    key its `note` and an extra its `note`, `THEME_CSS` lists the four styles. The recorded PDFs (p4-render-speed AC1) are this
    card's, named in the comment; longCourse(56) is 303 pages now (was 302).
  Residual: the Hindi wordings need a Hindi speaker's review; the sample's own page map is static HTML, so the "kept on one page"
  rule makes a chapter's extras leave white space at a page's foot where an extra does not fit (as the sample does on page 7).
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). built at f7a11bf: notes, line heights, short extras line, bold numbers, lead, balanced titles; CI run 52803835345 Success
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: released to in-progress/. round 1 FAIL: High 1 (answer-key room measured at zero width), Low 2 folded (back-cover title balanced) by coordinator exception
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: pre-review at `2ba407c`: OK, all checks passed; the card's tests 3 pass, 0 fail; review tier full (effort high).
- 2026-12-31 implementer (s-Prashants-MacBook-Pro-54179e75): round 1 fixed, tests first (`63c060b`), fix `1a9416e`, merge of
  origin/master `2ba407c`. High 1: `answer-key` measures its head (title and line) at the text's width,
  `measure(head, width: width * 2 + gutter)`, so `room` is about 625 pt again, not 380 pt; new real-engine test
  `test/render.test.ts` "round 1 High 1": the sample 2+2, the review's input (the fridge-door sentence in chapters 1 and 2) 2+2,
  three chapters on both columns. Low 2, folded by the coordinator's exception to rule 6 (2026-12-30): the back-cover title is
  `balanced` as the cover's; test "round 1 Low 2" reads "Organise Your / Home in Small Steps" on page 26. The drawing changed, so
  the three English PDFs of `DRAWN` are re-pinned, the reason in its comment; the Hindi sample's is unchanged.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 2). round 2: High 1 fixed (key head measured at text width), Low 2 folded; CI run 52812196903 Success at 2ba407c
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to done/. round 2 PASS
