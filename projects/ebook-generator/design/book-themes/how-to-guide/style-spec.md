# How-to / guide theme — style spec

## INDEX
1. [Page order of the sample](#page-order-of-the-sample) — what each page is, and how it maps to feature-05
2. [Page frame](#page-frame) — margins, running head, folio, page numbers
3. [Chapter pages](#chapter-pages) — the five parts and the extras, one page by one
4. [Front and back matter](#front-and-back-matter)
5. [Print interior and wrap cover](#print-interior-and-wrap-cover)
6. [Fit rules for the generator](#fit-rules-for-the-generator)
7. [Choices made here that the spec does not settle](#choices-made-here-that-the-spec-does-not-settle)

Values are in [tokens.md](tokens.md). Sample book: a 25-page teen how-to guide, *Fix a Flat* by a made-up author,
three chapters, every extra ordered (3 tips, 1 worksheet, 5 MCQs, 3 QnA, 4 checklist statements per chapter: feature-05 D4),
N = 24 ordered, so 24 to 26 pages are allowed (feature-05 AC27; N3).

## Page order of the sample

| Page | Content | Folio | Running head | Rule |
|---|---|---|---|---|
| 1 | Front cover: image 6 × 4.1 in, title, subtitle, author | none | none | AC4; cover image has no caption (D7) |
| 2 | Title page: title, subtitle, author | none | none | AC5 |
| 3 | Copyright page: ©, 2026, author as holder, book title; no app name, logo or link | none | none | AC5, D8 |
| (none) | No disclaimer page: the topic (mending a bicycle tyre) is not medical, legal or financial | | | AC1, AC8, Q9 |
| 4 | Contents: 3 chapters and the answer key, each with its start page | none | none | AC7, A1 |
| 5 to 10 | Chapter 1, six pages | 5 to 10 | yes | AC14, AC18 |
| 11 to 16 | Chapter 2, six pages | yes | yes | |
| 17 to 22 | Chapter 3, six pages | yes | yes | |
| 23 to 24 | Answer key, grouped by chapter title | yes | yes | AC20 |
| 25 | Back cover: title, four short paragraphs, author, no image; no barcode block on screen (it belongs to the wrap) | none | none | AC6, D1 |

The six pages of a chapter (the chapter starts on a new page, AC3; no blank page, AC2):

| Chapter page | Parts, in this order |
|---|---|
| 1 | Chapter band (number and title), What you will achieve, What you need, Steps 1 and 2 |
| 2 | Steps 3 and 4, Common mistakes, How to check it worked |
| 3 | Tips (3) |
| 4 | Worksheet (1) |
| 5 | Multiple-choice questions (5), no answers shown |
| 6 | Questions and answers (3 questions with writing lines, no answers), How much did you learn? (4 tick boxes) |

Order and counts follow AC14, AC18, AC19. Page counts: 4 front pages + 18 chapter pages + 2 answer-key pages + 1 back cover = 25.

## Page frame

- Size 6 × 9 in, one page = one fixed box. Margins 0.5 in top and bottom, 0.8 in inner and 0.6 in outer; page 1 is a recto (odd pages), so
  odd pages have the wide margin on the left and even pages on the right.
- Running head, 8.5 pt capitals in the heading font, a hairline under it, on the outer edge: odd pages carry the chapter title (or "Answer key" on p23, where the key has no chapter),
  even pages always the book title, so p24, the key's second page, reads "Fix a Flat". Pages with no head keep its space empty, so content starts at the same height.
- Folio: bold 8.5 pt, in the outer corner of the footer band. It is the physical page number of the screen PDF, so the
  contents page numbers and the pages counted toward N agree.
- Chapter pages and answer-key pages carry head and folio; cover, title, copyright, contents and back cover carry neither (A1).

## Chapter pages

- **Chapter band:** a teal rounded bar holding the chapter number (44 pt, tint) and the title (26 pt, white), at most two lines. The numeral column is exactly `--opener-num-w` (0.7 in) wide and never shrinks, so the title starts 1.833 in from the page edge on every chapter's first page (measured on p5, p11, p17). It replaces a separate opener page.
- **Part headings** (13 pt heavy capitals, a 2 pt orange rule above): What you will achieve (in a teal tint box), What you need (orange-dot list), Steps, Common mistakes
  (orange-tint box with a 4 pt orange left bar), How to check it worked (a 2 pt teal outline box). Each heading text is the template's.
- **Step:** an orange-ringed number circle, a bold title, text, and, when the step has an image, a frame (1.5 × 1.125 in) with its caption to the right in 8.5 pt italic.
  A step with no image has no empty frame: the text closes up and the next step moves up (AC22). In the sample, 9 of the 12 steps hold an image.
- **Extras headings** (26 pt teal, a 2 pt teal rule): Tips, Worksheet, Multiple-choice questions, Questions and answers, each the template's text alone with no label beside it
  (the running head names the chapter); the tick-box list sits under its own heading, How much did you learn?
- **Tip:** a teal-tint card with a number circle, a bold title and 11 pt text.
- **Worksheet:** a teal-outline box with labels, dashed fill lines, tick boxes, a table (0.3 in rows) or a drawing box (2.4 in high). The sample shows three kinds, one per chapter.
- **MCQ:** a number circle, a bold question, four options A to D in two columns, each in a ringed letter. Exactly one is correct (feature-04 AC10); the correct letters are spread over A to D in the key.
- **QnA:** a bold question and three 0.3 in writing lines. **Checklist:** four rows, a tick box and an "I can ..." statement.

## Front and back matter

- **Front cover:** teal ground, a 9 pt orange band on top, the image place (6 × 4.1 in, edge to edge), title 40 pt white heavy, subtitle 15 pt, author 14 pt capitals, at 0.5 in from the edges.
- **Title page:** a short orange bar, the title (40 pt, teal), subtitle (13 pt) and author (11 pt capitals), centred.
- **Copyright page:** 8.5 pt text at the foot of the page: title, subtitle, "© year author", a rights line. No app name, logo or link (R21, D8).
- **Contents:** one row per chapter (number, title, dotted leader, page) and one for the answer key. It would run onto more pages as needed (A3); three chapters fit on one.
- **Answer key:** one tinted bar per chapter ("Chapter n: title"), then "Multiple-choice answers" (letter and the reason) and "Model answers to the questions", 8.5 pt, two chapters on the first page.
- **Back cover:** the title (26 pt), four short paragraphs of 10.5 pt in white on teal, the author's name, no image place. The screen PDF carries no barcode block: the clear 2 × 1.2 in area for the printer's barcode (D1) is drawn on the wrap cover only.

## Print interior and wrap cover

- **Print interior** ([sample-print-interior.pdf](sample-print-interior.pdf)): the screen PDF page for page, except page 1, which is a title page without cover art, and the last page,
  blank (feature-08 AC15, D3; feature-05 AC25). 25 pages, so the interior is at least 24 (KDP's minimum for black or premium colour, `book-design` C6.1). Pages 2 to 24 are pixel-identical to the screen PDF's (compared as page images).
- **Wrap cover** ([sample-wrap-cover.pdf](sample-wrap-cover.pdf)): back cover, spine, front cover from left to right, 12.3067 × 9.25 in, with 0.125 in bleed on every side (feature-08 AC19; `book-design` C6.5, C6.7).
  The spine is 0.0563 in wide (see `--spine-w` in tokens.md, `UNVERIFIED`) and carries no text because the interior has 25 pages, under 80. The back cover's barcode block sits clear at the lower right. The front panel's text stays 0.5 in inside the trim on every side, including the right edge, which is measured from the trim and not from the bleed edge; its subtitle is balanced as on the screen cover.
  The sample is RGB; CMYK conversion is Phase 4's (AC19).

## Fit rules for the generator

These are what the sample proves fit; the generator has to keep content inside them (feature-05 AC27, A4; feature-04 AC9, AC13, AC14).

| Place | Fits in the sample |
|---|---|
| Chapter band title | 2 lines at 26 pt in a 3.4 in column (band 4.27 in less the 0.7 in numeral column and its gap), up to about 31 characters: "Find the Hole and Mend the Tube" fits in 2 lines, the earlier 32-character title did not and wrapped to 3 |
| Achieve box | about 30 words |
| Need list | 4 items, each 1 line of about 30 characters |
| Step | title of 1 line, text of 2 to 3 lines (about 35 words), 2 steps with images per page |
| Common mistakes | 3 items of up to 2 lines |
| How to check | 2 to 3 lines |
| Tip | title plus 3 lines of about 30 words |
| MCQ | question of up to 2 lines, option of up to 3 lines of about 30 characters |
| QnA question | 1 line; the answer lines are for the reader |
| Checklist statement | 1 line of about 55 characters |
| Answer-key entry | MCQ reason of 1 line; model answer of 2 lines |
| Back cover | 4 paragraphs, about 120 words in all |

A user's edit that overflows grows its box or runs on to the next page (D3); the type is unchanged.

## Choices made here that the spec does not settle

- Folio is the physical page number, not a count from the first chapter.
- The 25-page total is odd; whether a printer wants an even count is Phase 4's to check (`UNVERIFIED`).
- Placeholder art is drawn with flat shapes in the theme's colours; real images may be any style, the frame size is what is fixed.
- Where a step has no image, the page is shorter rather than padded; the sample shows pages filled from 38% (contents) to 100% (cover) of their body height.
