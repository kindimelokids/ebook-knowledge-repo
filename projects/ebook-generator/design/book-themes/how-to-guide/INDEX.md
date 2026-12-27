# How-to / guide theme — INDEX

## INDEX
1. [Evidence: page counts and what was checked](#evidence-page-counts-and-what-was-checked) — read first
2. [Files](#files) — every document, folder and rendered artifact here
3. [Page-by-page check](#page-by-page-check) — type, spacing, running heads and margins on every page
4. [Acceptance criteria](#acceptance-criteria)
5. [How the PDFs were made](#how-the-pdfs-were-made)
6. [Open points for Phase 4](#open-points-for-phase-4)

Card `p3-10-theme-how-to-guide`. Sample: *Fix a Flat*, a 25-page how-to guide for teens (6 × 9 in), three chapters, every extra ordered.

## Evidence: page counts and what was checked

| PDF | Pages | Page size | Notes |
|---|---|---|---|
| [sample-screen.pdf](sample-screen.pdf) | 25 | 6 × 9 in (432 × 648 pt) | within 24 to 26 for N = 24 (feature-05 AC27) |
| [sample-print-interior.pdf](sample-print-interior.pdf) | 25 | 6 × 9 in | page 1 a title page without art, page 25 blank (feature-08 AC15, D3) |
| [sample-wrap-cover.pdf](sample-wrap-cover.pdf) | 1 | 12.3067 × 9.25 in (886.08 × 666 pt) | back (with the barcode block), spine (0.0563 in, no text: 25 pages is under 80), front; 0.125 in bleed, front text 0.5 in inside the trim |

Pages were counted from the PDF files and every page of every PDF was looked at as a page image: the screen PDF in contact sheets
([screen-1](contact-sheets/screen-1.png) to [screen-5](contact-sheets/screen-5.png), pages 1 to 6, 7 to 12, 13 to 18, 19 to 24, 25), the print interior's pages 1 to 6 and 25
([print-interior-1](contact-sheets/print-interior-1.png), [print-interior-5](contact-sheets/print-interior-5.png)) and the wrap cover
([wrap-cover](contact-sheets/wrap-cover.png)). Pages 2 to 24 of the print interior are pixel-identical to the screen PDF's (page images compared one by one), so the sheets of the screen PDF show them too.
Type, spacing, running heads and margins hold on every page, not only the first (table below). A script measured every page in Chrome: no
page body overflows (content height minus box height is 0 on all 25 pages). The chapter-band title starts 1.833 in from the page edge on p5, p11 and p17 in both the screen PDF and the print interior (numeral column 0.700 in on each), and each title is 2 lines.

## Files

| Path | Kind | Lines |
|---|---|---|
| [INDEX.md](INDEX.md) | this file | 86 |
| [tokens.md](tokens.md) | the named values: fonts, colours, type, spacing, margins, frames | 144 |
| [style-spec.md](style-spec.md) | the style rules, page order, fit rules | 111 |
| [sample-screen.html](sample-screen.html) | source of the screen PDF (inline CSS and SVG, no external file) |  |
| [sample-print-interior.html](sample-print-interior.html) | source of the print interior |  |
| [sample-wrap-cover.html](sample-wrap-cover.html) | source of the wrap cover |  |
| [sample-screen.pdf](sample-screen.pdf) | rendered evidence, 25 pages |  |
| [sample-print-interior.pdf](sample-print-interior.pdf) | rendered evidence, 25 pages |  |
| [sample-wrap-cover.pdf](sample-wrap-cover.pdf) | rendered evidence, 1 page |  |
| [contact-sheets/](contact-sheets/) | folder: page images of the PDFs (8 PNG files) |  |

## Page-by-page check

Checked on the page images of every page. "Body" is the 4.6 × 7.4 in content area; fill is how much of its height the content uses (measured).

| Pages | What | Head and folio | Margins | Type and spacing | Body fill |
|---|---|---|---|---|---|
| 1 | Front cover | none | full bleed art; text 0.5 in in | title 40 pt, subtitle 15 pt, author 14 pt | n/a |
| 2 to 3 | Title, copyright | none | 0.8 / 0.6 in | title 40 pt; copyright 8.5 pt at the foot | 65%, 100% (text at foot) |
| 4 | Contents | none | 0.8 / 0.6 in | rows at 11 pt, page numbers aligned at the right | 38% |
| 5, 11, 17 | Chapter first pages | chapter title / folio | as frame | band, achieve, need, steps 1 and 2 | 97%, 89%, 92% |
| 6, 12, 18 | Chapter second pages | book title / folio | as frame | steps 3 and 4, mistakes, check | 81%, 97%, 94% |
| 7, 13, 19 | Tips | yes | as frame | 3 tip cards | 78%, 75%, 78% |
| 8, 14, 20 | Worksheet | yes | as frame | 3 kinds of worksheet | 91%, 78%, 71% |
| 9, 15, 21 | MCQs | yes | as frame | 5 questions, options A to D | 99%, 93%, 92% |
| 10, 16, 22 | QnA and checklist | yes | as frame | 3 questions with lines, 4 tick boxes | 91%, 91%, 91% |
| 23 to 24 | Answer key | "Answer key" / book title, folio | as frame | 8.5 pt answers grouped by chapter | 96%, 43% |
| 25 | Back cover | none | text 0.5 in in | title 26 pt, paragraphs 10.5 pt | n/a |

Checked on every page: heading sizes and rules match the style spec; running head alternates book title (even) and chapter title (odd) with the folio on the outer corner; inner margin 0.8 in on every page;
body text 10.5 pt in the serif font and all text of 24 pt or below black on interior pages; nothing cut or overlapping; the rule above each part heading identical. Worksheet and tip pages are 71% to 78% full: they are fixed-size
templates, not padded, and the answer key's last page is short as the key ends there.

## Acceptance criteria

| AC | Result | Where |
|---|---|---|
| AC1 tokens | met | [tokens.md](tokens.md); every CSS rule in the three HTML files reads a `var(--...)`, no raw colour, length or line-height outside `:root` (checked by script on all three files, after `var(...)` is removed: no hex, no px/pt/in/em/cm, no bare line-height; only four values remain, none a design value: `100%` (fill the parent), `flex:1` (share free space), `1fr` (equal grid tracks) and unitless `0` (no offset, margin, padding, border width or corner radius)) |
| AC2 screen PDF | met | [sample-screen.pdf](sample-screen.pdf): 25 pages; page order, no disclaimer page, copyright page, contents, chapters with extras in D4's numbers, answer key, captions on the 9 step images, back cover (title, 4 paragraphs, author) in [style-spec.md](style-spec.md#page-order-of-the-sample) |
| AC3 print interior and wrap cover | met | [sample-print-interior.pdf](sample-print-interior.pdf), [sample-wrap-cover.pdf](sample-wrap-cover.pdf) |
| AC4 every page looked at | met | the page-by-page check above and the contact sheets |
| AC5 this INDEX | met | this file |

## How the PDFs were made

Headless Chrome, `--print-to-pdf` with `--no-pdf-header-footer`, one fixed-size box per page and `@page` size set from the tokens. Page images came from the PDFs themselves
(macOS PDFKit, scale 1.6) and were put on contact sheets with Chrome screenshots. Chrome is the sample's renderer only; the production renderer is Phase 4's (card scope).
Fonts: Avenir Next and Charter (system fonts), embedded in the PDFs.

## Open points for Phase 4

- Production fonts and their licence ([tokens.md](tokens.md#fonts)).
- Spine factor and barcode block size are `UNVERIFIED` here; use each printer's rule (feature-08 AC19, Q14).
- The sample is RGB. Conversion to CMYK, with small text in 100% black (K only) as feature-08 AC18 asks, is Phase 4's; the theme already sets all small text black. A colour interior at 25 pages needs premium colour: KDP's standard colour needs 72 pages or more (`book-design` C6.1).
- An odd page count (25): check whether printers want an even one.
