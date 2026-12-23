# Picture book theme: style spec

## INDEX
1. [Page order of the sample](#page-order-of-the-sample): what each page is, against feature-05 AC1
2. [Story page](#story-page): the repeated template, its fit rule
3. [Front and back matter, extras](#front-and-back-matter-extras)
4. [Running heads, page numbers, margins](#running-heads-page-numbers-margins)
5. [Illustration style](#illustration-style): so every picture in a book matches
6. [Print interior and wrap cover](#print-interior-and-wrap-cover)
7. [Validator and spec checks](#validator-and-spec-checks)
8. [Decisions the spec does not settle](#decisions-the-spec-does-not-settle)

Values are in [tokens.md](tokens.md). Sample: "Pip and the Big Red Kite" (invented text and art; the generation pipeline
is not involved). Ordered N = 24; delivered 25 pages (N to N+2, feature-05 AC27).

## Page order of the sample

| Page | Content | Number shown |
|---|---|---|
| 1 | Front cover: title, author, one picture (a required image place; no caption, D7) | no |
| 2 | Title page: title, subtitle, author (a small kite drawing) | no |
| 3 | Copyright page: (c) 2026, author as holder, title; no name, logo or link of the app (D8) | no |
| (none) | Disclaimer page: not in the book; the topic is not medical, legal or financial (AC8) | |
| 4 | Contents: four parts, "Let's talk and play", "Answer key", each with its start page | no |
| 5 to 20 | The story: four parts of four pages (starts on pages 5, 9, 13, 17), one picture and one to two sentences per page | yes |
| 21 | "Let's talk and play" opens: 3 tips, 1 worksheet | yes |
| 22 | 5 MCQs (no answers marked) | yes |
| 23 | 3 QnA questions with writing lines | yes |
| 24 | Answer key: MCQ answers and the 3 model answers, under "Let's talk and play" (picture-book extras are per book, AC19, AC20) | yes |
| 25 | Back cover: title, 4 short paragraphs, author; no picture place; lower right left clear for the barcode (D1) | no |

No checklist page and no extras between parts (AC16). No blank page (the print interior's last page excepted).
A part starts on a new page, as every story page does.

## Story page

Top to bottom: running head; picture frame (7.1 x 4.6 in); story text (24pt, left-aligned, ink black); page number.
The first page of a part carries a tab "Part n: Title" on the frame's top outer corner (left on a left-hand page,
right on a right-hand page). Images in this place carry no caption (D7).

Fit rule: the text zone holds 3 lines of 24pt text (about 40 characters a line), so 1 to 3 short sentences of up to
about 110 characters in all. The sample's longest page uses 2 lines. A fourth line (about 7.69 in from the top) still lies inside the text block, which ends at 7.7 in, so it does not touch the
page number; text of more than four lines (D3: a user's own edit saved anyway) continues onto the next page, with the same type, picture left on its page.

## Front and back matter, extras

- Cover: pale sky background, title in `--fs-cover-title` at the top, author in a white pill, picture across the lower
  5.35 in to the page edge (bleeds off the wrap cover). The only coloured full-bleed pages are the covers.
- Title and copyright pages: centred, white, no head or number. Copyright sits at the page foot.
- Contents: number, title, dotted leader, page; the two extras sections after a gap.
- Extras: "Let's talk and play" is the one `--fs-h2` heading of the section (page 21). The four extras (tips, worksheet, MCQs, QnA) all start with the same black `--fs-lead` heading at one level (h3), on pages 21, 22 and 23. "Answer key" is its own `--fs-h2` section. round number badges (tips, questions), a cream card for the worksheet.
  Answer options are three lettered circles per MCQ. QnA gives two writing lines per question.
- Back cover: cream card on sky; title, four paragraphs at `--fs-back`, author bottom left.

## Running heads, page numbers, margins

- Running head, 12pt, in the outer top corner: the book title on left-hand pages; on right-hand pages the part title
  ("Part 2: Where Did It Go?") in the story and "Let's talk and play" on pages 21 and 23. So pages 22 and 24 (left-hand) carry the book title too. Absent on pages 1 to 4 and 25.
- Page number, 14pt bold, in the outer bottom corner, from page 5 to 24. The count includes the covers: the page number is the PDF page number.
- Margins are mirrored: inner 0.8 in, outer 0.6 in, top and bottom 0.8 in. The top and bottom margins are the sum of three tokens: `--m-edge` 0.5 in + `--band-h` 0.2 in + `--band-gap` 0.1 in. The running head fills the top band (0.5 to 0.7 in from the top trim), the page number the bottom band (0.5 to 0.7 in from the bottom trim); the text block lies between 0.8 in and 7.7 in. A box in the text block cannot reach a band, so a long extras or contents page can only run into the next page, never under a number (measured: head and number ink at least 0.507 in and 0.521 in from the trim; the lowest content ink on pages 5 to 24 is at 7.68 in, the number starts at 7.82 in). feature-08 AC18 asks 0.5 in.
  Odd pages are right-hand pages.
- Looked at on every page (contact sheets), not only the first: the head, the number, the frame's left and right edges, and the text's left edge sit at
  the same place on each of pages 5 to 24 (see [INDEX.md](INDEX.md) §Evidence).

## Illustration style

One look for every picture, so a generated book keeps one style (feature-06 holds the real image rules):
flat colour shapes, no outlines, rounded forms, small round dot eyes with a white glint, pink cheeks, a cream belly and
muzzle, plain hills and sky, three layers at most, soft sun halo. One cast: a fox (Pip), a lilac bunny, a green
turtle, a brown owl, a red kite with a yellow-and-blue bow tail. Night and sunset scenes change only the sky colour. The art is
placeholder SVG drawn by script; the real pictures come from the image pipeline and fill the same frame.

## Print interior and wrap cover

- Print interior: the screen PDF page for page, except page 1 (a title page with title, subtitle, author, no art, in the
  cover's place) and page 25 (blank) (feature-08 AC15, D3). 25 pages, never fewer than 24.
- Wrap cover: 17.32 x 8.75 in (PDF MediaBox 1247.04 x 630 pt): 0.125 in bleed, back cover 8.5 in, spine 0.0587 in (25 pages, UNVERIFIED rate), front cover
  8.5 in, then 0.1363 in of bleed (the sum is 17.3087 in; Chrome sizes a page in steps of 1/75 in, so 17.32 in is the nearest size not under it, and the front art runs to the edge). Order left to right is back, spine, front (right to left for Urdu, feature-12 AC17). The
  spine carries no text because the interior has fewer than 80 pages (feature-08 AC19, D1).
  A second PDF shows trim, spine and barcode guides.

## Validator and spec checks

Extras counts 3 / 1 / 5 / 3 / 0 checklist (feature-05 AC19, feature-04 AC8); every MCQ has three options and exactly one
answer in the key; answer key after the last extra; contents lists every part and the sections; every picture-book content
page has one picture and 1 to 3 sentences (AC15); fixed-size places hold their content, nothing is cut (feature-04 AC14).

## Decisions the spec does not settle

Fonts; sample story and the four-part split; one page per part-title tab; extras split over three pages; answer key
grouped under "Let's talk and play" (one group, as the extras are per book); three-option MCQs; the worksheet's activity;
a small drawing on the title page; the back cover card and its paragraphs; a white interior page (no tint).
