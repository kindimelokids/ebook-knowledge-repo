---
id: p6-f03-05b-match-the-approved-course-layout
title: "The Course book's screen PDF follows the approved sample's arrangement, and the English sample makes its 26 pages"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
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
review_round: 1
review_lines: 1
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

- [x] AC1 — Finding 3, verbatim: "The element library departs from the approved `design/book-themes/course-workbook/sample-screen.pdf`, compared page by page as PNG. Callouts are always in the right column, where the sample puts them on the outer side. There are no rules under headings. Write areas are lines instead of grey fields. MCQ options are in one column (sample: two). The answer key is in one column (sample: two). Contents has no leader rules and no extras line. The cover puts the picture first and the title at the bottom (sample: title first)." Each departure it names is gone: the screen PDF of the English sample, compared page by page as PNG with `sample-screen.pdf`, shows the sample's arrangement for each.
- [x] AC2 — The English sample makes 26 pages as the approved sample does.
- [x] AC3 — `p6-f03-05` round 2, Medium 4, verbatim (src/modules/render/adapters/typst/book.typ:187-188 (with :193)): "`fits` compares the table with an empty page, not with the room left after the sticky heading, title and instructions that come before it. A worksheet table almost a page tall is kept whole and moved on, and the heading block is left alone on a page. The schema allows `blankRows` up to 20. Measured: a table of 1 row and 16 blank rows. With no title or instructions, page 8 holds only "Worksheet" and the table is on page 9, so the book is 30 pages where 17 blank rows gives 29. With a title, page 7 ends with the heading, title and instructions over an empty half-page. There is no overflow." Concrete failure: "A worksheet whose table has about 14-16 blank rows prints a page with only a heading, then the table without it, and the book gets a page longer." A test shows it gone: a worksheet table that fits on a page but not in the room left below its heading moves with its heading, or breaks with its header repeated, and no page holds a heading alone.
- [x] AC4 — `p6-f03-05` round 2, Medium 5, verbatim (src/modules/render/adapters/typst/book.typ:172 (`together`)): "A group kept together that is taller than a page runs off the bottom of the page, and that is not reported. Tested with a tip of about 1,600 words (the schema sets no length limit; a user edit could do it): page 8 holds "Tips" alone, page 9's text runs over the folio and off the page, and `overflows` is `[]`. The same happens for a Q&A question that long. Before this round the text broke across pages." Concrete failure: "Text is silently lost from the PDF. Generated tips are 1-2 sentences, so this needs an unusual edit; hence Medium." A test shows it gone: a kept-together group taller than a page breaks across pages, or is reported, and no text runs off the page.
- [x] AC5 — `p6-f03-05`'s criteria still hold: every test in `test/render.test.ts` passes, the real-engine ones included.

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card; not a chain card: `chain.sh` exit 3) on 2026-12-30, 3 items fixed before release: a side column taller than a page now drops into the main column instead of running off it (with a test), the contents' extras line no longer depends on a chapter having sections, and the AC3 sweep was moved into the window where a table fits a page but not below its heading (it now fails when the room-left check is removed; checked by reverting it locally).
- Branch `card/p6-f03-05b-match-the-approved-course-layout` at `0bd584f` (pushed), based on `origin/master` `2088475`. Commits: `5bac3e9` failing tests (all 9 new tests failed on the old library), `bfc9e7f` test updates, `0bd584f` the library.
- Full `npm test` with the real Typst 0.15.1 and the theme fonts (`RENDER_TYPST_PATH`, `RENDER_FONT_DIR` on scratch copies): **649 tests, 649 pass, 0 fail, 0 skipped**. Then `tsc --noEmit`: exit 0. Then `npm run build`: exit 0. `test/render.test.ts` alone: 47 pass.
- Regression checks by reverting locally: without the room-left `lead` the AC3 test fails (chapter 7, 36 rows: the header is not on the heading's page); with kept-together groups never breakable the AC4 test fails; with the side column only capped at a page the AC4 callout case fails.
- English sample: 26 pages, openers on 5, 10, 15, 20, answer key on 25, overflows `[]`. Compared page by page as PNG with `sample-screen.pdf` (both drawn with Typst at 60 ppi).
- `pre-review.sh` output:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f03-05b-match-the-approved-course-layout: all checks passed
```
- Round 1 findings 1-2, fixed in-loop as a recorded exception to rule 6 (coordinator decision 2026-12-30; tests only, no code
  change), commit `74cb0fd`: a real-engine test that a block is as tall as its side column (a section of "Start small." with a
  two-sentence key point, then a section with a callout: no callout is drawn over another) **kills M22** (deleting
  `if hs > hh + hb { v(hs - hh - hb) }`: "a callout (top 254.2 mm) is drawn over the one above it (bottom 235.8 mm)"); the AC4
  test adds a tip and a question of 700 words, between one and two pages tall, which **kills M20** (`<= 2 * text-height(input)`
  in `together`: "it breaks across pages"). Both checked by applying the mutant locally. Then, one at a time:
  `test/render.test.ts` with the real Typst 48/48; full `npm test` **650 tests, 650 pass, 0 fail, 0 skipped**; `tsc --noEmit` 0;
  `npm run build` 0; `pre-review.sh` all five checks PASS, "OK pre-review ...: all checks passed".

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Opus 5.5 at `high` (coordinator decision 2026-12-30).
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/render/adapters/typst/book.typ:256 (test/render.test.ts, AC1 callout test) | No test covers the guard `if hs > hh + hb { v(hs - hh - hb) }`, which makes a block at least as tall as its side column. Mutant M22 deletes the line and all 47 render tests still pass. | Ran it on a section whose body is "Start small." (no figure) with a two-sentence key point. With M22, the next section's "Tip" callout is drawn over the key point's last two lines, and the suite stays green. The shipped code is correct; the gap is that nothing catches a regression. |
| 2 | Medium | test/render.test.ts, AC4 test (1600 words) | The AC4 test only uses a group about 2.9 pages tall, so the one-page limit is never pinned. Mutant M20 (`<= 2 * text-height(input)` in `together`) survives. | A tip or question 1 to 2 pages tall (for example after a user edit) would run off the foot of the page again, and no test would fail. |
| 3 | Medium | book.typ:328-334 (input from `layout`) | Author's gap, confirmed: the side notes for tips, quiz, Q&A and checklist ("How to use these", "Answers", "Your own words", "Next step"), the worksheet note's second sentence and the answer key's opening line are not in `RenderInput`. I checked the chapter, extras and answer-key keys in the composed JSON. Follow-up for `layout`. Not one of AC1's named departures. | Pages 7, 8, 9 and 25 (and the same pages in chapters 2-4) have no note where `sample-screen.pdf` has one, so the owner's book differs from the approved theme there. |
| 4 | Medium | book.typ:29-30 (`span`: top-edge 0.8em, bottom-edge -0.2em) | Single-line boxes are 1em tall, so pages are denser than the sample and interior pages drift from its page map. The page count and the openers and answer key still match, so AC2 holds. This is inside `render`. | Pages 9, 14, 19 and 24 hold only the self-check table and are about 3/4 blank, where the sample's pages are full. Section 1.3 starts on page 6, not 7; the quiz and Q&A share page 8 where the sample has worksheet and quiz there. |
| 5 | Low | book.typ:200 (input from `layout`) | Author's gap, confirmed: the extras line joins the extras headings with " · ", because the sample's short label is not in the input. | The extras line wraps onto two lines in every chapter of the contents (page 4) and on every opener; the sample has one short line ("Tips, worksheet, quiz, questions, self check"). |
| 6 | Low | book.typ:320, 417, 452 | Author's gap, confirmed: tip numerals use the `calloutLabel` style, and the opener-list numbers and model-answer numbers are regular weight because they have no styles of their own. Belongs with `p6-f03-04-compose-course-book.m2-gathered`. | Opener lists (pages 5, 10, 15, 20) and the answer key (page 25) show "1.1" and "1." in regular weight where the sample sets them bold. |
| 7 | Low | book.typ:339 | `lead` counts the side note's height, but the table sits in the main column beside the note, so the lead is overstated by about the note's height minus the heading's. AC3 still holds: the header repeats and no heading is left alone. | A titled worksheet table of 34 or 35 rows is split across pages 7-8, although it fits whole below its heading. The same table without a title moves whole to page 8. |
| 8 | Low | book.typ:162-166, 370-371 | Smaller arrangement differences not named in AC1. | The cover and title-page titles use the full width ("Organise Your Home in Small / Steps") where the sample breaks after "Your". Quiz numbers run inline ("1. How long…") where the sample hangs them in their own column. |

Notes: English render vs sample-screen.pdf compared page by page as PNG; all seven named departures gone; 26 pages, openers on 5/10/15/20, answer key on 25, overflows []. render.test.ts real engine 47/47, and 47/47 in each of 3 parallel copies; no wall-time tests. Trial merge onto 2088475: 649 tests, 648 pass, 0 fail, 1 skip; tsc 0; build 0. Parent tests not weakened; PDF reader verified (594/714 runs match, 6 previously garbled now right). AC3 swept 0-20 blank rows; AC4 met. Mutants killed M01-M09, M10b, M11-M15, M17-M19, M23, M24, R1-R4; survived M20, M22; equivalent M10, M16.
````

- Round 2: not needed (round 1 PASS)

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: seeded from `p6-f03-05-render-screen-pdf` round 1, Medium 3, by the
  coordinator's decision of 2026-12-30 (a new milestone A card beside the critical path; `p6-f03-05a` depends on it). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: AC3 and AC4 added, `p6-f03-05` round 2 Mediums 4 and 5 verbatim (coordinator decision 2026-12-30, owner-delegated); the former AC3 is now AC5. This card is in the `p6-f03-05` chain's held scope (`render`) until `p6-f03-05-render-screen-pdf.f1-stable-tests` passes and the chain merges.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: built and released to review. `book.typ` follows the sample's arrangement: chapter
  pages keep the side column as an outer margin (inside/outside margins), so text that breaks across pages stays in the main
  column on the inner side, and callouts and notes are placed beside their heading on the outer side; accent rules under the
  contents, section (number in a chip) and extras headings; grey write fields (1 write line in a worksheet, 3 under a question);
  quiz options and the answer key in two columns (the key balanced when it fits on one page); contents with dotted leaders and
  an extras line; cover title first; the opener on a page of its own with its ruled list; the running head over a hairline, also
  on an opener's page (style-spec §Running heads: pages 5 to 25). A worksheet heading carries its title ("Worksheet: My first
  zone") and its instructions become its side note, as in the sample. AC3: a table is kept whole only if it fits below its
  heading (and the side note beside it). AC4: a kept-together group, or a side column, taller than a page breaks instead.
  Tests changed in `test/render.test.ts`: the PDF reader now gives positions and shapes and reads balanced parentheses in a
  string; two parent tests adapted (an option in two columns may wrap; a section's number is its own run in its chip; a
  worksheet heading starts with "Worksheet").
  Not done, for the reviewer to weigh (each needs content or styles from `layout`, outside this card's modules):
  the side notes of tips, quiz, questions and checklist ("How to use these", "Answers", "Your own words", "Next step") and the
  answer key's opening line are not in `RenderInput`; the extras line reads the extras headings joined with " · " (the sample's
  short "Tips, worksheet, quiz, questions, self check" is not in the input); the tip numerals use the `calloutLabel` style
  and the bold numbers of the opener list and the model answers are regular, for want of their own styles
  (`p6-f03-04-compose-course-book.m2-gathered` holds the style table). Typst sets single lines 1em tall where the sample's
  CSS gives them their line height, so pages are denser than the sample's and each chapter's last page holds only its self
  check; the page count and page map still match.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). built: sample arrangement, 26 pages, M4 and M5; full suite 649/649 with real Typst
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: round 1 PASS. Findings 1-2 fixed in-loop as test-only changes (`74cb0fd`, kills M22 and M20; Pre-flight), a recorded exception to rule 6 by the coordinator's decision; findings 3-8 verbatim on `p6-f03-05b-match-the-approved-course-layout.m1-gathered` (milestone side).
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `b15f7f7` on the app's master.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to done/. Passed: round 1 VERDICT: PASS
