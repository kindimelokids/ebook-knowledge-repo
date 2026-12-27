# Direction 2 "Friendly workshop": design tokens

## INDEX
1. [How to read this](#how-to-read-this): rules every mockup obeys
2. [Colour](#colour): two brand colours, surfaces, text, meaning
3. [Type](#type): families, sizes, weights, line heights
4. [Spacing, line width, radius, elevation](#spacing-line-width-radius-elevation)
5. [Sizes and motion](#sizes-and-motion)
6. [Exceptions and open choices](#exceptions-and-open-choices)

## How to read this

- These are the only raw colours, lengths, fonts and durations in the direction. In each HTML file they are defined once, in
  the `:root` block, and every rule below it uses `var(--name)`. A check script found no hex, `rgb()` or px/rem/em/s value outside that block in the 38 files.
- The idea in colour: a warm cream paper with **two bright colours**, tangerine (`--c-orange`) for "do this" and "you are here", and
  teal (`--c-teal`) for "done" and "choose". Red is for meaning only (errors, delete).
- The idea in shape: big rounded cards, pill buttons, one 4-point rail of dots for every task, a speech-bubble hint, and
  a bottom bar on phones. Icons are simple 24-unit line drawings inline in each file (stroke width from `--bw-2`).
- All numbers, names, prices and credit amounts in the mockups are sample data.

## Colour

| Token | Value | Used for |
|---|---|---|
| `--c-stage` | `#EADFCB` | Backdrop behind the mockup frames (not part of the app) |
| `--c-paper` | `#FFF8EE` | App page background: warm cream |
| `--c-card` | `#FFFFFF` | Cards, inputs, top bar |
| `--c-sand` | `#F6EAD7` | Quiet fills: rail track, skeletons, chips |
| `--c-line` | `#E6D8C3` | Borders and dividers |
| `--c-ink` | `#2B2433` | Main text |
| `--c-ink-soft` | `#675E72` | Secondary text |
| `--c-on-color` | `#FFFFFF` | Text and icons on a solid brand or meaning colour |
| `--c-orange` | `#D9480F` | Brand colour 1: primary buttons, the current step, logo |
| `--c-orange-soft` | `#FFE3D1` | Tint of orange: warnings, selected nav |
| `--c-orange-ink` | `#8A2C05` | Text on orange tint |
| `--c-teal` | `#0B7A75` | Brand colour 2: done steps, secondary buttons, selected tiles |
| `--c-teal-soft` | `#D5F0EC` | Tint of teal: info and success notices |
| `--c-teal-ink` | `#064B47` | Text on teal tint |
| `--c-danger` | `#B3261E` | Meaning only: errors and destructive buttons |
| `--c-danger-soft` | `#FBE1DE` | Tint of danger for error notices and fields |
| `--c-scrim` | `rgba(43,36,51,0.55)` | Dimmed backdrop behind a dialog |

## Type

System fonts only, no downloads. The production font choice is Phase 4's if it depends on licensing; these stacks are
macOS system fonts used for the mockups. Urdu uses Noto Nastaliq Urdu, Hindi uses Kohinoor Devanagari.

| Token | Value | Used for |
|---|---|---|
| `--font-ui` | `"Avenir Next","Nunito","Trebuchet MS",system-ui,sans-serif` | Body and controls |
| `--font-display` | `"Avenir Next Rounded","Arial Rounded MT Bold","Avenir Next",system-ui,sans-serif` | Headings (rounded feel) |
| `--font-book` | `Georgia,"Times New Roman",serif` | Sample book pages in the editor and preview |
| `--font-code` | `"SF Mono",Menlo,monospace` | Sign-in codes |
| `--font-urdu` | `"Noto Nastaliq Urdu","Geeza Pro",serif` | Urdu text (Nastaliq) |
| `--font-hindi` | `"Kohinoor Devanagari","Devanagari Sangam MN",sans-serif` | Hindi text (Devanagari) |
| `--fs-xs` | `0.75rem` | Smallest label |
| `--fs-sm` | `0.875rem` | Hints, captions, buttons in tight places |
| `--fs-md` | `1rem` | Body |
| `--fs-lg` | `1.25rem` | Card and section titles |
| `--fs-xl` | `1.625rem` | Screen titles |
| `--fs-2xl` | `2.25rem` | Hero heading |
| `--fw-regular` | `400` | Normal weight |
| `--fw-bold` | `700` | Labels, buttons |
| `--fw-black` | `800` | Logo |
| `--lh-tight` | `1.2` | Headings |
| `--lh-body` | `1.5` | Body text |
| `--lh-urdu` | `2.3` | Urdu needs tall lines for its tails and marks |
| `--lh-hindi` | `1.7` | Devanagari headline marks |

## Spacing, line width, radius, elevation

| Token | Value | Used for |
|---|---|---|
| `--s-1` | `0.25rem` | Hairline gap |
| `--s-2` | `0.5rem` | Icon to text |
| `--s-3` | `0.75rem` | Inside chips and rows |
| `--s-4` | `1rem` | Default gap, card gap |
| `--s-5` | `1.5rem` | Card padding |
| `--s-6` | `2rem` | Page padding on wide frames |
| `--s-7` | `3rem` | Between mockup states |
| `--s-8` | `4rem` | Reserved, largest step |
| `--bw-1` | `1px` | Hairline border |
| `--bw-2` | `2px` | Input and tile border, icon stroke |
| `--bw-3` | `4px` | Rail line, focus ring, spinner |
| `--r-sm` | `0.5rem` | Small chips, thumbnails |
| `--r-md` | `1rem` | Inputs |
| `--r-lg` | `1.5rem` | Cards, notices |
| `--r-xl` | `2rem` | Frames, dialogs |
| `--r-pill` | `999px` | Buttons, pills, dots |
| `--e-0` | `none` | Flat |
| `--e-1` | `0 1px 2px rgba(43,36,51,0.10), 0 2px 6px rgba(43,36,51,0.06)` | Resting card |
| `--e-2` | `0 4px 12px rgba(43,36,51,0.12), 0 12px 28px rgba(43,36,51,0.08)` | Raised frame, toast |
| `--e-3` | `0 12px 32px rgba(43,36,51,0.24), 0 24px 56px rgba(43,36,51,0.16)` | Dialog |

## Sizes and motion

| Token | Value | Used for |
|---|---|---|
| `--size-icon` | `1.5rem` | Icon |
| `--size-icon-lg` | `2.5rem` | Large icon, small buttons |
| `--size-dot` | `2.5rem` | Progress-rail dot and logo mark |
| `--size-tap` | `3rem` | Minimum touch target |
| `--size-bar` | `4.5rem` | Tall skeleton, swatch, code boxes |
| `--size-thumb` | `5rem` | Book cover thumbnail width |
| `--w-frame` | `64rem` | Widest mockup frame |
| `--w-phone` | `24rem` | Phone frame width |
| `--w-content` | `42rem` | Reading column |
| `--w-narrow` | `28rem` | Narrow column (answers, forms) |
| `--w-tile` | `11rem` | Smallest choice tile |
| `--w-card` | `16rem` | Smallest card in a grid |
| `--w-modal` | `30rem` | Dialog width |
| `--h-sheet` | `18rem` | Editor text area height |
| `--h-area` | `7rem` | Short text area height |
| `--ls-code` | `0.1em` | Letter spacing of codes |
| `--t-pulse` | `1.4s` | Skeleton pulse period |
| `--t-spin` | `1s` | Spinner turn period |

## Exceptions and open choices

- Percentages (`100%`, the progress bar's `calc(var(--p) * 1%)`), `0`, unitless numbers (weights, line heights,
  `aspect-ratio: 3/4`) and the geometry numbers inside the SVG icons (`viewBox`, path data) are not tokens.
- `--p` is a per-element number (0 to 100) that sets a bar's or skeleton's width; it is data, not a design value.
- Wide versus phone layout is chosen by a class (`frame` and `frame phone`) so the mockup shows both on one page without media
  queries (media queries cannot read custom properties). The build, in Phase 4, would switch at a width chosen then; the phone frame is `--w-phone`.
- Contrast ratios were not measured (UNVERIFIED); Phase 4 should check text on every tint before build.
- Spacing step `--s-8`, weight `--fw-regular` and tracking `--ls-code` are defined but unused in the 38 files, since each page now carries only the CSS rules its own markup uses.
