# Drawn diagrams: technical figures drawn by code from data (evidence for ADR 0014)

> Card `p4-adr-drawn-diagrams`, 2026-12-30, by the architect. Answers: can the writer describe a ray diagram, a circuit
> or a field-line figure as data (a kind and parameters), and can our code draw it exactly, in Typst 0.15.1, inside the
> print rules ADR 0003 meets? **Yes, for the three kinds tried; Typst's own shapes keep CMYK and shape Hindi labels,
> SVG embedded in Typst does neither.** Every number below is a row of `results/` or a test in `test.mjs`.

## INDEX
1. [Results](#results) — read this alone for the outcome
2. [The data, the output, the time](#the-data-the-output-the-time) — AC2: each of the three figures
3. [How it works](#how-it-works) — the four primitives, the facts, the free check
4. [Re-run it](#re-run-it) — commands, inputs, what each file is
5. [Limits](#limits) — what this prototype does not show

## Results

Typst 0.15.1 (`typst --version` = `typst 0.15.1 (9dfd3a08)`, binary sha256 `a6fb5786…6b46`, ADR 0003's pin), this Mac
(Intel i7-8850H, 12 threads), load average 9.9-10.8 while measuring (other sessions running). Run stamp
`2026-12-30T17:31:58.594Z` in `results/timings.csv` and `results/geometry.csv`; 7 interleaved runs per document.

| # | Question | Typst's own shapes (chosen) | SVG made in code, embedded with `image()` | Source |
|---|---|---|---|---|
| R1 | Print colour (ADR 0003 D4: CMYK, no ICC) | **DeviceCMYK only**: 40, 31 and 68 `k`/`K` operators in the three figures, 0 RGB, 0 ICC profiles | **ICC-based only**: 40, 59 and 68 `sc`/`scn` operators in ICC-based spaces, sRGB and ICC Gray (one RGB `/N 3` and one Gray `/N 1` profile), 0 CMYK | `results/colour.csv` |
| R2 | The same in a 69-figure book (text set in CMYK ink) | 4,272 CMYK operators, 0 RGB, 0 ICC | 1,104 CMYK (the text) and 3,996 ICC-based (the figures), 2 ICC profiles (RGB, Gray) | `results/colour.csv`, rows `book-*` |
| R3 | A Hindi label, `प्रतिरोध R1` (Kohinoor Devanagari) | Shaped: the conjunct and the vowel sign right | **Mis-shaped**: the halant shows and the `ो` sign breaks | `results/png/hindi-labels-native.png`, `results/png/hindi-labels-svg.png` (by eye) |
| R4 | Time per figure inside a book (69 figures, the reviewed reference book's count) | **7.1 ms** a figure: 0.631 s against 0.141 s for the same text without figures | 2.1 ms a figure (0.289 s) | `results/summary.txt` (from `summarise.mjs`) |
| R5 | Geometry in JS (`draw()`), median of 20 | mirror 0.075 ms, circuit 0.037 ms, solenoid **88.6 ms** (Biot-Savart, numerically) | the same code | `results/geometry.csv` |
| R6 | Physics right | 9 of 9 tests pass: the concave mirror's six positions (infinity, beyond C, at C, between C and F, at F, inside F), at F and at infinity also as drawn rays, the convex mirror, 2 + (6 ‖ 3) = 4 Ω at 6 V = 1.5 A, the solenoid's north end both ways and its centre/end field ratio 1.895 (ideal 2), the caption check in English and Hindi | the same code | `node --test test.mjs` |
| R7 | Memory a kept drawing takes (JSON) | 2,023-13,605 bytes per sample; largest book figure 14,546; all 69 together 430,035 | the same drawings | `results/drawing-bytes.csv` (from `build.mjs`) |

R4 in context: one app render of a 300-page Course book takes 83-131 s today (`adr/known-issues-adr.md` §ADR 0003 time
per book, re-measured); 69 drawn figures add 69 × 7.1 ms = 0.49 s to a render (`UNVERIFIED` inside the app's template,
which this prototype does not use). Each figure's drawing is passed alone to `draw`, never the whole input: the cause of
that entry's slowness was passing the whole `RenderInput` to every element function.

## The data, the output, the time

The data is exactly what the writer would emit; everything else is computed. "One-figure document" is a page holding
only that figure, compiled by `typst compile` from start to finish, so it includes Typst's start (an empty page: median
0.026 s). Times are medians of 7 runs (`results/summary.txt`).

### 1. Concave mirror, object beyond C (`data/concave-mirror.json`)

```json
{ "kind": "mirror-rays",
  "params": { "mirror": "concave", "focalLengthCm": 10, "objectDistanceCm": 30, "objectHeightCm": 2 } }
```

Facts computed (New Cartesian signs, NCERT's): `imageDistanceCm -15`, `magnification -0.5`, `imageHeightCm -1`,
nature `real, inverted, diminished`, position `between F and C`. Three rays: parallel to the axis then through F; to the
pole then reflected symmetrically; through F then parallel. They cross at A′, which the code places from the mirror
formula. Output: ![concave mirror](results/png/concave-mirror-native.png)

Time: one-figure document 0.033 s (native) / 0.029 s (SVG); geometry 0.075 ms. Three more positions are drawn by the
same kind: object at infinity (`"objectDistanceCm": "infinity"`, `data/object-at-infinity.json`: four rays parallel to
the axis, all reflected through F; `results/png/object-at-infinity-native.png`), at F (rays leave parallel, `B, F` one
label; `results/png/object-at-focus-native.png`) and inside F (virtual, erect image behind the mirror, dashed rays back
to it; `results/png/object-inside-focus-native.png`). Tests check the at-F and at-infinity drawings, not only their facts.

### 2. Series-parallel circuit (`data/series-parallel.json`)

```json
{ "kind": "circuit-series-parallel",
  "params": { "cellVolts": 6, "series": [{ "label": "R1", "ohms": 2 }],
              "parallel": [{ "label": "R2", "ohms": 6 }, { "label": "R3", "ohms": 3 }], "ammeter": true } }
```

Facts: `equivalentOhms 4`, `currentA 1.5`, `parallelGroupOhms 2`; R1 3 V 1.5 A, R2 3 V 0.5 A, R3 3 V 1 A. Drawn as NCERT
draws it: zigzag resistors, junction dots, the cell's long plate marked +, an ammeter, the conventional current's arrow
leaving the + plate. Output: ![circuit](results/png/series-parallel-native.png)

Time: one-figure document 0.029 s / 0.029 s; geometry 0.037 ms.

### 3. Field lines of a solenoid (`data/solenoid.json`)

```json
{ "kind": "field-lines-solenoid",
  "params": { "turns": 10, "lengthToRadius": 5, "currentSeenFromRightEnd": "anticlockwise" } }
```

Facts: `northEnd right`, `fieldInsideRunsTowards right`, `centreToEndFieldRatio 1.895`. The field is computed, not
sketched: 10 loops of 48 straight elements each, Biot-Savart in the drawing's plane, 8 lines traced both ways with
fourth-order Runge-Kutta. The north end comes from the computed field at the centre; a test checks it against the
right-hand rule for both senses. Wires are drawn in section (⊙ out of the page, ⊗ into it). Output:
![solenoid](results/png/solenoid-native.png)

Time: one-figure document 0.041 s / 0.028 s; geometry 88.6 ms.

### Fallback (`data/unsupported.json`, and impossible data)

`{"kind": "prism-dispersion", …}` gives `{"error": "unsupported kind: prism-dispersion", "fallback": "empty-place"}`
(`results/facts.json`); so do a parallel group of one resistor and a negative focal length (`test.mjs`). Nothing is
drawn and no image is asked for.

## How it works

| File | What it does |
|---|---|
| `diagrams.mjs` | `draw(diagram) → {facts, drawing}` or `{error, fallback}`. One function per kind; parameters checked first. `numbersNotInFacts(text, diagram, facts)`: the free caption check |
| `draw.typ` | Draws a drawing with Typst's own `curve`, `polygon`, `circle` and `text`, colours from a palette (`cmyk()` for print) |
| `emit-svg.mjs` | The same drawing as SVG, for the comparison only |
| `build.mjs` | Writes `out/` (git-ignored): facts, drawings, SVGs, one-figure documents, three 69-figure books |
| `bench.mjs`, `summarise.mjs`, `check-pdf.py` | Time the compiles and the geometry, count colour operators and ICC profiles by their component count (`/N` 1, 3, 4), write `results/` and the PNGs |
| `test.mjs` | The physics and the fallbacks, against textbook results |
| `writer-strip.mjs`, `writer-strip.test.mjs` | ADR 0014's schema 1.2 applied to `architecture/book-schema.json`, with copies of the app writers' clone and strip (`chapterSchema` at `c6cbc2b`, `howToSchema` on the how-to card's branch at `95d10b1`) and of strict mode's every-property-required rule: a figure-only strip leaks `diagram` from both, the schema card's strip from neither (`node --test writer-strip.test.mjs`, 8 pass, no Typst) |

A drawing is engine-neutral: millimetres, origin top-left, and four primitives, `line` (a polyline: width, dash),
`poly` (filled: arrowheads), `circle` (filled or stroked) and `text` (a point, an anchor, a string in the book's font).
Each carries a paint **token** (`ink`, `accent`, `muted`), not a colour: the renderer resolves it to the theme's RGB or
CMYK value, as ADR 0003 Decision 2 already has `layout` resolve every token. Arrowheads, hatching and zigzags are
computed in JS, so the renderer knows nothing about physics.

Ray diagrams are drawn to scale along the axis; heights get their own scale so a tall image still fits. The map is
affine, which keeps every line straight and every crossing where it is: the rays meet at A′ in the drawing because they
meet there in the formula.

**The free check** (`numbersNotInFacts(text, diagram, facts, unitWords)`): every number with a unit word in a caption
must be one the data or the facts hold, to 1%. Unit words come from a per-language table (`UNITS.en`, `UNITS.hi`; in
the app, `languages`), each mapped to a canonical unit and a factor; Devanagari digits are read as digits. "प्रतिबिंब 25
सेमी पर बनता है" returns `["25 सेमी"]`; "फोकस दूरी १० सेमी है" and "0.3 मी" (30 cm) pass. "An object 30 cm from a concave mirror of focal length 10 cm
forms an image 15 cm in front of it" passes; "The image forms 25 cm in front of the mirror" returns `["25 cm"]`
(`test.mjs`, last test). It is a sketch of the check ADR 0014 gives `validator`, not that check.

## Re-run it

No network, no package, no AI call; Node 20+ and Python 3 standard library only. Typst is not downloaded: point
`TYPST` at the pinned 0.15.1 binary. The Hindi sample needs a folder holding `Kohinoor.ttc` (macOS:
`/System/Library/Fonts/Kohinoor.ttc`; link it into an empty folder); every other document uses Typst's embedded New
Computer Modern, so `--ignore-system-fonts` holds.

```sh
cd projects/ebook-generator/prototypes/drawn-diagrams
node --test test.mjs                                    # physics, fallbacks, caption check: 9 pass
node build.mjs                                          # out/ and results/facts.json
mkdir -p /tmp/dd-fonts && ln -sf /System/Library/Fonts/Kohinoor.ttc /tmp/dd-fonts/
TYPST=/path/to/typst FONT_DIR=/tmp/dd-fonts REPEATS=7 node bench.mjs   # appends timings, rewrites colour.csv, PNGs
node summarise.mjs 2026-12-30T17:31:58.594Z             # medians and per-figure cost for one stamp
```

`bench.mjs` appends a new stamp to `results/timings.csv` and `results/geometry.csv`; pass that stamp to `summarise.mjs`.
The figures above are stamp `2026-12-30T17:31:58.594Z` (7 runs). Stamp `2026-12-30T17:49:16.653Z` (3 runs, after the
round 1 fixes) re-made `colour.csv` (unchanged counts, new ICC columns) and the PNGs; its times are in the same CSVs.
Times move with load: the colour counts, the shaping and the physics do not.

## Limits

- **CeTZ was not run.** It is a Typst package fetched from the network on first use, and this card may not download
  packages; nothing was cached here (`~/Library/Caches/typst` absent). ADR 0014 weighs it from its sources only.
- **The image model was not run** (no provider, no key: ADR 0005); weighed from the vendor's own limitations.
- **Not inside the app.** The figures were drawn by a standalone `draw.typ`, not the app's `book.typ` or its port; the
  per-figure time there is `UNVERIFIED` until the `render` card measures it.
- Shaping (R3) is judged by eye on one label and one font; no native reader. Urdu labels were not tried.
- The solenoid's outer lines leave the frame open rather than closing round; no arrow on the outer return. A textbook
  closes them; the `diagrams` module card should.
- The textbook table the six positions are checked against is derived from the mirror formula; that it matches NCERT's
  printed table is `UNVERIFIED` (the official PDF could not be fetched).
- Three kinds only. Lenses, a glass slab, a prism, a bar magnet, a straight wire and graphs are not drawn here; how long
  each takes to write is `UNVERIFIED`.
- Timings are on a loaded laptop (load 10); the server figure is `UNVERIFIED` (no `p4-07` run).
