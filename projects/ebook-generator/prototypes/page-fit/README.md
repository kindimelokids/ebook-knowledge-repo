# Prototype: page fit — words per page, and renders to hit the ordered page count

> Cards `p4-03-page-fit` (rows 4, 5, 6, P4-g), `.m1-round-1-findings` (biased writer, round-1 Lows), `.m2-gathered`; `p6-f05-01-write-case-book.m1-key-pages-by-kind` (the case book's answer key by extras answered, 2026-12-31).
> **Every number below was measured on this machine**: Intel Core i7-8850H 2.6 GHz, 12 threads, 16 GB, macOS 15.7.9,
> Google Chrome 159.0.8154.113 headless, Python 3.10.6 (`machine.json`), on 2026-12-24, the biased writer on 2026-12-25 (same machine and versions, in `ac2_bias_summary.json`), and the case key by kind on 2026-12-31 (same). Nothing is projected to Vercel or another renderer.
> This informs ADRs; it decides nothing. The code is thrown away after Phase 4.

## INDEX
1. [Answers](#answers) — read first: the three answers and their headline numbers
2. [A writer biased one way](#a-writer-biased-one-way) — renders and rewrites per book at −25% to +25%; what `p4-11` should use
3. [AC3: long case pages](#ac3-long-case-pages) — what happens past one page, and the rule the numbers support
4. [AC2: the fit loop](#ac2-the-fit-loop) — renders per book, time per render, misses (a writer whose errors cancel)
5. [AC1: words per page and pages per extra](#ac1-words-per-page-and-pages-per-extra) — per theme, Hindi and Urdu
6. [How it was measured](#how-it-was-measured) — the re-flowed themes, the probes, the calibration, the text
7. [Not tested, and this prototype's own choices](#not-tested-and-this-prototypes-own-choices) — before relying on a number
8. [Re-run it](#re-run-it) — commands, and what repeats exactly
9. [Question and stop rule](#question-and-stop-rule) — what was asked, and when the loop gives up
10. [Files beside this one](#files-beside-this-one) — the raw numbers

## Answers

| Question | Answer, measured here | Detail |
|---|---|---|
| 1. Words per page (row 5) | Plain body text at the theme's own size: **492** (A4 workbook, 11 pt, its 118 mm main column), **590** (the same theme in Hindi), **443** (6×9 in how-to, 10.5 pt). As the themes lay a chapter out (headings, image places, callouts): **269**, **296** and **126**. A case page holds about **151–163** words in the sample's shape; a picture-book page **24** words in its 3 lines, an Urdu one **21** in its 2 | [AC1](#ac1-words-per-page-and-pages-per-extra) |
| 2. Renders to hit N to N+2 (row 4) | **Yes**, for all 45 books of round 1 (6 kinds × 24, 60, 120 pages; writer noise on 3 seeds for the 3 text-length kinds): **23 in 1 render, 20 in 2, 2 in 3, no miss** of the 6 allowed. That writer's errors cancel across chapters (books −3% to +4% of plan at 60 and 120 pages). With a writer **biased one way on every chapter**, −25% to +25%, 243 more books: **no miss; at most 5 renders at ±15%, 6 at +25%**, and up to 15 chapter rewrites in a 20-chapter book at ±15%, 18 at ±25%. A render took **1.40–2.28 s** on 2026-12-24, of which **1.39–1.45 s** is Chrome starting on an empty page | [Bias](#a-writer-biased-one-way), [AC2](#ac2-the-fit-loop) |
| 3. A case longer than one page (row 6) | In the Phase 3 case page the **page count never changes** (1 page per case up to 908 words), so counting pages cannot find it: on screen the part is cut at its row, and in Chrome's PDF the overflow is drawn over the next part. The sample's longest case is **5%** from overflowing. On a D3 page whose rows grow, each long case **adds one page** (three push a 24-page book to 27); where the parts share the page, four long cases add three (24 to 27) | [AC3](#ac3-long-case-pages) |
| 4. Where measured (AC4) | This machine only; see the header | — |

The re-flowed themes reproduce the samples' page counts exactly (26, 25, 24, 25 pages; [calibration](#how-it-was-measured)).

## A writer biased one way

**Why.** Round 1's noisy writer missed each chapter by an independent ±15%, which cancels across chapters: its books
came out −3% to +4% of the planned words at 60 and 120 pages (first renders in `ac2_renders.csv`), and its seed was
the same for every book. A real model may miss the same way on every chapter. How far is `p4-08`'s to measure, and
**`p4-08` has not run yet**: no real model's length error is measured in this project, so the bias is given as a range
and which part of it is real is `UNVERIFIED` until `p4-08` reports.

**Writer** (`fit_bias.py`). Every chapter written or rewritten gets round(target × (1 + b + u)) words, u uniform ±15%
(round 1's noise), b one of −25, −15, −10, −5, 0, +5, +10, +15, +25%, seeded per book (crc32 of `book|N|bias|seed`,
seeds 1-3; any subset of biases gives the same counts). At ±15% every chapter misses one way. The loop is round 1's:
aim at N+1, at most 6 renders, adjust by the AC1 words per page; it does not learn the bias. 243 words books, 477
renders (`ac2_bias_books.csv`, `ac2_bias_renders.csv`). A **rewrite** is one chapter written again, whole (twice is possible).

| Bias | Renders, mean (max) | Books in 1 / 2 / 3+ renders | Chapter rewrites per book, mean (max) | Words written ÷ words in the final book, mean at 24 / 60 / 120 pages | Misses |
|---|---|---|---|---|---|
| −25% | 2.44 (4) | 2 / 13 / 12 | 5.9 (18) | 1.47 / 1.37 / 1.44 | 0 |
| −15% | 1.96 (4) | 5 / 19 / 3 | 4.2 (10) | 1.41 / 1.32 / 1.31 | 0 |
| −10% | 1.74 (3) | 9 / 16 / 2 | 3.6 (10) | 1.10 / 1.28 / 1.30 | 0 |
| −5% | 1.59 (3) | 12 / 14 / 1 | 2.9 (13) | 1.13 / 1.19 / 1.24 | 0 |
| 0 | 1.70 (4) | 11 / 14 / 2 | 2.9 (13) | 1.00 / 1.36 / 1.26 | 0 |
| +5% | 1.67 (3) | 13 / 10 / 4 | 2.3 (9) | 1.00 / 1.24 / 1.27 | 0 |
| +10% | 1.67 (3) | 11 / 14 / 2 | 2.6 (15) | 1.14 / 1.27 / 1.33 | 0 |
| +15% | 1.85 (5) | 12 / 11 / 4 | 3.6 (15) | 1.44 / 1.29 / 1.60 | 0 |
| +25% | 2.59 (6) | 6 / 8 / 13 | 7.3 (18) | 2.36 / 1.98 / 1.84 | 0 |

Per book at −15%, 0 and +15% (renders; chapter rewrites, for seeds 1, 2, 3):

| Book | Chapters | −15% | 0 | +15% |
|---|---|---|---|---|
| Workbook, English, 24 / 60 / 120 | 3 / 10 / 20 | 2,2,3; 3,2,6 · 2,4,3; 3,8,5 · 2,2,2; 10,10,10 | 1,1,1; 0,0,0 · 2,2,2; 3,3,3 · 2,2,3; 10,10,13 | 1,1,1; 0,0,0 · 2,2,2; 2,2,2 · 1,1,1; 0,0,0 |
| Workbook, Hindi, 24 / 60 / 120 | 4 / 10 / 20 | 1,1,2; 0,0,2 · 2,2,2; 3,3,3 · 2,2,2; 9,9,9 | 1,1,1; 0,0,0 · 2,2,2; 2,2,2 · 1,2,2; 0,6,5 | 1,1,1; 0,0,0 · 1,1,1; 0,0,0 · 4,5,2; 12,15,7 |
| How-to, English, 24 / 60 / 120 | 2 / 7 / 15 | 1,1,1; 0,0,0 · 2,2,2; 2,2,3 · 2,2,2; 3,4,4 | 1,1,1; 0,0,0 · 2,4,2; 2,8,2 · 2,1,2; 3,0,4 | 2,2,2; 2,2,2 · 2,2,2; 4,4,4 · 4,3,2; 14,14,11 |

- **No miss at any bias.** The most renders: 5 at ±15% (Hindi workbook, 120, +15%), and 6, the stop rule's limit,
  at +25% (English workbook, 24, seed 1). A writer biased beyond ±25% is not tested.
- **Workbooks absorb under-writing in steps.** Each chapter starts a new page, so the count moves a chapter's last
  page at a time: the 120-page English workbook's first render had 111 pages from 6,264 to 9,186 body words (−25% to 0).
- **Case and picture books:** in this prototype their page count does not depend on the words (case and story pages
  are fixed boxes), so the loop ran once (`writer = any`): 1 render (case), 1-2 (picture), nothing added. The bias
  shows instead as text over its box (AC3 rule 2), rewritten 15% shorter, at most 3 times; targets are the sample's
  own lengths (`ac2_bias_parts.csv`). Each case book takes its words from its own place in a fixed pool, with 5 such
  word draws over the same length errors. **Case-part rewrites per book** (a part can be rewritten twice), seeds 1-3
  at word draw 0, then the range over all 15 runs (3 seeds × 5 draws):

| Case book | −25% | −15% | 0 | +10% | +15% | +25% |
|---|---|---|---|---|---|---|
| 24 pages, 12 cases, 84 parts | 0,0,0 (0) | 0,0,0 (0) | 1,1,0 (0-2) | 2,4,1 (0-4) | 0,3,3 (0-5) | 5,4,9 (4-9) |
| 60 pages, 36 cases, 252 parts | 0,0,0 (0) | 0,0,0 (0) | 0,2,2 (0-3) | 7,8,4 (3-9) | 9,9,8 (7-12) | 25,23,15 (15-28) |
| 120 pages, 80 cases, 560 parts | 0,0,0 (0) | 0,0,0 (0-2) | 2,4,0 (0-6) | 9,13,11 (7-20) | 22,26,24 (14-27) | 39,49,49 (29-55) |

  The word draw alone, at one seed, moves a book by up to 4, 6 and 12 rewrites (24, 60, 120 pages, within ±15%) and
  20 at +25% (120 pages: 29 to 49). Every part fit after its rewrites. Story pages: **0 rewrites** at every bias,
  English and Urdu: the sample's texts (6-14 words) stay inside 24 (Urdu 21) words even at +40%.

**What `p4-11` should use**, until `p4-08` measures a real bias (all from the CSVs above, this machine):
1. **Renders per book**, worst over −15% to +15%: workbook 3 / 4 / 5 at 24 / 60 / 120 pages (English and Hindi
   together), how-to 2 / 4 / 4, case book 1, picture book 1 / 2 / 2. Expected: 2 per words book (pooled means 1.59-1.96).
2. **Writer output**, words written ÷ words in the book, **per type and size**: the highest 3-seed mean over biases
   −15% to +15% is, at 24 / 60 / 120 pages, workbook English **2.11 / 1.41 / 1.44**, Hindi **1.13 / 1.26 / 1.65**, how-to
   **2.32 / 1.70 / 2.14** (`ac2_bias_books.csv`); the table above pools the three types per size. Small books run high
   because a rewrite is a whole chapter of 2 to 4. Case books add part rewrites only, measured: words in rewrites ÷ words first
   written, at +15%, **5.4%, 5.6%, 5.8%** mean (9.4% max) at 24 / 60 / 120 pages; mean 1.1% or less at 0. Parts over their
   box average 43 words at first write; the parts CSV has no part-name column, so Treatment is inferred from sample
   lengths (only its samples, max 45, mean 38.7, reach about 43 words at +15%).
3. **Render time**: 1.32-2.60 s, mean 1.79 s, over the 477 renders of the 2026-12-25 m2 run (means 1.45, 1.69, 2.11 s at
   24, 60, 120 pages); round 1's were 1.40-2.28 s. Times vary from run to run.
4. When `p4-08` measures a bias b, use the tested bias of the same sign and at least as large (for −12%, −15%); beyond
   ±25%, run `fit_bias.py WORK RESULTS <b>` (counts comparable; the 9-bias run took 17 minutes, `ac2_bias_summary.json`).
   RESULTS must already hold `ac1_summary.json` and be a scratch folder: the run overwrites its four `ac2_bias_*` files.

## AC3: long case pages

**Capacity of each part** of the Phase 3 case page (rows of fixed height, `overflow: hidden`), found in Chrome's layout
(`--dump-dom`, `scrollHeight > clientHeight`), filling one part at a time; `ac3_part_capacity.csv`.

| Part | Lines (one-line bullets) | Words as one paragraph | Words as 8-word bullets | Sample's own words, max / mean |
|---|---|---|---|---|
| Complaints | 4 | 52 | 32 | 26 / 20.5 |
| Diagnosis | 2 | 29 | 16 | 17 / 10.3 |
| Investigations | 3 | 40 | 24 | 26 / 19.8 |
| Treatment | 5 | 64 | 40 | 45 / 38.7 |
| Advice | 4 | 52 | 32 | 22 / 18.5 |
| Follow-up | 2 | 29 | 16 | 19 / 13.0 |
| Complications | 3 | 37 | 24 | 22 / 18.4 |

A line holds 12.3 to 14.5 words of running text (paragraph words ÷ lines); a bullet always starts a new line, so the
same part holds 35% (Complications) to 45% (Diagnosis, Follow-up) fewer words as 8-word bullets. The 11 sample cases have 129 to 151 words. Scaling every part of the
longest one (page 7) up in steps of 5%, Treatment overflows first, at **1.05× (163 words)** (`ac3_summary.json`).

**What happens past it** — the longest sample case with every part scaled by m, 9 cases per file (`ac3_case_growth.csv`):

| m | Words | Phase 3 page: PDF pages / parts over their row (layout) | D3 "rows grow" page: PDF pages | D3 "parts share the page": PDF pages |
|---|---|---|---|---|
| 1.0 | 151 | 1 / 0 | 1 | 1 |
| 1.5 | 220 | 1 / 1 | 2 | 1 |
| 2.0 | 299 | 1 / 5 | 2 | 2 |
| 3.0 | 454 | 1 / 7 | 2 | 2 |
| 6.0 | 908 | 1 / 7 | 2 | 2 |

- **Phase 3 page:** never more than one PDF page. On screen Chrome cuts the part at its row. In the PDF it does not: the
  clip rectangles it writes for the overflowing parts are taller than their rows (1 part at 1.5×, 4 at 2.0×), and page
  3 at 2.0×, rasterised with macOS PDFKit, shows Treatment's last bullet printed over Advice. That PDF check finds
  nothing from 2.5× on; why was not investigated, so its column means "not detected" there, not "no overflow".
- **D3 pages** (feature-05 D3: "the place grows… the case continues onto the next page"). Two readings, both built here:
  *rows grow* keeps each Phase 3 row height as a minimum, so a case spills as soon as one part outgrows its row;
  *share* lets rows take only their text's height. They spill from 1.5× (220 words) and 2.0× (299 words).
- **Effect on a book** (`ac3_book_effect.csv`): the 24-page case book with 0 to 4 long cases has **24, 25, 26, 27, 28**
  pages (rows grow, 1.5×) and **24, 25, 25, 26, 27** (share, 2.0×). Under *rows grow* each long case adds one page, as
  the next case still starts on a new page, and the third takes the book outside 24 to 26. Under *share* 4 long cases
  add 3 pages (the second added none; why was not investigated), and the fourth takes it outside.

**The rule these numbers support** (input for the ADR and the writer's brief; not decided here):
1. Give the writer a **line budget per part**, not a word count: 4, 2, 3, 5, 4, 2, 3 lines, about 13 words a full line,
   each bullet a new line. A word cap alone fails: Complaints holds 52 words as prose but 32 as 8-word bullets.
2. **Check each part in the layout**, not the page count: a part is too long when its content is taller than its box.
   Only that check found the overflows above; the PDF stayed at one page per case throughout.
3. A part that fails is regenerated or shortened (feature-05 AC28). Under D3 each saved long case costs one page,
   which the N to N+2 check on save (AC29) then has to absorb.

## AC2: the fit loop

**Loop:** write (lay out text of the planned length) → render (Chrome) → count (PDF pages) → adjust, at most 6 renders,
aiming at N+1. The first plan comes from the AC1 numbers; each adjustment changes the body by the measured words per
page for every page missing or extra, one chapter at a time from the last (cases and picture pages: whole pages).
"Exact" writes exactly what is asked; "noisy" misses each chapter's target by a seeded uniform ±15%, again on every
rewrite; its seed is the same for every book (a biased writer: [its section](#a-writer-biased-one-way)).
`ac2_books.csv` (per book), `ac2_renders.csv` (per render).

| Book | N | Renders needed (exact; noisy seeds 1–3) | First render, pages | Final pages | Chrome time per book, max |
|---|---|---|---|---|---|
| Workbook, English | 24 | 1; 1, 1, 1 | 24 | 24 | 1.44 s |
| | 60 | 2; 2, 2, 2 | 58–59 | 61–62 | 3.33 s |
| | 120 | 2; 2, 3, 3 | 111 | 121–122 | 6.32 s |
| Workbook, Hindi | 24 | 1; 1, 1, 1 | 26 | 26 | 1.47 s |
| | 60 | 2; 2, 2, 2 | 59 | 61 | 3.53 s |
| | 120 | 2; 2, 2, 2 | 112–119 | 120–122 | 4.50 s |
| How-to, English | 24 | 1; 1, 1, 1 | 24–26 | 24–26 | 1.46 s |
| | 60 | 1; 2, 1, 2 | 61–64 | 61–62 | 3.22 s |
| | 120 | 1; 1, 1, 2 | 122–125 | 121–122 | 4.03 s |
| Case book, English | 24 / 60 / 120 | 1 / 1 / 1 | 25 / 60 / 120 | same | 2.23 s |
| Picture book, English | 24 / 60 / 120 | 1 / 1 / 2 | 25 / 62 / 124 | 25 / 62 / 121 | 3.15 s |
| Picture book, Urdu | 24 / 60 / 120 | 1 / 2 / 2 | 26 / 63 / 125 | 26 / 61 / 121 | 3.69 s |

- **Misses: none** of 45. 23 landed on the first render, 20 on the second, 2 on the third.
- **First-render error** was −9 to +5 pages: the plan undercounts long workbooks (English 111 of 120 on all four runs,
  Hindi 112, 116, 118, 119), because the contents, the answer key and each chapter's partly filled last page grow
  with the chapter count. One adjustment overshot to 124 before landing on 121 (workbook, 120, seed 2).
- **Time per render** 1.40–2.28 s (mean 1.76 s over 69 renders); it grows with length: 1.40–1.47 s at 24 pages,
  1.56–2.28 s at 120 (picture books, mostly fixed pages, are the quickest). Five empty-page renders took 1.39–1.45 s (`baseline_empty_page.csv`), so most of a render is
  Chrome starting. Building the HTML and counting the pages took under 0.01 s each.
- Case and picture books fit by whole pages, so they land on the first or second render; their risk is the one in AC3.

## AC1: words per page and pages per extra

**Plain body text**, every word a probe, so each page's words are counted exactly; full pages only, the last page left
out (`ac1_body_words.csv`). The theme's size has three seeds of text, the others one.

| Theme | Page, column | 1 pt smaller | Theme size: mean (min–max) | 1 pt larger |
|---|---|---|---|---|
| Workbook, English | A4, 118 mm main column | 582 (10 pt) | **492** (460–515), 11 pt, 36 pages | 425 (12 pt) |
| Workbook, Hindi | A4, 118 mm main column | 696 | **590** (559–624), 30 pages | 517 |
| How-to, English | 6×9 in, step text column | 544 (9.5 pt) | **443** (431–463), 10.5 pt, 39 pages | 368 (11.5 pt) |

**As the themes lay a chapter out** (`ac1_extras.csv`; six chapters per book, extent read from probes at each part's top
and bottom, in pages of the text area):

| Theme | Body words per body page | Each chapter also takes (pages) | Tips | Worksheet | MCQs (5) | QnA (3) | Checklist (4) | Answer key, per chapter | Contents, per chapter |
|---|---|---|---|---|---|---|---|---|---|
| Workbook, English | **269** (266–272) | opener 1 (own page), summary 0.18 | 0.23 | 0.45 | 0.48 | 0.53 | 0.28 | 0.15 | 0.38 (8 sections) |
| Workbook, Hindi | **296** (294–297) | opener 1, summary 0.15 | 0.23 | 0.46 | 0.47 | 0.48 | 0.30 | 0.16 | 0.38 |
| How-to, English | **126** (124–128) | band and "need" 0.41, mistakes and check 0.40 | 0.83 | 0.80 | 0.95 | 0.60 | 0.30 | 0.46 | 0.06 |
| Case book, English | one case per page (AC3) | extras start a new page: 2 PDF pages | 0.17 | 0.46 | 0.47 | 0.25 | 0.14 | 0.14 (letters only); as the app prints it 0.27, MCQs only 0.20, QnA only 0.13 | 0.15 (4 cases) |

All five extras together: workbook 1.96 pages a chapter (Hindi 1.94), how-to 3.48, case book 1.49 (2 whole pages, since
they follow a full case page). Workbook body pages assume 150-word sections with an image place on two of every three;
how-to, 35-word steps with an image on three of every four. Both are this prototype's choices, close to the samples.
**Case answer key by the extras it answers** (`ac1_key_by_kind.csv`, 2026-12-31, same machine and Chrome): section C's case book of `measure_ac1.py` at 6, 25 and 38 chapters of 4 cases, each chapter's key built from the sample's: its `<h3>`, its `.mc` letters row and its 3 `<p>` QnA answers. The sample prints no MCQ explanation, but the app prints each MCQ's explanation on a line of its own after the letters (writer `explainedDefs`, render `book.typ` `answer-key`), so the key as printed adds 5 `<p>` lines a chapter, the sample's 9 QnA answers in turn (one sentence each, as the case prompt asks). Extent between the `key` probes, pages at 6 / 25 / 38 chapters: letters only and QnA 0.86 / 3.652 / 5.506 (6 chapters as above), letters only 0.431 / 1.787 / 2.716, QnA only 0.698 / 3.003 / 4.578, MCQs explained 1.154 / 4.862 / 7.38, MCQs explained and QnA 1.598 / 6.695 / 10.156. A chapter, the smallest hundredth at or above all three ratios, so ceil(figure × chapters) is the measured key's whole pages at each: **MCQs only 0.20, QnA only 0.13, both 0.27** (both was 0.14, the letters-only key). Not by `run_all.sh`: its script was run from a scratch copy and not committed; this is its recipe.

**Picture books** (`ac1_story_lines.csv`, `ac1_summary.json`): one story page per text of 1 to 40 words (Urdu 1 to 30),
three seeds, lines counted from probes before the first and after the last word.

| Theme | Lines the design allows | Most words that stayed within them, all seeds | Words per line, mean | Extras once per book (pages) | Answer key | Contents, 8 parts |
|---|---|---|---|---|---|---|
| Picture, English (24 pt) | 3 | **24** (25 words made 4 lines on 2 of 3 seeds) | 7.3 | 2.58 | 0.41 | 1.27 |
| Picture, Urdu (24 pt Nastaliq) | 2 | **21** (22 made 3 lines on 1 seed) | 8.6 | 2.94 | 0.58 | 1.30 |

**Against the conventions** (`research/book-design.md`): at 11.5 pt on 6×9 the how-to holds 368, inside Gatekeeper's
360–390 for 11.5 pt at 6×9 (C1.1). One point more costs 14% (workbook) to 17% (how-to) of the words per page, so 16%
to 20% more pages, as BB eBooks' 100 to 120 pages from 11 to 12 pt (C2.1). The workbook's laid-out 269 per A4 page is
well above MakePDFBook's 154 (C1.5), and 55% of the plain text in its column.

## How it was measured

- **Re-flowed themes.** The Phase 3 samples are hand-paginated: each page is a fixed box. A generator cannot place text
  page by page, so `pf/themes.py` takes each theme's CSS and markup from its committed sample HTML (knowledge-repo
  commit `87ccc57`, the last to touch `design/book-themes/`) and lets Chrome break the pages: covers, title, copyright,
  disclaimer, case pages and story pages stay fixed boxes; contents, chapters, extras and answer key flow on a named
  page with the theme's margins plus its head and folio bands; a chapter starts a new page (feature-05 AC3).
- **Calibration** (`ac1_calibration.csv`): the samples' own content, re-flowed this way, takes **26, 25, 24 and 25**
  pages, the same as the hand-made workbook, how-to, case and picture samples.
- **Probes.** A probe is an empty link to `https://p.invalid/<id>`. Chrome writes each as a PDF link annotation with its
  page and position; `pf/pdf.py` reads them, and the page count, with the standard library only. A probe is 1 px.
- **Guard.** Every render is checked to be printed at 100%: Chrome shrinks the whole document when a box is wider than
  the page, which happened once during development and is now an error (`pf/pdf.py` `css_scale`).
- **Text.** No AI and no keys. All text is sentences from the theme samples (the designers' own writing), reshuffled
  with a fixed seed; trimming and padding take the first n words of the same sequence. The Hindi and Urdu corpora are
  the excerpts' 15 and 13 sentences. Where a language sample lacks a part (Hindi answer key and back cover; Urdu
  extras and key), the English part's markup is used with the words replaced by words of that language, **keeping
  the English word count**. Direction of that error: where the two languages have the same text, the translation has
  more words: the Hindi excerpt's 10 parts against English chapter 1's, 704 words to 673 (+4.6%); the Urdu story
  texts and back cover against the English ones, 138 to 134 (+3.0%) (`lang_word_counts.csv`). So the substituted
  parts are probably 3-5% short: the Hindi answer key (0.16 pages a chapter) by about 0.01 page a chapter, the Urdu
  extras and key (2.94 and 0.58 pages a book) by about 0.1 page a book; an estimate from these two ratios, not rendered.
- Round 1's card named `design/book-themes/INDEX.md`, which does not exist; each theme's INDEX and spec were read.

## Not tested, and this prototype's own choices

**Not tested:** a real AI writer (the ±15% noise and −25% to +25% bias are this prototype's, `UNVERIFIED` until
`p4-08`); a loop that learns the bias; biases beyond ±25%; real pictures (frames are empty at their real size);
contents page numbers (rows only; a second pass, not measured); running heads in flowing pages (in the margin band);
alternating mirrored margins; production fonts (macOS system fonts here); Hindi and Urdu read by a native reader; the
print interior and EPUB; books over 120 pages; any renderer but Chrome; any machine but this one.

**Choices made here, not by the spec:** aim at N+1; stop at 6 renders; chapters per book max(3, round(N/6)) for the
workbook and max(3, round(N/8)) for how-to and case book; picture-book parts round(story pages/4); extras flow one
after another (the how-to sample gave each its own page); the case book keeps the sample's disclaimer page; Urdu extras
use the Urdu theme's body leading (2.1); the two D3 readings in AC3; the bias list, the 15% shorter rewrite of a
case part or story page, at most 3 of them, and the sample's own lengths as their targets.

## Re-run it

The code is in `../ebook-app`, branch `card/p4-03-page-fit.m2-gathered`, folder `prototypes/page-fit` (Python standard
library and the installed Chrome; nothing to install). From a checkout of that branch:

```sh
d="$(mktemp -d)" && cp -R prototypes/page-fit "$d" && cd "$d/page-fit"
KR=/path/to/knowledge-repo ./run_all.sh "$d/work" "$d/results"   # KR holds projects/ebook-generator/design/book-themes
```

`run_all.sh` runs `baseline.py`, `measure_ac1.py`, `measure_ac3.py`, `fit.py`, `measure_lang_words.py` and
`fit_bias.py`: 612 Chrome runs (116 of round 1; 477 renders, 1 layout dump and 18 story renders of the bias run). Word
and page counts repeat exactly (seeds are fixed): on 2026-12-25 two full runs from temporary copies gave round 1's
counts in its nine CSVs and the same bias counts as each other. After m2 gave each case book its own word stream, the
9-bias run kept every count but the case parts', and `fit_bias.py … -0.15 0.15` alone gave the same rows as the 9-bias
run. The round-1 CSVs are round 1's own (times of 2026-12-24). Times differ from run to run. `run_all.sh` does not make `ac1_key_by_kind.csv`: [§AC1](#ac1-words-per-page-and-pages-per-extra) gives its recipe.

## Question and stop rule

The question is the card's, committed with it on 2026-12-23: how many words of body text fit a page in each theme and
language, and how many pages each extra takes; whether a write-render-count-adjust loop lands 24, 60 and 120-page books
of each type on N to N+2 pages, and in how many renders; what happens when a case's text is longer than its page.
The stop rule is this prototype's, written in this file and in `fit.py` before any fit-loop result: at most 6 renders
per book, aiming at N+1; a book outside N to N+2 after the sixth is a miss. Time box: one session. The stop rule is
not in a commit earlier than the results. The biased writer's question is m1's AC1, filed 2026-12-24 before any bias
run; its bias list and part-rewrite rule were in `fit_bias.py` before its first run; m2 added the word draws after review.

## Files beside this one

| File | Rows | Holds |
|---|---|---|
| `machine.json`, `baseline_empty_page.csv` | 5 | the machine; five empty-page renders |
| `ac1_body_words.csv` | 190 | words on every page of the plain-text renders |
| `ac1_extras.csv`, `ac1_summary.json`, `ac1_key_by_kind.csv` | 232, 15 | extent of every body part and extra; summaries; case key by kind |
| `ac1_story_lines.csv` | 210 | lines per picture-book text, English and Urdu |
| `ac1_calibration.csv` | 4 | sample pages against re-flowed pages |
| `ac2_books.csv`, `ac2_renders.csv` | 45, 69 | the fit loop, per book and per render |
| `ac2_bias_books.csv`, `ac2_bias_renders.csv`, `ac2_bias_parts.csv`, `ac2_bias_summary.json` | 252, 477, 567 | the biased writer: per book, per render, case parts (5 word draws) and story pages; date, machine |
| `lang_word_counts.csv` | 17 | Hindi and Urdu words against the same English text |
| `ac3_part_capacity.csv`, `ac3_case_growth.csv`, `ac3_book_effect.csv`, `ac3_summary.json` | 21, 27, 10 | AC3 |
