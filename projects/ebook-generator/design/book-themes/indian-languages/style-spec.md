# Indian-language samples: style spec

## INDEX
1. [Pages of the Hindi sample](#pages-of-the-hindi-sample)
2. [Pages of the Urdu sample](#pages-of-the-urdu-sample): screen, print interior, wrap cover
3. [Urdu mirroring rules](#urdu-mirroring-rules): what moves and what does not
4. [The page number and the text block](#the-page-number-and-the-text-block): the measured clearances
5. [Numbers and English words](#numbers-and-english-words)
6. [Decisions the spec does not settle](#decisions-the-spec-does-not-settle)

Values are in [tokens.md](tokens.md). Both samples are excerpts: they hold what card p3-12 asks for, and they keep
the page numbers of the full books (a 26-page course, a 25-page picture book), so contents rows point at pages
the excerpt does not contain. The text is the designer's own Hindi and Urdu; it has not had a native reader.

## Pages of the Hindi sample

`hindi-course-workbook/sample-screen.pdf`, A4, 9 pages, screen PDF of the course / workbook theme.

| Page | Content | Number shown |
|---|---|---|
| 1 | Front cover: title, subtitle, picture, author | no |
| 2 | Title page | no |
| 3 | Copyright page | no |
| 4 | Contents "विषय-सूची": four chapters with sections, the extras, answer key; page numbers of the full 26 pages | no |
| 5 | Chapter 1 opener: number, title, lead, picture, "in this chapter" list | yes |
| 6 | Sections 1.1 and 1.2 with side notes (मुख्य बात, सुझाव) and captioned pictures | yes |
| 7 | Section 1.3, summary (सारांश), tips (सुझाव, 3) | yes |
| 8 | Worksheet (कार्यपत्रक) and quiz (प्रश्नोत्तरी, 5 questions, options क ख ग घ) | yes |
| 9 | Questions and answers (3, with writing areas) and the self check (आपने कितना सीखा?, 4 rows) | yes |

Not in the excerpt: chapters 2 to 4, the answer key, the back cover, print files. Every fixed word of the template is
Hindi: Chapter, Contents, Tip, Key point, Summary, Worksheet, Quiz, Answers, Day, Yes / Partly / Not yet
(feature-12 AC14). Layout, type sizes, colours and the odd / even column swap are the theme's.

## Pages of the Urdu sample

`urdu-picture-book/`, 8.5 x 8.5 in. Pages 1 and 2 are one leaf. Every odd page, page 1 included, is a left-hand page with its inner margin on the right; every even page is a right-hand page.

| Page | Screen PDF | Print interior | Number shown |
|---|---|---|---|
| 1 | Front cover | Title page in the cover's place (feature-08 AC15) | no |
| 2 | Title page | same | no |
| 3 | Copyright | same | no |
| 4 | Contents "فہرست" (parts and extras, page numbers of the full 25 pages) | same | no |
| 5 to 8 | Part 1 "حصہ 1: ہوا والی صبح", four pages: picture and 1 to 2 sentences; tab on page 5 | same | yes, outer bottom corner |
| 9 | Back cover | blank | no |

Not in the excerpt: parts 2 to 4, the extras and the answer key (page 21 to 24). `sample-wrap-cover.pdf` is one
page of 17.32 x 8.75 in, **left to right: front cover, spine, back cover** (feature-12 AC14: binding on the right);
`sample-wrap-cover-guides.pdf` is the same with trim, spine and barcode guides (the guide note is in English; it is
a designer's aid, not a book page). The spine is the full book's 25 pages (0.0587 in, `UNVERIFIED` rate from the theme).

## Urdu mirroring rules

| Element | English theme | Urdu sample |
|---|---|---|
| Text direction, alignment | left to right, left-aligned | right to left, aligned to the right (`dir="rtl"`) |
| Inner margin (binding) | left on odd pages (right-hand in the English book) | right on odd pages (left-hand pages; binding on the right) |
| Running head | outer top corner: right on odd pages | outer top corner: left on odd pages, right on even; book title on even pages, part title on odd pages, as the theme's parity |
| Page number | outer bottom corner | outer bottom corner, so left on odd (left-hand) pages, right on even |
| Part tab | top outer corner of the frame | same corner, so left on page 5 |
| Contents rows | number, title, dots, page | page number at the left end, title at the right: number and title swap sides |
| Pictures | as drawn | flipped left to right |
| Page order | left to right | pages run right to left; a spread has the earlier page on the right (contact sheets show it). In the screen and print-interior PDFs the catalog says so: `/ViewerPreferences /Direction /R2L` and `/PageLayout /TwoPageRight`, added by `set_r2l.py` |
| Wrap cover | back, spine, front | front, spine, back |
| Back cover | author lower left; barcode lower right | author lower left; barcode lower right (not mirrored, see decisions) |

## The page number and the text block

Fix for the known picture-book issue (number at 0.5 in over a text block ending at 0.6 in). In the Urdu sample the
text block ends at 0.92 in from the bottom trim and the page number sits in its own zone below it. Measured in the
rendered DOM (pages 5 to 8, in inches from the top of a page 8.5 in high) and in the rendered print interior:

| Measure | Value |
|---|---|
| Picture frame bottom | 5.600 |
| Story box bottom (2 lines, fixed height) | 7.580; story text ink ends between 7.352 and 7.417 (pages 5 to 8, 600 dpi); no overflow |
| Page number box | 7.756 to 7.950 |
| Smallest gap between line 1 and line 2 ink (600 dpi, connected-component method, every ink mark counted including dots and diacritics) | page 5: 0.333, 6: 0.184, 7: 0.038, 8: 0.303 in |
| Gap, story box to page number | 0.176 in (7.580 to 7.756); the number is also at the outer corner, the text on the other side |
| Ink to bottom trim, pages 5 to 8 | 0.567 in |
| Ink to top trim (running head), pages 5 to 8 | 0.587 to 0.593 in |
| Ink to side trims | 0.600 in outer, 0.800 in inner |

Ink was measured on a 150 dpi render of the print-interior PDF, non-white pixels per page (pages 1 to 4: 0.553 in or
more on every side, the least being page 4, 0.553 in on the right where Nastaliq overhangs; page 9 blank). No box (frame, tab, card) comes within the number's zone. Text of 24 pt or
less computes to `rgb(0, 0, 0)` in all four Urdu files (script check, 0 exceptions); only the 54, 42 and 30 pt titles are in colour.

## Numbers and English words

Digits are 0 to 9 (feature-12 AC9), in the Latin figures of the display face, and keep left-to-right order inside
right-to-left lines (feature-12 AC17):

- page numbers 5 to 8 and the contents' page numbers (`direction: ltr` on them);
- "حصہ 1:" in the tab and running head; "© 2026" before the author's name on the copyright page;
- the English phrase "(read aloud)" in brackets after its Urdu term on the back cover, in Latin letters, reading
  left to right inside the line (feature-12 AC15 form). It is there to show the order; a real book's text decides.

## Decisions the spec does not settle

- Hindi digits and Urdu digits are 0 to 9, as AC9 says; the Hindi quiz options are क ख ग घ rather than A B C D.
- Hindi captions upright, not italic. Hindi body in Devanagari Sangam MN, headings in Kohinoor Devanagari.
- Urdu leading: 2.85 for the 24 pt story, 2.8 for the 12 pt copyright, 2.3 for the 15 pt back cover, 2.1 for single lines (titles, contents, running head, tab, byline); story limited to 2 lines, text limit 0.9 in: Nastaliq needs the room; the English
  theme's 3-line rule does not carry over (a book generator must fit Urdu to 2 lines per page).
- Pictures flipped in the Urdu book, so the fox runs the way the book is read. Placeholder art only; real pictures
  come from the image pipeline and may not flip well (a picture with writing or a handed object).
- Barcode area stays at the lower right of the back cover, which is the printer's place, and the author goes to the
  lower left, which is the mirror of nothing. Whether a printer wants the barcode elsewhere on a right-bound book is
  `UNVERIFIED`.
- Spine, in the Urdu wrap, is the full book's width, not the 9-page excerpt's.
- The excerpts keep the full books' page numbers, and so show contents rows pointing past their last page.
