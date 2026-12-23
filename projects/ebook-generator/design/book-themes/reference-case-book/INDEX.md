# Reference / case book theme (card p3-09)

## INDEX
1. [What is here](#what-is-here) — every file and folder, with line counts; start here
2. [Rendered evidence](#rendered-evidence) — page counts, and what was checked on every page
3. [Acceptance criteria](#acceptance-criteria) — where each is met
4. [How to rebuild](#how-to-rebuild)
5. [Decisions the spec does not settle](#decisions-the-spec-does-not-settle)

## What is here

| Path | Kind | Lines | Read it when |
|---|---|---|---|
| [style-spec.md](style-spec.md) | style spec | 135 | you build the theme: page order, templates, the case page, print files |
| [tokens.md](tokens.md) | tokens | 173 | you need a colour, font, size, margin or frame value |
| [INDEX.md](INDEX.md) | this index | 75 | you review the card |
| [sample-a4.html](sample-a4.html) / [sample-a4.pdf](sample-a4.pdf) | source HTML, screen PDF | n/a | you open the 24-page sample |
| [print-interior.html](print-interior.html) / [print-interior.pdf](print-interior.pdf) | source HTML, print interior PDF | n/a | you check feature-08 AC15 |
| [wrap-cover.html](wrap-cover.html) / [wrap-cover.pdf](wrap-cover.pdf) | source HTML, wrap cover PDF | n/a | you check the spine and wrap |
| [evidence/](evidence/) | folder: 4 contact sheets of the screen PDF, 1 of the interior, 1 close-up of three interior pages, 1 view of the wrap cover (PNG) | n/a | you want every page at a glance |
| [source/](source/) | folder: `build.py` (writes the three HTML files from the token table), `data.py` (the sample text) | n/a | you rebuild or change the sample |

## Rendered evidence

Rendered with headless Chrome (`--print-to-pdf`, no header or footer), 2026-12-23. Pages looked at: every page of all three PDFs, as page
images made from the PDFs with a PDFKit script (full size for pages 1 to 7, 10, 11 and the wrap cover; contact sheets for all the rest).

| PDF | Size | Pages | Looked at |
|---|---|---|---|
| sample-a4.pdf | 8.27 x 11.69 in | 24 | all 24 |
| print-interior.pdf | 8.27 x 11.69 in | 24 | all 24 (contact sheet; pages 1, 2 and 24 are the title page, title page and blank) |
| wrap-cover.pdf | 16.846 x 11.940 in | 1 | yes, back, spine, front |

What was checked on every page, not only the first:

- Type: titles in the display font, text in the body font at one size; part headings in the same small caps on all 11 case pages.
- Spacing: the seven parts sit at the same height on all 11 case pages (fixed row ratios); the extras pages share one band and heading rhythm.
- Running heads: present on pages 6 to 23 with the right chapter name; absent on pages 1 to 5 and 24.
- Margins: text keeps the same left and right edge on every page; nothing touches the edge; no text clipped; no blank page in the screen PDF.
- Page numbers: 6 to 23, matching the contents page; none on the pages A1 names.
- Colour: navy structure, orange doses, red complications only; the same on all 11 case pages.
- Print interior, measured on page images of all 24 pages: closest ink to the top edge 0.616 in, bottom 0.644 in, left and right 0.787 in
  (feature-08 AC18 asks 0.5 in on every side); page 24 is blank. A DOM check of the interior HTML found 705 text nodes, all computed colour
  `rgb(0, 0, 0)`, none non-black at any size. Dose and complication roles are kept by underline and heavy-ruled boxes (tokens.md Print rule).
- Script check: no hex colour and no length outside `:root` and `@page` in the three HTML files; no external file or font.

Mockup and render agree: the PDFs are the render of the HTML; the HTML is the only source.

## Acceptance criteria

| AC | Met | Where |
|---|---|---|
| AC1 theme tokens | met | [tokens.md](tokens.md); the HTML uses only `var(--token)` (script check above) |
| AC2 screen PDF, A4, 24 to 26 pages, every section in order | met: 24 pages | [style-spec.md](style-spec.md) page table; [sample-a4.pdf](sample-a4.pdf); disclaimer page 4 checked by content |
| AC3 print interior and wrap cover | met | [print-interior.pdf](print-interior.pdf) (24 pages, title page first, blank last); [wrap-cover.pdf](wrap-cover.pdf) (spine 0.0563 in, no text as 24 < 80) |
| AC4 every page looked at; counts and consistency recorded | met | this file, section above; [evidence/](evidence/) |
| AC5 INDEX lists spec, tokens, source HTML, PDFs | met | table above |

## How to rebuild

`python3 source/build.py` rewrites the three HTML files (its `OUT` path is set to this folder). Then print each with headless Chrome:
`"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu --no-pdf-header-footer --print-to-pdf=sample-a4.pdf "file://$PWD/sample-a4.html"`.
Headless Chrome is for samples only; the production renderer is Phase 4's.

## Decisions the spec does not settle

These are the designer's choices, not the owner's.

1. Sample size: 3 chapters, 11 cases, two extras pages per chapter, to reach 24 pages with every extra ordered.
2. Page numbers show the page's place in the file, so the contents page matches the viewer.
3. The disclaimer page carries no running head or page number (front matter).
4. A tint band of the chapter bar's height on every case page after the first, so the case layout does not move.
5. Colour roles (navy, orange, red), the fonts and the sizes: taken from the one case book seen (`book-design` C9.4) and the designer's taste.
6. The spine rate and the barcode area are UNVERIFIED (see [tokens.md](tokens.md)).
7. The continuation page for an overflowing case (D3) is a rule only, not drawn.
