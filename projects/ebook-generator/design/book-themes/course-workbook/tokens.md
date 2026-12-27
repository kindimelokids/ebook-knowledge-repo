# Course / workbook theme: tokens

## INDEX
1. [Page, margins and grid](#page-margins-and-grid) — when checking any layout measure
2. [Type](#type) — fonts, scale, leading, and the black-text rule
3. [Colour](#colour) — every colour, and where it may carry text
4. [Spacing, rules, radius](#spacing-rules-radius)
5. [Image frames](#image-frames) — the sizes the template reserves for art
6. [Writing areas and wrap cover](#writing-areas-and-wrap-cover)
7. [Sources and unverified values](#sources-and-unverified-values)

The values live in `theme.css` (`:root`); the sample's HTML and CSS use only these names. Inline styles in the
sample HTML reference tokens (`var(--s7)`) or `0`. Evidence for rule: [INDEX.md](INDEX.md) §Checks.
The fonts are macOS system fonts, no web fonts, nothing embedded by the HTML: Chrome embeds the glyphs it uses
in each PDF. The production font choice depends on licensing and is Phase 4's.

## Page, margins and grid

| Token | Value | Use |
|---|---|---|
| `--page-w` / `--page-h` | 210 mm / 297 mm | A4, screen PDF and print interior (feature-05 D5, AC24) |
| `--m-top` | 22 mm | space above body text; the running head sits in it |
| `--m-bottom` | 24 mm | space below body text; the folio sits in it |
| `--m-inner` | 20 mm (0.79 in) | gutter side: left on odd (right-hand) pages, right on even |
| `--m-outer` | 15 mm (0.59 in) | outer side |
| `--head-y` | 13.5 mm | distance of running head and folio from the page edge (inside 0.5 in = 12.7 mm) |
| `--col-main` | 118 mm (4.65 in) | text column; under 5 in (C4.5) and 60 to 65 characters a line (C2.5: 45 to 90) |
| `--col-side` | 50 mm | side column: Tip, Key point and instruction notes |
| `--gap` | 7 mm | between the columns; 118 + 7 + 50 = 175 mm = the live width (210 - 20 - 15) |

Odd pages (recto) put the main column left and the side column outside (right); even pages mirror it.
Margins: 0.5 in on every side (feature-08 AC18; C6.5), inner 0.75 in or more (C4.3) and above KDP's 0.375 in
for 24 to 150 pages (C6.2). No interior page has art to the edge, so the interior needs no bleed.

## Type

| Token | Value | Use |
|---|---|---|
| `--f-body` | Charter, Iowan Old Style, Georgia, serif | running text, questions |
| `--f-head` | Avenir Next, Helvetica Neue, Helvetica, Arial, sans-serif | headings, callouts, captions, tables, covers |
| `--t-caption` | 9 pt | captions, running head, folio (above KDP's 7 pt floor, C6.4) |
| `--t-note` | 10 pt | callouts, options, tables, answer key |
| `--t-body` | 11 pt | body text (C2.5: 10 to 12 pt) |
| `--t-lead` | 12.5 pt | chapter lead sentence, back-cover text |
| `--t-h3` | 14 pt | section headings (1.1), summary label |
| `--t-h2` | 17 pt | extras headings, contents title, cover subtitle |
| `--t-h1` | 30 pt | chapter title, title-page title, back-cover title |
| `--t-display` | 44 pt | cover title |
| `--t-numeral` | 96 pt | chapter number on the opener |
| `--lh-body` | 1.4 | 140% of the type size (C2.5: 120 to 145%) |
| `--lh-tight` | 1.2 | headings, captions, options |
| `--lh-solid` | 1 | one-line set pieces: running head, folio, chapter numeral |
| `--fw-bold` / `--fw-heavy` | 700 / 800 | bold labels, questions, folio / headings, callout labels, table heads |

**Black-text rule.** Interior text of 24 pt or less is `--c-ink` (pure black) only, because the print interior
must hold it in 100% black (feature-08 AC18). Colour is allowed on text over 24 pt (`--t-h1`, `--t-numeral`),
on rules, bars, tints and art. White text appears only on the covers (`--c-paper` on `--c-accent`), which are
not interior pages. The HTML uses RGB black; Phase 4 converts the print files to CMYK with K-only text.

## Colour

| Token | Value | Use |
|---|---|---|
| `--c-ink` | #000000 | all interior text and table lines |
| `--c-paper` | #FFFFFF | page, cover text |
| `--c-accent` | #0B5C63 | chapter title, rules under headings, cover and back-cover ground |
| `--c-accent-tint` | #E2F0F0 | callout, summary, table head, image-frame ground |
| `--c-key` | #F4B740 | Key point bar, tip numerals, cover rule |
| `--c-key-tint` | #FDF1D8 | Key point box ground |
| `--c-write` | #EBEBEB | writing areas, about 10% black (C4.4) |
| `--c-rule` | #7A7A7A | hairlines under lists, writing-area base line |
| `--c-art-teal` `--c-art-coral` `--c-art-cream` `--c-art-navy` `--c-art-pale` | #5FA8A8 #E07A5F #F2E9DC #3D405B #BFD8D8 | placeholder art only |

## Spacing, rules, radius

| Token | Value | Use |
|---|---|---|
| `--s1` `--s2` `--s3` `--s4` `--s5` `--s6` `--s7` | 1.5, 3, 4.5, 6, 9, 12, 18 mm | the only spacing steps: paddings, gaps, margins between blocks |
| `--radius` | 2 mm | frames, callouts, writing areas |
| `--radius-round` | 50% | the tip numeral discs |
| `--rule-hair` | 0.25 mm | running-head rule, table lines, list rules |
| `--rule` | 0.5 mm | writing-area base line, check boxes |
| `--rule-bar` | 1.5 mm | accent bars: under h2, callout edges, summary top |

## Image frames

Every image sits in a frame of fixed size; the art fills it (cropped from the centre, never stretched). Pixel
sizes at 300 ppi are the sizes the generation pipeline must supply: this is arithmetic from the frame, not a source.

| Token | Size | Place | Caption (D7) | At 300 ppi |
|---|---|---|---|---|
| `--fr-cover-w` x `--fr-cover-h` | 160 x 120 mm | front cover image (required) | none | 1890 x 1417 px |
| `--fr-open-w` x `--fr-open-h` | 175 x 105 mm | chapter opener (required) | none | 2067 x 1240 px |
| `--fr-sec-w` x `--fr-sec-h` | 118 x 56 mm | section image (optional place) | italic 9 pt line under it | 1394 x 661 px |

An unfilled optional place leaves no gap: sections 1.3, 2.3, 3.3 and 4.3 of the sample have none, and the text
closes up (feature-05 AC22). An image's caption is never in the frame.

## Writing areas and wrap cover

| Token | Value | Use |
|---|---|---|
| `--w-line` | 8 mm | one writing line; areas are 1, 2, 3 or 4 lines high |
| `--bleed` | 3.175 mm (0.125 in) | wrap cover, all four sides (C6.5; feature-08 AC19) |
| `--spine-per-page` | 0.0572 mm | spine width per interior page, white paper; `UNVERIFIED` |
| `--barcode-w` x `--barcode-h` | 50.8 x 30.5 mm | barcode area kept clear, lower right of the back cover; `UNVERIFIED` |
| `--barcode-inset` | 6.35 mm | its distance from the trim; `UNVERIFIED` |
| `--guide-label-gap` | 4 mm | guides file only: barcode label above its box |
| `--guide-note-x` / `--guide-note-y` | 2 mm / 1 mm | guides file only: the note's offset from the bleed edge and the top |

Spine = interior pages x `--spine-per-page`: 26 x 0.0572 = 1.487 mm. Wrap cover = 2 x 3.175 + 2 x 210 + 1.487
= 427.837 mm wide, 297 + 2 x 3.175 = 303.35 mm high. The `@page` size of the wrap file is that literal number,
because `@page` cannot read variables. Spine text (D1 of feature-08): title and author only at 80 pages or more,
none below; 26 pages, so none (`build.py` prints it when the count reaches 80).

## Sources and unverified values

| Claim | Source |
|---|---|
| Body 10 to 12 pt, leading 120 to 145%, 45 to 90 characters a line | `book-design` C2.5 |
| Lines of about 5 in at most; left-aligned text; generous margins | `book-design` C4.5 |
| Inner margin 0.75 in or more for glued workbooks | `book-design` C4.3 |
| Light grey writing areas (the source says "younger users"; its use for adults is the designer's choice) | `book-design` C4.4 |
| KDP inner margin 0.375 in for 24 to 150 pages | `book-design` C6.2 |
| Text 7 pt or more; fonts embedded; 300 DPI | `book-design` C6.4 |
| IngramSpark: 0.5 in margins, cover bleed 0.125 in on four sides | `book-design` C6.5 |
| A4 chosen for the type; KDP prints A4 in premium colour only | feature-05 D5; `book-design` C6.1 |
| No page number on cover, title, copyright, contents | `book-design` C5.3 |
| A boxed "Tip" with a small mark is a convention of the sites seen | `book-design` C8.2 |
| Spine 0.002252 in a page (0.0572 mm), white paper, KDP | `UNVERIFIED`: not in research; Phase 4 checks it with feature-08 AC19 |
| Barcode area 2 x 1.2 in, 0.25 in from the trim | `UNVERIFIED`: same |
| Font licences; embedding in production | Phase 4 |
