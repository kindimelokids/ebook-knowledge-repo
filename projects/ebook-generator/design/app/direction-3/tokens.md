# Direction 3 (Pro dashboard): tokens

## INDEX
1. [Rules of use](#rules-of-use) - read first: what counts as a raw value
2. [Colour](#colour) - light and dark values, one signal colour
3. [Type](#type) - sizes, line heights, weights, families
4. [Space, radius, elevation, borders](#space-radius-elevation-borders) - the compact scale
5. [Sizes, opacity, motion](#sizes-opacity-motion) - fixed dimensions the layout uses
6. [Fonts and licensing](#fonts-and-licensing) - system fonts only; production choice is Phase 4's

## Rules of use

- Every colour, length, weight, opacity and duration in the mockups is a CSS custom property defined once in the `:root` block of each HTML file. The only literals left outside it are `0`, percentages, `auto`, `fr` and unitless ratios. `verify`: a scan of each file's CSS and markup for hex, `rgb(`, `px`, `rem`, `em`, `ch`, `ms` and inline `style=` finds none outside the definitions.
- The idea is dense and neutral: grey surfaces, hairline borders, 13px body, 28px controls. **One signal colour** (`--c-signal`) carries action, the current nav item, links and focus. Three status hues (ok, warn, err) exist only for chips and banners; every status also carries a glyph and a word, never colour alone.
- The dark variant is the second value column of the colour table. In the mockups the "Dark variant" toggle at the top of each page switches it (a CSS-only checkbox). Contrast of text on surface was chosen for at least 4.5 to 1 in both variants; not measured with a tool (UNVERIFIED).
- Right to left: layout uses logical properties (`margin-inline`, `border-inline-start`, `text-align: start`), so setting `dir="rtl"` on the frame mirrors it; digits, emails and file sizes sit in `.mono` / `.ltr` isolates and stay left to right (f12 AC8, AC9, AC17).

## Colour

| Token | Light | Dark | Use |
|---|---|---|---|
| `--c-bg` | `#F3F4F6` | `#0E1013` | page background behind the frame |
| `--c-surface` | `#FFFFFF` | `#161A1F` | panels, tables, sidebar |
| `--c-surface-2` | `#ECEEF1` | `#1E232A` | table header, hover row, input well |
| `--c-line` | `#DCDFE4` | `#2B313A` | hairlines, table rules |
| `--c-line-strong` | `#BFC5CE` | `#414958` | input borders, dividers that must be seen |
| `--c-text` | `#14171C` | `#E9EBEE` | primary text |
| `--c-text-2` | `#454C57` | `#B0B6C0` | secondary text, table cells |
| `--c-text-3` | `#626A77` | `#8F96A3` | captions, ids, placeholders (4.5:1 on surface) |
| `--c-signal` | `#1C5BD0` | `#7BA5FF` | THE signal colour: primary action, current nav, links, focus |
| `--c-signal-bg` | `#E3ECFB` | `#1A2B4D` | tint behind selected rows and the current nav item |
| `--c-on-signal` | `#FFFFFF` | `#0A1224` | text on a signal-filled button |
| `--c-ok` | `#17703D` | `#63D28E` | status: done, ready, success (chips and banners only) |
| `--c-ok-bg` | `#E1F3E8` | `#12291C` | status tint |
| `--c-warn` | `#85560A` | `#EAB555` | status: late, needs attention (chips and banners only) |
| `--c-warn-bg` | `#FCF0D5` | `#2D2310` | status tint |
| `--c-err` | `#B0261D` | `#FF8F87` | status: failed, refused (chips and banners only) |
| `--c-err-bg` | `#FBE3E0` | `#341A1B` | status tint |
| `--c-shadow` | `rgba(20,23,28,0.14)` | `rgba(0,0,0,0.55)` | shadow colour used inside the elevation tokens |

## Type

| Token | Value | Use |
|---|---|---|
| `--fs-1` | `11px` | type: chip, caption, table header |
| `--fs-2` | `12px` | type: table cell, hint |
| `--fs-3` | `13px` | type: body and controls (base) |
| `--fs-4` | `15px` | type: panel title |
| `--fs-5` | `19px` | type: page title |
| `--fs-6` | `26px` | type: KPI number |
| `--lh-tight` | `1.25` | line height: titles, numbers |
| `--lh-base` | `1.45` | line height: body |
| `--lh-hindi` | `1.75` | line height: Devanagari text |
| `--lh-urdu` | `2.15` | line height: Nastaliq text |
| `--fw-1` | `400` | weight: body |
| `--fw-2` | `500` | weight: labels |
| `--fw-3` | `650` | weight: titles, numbers |
| `--ls-caps` | `0.05em` | letter spacing for small capitals |
| `--font-ui` | `"Helvetica Neue", "Avenir Next", Arial, sans-serif` | UI font (system, offline) |
| `--font-mono` | `"SF Mono", Menlo, Consolas, monospace` | ids, codes, numbers in tables |
| `--font-hindi` | `"Kohinoor Devanagari", "Devanagari Sangam MN", sans-serif` | Hindi and other Devanagari text |
| `--font-urdu` | `"Noto Nastaliq Urdu", "Geeza Pro", serif` | Urdu text |

## Space, radius, elevation, borders

| Token | Value | Use |
|---|---|---|
| `--sp-1` | `2px` | space: hairline gap |
| `--sp-2` | `4px` | space: chip padding, icon gap |
| `--sp-3` | `6px` | space: cell vertical padding, tight stack |
| `--sp-4` | `8px` | space: default gap, cell horizontal padding |
| `--sp-5` | `12px` | space: panel padding, field gap |
| `--sp-6` | `16px` | space: body padding, panel gap |
| `--sp-7` | `24px` | space: section gap |
| `--sp-8` | `32px` | space: page margin, empty-state padding |
| `--r-1` | `3px` | radius: chips, inputs |
| `--r-2` | `5px` | radius: buttons, panels |
| `--r-3` | `8px` | radius: dialogs, the frame |
| `--r-pill` | `999px` | radius: round dots and pills |
| `--elev-0` | `none` | elevation 0: everything in the page |
| `--elev-1` | `0 1px 2px var(--c-shadow)` | elevation 1: panels that sit on the page |
| `--elev-2` | `0 6px 18px var(--c-shadow)` | elevation 2: dialogs and the sticky state bar |
| `--bw-1` | `1px` | border: hairline |
| `--bw-2` | `2px` | border: focus ring, progress edge |
| `--bw-3` | `3px` | border: current-nav marker |

## Sizes, opacity, motion

| Token | Value | Use |
|---|---|---|
| `--z-sidebar` | `208px` | size: sidebar width |
| `--z-topbar` | `40px` | size: top bar height |
| `--z-control` | `28px` | size: button and input height (compact) |
| `--z-icon` | `14px` | size: glyph box |
| `--z-dot` | `8px` | size: status dot |
| `--z-bar` | `6px` | size: progress bar height |
| `--z-thumb-w` | `30px` | size: book thumbnail width |
| `--z-thumb-h` | `42px` | size: book thumbnail height |
| `--z-form` | `460px` | size: form column |
| `--z-aside` | `300px` | size: side summary column |
| `--z-narrow` | `380px` | size: dialog and sign-in card |
| `--z-area` | `84px` | size: text area height |
| `--z-frame-h` | `420px` | size: minimum frame height |
| `--z-page` | `1280px` | size: widest page |
| `--z-card` | `220px` | size: smallest card in an auto grid |
| `--z-label` | `150px` | size: label column of a key-value list |
| `--z-pill-w` | `44px` | size: smallest chip width |
| `--z-prose` | `70ch` | size: longest line of running text |
| `--z-skel` | `10px` | size: skeleton line height |
| `--op-dim` | `0.55` | opacity: disabled, not-applicable |
| `--op-skel` | `0.7` | opacity: skeleton block |
| `--dur-1` | `1400ms` | animation: skeleton pulse |

## Fonts and licensing

- Only macOS system fonts are named: Helvetica Neue and Avenir Next (UI), SF Mono and Menlo (ids and numbers), Kohinoor Devanagari (Hindi), Noto Nastaliq Urdu (Urdu). Nothing is loaded from the web.
- The production font choice depends on licensing and on the nine scripts, and is Phase 4's; these names are stand-ins that make the mockups render offline.
- Nastaliq needs a taller line (`--lh-urdu`), so controls in Urdu are taller by `--sp-4`; see the rendered Urdu sections.

