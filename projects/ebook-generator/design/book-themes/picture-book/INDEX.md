# Picture book theme (card p3-11)

## INDEX
1. [Files](#files): style spec, tokens, source HTML, committed PDFs
2. [Evidence](#evidence): page counts, what was looked at, what held on every page
3. [Acceptance criteria](#acceptance-criteria)
4. [How the files were made](#how-the-files-were-made)
5. [Open points](#open-points)

## Files

| File | What | Lines |
|---|---|---|
| [STYLE.md](STYLE.md) | the style spec: page order, story page, heads and margins, illustration style, print files | 92 |
| [tokens.md](tokens.md) | every font, colour, size, margin and frame value | 112 |
| [sample-screen.html](sample-screen.html) / [.pdf](sample-screen.pdf) | screen PDF, 8.5 x 8.5 in, 25 pages | |
| [sample-print-interior.html](sample-print-interior.html) / [.pdf](sample-print-interior.pdf) | print interior, 25 pages | |
| [sample-wrap-cover.html](sample-wrap-cover.html) / [.pdf](sample-wrap-cover.pdf) | wrap cover, 17.32 x 8.75 in, 1 page | |
| [sample-wrap-cover-guides.html](sample-wrap-cover-guides.html) / [.pdf](sample-wrap-cover-guides.pdf) | the same with trim, spine and barcode guides | |
| contact-sheet-screen.jpg, contact-sheet-print-interior.jpg, wrap-cover-guides.png | images of every page, as looked at | |
| [source/](source/) | `build.py` and `art.py` wrote the HTML (the HTML is the source of record); `check_margins.py` is the margin regression check: `python3 source/check_margins.py` passes, `--old` fails | |

## Evidence

Rendered with headless Chrome ("Google Chrome --headless=new --print-to-pdf"), then each PDF turned into page images and
every page looked at (25 + 25 + 1 + 1; also the pages enlarged: 1, 5, 16, 21, 24 and the wrap cover).

| PDF | Pages | Size | Fonts |
|---|---|---|---|
| sample-screen.pdf | 25 (N = 24, so N to N+2 holds) | 8.5 x 8.5 in | embedded as real font programs, 0 Type3 (Arial Rounded MT Bold, Chalkboard SE, Avenir Next) |
| sample-print-interior.pdf | 25 | 8.5 x 8.5 in | embedded |
| sample-wrap-cover.pdf | 1 | 17.32 x 8.75 in (MediaBox 1247.04 x 630 pt) | embedded, 0 Type3 |
| sample-wrap-cover-guides.pdf | 1 | same | embedded |

Held on every page, as seen in the page images: type (24pt story text in one font, 16pt extras, same heading
style); spacing (picture frame in the same place and size on pages 5 to 20, text starting at the same height); running
heads (title on left-hand pages, including 22 and 24; part title or "Let's talk and play" on right-hand pages; none on 1 to 4 and 25); page numbers (outer
bottom corner on 5 to 24, none before); margins (mirrored, inner 0.8 in, outer 0.6 in, top and bottom 0.8 in = 0.5 edge + 0.2 band + 0.1 gap; the head and the page number sit in their bands, outside the text block: `check_margins.py` passes on all 47 interior pages that have a text block, and the ink of the page number is 0.521 in from the bottom trim; the lowest content ink on pages 5 to 24 is 0.82 in from it). Defects found and fixed during the
looks: 16 blank pages (a class name clashed with the story text style), a clipped worksheet on page 21, wind lines over the
fox's face on page 8, a floating tail tip, the cover byline over a cloud, an unconnected kite on page 16.
Round-1 fixes (re-rendered and looked at again, all 25 + 25 + 2 pages): wrap width now 17.32 in; head and number moved inside the 0.5 in edge; every text of 24pt or below is black.
Fix card p3-11-theme-picture-book.f1-page-number-clear-of-text: the page number overlapped the text block by 0.09 in and printed over the worksheet card on page 21. The text block's top and bottom margins are now 0.8 in (band tokens that add up); the worksheet and the extras pages were tightened to fit (`--wk-h` 1.8 in); the picture frame sits 0.16 in below the margin so story pages are unchanged. All 25 + 25 + 2 pages were looked at again.
Fix card p3-11-theme-picture-book.m1-round-1-mediums: running heads on pages 22 and 24 follow the spec (book title); the display font is set at weight 400 so Chrome embeds it as a real font (it was a Type3 synthetic bold); every opacity attribute removed (flat colours; 0 in the HTML, opacity 1 throughout the PDFs); the four extras share one heading level; QnA writing lines are all full width; page 9's small "?" is black. The page-number and running-head bands were not moved; `check_margins.py` passes. All 25 + 25 + 2 pages re-rendered, contact sheets remade, pages 8, 9, 11, 19, 21 to 24 looked at singly.
Print interior differs from the screen PDF on pages 1 and 25 only (looked at: page 1 text only, page 25 blank).

## Acceptance criteria

| AC | Met | Where |
|---|---|---|
| AC1 tokens | met | [tokens.md](tokens.md); no raw colour or length outside `:root` in the four HTML files (script check, 0 hits) |
| AC2 screen PDF | met | 25 pages: cover, title, copyright, no disclaimer (topic not sensitive), contents, 16 story pages, extras 3 / 1 / 5 / 3, answer key, back cover. Picture-book pictures carry no captions (D7) |
| AC3 print files | met | sample-print-interior.pdf (title page for the cover, blank last page); sample-wrap-cover.pdf (back, spine, front; no spine text under 80 pages) |
| AC4 every page looked at | met | Evidence above |
| AC5 this INDEX | met | |

## How the files were made

`source/build.py` writes the four HTML files and `source/art.py` draws the pictures as inline SVG. The paths in them point
at the author's machine; the HTML needs no script, font file or network.

## Open points

- Production fonts, and RGB to CMYK conversion of the wrap cover, are Phase 4's.
- Spine rate (0.002347 in per page) and the barcode area are `UNVERIFIED`; see [tokens.md](tokens.md) §Sources.
- Right-to-left (Urdu) mirroring and other languages are p3-12.
