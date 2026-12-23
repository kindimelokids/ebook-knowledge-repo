# Picture book theme: tokens

## INDEX
1. [Fonts](#fonts) and [type scale](#type-scale)
2. [Colours](#colours): theme, then the art palette
3. [Page, margins, spacing](#page-margins-spacing)
4. [Image frame](#image-frame)
5. [Other tokens](#other-tokens)
6. [Sources](#sources)

Every value below is a CSS custom property declared once in `:root` of each sample HTML file. Nothing outside `:root`
uses a raw colour or length (checked by script on all four HTML files, 0 hits). Units: `in` for lengths, `pt` for type.
The art's SVG shapes use coordinates inside their own picture; their colours are the `art-*` tokens through classes.

## Fonts

| Token | Value (macOS system fonts, no web fonts) | Used for |
|---|---|---|
| `--font-display` | Arial Rounded MT Bold, SF Pro Rounded, Avenir Next, sans-serif | cover title, headings, tabs, folios, numbers |
| `--font-story` | Chalkboard SE, Comic Sans MS, Avenir Next, sans-serif | the story sentences, contents rows, back cover text |
| `--font-body` | Avenir Next, Helvetica Neue, Arial, sans-serif | tips, questions, answer key, copyright, running head |

The production font is Phase 4's choice: all three may carry a licence that does not allow embedding in a sold
PDF or EPUB (UNVERIFIED), and the print files must embed every font (feature-08 AC18; `book-design` C6.4). The sample
PDFs embed all fonts used as real font programs (checked in the PDF's font list: 0 Type3 fonts in any of the four PDFs). Arial Rounded MT Bold is a single bold face, so it is set at `--fw-display` 400: asking Chrome for 700 makes it draw a synthetic bold, which it writes as a Type3 font (tested). Avenir Next and Chalkboard SE are set at their own weights.

## Type scale

| Token | Value | Used for |
|---|---|---|
| `--fs-cover-title` | 54pt | front cover title |
| `--fs-title` | 42pt | title page |
| `--fs-back-title` | 30pt | back cover title |
| `--fs-h2` | 30pt | "Let's talk and play", "Contents", "Answer key" |
| `--fs-story` | 24pt | story sentences (`--lh-story` 1.42) |
| `--fs-lead` | 20pt | subtitle, author, contents rows, sub-headings |
| `--fs-tab` | 18pt | part tab |
| `--fs-body` | 16pt | extras text (`--lh-body` 1.38) |
| `--fs-back` | 15pt | back cover paragraphs |
| `--fs-folio` | 14pt | page number |
| `--fs-small` | 12pt | running head, copyright |
| `--fs-qmark` | 40pt | "?" drawn inside a picture |

Weights `--fw-regular` 400, `--fw-bold` 700, `--fw-display` 400 (the display face is already bold); `--lh-tight` 1.12; `--track` 0.04em (running head). Story text is 24pt, inside
the 14 to 24 pt a children's guide gives for reading (`book-design` C4.5). Every interior text of 24pt or below is
`--c-ink` (100% black), as feature-08 AC18 asks; only headings of 30pt and over take a colour; the "?" marks inside the picture on page 9 (SVG text) are black when small (20pt) and colour (`--c-art-fox-dark`) only at 40pt (checked in the rendered print interior: every text of 24pt or below computes to rgb(0, 0, 0)).

## Colours

| Token | Value | Used for |
|---|---|---|
| `--c-paper` | #FFFFFF | every interior page (white, so no art reaches the edge and the interior needs no bleed) |
| `--c-ink` | #000000 | all text of 24pt or below |
| `--c-cover-bg` | #BFE6F2 | front and back cover |
| `--c-cover-title` | #C4501A | large headings and the cover title |
| `--c-spine` | #F08A3C | spine |
| `--c-accent` | #F08A3C | number badges, picture frame |
| `--c-accent-soft` | #FFE9B8 | part tab, small badges |
| `--c-frame` | #F08A3C | picture frame border |
| `--c-card` | #FFF4DC | back cover card, worksheet |
| `--c-rule` | #E4D6BC | reserved for rules (unused in the sample) |
| `--c-kite-blue-g` | #2A6FB5 | trim guide line, guide PDF only |

Art palette (placeholder illustrations only): `--c-art-` plus sky #BFE6F2, sky-eve #F8C79B, sky-night #2F3E7A, cloud
#FFFFFF, sun #FFD45E, moon #FFF1C2, star #FFE9A8, hill #9AD283, hill-dark #6DB06A, trunk #8A5A3C, leaf #4E9E5B, leaf-light
#7CC070, fox #F08A3C, fox-dark #C9622A, cream #FFF1D6, bunny #C9BCE0, bunny-dark #A898C9, pink #F4A3B5, owl #9A6B4B,
owl-light #D9B38C, beak #F2A93B, turtle #7CC59B, shell #3F9468, shell-light #8AD1A8, kite #E5483B, kite-dark #B5322A,
kite-yellow #FFD45E, kite-blue #4C8FD6, water #6FB7E3, water-light #A8D8F0, eye #3A2A22, string #7A6556, flower-a #F4A3B5,
flower-b #FFFFFF, white #FFFFFF, paper-line #E4D6BC; flat stand-ins for what was transparent: sun-halo #D1E1C9 (sun at 28% over sky), sun-halo-eve #FACB8A (over sky-eve), hill-back #A3D79F and hill-dark-back #82BE8C (hills at 75% over sky), water-pale #97CEEC (water-light at 70% over water). Colours are RGB here; the wrap cover must be CMYK (feature-08 AC19), so
Phase 4 converts them (UNVERIFIED how well these bright values survive it).

## Page, margins, spacing

| Token | Value | Notes |
|---|---|---|
| `--page` | 8.5in | page width and height (feature-05 D5; `book-design` C4.2) |
| `--m-top`, `--m-bottom` | 0.8in, each = `--m-edge` + `--band-h` + `--band-gap` (0.5 + 0.2 + 0.1) | the text block starts 0.8in below the top trim and ends 0.8in above the bottom trim; the two bands below sit in the margin, so nothing in the text block can reach them |
| `--band-h` | 0.2in | height of the running-head band (top, from 0.5 to 0.7in) and of the page-number band (bottom, from 7.8 to 8.0in); both text boxes are exactly this high |
| `--band-gap` | 0.1in | clear space between a band and the text block |
| `--m-inner` | 0.8in | gutter side: left on right-hand pages, right on left-hand pages (mirrored) |
| `--m-edge` | 0.5in | the head and the page number start here: their ink stays at least 0.5in from the trim (feature-08 AC18) |
| `--m-outer` | 0.6in | all four sides are at least 0.5in, as feature-08 AC18 asks; KDP's inner minimum is 0.375in for 24 to 150 pages (`book-design` C6.2) |
| `--m-cover` | 0.7in | cover text inset from the trim |
| `--sp-1` to `--sp-6` | 0.08, 0.16, 0.24, 0.4, 0.6, 0.9 in | spacing scale |
| `--bleed` | 0.125in | wrap cover only |
| `--zero` | 0in | |

## Image frame

| Token | Value |
|---|---|
| `--frame-h` | 4.6in (width is the text block: 7.1in) |
| `--frame-radius` | 0.3in |
| `--frame-border` | 0.07in, colour `--c-frame` |
| `--tab-radius` | 0.2in |

The picture fills the frame (aspect 710:460, cropped if the file differs). A picture needs 300 ppi at 7.1 x 4.6 in, i.e.
2130 x 1380 px (feature-08 AC18). The part title sits in a tab on the frame's top outer corner and covers only sky.

## Other tokens

`--radius-s` 0.12in, `--radius-m` 0.2in, `--rule-w` 0.02in, `--dot-w` 0.03in; wrap cover: `--spine-w` 0.0587in,
`--wrap-w` 17.32in (0.125 + 8.5 + 0.0587 + 8.5 + 0.125 = 17.3087 in, rounded up to Chrome's 1/75 in page step), `--wrap-h` 8.75in; `--cover-art-h` 5.35in, `--byline-top` 3.05in, `--measure-copy` 4.4in, `--vig-size`
2.6in, `--wk-w` 0.9in, `--wk-h` 1.8in, `--toc-num-w` 0.5in, `--barcode-w` 2in, `--barcode-h` 1.2in, `--barcode-inset` 0.25in.
Elevation: none (flat, print-safe; no shadows and no transparency anywhere: no `opacity` attribute in the four HTML files, and every graphics state in the four PDFs is opacity 1, so nothing needs flattening for print, `book-design` C6.4; the sun halo, back hills and pond highlight are solid colours mixed in advance, the cheeks and wind lines solid pink and white).

## Sources

- 8.5 x 8.5 in for activity books: `book-design` C4.2. Children's type 14 to 24 pt: C4.5. No page numbers on cover, title, copyright, contents: C5.3.
- File rules (fonts embedded, 300 DPI, text at least 7 pt): `book-design` C6.4; 24-page minimum, C6.1; margins, C6.2; one cover PDF of back, spine, front: C6.7.
- Spine width 0.0587in = 25 pages x 0.002347 in per page (KDP premium colour, white paper): `UNVERIFIED` here; Phase 4 checks it against each printer's rule (feature-08 AC19).
- Barcode area 2 x 1.2 in, 0.25 in from the trim at the back cover's lower right: `UNVERIFIED`; Phase 4 checks it with each printer (feature-05 D1 only says "clear").
