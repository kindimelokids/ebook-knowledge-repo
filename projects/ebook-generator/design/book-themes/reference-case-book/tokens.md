# Reference / case book theme: tokens

## INDEX
1. [Token tables](#token-tables) — every colour, font, size, space, margin and frame the sample uses; read to build the theme
2. [How the sample uses them](#how-the-sample-uses-them) — the rule that no value sits outside this file
3. [Print rule](#print-rule-interior-only) — pure black text and the 0.5 in edge rule in the print interior
4. [Fonts and licensing](#fonts-and-licensing) — system fonts now, the production choice is Phase 4's
5. [Values that are not tokens](#values-that-are-not-tokens) — the few structural numbers, named
6. [Sources and UNVERIFIED values](#sources-and-unverified-values)

Style spec: [style-spec.md](style-spec.md) · Theme index: [INDEX.md](INDEX.md)

## Token tables

One theme for the reference / case book type (feature-05 Q12, AC9): two books of this type differ only in text and images.
The names below are the CSS custom properties in the `:root` block of each sample HTML; the values are the same there.

### Colour

| Token | Value | Used for |
|---|---|---|
| `--c-navy` | `#14284B` | Main colour: cover and back-cover ground, chapter bar, headings, table header (book-design C9.4 navy as main colour) |
| `--c-navy-2` | `#25427A` | Bullets, step numbers, tip-box rule, cover art ground |
| `--c-ink` | `#1B1F27` | Body text |
| `--c-muted` | `#566070` | Running heads, page numbers, notes, captions of the sample label |
| `--c-rule` | `#C5CEDD` | Hairlines between the seven parts, worksheet rows |
| `--c-tint` | `#E7EDF7` | Non-first case-page band, tip boxes, photo place ground |
| `--c-paper` | `#FFFFFF` | Page ground |
| `--c-on-navy` | `#FFFFFF` | Text on navy |
| `--c-on-navy-soft` | `#C9D5EA` | Subtitle and back-cover text on navy |
| `--c-dose` | `#A84300` | Doses in the Treatment part (orange, C9.4); also the case number and MCQ answer letters |
| `--c-alert` | `#A8201A` | Complications heading and rule (red, C9.4) |
| `--c-alert-tint` | `#FBEBE9` | Complications part ground |
| `--c-accent` | `#F0A03C` | Cover accent rule and extras heading bar |

### Fonts

| Token | Value | Used for |
|---|---|---|
| `--f-display` | `Georgia, "Times New Roman", serif` | Chapter bars, case titles, section headings, titles (system serif; production font is Phase 4's) |
| `--f-body` | `"Avenir Next", "Helvetica Neue", Arial, sans-serif` | All other text (system sans; production font is Phase 4's) |

### Type scale and leading

| Token | Value | Used for |
|---|---|---|
| `--t-cover` | `38pt` | Cover title |
| `--t-title` | `30pt` | Title page title |
| `--t-h1` | `22pt` | Chapter bar, page headings, back-cover title |
| `--t-h2` | `17pt` | Case title, extras headings |
| `--t-h3` | `8.5pt` | Part headings and small caps labels (caps, letter-spaced) |
| `--t-body` | `10.5pt` | Body text on every page |
| `--t-lead` | `11.5pt` | Subtitle, disclaimer text, author line, contents chapter lines |
| `--t-small` | `8pt` | Running head, page number, notes |
| `--lh-body` | `1.4` | Body line height |
| `--lh-tight` | `1.15` | Headings line height |
| `--ls-caps` | `0.12em` | Letter spacing of capitals labels |

### Spacing

| Token | Value | Used for |
|---|---|---|
| `--s-1` | `3pt` | Hairline gaps |
| `--s-2` | `6pt` | Tight gaps, part padding |
| `--s-3` | `9pt` | Standard gap |
| `--s-4` | `14pt` | Section gap |
| `--s-5` | `22pt` | Large gap |
| `--s-6` | `36pt` | Reserved |
| `--s-7` | `64pt` | Accent rule length |

### Page, margins

| Token | Value | Used for |
|---|---|---|
| `--page-w` | `8.27in` | Page width A4 (feature-05 D5) |
| `--page-h` | `11.69in` | Page height A4 |
| `--page-box-h` | `841.92pt` | Height of the PDF page box Chrome writes for A4 (its MediaBox is 594.96 x 841.92 pt, not 11.69 in = 841.68 pt). The `@page` rule and the cover pages use it, so the navy ground reaches the bottom edge with no white hairline (round-1 Low) |
| `--m-top` | `0.85in` | Top margin (head sits above it) |
| `--m-bottom` | `0.8in` | Bottom margin |
| `--m-side` | `0.8in` | Left and right margin; the inner margin is far above KDP's 0.375 in minimum for 24 to 150 pages (C6.2) |
| `--rh-top` | `0.42in` | Running head distance from the top edge |
| `--pn-bottom` | `0.38in` | Page number distance from the bottom edge |

### Rules and radius

| Token | Value | Used for |
|---|---|---|
| `--rule-1` | `0.75pt` | Hairline |
| `--rule-2` | `2pt` | Section rule, checkbox |
| `--rule-3` | `5pt` | Accent bar |
| `--r-1` | `3pt` | Small radius |
| `--r-2` | `6pt` | Image radius |

### Image frames and structure

| Token | Value | Used for |
|---|---|---|
| `--frame-cover-w` | `6.67in` | Front-cover image frame width (the text width) |
| `--frame-cover-h` | `6.0in` | Front-cover image frame height |
| `--frame-case-h` | `2.0in` | Case photo frame height; width is the text width |
| `--band-h` | `0.72in` | Chapter bar / chapter band height, the same on every case page |
| `--label-w` | `1.4in` | Width of the part-heading column |
| `--measure` | `5.4in` | Longest line of cover text blocks |
| `--case-rows` | `1.15fr .8fr 1fr 1.3fr 1.1fr .7fr 1fr` | Relative heights of the seven parts, fixed so each part sits in the same place on every case page |

### Print

| Token | Value | Used for |
|---|---|---|
| `--p-black` | `#000000` | Print interior only: the colour of every text. 100% black (feature-08 AC18; `book-design` C6.5) |
| `--p-rh-top` | `0.6in` | Print interior only: running head distance from the top edge, to keep all ink 0.5 in from the trim |
| `--p-pn-bottom` | `0.6in` | Print interior only: page number distance from the bottom edge |
| `--bleed` | `0.125in` | Wrap cover bleed on all four sides (feature-08 AC19) |
| `--spine-per-page` | `0.002347in` | Spine width per interior page. UNVERIFIED: a printer's real rule is taken in Phase 4 (feature-08 Q14) |
| `--barcode-w` | `2in` | Barcode area kept clear on the back cover, width. UNVERIFIED size |
| `--barcode-h` | `1.2in` | Barcode area height. UNVERIFIED size |
## How the sample uses them

- Every colour, size, space, margin and frame in the three HTML files is `var(--token)`. A script check on the three files found no hex colour
  and no length (px, pt, in, em) outside the `:root` block and the `@page` rule.
- `@page` takes `--page-w` and `--page-box-h` as literal numbers because CSS does not read custom properties there. The build script writes them
  from the same table, so they cannot drift. The wrap cover's `@page` size is computed: `2 x page-w + spine + 2 x bleed` wide and
  `page-h + 2 x bleed` high, then the `@page` is set to the next 1/300 in step that Chrome gives the PDF page (16.847 x 11.943 in); navy on `html`, `body` and a `--bleed` shadow round the wrap leaves no unpainted strip.
- Spine width is `calc(page count x --spine-per-page)`. At 24 pages it is 0.0563 in.
- Colour is used by role: navy carries structure, orange carries doses, red carries complications (`book-design` C9.4 names the same three
  roles in the one case book seen). No other colour is used on screen; in print everything is black (see Print rule).

## Print rule (interior only)

Source: feature-08 AC18 (all text of 24 pt or below in 100% black; margins at least 0.5 in on every side; IngramSpark's 0.5 in is a
recommended minimum applied there as a rule, `book-design` C6.5).

- In `print-interior.html` the colour tokens used for text (`--c-ink`, `--c-muted`, `--c-navy`, `--c-navy-2`, `--c-dose`, `--c-alert`) are
  all set to `--p-black`. Every text in the interior is `#000000`, whatever its size; the screen PDF keeps its colours.
- A navy bar with white text cannot be pure-black text, so in print the chapter bar, the answer-key bar and the worksheet header are the tint
  ground with black text and a heavy black top rule (`--rule-3`).
- The roles that colour carried survive by cue, not colour. Doses: bold and underlined. Complications: the red-tint box becomes a
  tint box with a heavy black left rule and a black top rule, under the black "Complications" heading. MCQ answer letters in the key:
  bold and underlined. Chapter bars keep their weight through the black rule and larger serif type.
- Running head and page number move to `--p-rh-top` and `--p-pn-bottom` (0.6 in). With the text margins (`--m-side` 0.8 in, `--m-top`
  0.85 in, `--m-bottom` 0.8 in), all ink is at least 0.5 in from every trim edge. Measured in the rendered interior: closest ink
  0.616 in to the top, 0.644 in to the bottom, 0.787 in left and right.
- No art reaches the page edge in the interior, so no bleed is needed there (AC18); the covers are on the wrap cover.

## Fonts and licensing

- `--f-display` is Georgia with serif fallbacks. `--f-body` is Avenir Next with Helvetica Neue and Arial fallbacks. Both are macOS system
  fonts here: no web font, no embedded font file, no CDN.
- Chrome embeds the glyphs it used in each PDF, so the three PDFs carry their own fonts. Georgia and Avenir Next are not free to ship in a
  product. The production font pair, and the licence for it, are Phase 4's choice (out of scope for this card). Any pair chosen must keep the
  roles here: one serif for titles, one sans for text, a bold weight, and every character of all nine languages that a book of this type
  may use (feature-12 is a separate card, p3-12).

## Values that are not tokens

| Value | Where | Why it is not a token |
|---|---|---|
| `1fr`, `.8fr` and so on | `--case-rows` | Ratios, held in one token |
| SVG stroke width and circle sizes | placeholder art | Units of the SVG's own box (`viewBox`), scaled with the frame; the real photos replace them |
| `opacity` of art shapes | placeholder art | Not a length or a colour |
| `0` and `100%` | layout | Structure |

## Sources and UNVERIFIED values

| Statement | Source |
|---|---|
| A4 (8.27 x 11.69 in) for this type | feature-05 D5, AC24; `book-design` C4.2 |
| No page numbers on cover, title, copyright, contents | feature-05 A1, AC7; `book-design` C5.3 |
| Inner margin at least 0.375 in for 24 to 150 pages; this theme uses 0.8 in. All ink at least 0.5 in from every edge in the interior | `book-design` C6.2; feature-08 AC18 (0.5 in on every side, IngramSpark's recommendation applied as a rule: C6.5) |
| Minimum text size 7 pt in KDP files; the smallest text here is `--t-small` at 8 pt | `book-design` C6.4 |
| Navy main colour, orange doses, red complications | `book-design` C9.4 |
| Spine text only from 80 pages: none at 24 | feature-08 D1, AC19; `book-design` C6.4 |
| Spine width per page (0.002347 in) | UNVERIFIED: a figure recalled for KDP premium colour paper, not in `research/`. Revisit when feature-08 AC19 takes the printer's own rule |
| Barcode area 2 x 1.2 in | UNVERIFIED: a common size, not in `research/`. Revisit when feature-08 takes the printer's rule |
