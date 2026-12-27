# Direction 1 (Calm studio): tokens

> Every colour, type size, spacing step, radius, elevation and size the Direction 1 mockups use. Each is a CSS custom
> property in the `:root` block at the top of every HTML file here; no rule outside that block holds a raw colour or
> length. Written by `p3-02-direction-1-user-screens`. Part B (`p3-05`) added no token: its few extra rules (admin top bar, price tables, summary tiles, pay options, receipt) are written with these.

## INDEX
1. [Rules of use](#rules-of-use) - what counts as a token, and the few structural exceptions
2. [Colour](#colour) - paper, ink, one accent, status, book covers
3. [Type](#type) - families, scale, weights, line heights
4. [Spacing](#spacing) - the 9-step scale
5. [Radius and elevation](#radius-and-elevation)
6. [Lines and sizes](#lines-and-sizes) - borders, widths, heights, ratios, progress fractions
7. [Fonts and licensing](#fonts-and-licensing) - system fonts only; production choice is Phase 4's

## Rules of use

- Every colour, font family, font size, weight, spacing, radius, shadow, border width, width and height in a mockup is
  `var(--token)`. The checker run for this card found no raw `#hex`, `rgb()`, `px`, `rem`, `em` or `%` (other than the
  exceptions) outside `:root` in any file.
- Structural exceptions, which are not design values: `0`, `100%` (fill the parent), `1fr` and `auto-fit`/`repeat()` in grid
  definitions, unitless line-height multipliers where a token is not needed, and the `aspect-ratio` values, which are tokens.
- One accent only (`--c-accent`, bookcloth green). Warning amber and error red are status colours for messages and are
  never used to decorate. Book-cover colours are content: they colour the books, not the interface.
- Logical properties only (`margin-inline`, `padding-block`, `inset-inline-end`, `text-align: start`), so a frame with
  `dir="rtl"` mirrors with no second stylesheet (f12 AC8). Numbers and English inside an Urdu line use `.ltr` (an isolated
  left-to-right run).

## Colour

| Token | Value | Use |
|---|---|---|
| `--c-paper` | `#FAF7F0` | page background of the app |
| `--c-sheet` | `#FFFEFB` | cards, inputs, top bar, book pages |
| `--c-wash` | `#F1ECE1` | sunken areas, skeletons, gallery background |
| `--c-line` | `#E2DACA` | hairlines |
| `--c-line-strong` | `#C9BEA8` | input borders, dashed placeholders |
| `--c-ink` | `#262219` | body text and headings |
| `--c-ink-2` | `#555044` | secondary text |
| `--c-ink-3` | `#6E6757` | hints, captions (at least 4.5 to 1 on paper by inspection; UNVERIFIED by tool) |
| `--c-accent` | `#2E5B4F` | the one accent: primary buttons, links, current step, selection |
| `--c-accent-deep` | `#224439` | cloth spine on the wordmark |
| `--c-accent-wash` | `#E3EDE8` | selected choice, success message, image placeholders |
| `--c-on-accent` | `#FFFEFB` | text on the accent |
| `--c-warn` | `#85560F` | warning text and rule |
| `--c-warn-wash` | `#F7EBD1` | warning background |
| `--c-err` | `#97362A` | error text and rule |
| `--c-err-wash` | `#F6E0DA` | error background |
| `--c-cover-slate` | `#3F5A70` | sample cover |
| `--c-cover-clay` | `#8E5A3B` | sample cover |
| `--c-cover-plum` | `#5E4A6E` | sample cover |
| `--c-cover-ochre` | `#A8802A` | sample cover |
| `--c-cover-text` | `#FFFEFB` | text on covers |
| `--c-shadow` | `rgba(38,34,25,.14)` | shadow colour |
| `--c-scrim` | `rgba(38,34,25,.42)` | behind a dialog |

## Type

Serif display face for headings, book titles and numbers that matter; plain sans for all interface text.

| Token | Value | Use |
|---|---|---|
| `--f-display` | `Georgia,"Iowan Old Style",Charter,"Times New Roman",serif` | headings, book titles, balance, step names |
| `--f-ui` | `"Avenir Next","Helvetica Neue",Helvetica,Arial,sans-serif` | all interface text |
| `--f-mono` | `Menlo,"SF Mono",Consolas,monospace` | ids and sources in the gallery chrome only |
| `--f-urdu` | `"Noto Nastaliq Urdu","Geeza Pro","Al Nile",serif` | Urdu text (Nastaliq), also in book pages |
| `--f-hindi` | `"Kohinoor Devanagari","Devanagari Sangam MN",sans-serif` | Hindi text (Devanagari) |
| `--t-xs` | `.75rem` | captions, caps labels |
| `--t-sm` | `.875rem` | secondary text, buttons in tables |
| `--t-base` | `1rem` | body and inputs |
| `--t-md` | `1.125rem` | card headings, lede |
| `--t-lg` | `1.375rem` | section headings |
| `--t-xl` | `1.75rem` | screen titles |
| `--t-2xl` | `2.5rem` | hero title |
| `--t-3xl` | `3.5rem` | reserved for a book cover at full size |
| `--fw-regular` | `400` |  |
| `--fw-medium` | `500` |  |
| `--fw-bold` | `700` |  |
| `--lh-tight` | `1.15` |  |
| `--lh-snug` | `1.35` |  |
| `--lh-body` | `1.55` |  |
| `--lh-urdu` | `2.1` | Nastaliq needs room |
| `--lh-hindi` | `1.75` | Devanagari needs room |
| `--tr-caps` | `.08em` | letter-spacing on small caps labels |
| `--tr-tight` | `-.01em` | letter-spacing on serif headings |

## Spacing

A 4 px-based scale expressed in rem; steps 1 to 9.

| Token | Value | Use |
|---|---|---|
| `--s-1` | `.25rem` | hairline gaps |
| `--s-2` | `.5rem` | inside chips, tight gaps |
| `--s-3` | `.75rem` | between a label and its field |
| `--s-4` | `1rem` | default gap |
| `--s-5` | `1.5rem` | card padding |
| `--s-6` | `2rem` | section gap, page side padding |
| `--s-7` | `3rem` | page top padding |
| `--s-8` | `4.5rem` | page bottom padding |
| `--s-9` | `6rem` | bottom of the gallery |

## Radius and elevation

| Token | Value | Use |
|---|---|---|
| `--r-1` | `.25rem` | book spine edge, small marks |
| `--r-2` | `.5rem` | inputs, buttons, cards |
| `--r-3` | `.875rem` | dialogs |
| `--r-pill` | `62rem` | chips, balance, avatar |
| `--e-0` | `none` | flat |
| `--e-1` | `0 1px 2px var(--c-shadow)` | hairline lift |
| `--e-2` | `0 .25rem 1rem var(--c-shadow)` | app frame, book covers and pages |
| `--e-3` | `0 1rem 2.5rem var(--c-shadow)` | dialogs and toasts |

## Lines and sizes

| Token | Value | Use |
|---|---|---|
| `--bw-1` | `1px` |  |
| `--bw-2` | `2px` |  |
| `--bw-3` | `.25rem` |  |
| `--w-frame` | `68rem` | width of one app frame |
| `--w-measure` | `40rem` | longest line of reading text |
| `--w-form` | `34rem` | a one-column form |
| `--w-narrow` | `26rem` |  |
| `--w-card` | `21rem` |  |
| `--w-modal` | `30rem` |  |
| `--w-cover-s` | `5.5rem` |  |
| `--w-cover-m` | `9rem` | a library cover |
| `--w-cover-l` | `14rem` | a large cover |
| `--w-page` | `20rem` | a book page shown large |
| `--w-col-s` | `11rem` |  |
| `--w-col-m` | `16rem` |  |
| `--w-side` | `18rem` | the side column |
| `--w-badge` | `1.5rem` |  |
| `--w-code` | `3rem` |  |
| `--w-key` | `6.5rem` |  |
| `--h-topbar` | `3.5rem` | the top bar (no sidebar in this direction) |
| `--h-input` | `2.75rem` |  |
| `--h-area` | `7.5rem` |  |
| `--h-bar` | `.5rem` |  |
| `--h-sample` | `5rem` |  |
| `--h-dot` | `.625rem` |  |
| `--ratio-cover` | `2/3` | book cover 2:3 |
| `--ratio-page` | `3/4` | book page 3:4 |
| `--ratio-wide` | `16/9` |  |
| `--z-icon` | `1.25rem` |  |
| `--rot-caret` | `45deg` |  |
| `--p-10` | `10%` | progress bar fractions and skeleton widths (p-10 to p-80) |
| `--p-20` | `20%` |  |
| `--p-40` | `40%` |  |
| `--p-50` | `50%` |  |
| `--p-60` | `60%` |  |
| `--p-70` | `70%` |  |
| `--p-80` | `80%` |  |

## Fonts and licensing

All fonts are macOS system fonts: Georgia, Avenir Next, Helvetica Neue, Noto Nastaliq Urdu, Kohinoor Devanagari, Menlo.
Nothing is loaded from a network. The production font choice depends on licensing and on which fonts cover all nine
scripts, and is Phase 4's. The gallery chrome around each mockup (title, state pills, grey background) uses the same
tokens but is not part of the app.
