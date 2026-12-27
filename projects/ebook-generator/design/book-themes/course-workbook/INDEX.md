# Course / workbook theme: index

## INDEX
1. [Evidence: rendered files](#evidence-rendered-files) — the PDFs and what each proves
2. [Checks](#checks) — page counts and the every-page consistency record
3. [Documents](#documents) — style spec and tokens
4. [Sources](#sources) — source HTML, CSS and the build script
5. [Acceptance criteria](#acceptance-criteria) — card p3-08, one line each
6. [Sub-folders](#sub-folders)

One fixed theme for the course / workbook type (feature-05 Q12, AC9). Sample: a 26-page A4 course, "Organise Your
Home in Small Steps", with every extra ordered. Text and placeholder art are the designer's own.
Rendered with headless Chrome 2026-12-23, for samples only (the production renderer is Phase 4's).

## Evidence: rendered files

| File | Pages | Proves |
|---|---|---|
| [sample-screen.pdf](sample-screen.pdf) | 26 | the screen PDF: every template part in order, A4 |
| [sample-interior.pdf](sample-interior.pdf) | 26 | print interior: title page in the cover's place, blank last page (feature-08 AC15, D3) |
| [sample-wrap-cover.pdf](sample-wrap-cover.pdf) | 1 (427.905 x 303.361 mm) | back, spine (1.487 mm), front; no spine text at 26 pages (D1) |
| [sample-wrap-cover-guides.pdf](sample-wrap-cover-guides.pdf) | 1 | same, with trim, spine and barcode-area guides drawn |
| [contact-sheet-screen.png](contact-sheet-screen.png) | 26 pages on one sheet | all screen pages side by side |
| [contact-sheet-interior.png](contact-sheet-interior.png) | 26 pages on one sheet | all interior pages side by side |

Page counts were read from the PDFs (`/Type /Page` objects): 26, 26, 1, 1.

Sizes: the wrap design is 427.837 x 303.35 mm (2 x 3.175 + 2 x 210 + 1.487; 297 + 2 x 3.175). The PDF's MediaBox is
427.905 x 303.361 mm (1212.96 x 859.92 pt), 0.068 and 0.011 mm larger, and the A4 PDFs are 209.889 x 297.011 mm
(594.96 x 841.92 pt). Each size is a whole number of 1/300 in (0.24 pt): 5054 x 3583 units for the wrap, 2479 x 3508
for A4. So Chrome snaps the page size to a 300-per-inch grid, by about one unit (0.085 mm) either way (A4 width goes
down 0.111 mm, the wrap width up 0.068 mm); this is read from these files, and the rule behind it is UNVERIFIED. The
spine and trim in the artwork are unchanged; Phase 4's renderer sets its own page sizes.

## Checks

Every one of the 26 pages of the screen PDF and the 26 of the interior PDF was opened as an image, and the wrap
cover (with guides) at full size; the contact sheets are made from those images. What held on every page, not only the first:

| Property | Result |
|---|---|
| Type | body 11 pt Charter, headings Avenir Next at the token sizes; no page shows another face or size |
| Margins | inner 20 mm, outer 15 mm, mirrored by side; nothing outside the live area on any page |
| Running heads | pages 5 to 25 carry head and folio at one place each; chapter title on odd pages, book title on even; none on pages 1 to 4 and 26 |
| Spacing | blocks 9 mm apart (`--s5`), callouts 4.5 mm; unchanged on every chapter's five pages |
| Bottom limit | measured in the rendered DOM, bottom of the last block per page, limit 273 mm: content pages 5 to 25 end between 180.2 and 269.6 mm; densest are pages 8 (269.6), 18 (265.4), 13 and 23 (257.2) |
| Overflow | no clipped or cut text on any page (pages were `overflow: hidden`; none was cut) |
| Order and extras | tips, worksheet, MCQs, QnA, checklist, in that order, in all four chapters; 3, 1, 5, 3, 4 each |
| Images | 13: cover, 4 openers (no caption), 8 section images (captioned); sections 1.3, 2.3, 3.3, 4.3 have none and close up |
| Print interior | pages 2 to 25 identical to the screen PDF; page 1 a title page; page 26 blank |
| Validator (feature-04 AC9, AC13, AC14) | all required sections present, 26 pages inside N to N+2 for N = 24, fonts and spacing from tokens on every page |

Fixes made after looking: worksheet and quiz page overflowed (tightened rows, field gaps), a plant in an opener
was cut by its frame (removed), title orphans balanced, tip numerals overlapped on one-line tips.

## Documents

| File | Lines | Read it when |
|---|---|---|
| [INDEX.md](INDEX.md) | 89 | you want the evidence and the criteria |
| [style-spec.md](style-spec.md) | 97 | building the template: page map, how each part is set, open choices |
| [tokens.md](tokens.md) | 132 | you need a value: fonts, colours, scale, margins, frames, wrap cover |

## Sources

| File | What |
|---|---|
| [theme.css](theme.css) | the theme: tokens in `:root`, then rules that use only tokens |
| [build.py](build.py) | writes the four HTML files from the sample content; run `python3 build.py` here |
| [sample-screen.html](sample-screen.html) | source of the screen PDF |
| [sample-interior.html](sample-interior.html) | source of the interior PDF |
| [sample-wrap-cover.html](sample-wrap-cover.html) | source of the wrap cover |
| [sample-wrap-cover-guides.html](sample-wrap-cover-guides.html) | wrap cover with guides |

Render: `Google Chrome --headless=new --no-pdf-header-footer --print-to-pdf=OUT.pdf file:///.../sample-screen.html`
(the page size is `@page { size: A4 }`; the wrap files carry their own size).

## Acceptance criteria

- AC1 met: [tokens.md](tokens.md) names fonts, colours, scale, spacing, margins, frames; the CSS rules use only tokens.
- AC2 met: [sample-screen.pdf](sample-screen.pdf), 26 pages: cover, title, copyright, no disclaimer page, contents,
  four chapters with extras in D4's numbers, answer key, captions on section images, back cover with title, description, author.
- AC3 met: [sample-interior.pdf](sample-interior.pdf) and [sample-wrap-cover.pdf](sample-wrap-cover.pdf).
- AC4 met: [Checks](#checks) above and the two contact sheets.
- AC5 met: this file.

## Sub-folders

None.
