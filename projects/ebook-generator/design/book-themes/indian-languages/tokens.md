# Indian-language samples: tokens

## INDEX
1. [What is reused](#what-is-reused): every token of the two themes, unchanged
2. [Hindi: what changes](#hindi-what-changes): two font tokens, one rule
3. [Urdu: what changes](#urdu-what-changes): fonts, new script tokens, mirroring
4. [Fonts used and checked](#fonts-used-and-checked): which installed faces, embedded in the PDFs
5. [Sources](#sources)

Both samples use the tokens of the source themes: [course-workbook/tokens.md](../course-workbook/tokens.md) and
[picture-book/tokens.md](../picture-book/tokens.md). Colours, type scale, margins, frames, spacing, radius, the
wrap-cover sizes and the art palette are copied unchanged into the `:root` of each sample (Hindi:
`hindi-course-workbook/theme-base.css`, a byte copy of `course-workbook/theme.css`; Urdu: the `ROOT` block of
`urdu-picture-book/build.py`). No raw colour or length stands outside `:root` in any of the five HTML files
(script check: 0 hits). The production font choice depends on licensing and is Phase 4's.

## What is reused

| Theme token group | Hindi (course / workbook) | Urdu (picture book) |
|---|---|---|
| Colours, art palette | unchanged | unchanged |
| Type scale (pt) | unchanged | unchanged |
| Page, margins, frames | unchanged | unchanged, then mirrored (see below) |
| Spacing, radius, rules | unchanged | unchanged |
| Wrap cover size, spine, bleed, barcode | not made | unchanged: 17.32 x 8.75 in, spine 0.0587 in, barcode 2 x 1.2 in |

## Hindi: what changes

| Token | Theme value | Hindi value | Why |
|---|---|---|---|
| `--f-body` | Charter, Iowan Old Style, Georgia, serif | Devanagari Sangam MN, Kohinoor Devanagari, Charter, serif | Charter has no Devanagari; the first face that has it is used for the letters, Charter stays behind it for Latin |
| `--f-head` | Avenir Next, Helvetica Neue, Helvetica, Arial, sans-serif | Kohinoor Devanagari, Devanagari Sangam MN, Avenir Next, sans-serif | same, for headings, callouts, tables, covers |

Rule added in `hindi.css`: `.cap { font-style: normal }`. Devanagari has no italic, so an italic caption would be a
slanted copy of the letters (UNVERIFIED as a typographic rule; the designer's choice). Size, leading (1.4 body, 1.2
tight), black-text rule and every spacing step stay as the theme has them; the rendered pages showed no clipped
vowel signs or collisions at those values (every page looked at).

## Urdu: what changes

Existing tokens that change value: only the three font tokens.

| Token | Value | Use |
|---|---|---|
| `--font-display` | Arial Rounded MT Bold, SF Pro Rounded, Avenir Next, Noto Nastaliq Urdu, sans-serif | titles, tabs, page numbers, digits |
| `--font-story` | Chalkboard SE, Comic Sans MS, Avenir Next, Noto Nastaliq Urdu, sans-serif | story, contents rows, back cover text |
| `--font-body` | Avenir Next, Helvetica Neue, Noto Nastaliq Urdu, sans-serif | running head, copyright |

Latin faces come first, so digits and English words are set in the theme's own faces; the Arabic-script letters
fall through to Noto Nastaliq Urdu (these Latin faces have no Arabic letters). Arial is left out of `--font-body`
on purpose: it has Arabic letters and would take them before Nastaliq (seen in a first render, fixed).

New tokens the theme does not have (script-specific; a card on the picture-book theme should adopt them):

| Token | Value | Use |
|---|---|---|
| `--lh-nq-story` | 2.85 | story line height: Nastaliq letters rise and fall in diagonals; at 1.42 they clip, at 2.1 and again at 2.4 and 2.75 the kaf stroke of کھینچنے on page 7 still touched the heh mark of پہاڑی above it; at 2.85 the gap is 0.038 in (measured at 600 dpi: smallest distance between line 1 and line 2 ink, page 7; pages 5, 6, 8: 0.333, 0.184, 0.303 in; every ink mark counted including dots and diacritics, so page 5 is the kasra under پ on line 1 to the dots of ت on line 2, closest Euclidean distance on the print-interior PDF at 600 dpi) |
| `--lh-nq-head` | 2.1 | cover title, title page, tab, h2, byline, author |
| `--lh-nq-body` | 2.1 | contents rows, subtitle, running head (single lines) |
| `--lh-nq-back` | 2.3 | back cover paragraphs (15 pt, several lines; 2.1 was tight, 2.6 pushed the card onto the author) |
| `--lh-nq-small` | 2.8 | 12 pt copyright (two lines; at 2.2 a ظ tail touched تقسیم below) |
| `--story-lines` | 2 | the fit rule: 2 lines of 24 pt, not 3 (3 lines would end near 8.5 in) |
| `--m-bottom-text` | 0.9 in | bottom padding of a page; the story box ends at 7.58 in, 0.92 in above the trim, and the page number zone (7.756 to 7.95 in) is below it |
| `--m-folio` | 0.55 in | page number's distance from the bottom trim (theme `--m-edge` is 0.5 in: the ink would sit on the limit) |
| `--m-head` | 0.6 in | running head's distance from the top trim (Nastaliq ink rises above its line box; at 0.5 in it measured 0.493 in) |

The space between the picture frame and the story is the theme's `--sp-1` (0.08 in): the taller leading puts the room in the line box. The cover title's top is the theme's `--m-cover` (0.7 in); at the theme's `--sp-3` the gaf stroke of پتنگ came to 0.078 in from the top trim.

Mirroring is layout, not tokens: odd pages (left-hand pages; page 1 is one of them, on the same leaf as page 2) take `--m-inner` on the right and
`--m-outer` on the left, even (right-hand) pages the reverse; head, page number and tab move to the outer corner of that side; the pictures are
flipped left to right (`transform: scaleX(-1)`, so movement in them runs the way the book is read).

## Fonts used and checked

All installed on this Mac; nothing downloaded. Found by listing `/System/Library/Fonts` and `/Library/Fonts`.

| Script | Face | Installed | Embedded in the PDFs |
|---|---|---|---|
| Devanagari | Devanagari Sangam MN (regular, bold), Kohinoor Devanagari (regular, bold) | yes | yes |
| Urdu | Noto Nastaliq Urdu (regular, bold), file `NotoNastaliq.ttc`: a real Nastaliq face | yes | yes |
| Urdu, not used | DecoType Nastaleeq Urdu (also Nastaliq), Geeza Pro (Naskh), Baghdad, Farisi | yes | no |
| Latin | Arial Rounded MT Bold, Avenir Next, Chalkboard SE | yes | yes |

Embedded fonts were read from each PDF's font list. Licences of these faces for a sold book are not checked
(Phase 4).

## Sources

- Digits 0 to 9 in every language: feature-12 AC9 and Q4. Urdu rules: AC14, AC17, AC18.
- Margins and the page number's zone: feature-08 AC18, and `book-design` C6.2, C6.4 (text 7 pt or more, fonts
  embedded) and C5.3 (no number on cover, title, copyright, contents).
- Nastaliq line heights (2.85 story, 2.8 copyright, 2.3 back cover), the 0.9 in text limit, 0.55 in and 0.6 in distances: the designer's values from the
  renders; `UNVERIFIED` as conventions.
