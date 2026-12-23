# Reference / case book theme: style spec

## INDEX
1. [The sample at a glance](#the-sample-at-a-glance) — page order and numbers; read first
2. [Page templates](#page-templates) — what each kind of page holds and where
3. [Case page](#case-page) — the page that makes the theme; the seven parts and their places
4. [Running heads, page numbers, margins](#running-heads-page-numbers-margins)
5. [Disclaimer page](#disclaimer-page) — checked by content against feature-04
6. [Print interior and wrap cover](#print-interior-and-wrap-cover)
7. [Rules the renderer must keep](#rules-the-renderer-must-keep) — fit, overflow, images
8. [What the sample does not show](#what-the-sample-does-not-show)

Values: [tokens.md](tokens.md) · Evidence and page counts: [INDEX.md](INDEX.md)

Sample book: "Everyday Medicine", a case book of 11 conditions in 3 chapters, ordered at N = 24 with every extra and the "medical, legal or
financial" tick. Content is the designer's own sample text; images are placeholder art drawn in SVG. Source: feature-05 (template, D1, D2,
D4, D5, D7, D8, D9), feature-08 (AC15, AC19, D1, D3), feature-04 (AC8, AC9, AC12, AC13, AC14, AC26).

## The sample at a glance

| Page | Section | Page number shown | Template rule |
|---|---|---|---|
| 1 | Front cover | no | AC4: title, subtitle, author, one cover image (required place, no caption, D7) |
| 2 | Title page | no | AC5: title, subtitle, author |
| 3 | Copyright page | no | AC5, D8: (c), year, author as holder, title; nothing of the app |
| 4 | Disclaimer page | no | AC8: own page after the copyright page, before the contents |
| 5 | Contents | no | AC7, D9: every chapter, every case under it, the answer key, with page numbers |
| 6 to 9 | Chapter 1, cases 1 to 4 | 6 to 9 | AC11, AC12: chapter bar on case 1; one page per case |
| 10, 11 | Chapter 1 extras | 10, 11 | AC18, AC19: tips (3), worksheet (1); MCQs (5), QnA (3), checklist (4) |
| 12 to 15 | Chapter 2, cases 5 to 8 | 12 to 15 | as above |
| 16, 17 | Chapter 2 extras | 16, 17 | as above |
| 18 to 20 | Chapter 3, cases 9 to 11 | 18 to 20 | as above |
| 21, 22 | Chapter 3 extras | 21, 22 | as above |
| 23 | Answer key | 23 | AC20: every chapter's MCQ answers and QnA model answers, grouped by chapter |
| 24 | Back cover | no | AC6, D1: title, 4 short paragraphs, author; no image; barcode area clear |

Total 24 pages, inside N to N+2 (AC2, AC27). No blank page in the screen PDF (Q10). Each chapter's first case page starts a new page (AC3).
The page number shown is the page's place in the file, so the contents page numbers match the PDF viewer's.

## Page templates

| Page | Layout |
|---|---|
| Front cover | Navy ground to the page edge. Top to bottom: small caps label "A case book" in accent, title (`--t-cover`, display font, white), subtitle (`--t-lead`), accent rule, image frame `--frame-cover-w` x `--frame-cover-h`, author in caps at the bottom of the text area |
| Title page | White. Title (`--t-title`, navy), subtitle, accent rule, author in caps. Vertically centred |
| Copyright page | White. A block of small text (`--t-small`) at the foot: title, subtitle, "(c) year author. All rights reserved." |
| Contents | Page heading with a 2 pt navy rule. Chapter lines bold navy, case lines indented, dotted leader, page number at the right |
| Chapter bar | Height `--band-h`, navy, white serif chapter title, small accent caps "Chapter n". Only on a chapter's first case page (AC11) |
| Extras page 1 | Band "Chapter n - Extras", then "Tips" (three boxes side by side), then the worksheet: a heading, one line of use, a table with a navy header, one example row in italics (grey on screen, black in print), ten empty rows |
| Extras page 2 | Band, then "Multiple-choice questions" (five, options A to D in two columns, no answers), "Questions and answers" (three, two writing lines each, no answers), "How much did you learn?" (four statements with tick boxes) |
| Answer key | Navy band "Answer key", then per chapter: its title, the five MCQ answers as number and letter, the three model answers |
| Back cover | Navy ground. Small caps "About this book", title, four paragraphs (`--t-lead`, soft white), author in caps. The `--barcode-w` x `--barcode-h` area at the bottom right is left empty |

The extras order is the one AC18 sets: tips, worksheet, MCQs, QnA, checklist. Only the extras the order asked for appear.
This sample orders them all.

## Case page

Every case page has the same parts in the same places (AC12). From the top of the text area:

1. Chapter band, height `--band-h`. On a chapter's first case page it is the navy chapter bar. On every other case page the same box is a
   tint band reading "Chapter n - title". The box is there on every page so nothing below it moves.
2. Case number (small orange caps) and case title (`--t-h2`, display font).
3. Photo frame: the text width by `--frame-case-h`. No caption (D7).
4. The seven parts, in a grid whose row heights are the ratios in `--case-rows`. Each row is a hairline, the part heading in the left column
   (`--label-w`, small caps, navy) and the part's text in the right column.

| # | Heading (medical set, feature-05 AC13) | Form of the text |
|---|---|---|
| 1 | Complaints | 3 to 4 bullets |
| 2 | Diagnosis | 1 to 2 lines |
| 3 | Investigations | 2 to 3 bullets |
| 4 | Treatment | 3 numbered lines: drug, dose in orange bold, short note in muted |
| 5 | Advice | 3 bullets |
| 6 | Follow-up | 1 to 2 lines |
| 7 | Complications | 3 bullets on a red-tint ground with a red top rule and red heading |

A book recorded as not medical shows the other seven headings (Situation, What it is, How to check, What to do, Advice, When to review,
What can go wrong) in the same seven rows (AC13); only the words change.

## Running heads, page numbers, margins

- Running head on every page from page 6 to page 23 (0.42 in from the top edge on screen, 0.6 in in the print interior): book title at the left, chapter title (or "Answer key") at the right, a hairline
  below, `--t-small`, `--c-muted`. None on the cover, title, copyright, disclaimer and contents pages, nor
  on the back cover (A1, `book-design` C5.3; the disclaimer page is treated as front matter, the spec is silent).
- Page number centred at `--pn-bottom` (screen 0.38 in, print interior `--p-pn-bottom` 0.6 in) from the foot on the same pages. The printed number is the page's place in the file.
- Margins: `--m-top` 0.85 in, `--m-bottom` 0.8 in, `--m-side` 0.8 in on both sides. The sample is single-sided (the print interior is the
  screen PDF page for page, AC25), so the side margins are equal. The inner margin clears KDP's 0.375 in minimum for 24 to 150 pages
  (`book-design` C6.2). The spec's own rule is stricter: feature-08 AC18 wants at least 0.5 in on every side of the print interior,
  so the print interior moves the running head and page number in (0.6 in) and all ink measures 0.616 in or more from every edge.
- Type: titles and headings in `--f-display`; everything else in `--f-body` at `--t-body`, leading `--lh-body`.

## Disclaimer page

- Place: page 4, its own page, after the copyright page and before the contents (feature-05 AC8, Q9).
- Heading "Medical disclaimer". The sample book's topic was recorded as medical, so the page carries the medical wording only (feature-04
  AC26: each kind found; all three only when none was found). Four short paragraphs: general information not advice; check doses against a
  current source and do not delay treatment; call the emergency number in an emergency; no liability for use in place of professional advice.
- The wording is sample text written by the designer. A dashed box at the foot of the page says so. The real wording is the admin's, as in
  force when the book was ordered (feature-04 AC12); in a real book the box is not printed.
- Checked by content: the page's text was read in the rendered PDF (page 4 of `sample-a4.pdf`), and the page is present in the page count
  (feature-04 AC13: the disclaimer page counts toward N to N+2).

## Print interior and wrap cover

- Print interior (`print-interior.pdf`): the same 24 pages. Page 1 is a title page without cover art (title, subtitle, author) in the front
  cover's place; page 24 is blank in the back cover's place; pages 2 to 23 are the screen PDF's (feature-08 AC15, D3; feature-05 AC25).
  A title page therefore appears on page 1 and again on page 2. This is what D3 says; the doubling is the price of keeping 24 pages.
- Wrap cover (`wrap-cover.pdf`): back cover, spine, front cover from left to right (feature-05 AC26, feature-08 AC19). The file is
  `2 x 8.27 in + spine + 2 x 0.125 in` wide and `11.69 in + 2 x 0.125 in` high: 16.846 x 11.940 in before rounding. Headless Chrome rounds the page up to the next 1/300 in, so the PDF
  is 16.847 x 11.943 in; the panels keep their exact size and the navy ground (page, body and a bleed-wide shadow round the wrap) fills the rest. Bleed is the navy ground running to the file's edge on all four sides and corners (checked at 300 dpi, and at 4000 px per pt on a 0.05 pt strip at each edge and two corners); the panels' text sits inside the trim. The spine is 24 x `--spine-per-page` = 0.0563 in wide
  (UNVERIFIED rate). It carries no text, because the interior is under 80 pages (feature-08 D1). The back cover's barcode area is empty.

## Rules the renderer must keep

- Print colour (feature-08 AC18): in the print interior every text is 100% black (`#000000`); dose and complication roles are marked by
  underline and a heavy-ruled box instead of orange and red; dark bars with white text become tint bars with black text and a heavy black
  rule. See [tokens.md](tokens.md) Print rule. The screen PDF keeps its colours.
- Fonts, colours and spacing are the same on every page of a type (feature-05 AC9; feature-04 AC14). Only text and images vary.
- A required image place is always filled: cover image, each case photo (AC21). A case book has no section or step image places, so the
  sample has no captions and no page needs one (AC23, D7).
- No extra blank page: a chapter's extras start on the next page after its last case (Q10).
- Text that does not fit a generated page fails validation and is regenerated or shortened (feature-05 AC28), never shrunk. The sample's
  longest case (pneumonia, page 7) fits its page with room to spare in each part.
- A user's own saved edit that overflows a place keeps the type and continues onto the next page (D3). The sample does not show it; see below.

## What the sample does not show

- The continuation page of an overflowing case (D3, AC30). The case page clips each part at its row; the Phase 4 implementation must let the
  case continue on a second page with the same band and heading rows instead. Not designed here because the spec fixes the rule and the card
  asks for a sample of the normal book.
- A book recorded as not medical (second heading set), an Urdu or other-language book (card p3-12), a book with fewer extras or with
  fewer optional images (a case book has none).
- Real photographs: the placeholder art marks each frame's place and size only.
- Embedded colour profiles, 300 ppi images and CMYK (feature-08 AC19): the headless Chrome sample is RGB; the production renderer is Phase 4's.
