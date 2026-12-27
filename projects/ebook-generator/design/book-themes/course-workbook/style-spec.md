# Course / workbook theme: style spec

## INDEX
1. [Page map of the sample](#page-map-of-the-sample) — which template part is on which page
2. [Parts and how each is set](#parts-and-how-each-is-set) — the rules a builder follows
3. [Running heads, folios, numbering](#running-heads-folios-numbering)
4. [Print interior and wrap cover](#print-interior-and-wrap-cover)
5. [Fit rules for fixed-size places](#fit-rules-for-fixed-size-places)
6. [Choices the spec leaves open](#choices-the-spec-leaves-open)

Values are named in [tokens.md](tokens.md). Spec: feature-05 (AC1 to AC10, AC18 to AC25), feature-08 AC15 and AC19.
Sample: "Organise Your Home in Small Steps", four chapters, written for this card; art is placeholder SVG.

## Page map of the sample

Page numbers count the front cover as 1 (so N = 26, inside the 24 to 26 a 24-page order allows by AC2).

| Page | Part | Number shown |
|---|---|---|
| 1 | front cover (screen PDF); title page in the print interior | no |
| 2 | title page | no |
| 3 | copyright page: (c), year, author as holder, title; nothing of the app (D8) | no |
| 4 | contents: chapters, their sections, extras, answer key, with start pages | no |
| 5, 10, 15, 20 | chapter opener: number, title, lead, one image, list of its sections | yes |
| 6, 11, 16, 21 | sections x.1 and x.2, each with its image, caption and a callout | yes |
| 7, 12, 17, 22 | section x.3 (no image), summary, Tips (3) | yes |
| 8, 13, 18, 23 | Worksheet (1), then MCQs (5) | yes |
| 9, 14, 19, 24 | QnA (3), then "How much did you learn?" (4 statements) | yes |
| 25 | answer key, grouped by chapter | yes |
| 26 | back cover (screen PDF); blank (print interior) | no |

No disclaimer page: the topic is not medical, legal or financial (feature-05 AC8 applies only when a book has one;
when it does, it is its own page between the copyright page and the contents, in the same text style).

## Parts and how each is set

- **Front cover.** `--c-accent` ground, full bleed on screen; a short key-colour bar; title 44 pt white; subtitle 17 pt;
  one image frame (160 x 120 mm, no caption); author 17 pt at the foot under a key-colour rule.
- **Title page.** Bar, title 30 pt in `--c-accent`, subtitle 17 pt, author 12.5 pt, left aligned, set a third down the page.
- **Copyright page.** 10 pt black at the foot: (c), year, author; title. Nothing else.
- **Contents.** `--t-h2` title with an accent bar; chapter rows 14 pt bold, section rows 11 pt indented, an extras row
  per chapter, answer key row; dotted leaders; start pages at the right. It runs onto a second page if a book needs it.
- **Chapter opener** (feature-05 AC10). Number 96 pt and title 30 pt in `--c-accent`, one lead sentence
  12.5 pt, image 175 x 105 mm, a ruled list of the chapter's sections. Starts a new page, either side (AC3).
- **Numbered section.** Heading 14 pt with the number in a tinted chip over an accent bar; 1 to 3 short paragraphs
  in the main column; an optional image 118 x 56 mm with a 9 pt italic caption (D7); callouts in the side column.
- **Callouts.** "Tip": `--c-accent-tint` ground, accent bar. "Key point": `--c-key-tint` ground, key bar. Label 10 pt bold,
  text 10 pt, black. Any number per section; they stack in the side column.
- **Summary.** Full main-column box, accent top bar, label and 2 to 3 lines.
- **Extras** (order fixed by AC18: tips, worksheet, MCQs, QnA, checklist; counts by D4: 3, 1, 5, 3, 4). Each has its
  own 17 pt heading with the accent bar and starts where the previous ended; an extra never splits its question across a page.
  - *Tips:* a key-colour numeral disc and one or two lines each.
  - *Worksheet:* labelled writing areas (`--w-line` multiples) and one small table with writing cells.
  - *MCQs:* question 11 pt bold, four options 10 pt in two columns; no answer marked.
  - *QnA:* question 11 pt bold over a writing area three lines high; no model answer on the page.
  - *Checklist:* "How much did you learn?", a table of 4 statements with Yes / Partly / Not yet boxes.
  - The side column carries one short instruction note per extra.
- **Answer key** (AC20). Two columns at 10 pt; per chapter: MCQ letters as chips, then the QnA model answers.
- **Back cover.** Accent ground, title 30 pt, key bar, 3 to 4 short paragraphs 12.5 pt (max width = main column),
  author 17 pt at the foot; the lower right is kept clear for the barcode (D1). No image place.

## Running heads, folios, numbering

- From page 5 to 25: a 9 pt running head with a hairline under it, a 9 pt bold folio at the foot, both 13.5 mm from
  the page edge. Odd pages: the chapter's number and title, right aligned; even pages: the book title, left aligned.
  The answer key's head reads "Answer key". The folio sits at the outer edge.
- Cover, title, copyright, contents and back cover carry neither head nor folio (C5.3; AC7).
- Contents pages quote the same number the folio shows.

## Print interior and wrap cover

- **Interior** (feature-08 AC15, D3): the same 26 pages. Page 1 is a title page with the book's title, subtitle and
  author and no art, set exactly as page 2; page 26 is blank. Every other page is identical to the screen PDF, so
  the interior has the same count (26, at least KDP's 24).
- **Wrap cover** (AC19): back cover, spine, front cover left to right (right to left for Urdu, card p3-12, not here),
  `--bleed` on four sides, spine from `--spine-per-page`, no spine text below 80 pages. The back cover
  leaves `--barcode-w` x `--barcode-h` clear in the lower right. `sample-wrap-cover-guides` is the same file with
  dashed guides (trim, spine, barcode area); the guides are an inspection aid and are never printed.
- Colour is RGB in these samples; the CMYK conversion and 300 ppi image rule are Phase 4's.

## Fit rules for fixed-size places

- A callout, summary, writing area or table grows taller with its text (D3); type never shrinks to fit.
- The sample's densest page is the worksheet plus MCQs page: its content ends at 269.6 mm of 273 mm (INDEX.md §Checks).
  That is a measure of the sample, not a limit on the template: feature-05 D4 sets only the counts of extras, not
  the size of a worksheet. An extra longer than the sample's (a worksheet with more rows or fields, MCQ options that
  wrap to two lines) flows on: it takes the next page, as the Extras rule says ("starts where the previous ended"), and
  the extras after it move down. Only a question never splits across a page. The page map above is the sample's.
- Sections 1 to 2 of each chapter carry an image, section 3 does not; with fewer images allowed (AC22) the text closes up.

## Choices the spec leaves open

1. Four chapters, five pages each, 26 pages: one answer-key page. A different N changes only the chapter count.
2. Contents use physical page numbers (cover = 1), which are also the folios.
3. Page 3 (copyright) is a right-hand page: AC2's "no blank page" rules out the left-hand copyright page KDP prefers (C5.3).
4. Print interior page 1 repeats page 2's title page, as D3 and AC15 define.
5. Placeholder art is flat vector shapes in the art colours, with no text inside the images.
