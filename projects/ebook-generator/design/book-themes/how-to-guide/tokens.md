# How-to / guide theme — tokens

## INDEX
1. [Fonts](#fonts) — before changing any text style
2. [Colour](#colour) — and the one rule on coloured text
3. [Type scale](#type-scale) — sizes, leading, weights
4. [Spacing, rules, radius](#spacing-rules-radius)
5. [Page, margins and bands](#page-margins-and-bands)
6. [Image frames and boxes](#image-frames-and-boxes)
7. [Cover, spine and wrap](#cover-spine-and-wrap)
8. [Art tokens](#art-tokens)
9. [How the sample uses them](#how-the-sample-uses-them)

Every value below is a CSS custom property declared once in the `:root` block at the top of each sample HTML file
([sample-screen.html](sample-screen.html), [sample-print-interior.html](sample-print-interior.html),
[sample-wrap-cover.html](sample-wrap-cover.html)). Nothing outside `:root` holds a raw colour, size or length.
The theme is fixed for the how-to / guide type (feature-05 Q12, AC9): two books of this type differ only in text and images.
Style rules built from these tokens are in [style-spec.md](style-spec.md).

## Fonts

| Token | Value | Use |
|---|---|---|
| `--f-head` | Avenir Next, Helvetica Neue, Arial, sans-serif | titles, headings, step numbers, running heads, folios, table text, captions' siblings |
| `--f-body` | Charter, Georgia, Times New Roman, serif | body text, captions, answer text |

Both are macOS system fonts, embedded by Chrome in the PDFs (checked in the PDF font list: Avenir Next Regular, Bold, Heavy;
Charter Roman, Bold, Italic). No web fonts, no external files. **The production font choice is Phase 4's:** Avenir Next and Charter
are Apple system fonts and may not be licensed for the production renderer. Whatever replaces them must be embeddable in the
PDF (feature-08 AC18; `book-design` C6.4, C6.5) and keep the same roles (a friendly sans for headings, a serif for body).

## Colour

| Token | Value | Use |
|---|---|---|
| `--c-ink` | #000000 | all text of 24 pt or below, line art |
| `--c-paper` | #FFFFFF | page, text on teal bands |
| `--c-teal` | #0E5A66 | chapter band, large headings, borders, cover and back cover ground |
| `--c-teal-tint` | #E4F0F1 | achieve box, tips, image frames, table heads |
| `--c-teal-soft` | #9CC3C8 | art only |
| `--c-orange` | #E8590C | rules above headings, step rings, bullets, spine, cover band |
| `--c-orange-tint` | #FDEADB | common-mistakes box, step badge fill, chapter numeral |
| `--c-rule` | #B8C4C6 | hairlines, writing lines, frame borders |
| `--c-cover-sub` | #CFE6E8 | cover subtitle (cover only) |

**Rule: text of 24 pt or below is 100% black (`--c-ink`) in every interior page.** Feature-08 AC18 requires it of the print
interior (`book-design` C6.5: "100% black on text of 24 pt or below"). So coloured text appears only above 24 pt
(display title 40 pt, chapter title 26 pt, extras headings 26 pt, chapter numeral 44 pt) and on the covers, which are not
in the print interior. Colour on small items goes on shapes (rings, bars, tints), never on their letters.

## Type scale

| Token | Value | Use |
|---|---|---|
| `--fs-display` | 40 pt | cover and title-page title |
| `--fs-numeral` | 44 pt | chapter number in the chapter band |
| `--fs-title` | 26 pt | chapter title, extras heading, contents and answer-key heading |
| `--fs-cover-sub` | 15 pt | cover subtitle |
| `--fs-cover-author` | 14 pt | cover author |
| `--fs-h2` | 13 pt | part headings (What you will achieve, Steps ...), title-page subtitle |
| `--fs-h3` | 11 pt | step title, tip text, contents rows |
| `--fs-body` | 10.5 pt | body text |
| `--fs-small` | 8.5 pt | captions, running head, folio, options, table text, answer key, copyright text |
| `--lh-solid` | 1 | the chapter numeral's line-height |
| `--lh-body` | 1.4 | body leading (140%, inside `book-design` C2.5's 120–145%) |
| `--lh-head` / `--lh-tight` | 1.15 / 1.25 | headings / captions and options |
| `--fw-regular` / `--fw-bold` / `--fw-heavy` | 400 / 700 / 800 | |
| `--ls-caps` | 0.08em | letter-spacing of capitalised small headings |

The smallest text is 8.5 pt, above KDP's 7 pt floor (`book-design` C6.4). `--fs-body` 10.5 pt is inside the 10–12 pt
print range (C2.5). Line length is 4.6 in on a recto: about 60 characters at 10.5 pt, inside C2.5's 45–90.
Step text beside an image frame is not set in a narrow column: the frame sits below the step text.

## Spacing, rules, radius

| Token | Value |
|---|---|
| `--sp-1` … `--sp-8` | 2, 4, 6, 9, 12, 18, 24, 36 pt |
| `--r-1`, `--r-2`, `--r-round` | 3 pt, 6 pt, 50% |
| `--rule-1` … `--rule-5` | 0.5, 1, 2, 4, 9 pt (hairline, line, heading rule, callout bar, cover band) |
| `--dash` | 3 pt |
| `--line-h` | 0.3 in (one writing line, one table row) |

There is no elevation: print pages carry no shadows. Depth comes from tints and rules.

## Page, margins and bands

| Token | Value | Notes |
|---|---|---|
| `--page-w`, `--page-h` | 6 in, 9 in | feature-05 D5, AC24 (`book-design` C6.1: 6×9 in is the most common US size) |
| `--m-top`, `--m-bottom` | 0.5 in | the running head and the folio sit inside the body area, below this margin |
| `--m-inner` | 0.8 in | the gutter side: left on a recto (odd page), right on a verso |
| `--m-outer` | 0.6 in | |
| `--head-h`, `--foot-h` | 0.3 in | running head band, folio band |
| `--band-gap` | 0.12 in | space between running head rule and content |

Every margin is at least 0.5 in (feature-08 AC18; IngramSpark's 0.5 in, `book-design` C6.5), and the inner margin of 0.8 in is above
KDP's minimum for 24–150 pages, 0.375 in (C6.2). Page 1 is a recto. Content area: 4.6 in × 7.4 in.

## Image frames and boxes

| Token | Value | Place |
|---|---|---|
| `--frame-step-w`, `--frame-step-h` | 1.5 in × 1.125 in (4:3) | the one optional image place of each step, caption to its right |
| `--cover-art-h` | 4.1 in | the cover's image place (full page width, 6 in × 4.1 in) |
| `--badge` | 0.34 in | step, tip and question number circle |
| `--box` | 0.16 in | tick box |
| `--sketch-h` | 2.4 in | worksheet drawing box |
| `--col-gap` | 0.2 in | two-column rows |
| `--toc-num-w`, `--opener-num-w` | 0.4 in, 0.7 in | contents number column; chapter numeral column, title-page bar |

The cover is the only required image place of this type (feature-05 AC21: front cover; steps are optional places). Images in step
places carry a caption in the book's language (AC23, D7); the cover image has none. An image frame of 1.5 in at 300 ppi
needs 450 × 338 px at least (feature-08 AC18).

## Cover, spine and wrap

| Token | Value | Notes |
|---|---|---|
| `--bleed` | 0.125 in | all four sides of the wrap cover (feature-08 AC19; `book-design` C6.5) |
| `--cover-safe` | 0.5 in | text stays this far inside the trim |
| `--spine-w` | 0.0563 in | 25 pages × 0.002252 in per page. `UNVERIFIED`: the per-page factor is KDP's white-paper figure from memory, not in `research/`; Phase 4 takes each printer's own rule (feature-08 AC19, Q14) |
| `--barcode-w`, `--barcode-h` | 2 in × 1.2 in | clear area at the back cover's lower right; declared in the wrap cover file only. `UNVERIFIED`: size from memory of KDP's barcode box (`book-design` C6.5 says only that IngramSpark adds a barcode page); the area is kept free as feature-05 D1 says |
| `--wrap-w`, `--wrap-h` | 12.3067 in, 9.25 in | derived: 2 × page-w + spine + 2 × bleed; page-h + 2 × bleed |

Spine text rule (feature-08 AC19, D1): title and author when the interior has 80 pages or more; none below 80. The sample has 25 pages, so its spine is a plain
orange bar with no text.

## Art tokens

| Token | Value | Use |
|---|---|---|
| `--art-line`, `--art-line-fine` | 3, 1.5 (SVG user units) | outline weights of placeholder art |
| `--art-tyre` | 9 | tyre stroke in placeholder art |
| `--bullet-top` | 0.5em | vertical centring of list dots |

Placeholder art is drawn inline in SVG; its geometry (coordinates, viewBox) is part of the drawing, its colours and strokes
come from the tokens above. Real images replace the drawings and fill the same frames.

## How the sample uses them

- Colours, sizes, spacing, radii and rules: every CSS rule reads `var(--...)`. A script (see [INDEX.md](INDEX.md)) stripped the `:root`
  block from each HTML file and searched what remained (after removing `var(...)`) for hex colours, numbers with px, pt, in, em or cm, and bare line-height, weight or flex numbers: none were found in the three files except four values that are not design values: `100%` (fill the parent), `flex:1` (share free space), `1fr` (equal grid tracks) and unitless `0` (no offset, margin, padding, border width or corner radius).
- Nothing is tuned page by page. A page that does not fit is shortened in its text, not squeezed with a one-off size.
