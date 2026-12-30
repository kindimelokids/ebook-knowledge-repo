---
id: 0014
title: Draw a book's technical diagrams in code from typed data, with Typst's own shapes, never with the image model
status: proposed
date: 2026-12-30
deciders: s-Prashants-MacBook-Pro-0e0fb9a0, amit (owner-delegated 2026-12-30: recommended option)
modules: [book-model, diagrams (proposed, new), writer, layout, render, validator]
supersedes:
---

# ADR-0014 — Draw a book's technical diagrams in code from typed data, with Typst's own shapes

## INDEX
1. [Decision](#decision) — read this alone if you only need the outcome
2. [The diagram data](#the-diagram-data) — AC3: the proposed addition to the book schema
3. [How the judge checks a diagram](#how-the-judge-checks-a-diagram) — AC3
4. [Fallback](#fallback) — AC3: an unsupported kind or impossible data
5. [Alternatives rejected](#alternatives-rejected) — CeTZ, SVG made in code, the image model, and four more
6. [Consequences](#consequences) — costs, constraints, and what follows (AC4)
7. [Context](#context) — the forces
8. [Choices delegated by the owner](#choices-delegated-by-the-owner)
9. [Evidence](#evidence) — measurements (`prototypes/drawn-diagrams`) and sources
10. [Revisit when](#revisit-when)

## Decision

1. **A technical diagram is data, not a picture.** For a ray diagram, a circuit, a field-line figure or a graph the
   writer emits a `Diagram`: a `kind` from a fixed catalogue, its numeric `params`, and optional `labels` in the book
   language. It fills an optional place (a course section, a how-to step) as a `Figure` holding `diagram` where it
   would hold `image` ([The diagram data](#the-diagram-data)). The image model (ADR 0005) never makes one.
2. **Our code draws it, exactly.** A pure, vendor-neutral module (proposed name `diagrams`, rank 0, no I/O) owns the
   catalogue. Per kind it checks the params, computes the **facts** (the mirror formula's image distance, the circuit's
   current, the solenoid's north end) and returns an engine-neutral **drawing**: millimetres, four primitives (`line`,
   `poly`, `circle`, `text`), each with a paint token (`ink`, `accent`, `muted`). Its interface:
   `kinds()`, `draw(diagram, {widthMm}) → {facts, drawing} | {error}`, `numbersNotInFacts(text, diagram, facts)`.
   A new kind is one function plus its physics tests: a fixed switch over kinds, no registry or plugin.
3. **`layout` places it, `render` draws it with Typst's own shapes.** `layout` puts the drawing into `RenderInput` as a
   `drawing` element at the place's frame width, each paint token resolved to the theme's RGB **and** CMYK value and
   each label a text run in the book's language and font (ADR 0003 Decision 2's rules for every element). `render`'s
   Typst adapter draws the four primitives with `curve`, `polygon`, `circle` and `text`: no Typst package, and each
   figure's drawing passed alone to its function, never the whole input. No module but `render` names Typst.
4. **`validator` checks the words against the facts, not the pixels** ([How the judge checks](#how-the-judge-checks-a-diagram)):
   a free check of the caption's numbers, and the facts given to the judge as text. The drawing itself is proved by
   `diagrams`' tests, which run with every build.
5. **What `diagrams` refuses never reaches a page** ([Fallback](#fallback)): it fails the free check, its part is
   regenerated (feature-04 AC18), and if still refused the place is left empty. It never falls back to the image model
   or a placeholder.

## The diagram data

A proposed addition to `architecture/book-schema.md` / `book-schema.json`, schema **1.2** (additive: every 1.1 book
stays valid). For the schema card to write and validate; this ADR fixes its shape, not its final text.

```json
"Figure": {
  "type": "object", "additionalProperties": false, "required": ["caption"],
  "oneOf": [{"required": ["image"]}, {"required": ["diagram"]}],
  "properties": {"image": {"$ref": "#/$defs/Image"}, "diagram": {"$ref": "#/$defs/Diagram"},
                 "caption": {"$ref": "#/$defs/Text"}}
},
"Diagram": {"oneOf": [{"$ref": "#/$defs/MirrorRaysDiagram"}, {"$ref": "#/$defs/CircuitSeriesParallelDiagram"},
                      {"$ref": "#/$defs/FieldLinesSolenoidDiagram"}]},
"MirrorRaysDiagram": {
  "type": "object", "additionalProperties": false, "required": ["kind", "params"],
  "properties": {
    "kind": {"const": "mirror-rays"},
    "params": {"type": "object", "additionalProperties": false,
               "required": ["mirror", "focalLengthCm", "objectDistanceCm", "objectHeightCm"],
               "properties": {"mirror": {"enum": ["concave", "convex"]},
                              "focalLengthCm": {"type": "number", "exclusiveMinimum": 0, "maximum": 500},
                              "objectDistanceCm": {"type": "number", "exclusiveMinimum": 0, "maximum": 500},
                              "objectHeightCm": {"type": "number", "exclusiveMinimum": 0, "maximum": 500}}},
    "labels": {"type": "object", "additionalProperties": false,
               "properties": {"objectTop": {"$ref": "#/$defs/Text"}, "objectFoot": {"$ref": "#/$defs/Text"},
                              "imageTop": {"$ref": "#/$defs/Text"}, "imageFoot": {"$ref": "#/$defs/Text"},
                              "pole": {"$ref": "#/$defs/Text"}, "focus": {"$ref": "#/$defs/Text"},
                              "centre": {"$ref": "#/$defs/Text"}}}
  }
}
```

| Kind (`kind` const) | `params` (all required unless marked) | Labels (optional, book language) |
|---|---|---|
| `mirror-rays` | as above: magnitudes in cm; signs are the code's (New Cartesian) | object, image, P, F, C |
| `circuit-series-parallel` | `cellVolts` (0, 1000]; `series` 0-3 and `parallel` 0 or 2-4 of `{label: Text, ohms > 0}`, at least one resistor; `ammeter` boolean, optional | resistor labels are the items' `label` |
| `field-lines-solenoid` | `turns` integer 3-20; `lengthToRadius` 1-10; `currentSeenFromRightEnd` `anticlockwise` or `clockwise` | `north`, `south` |

Rules the schema cannot hold, `diagrams.draw` checks (a parallel group of one is refused, `test.mjs`). The facts are
never stored: they are a pure function of the data, recomputed by whoever needs them. Magnitudes, not signed values,
because the sign convention is the code's to apply and a writer that gets a sign wrong would draw a wrong rule.

## How the judge checks a diagram

| Check | Where | Fails when | On failure |
|---|---|---|---|
| **Free, no model**: the data draws | `validator` calls `diagrams.draw` | it returns `{error}` (an unsupported kind, impossible data) | as any failed free check: the part is regenerated (feature-04 AC18, up to 2 times within the attempt) |
| **Free, no model**: the caption's numbers | `validator` calls `diagrams.numbersNotInFacts(caption, …)` | a number with a unit (cm, Ω, V, A) in the caption is not in the data or the facts, to 1% (prototype: "25 cm" against an image at 15 cm is caught, E3) | the same |
| **Judge (model)**: the words agree with the figure | the judge's accuracy check, per chapter | the section's text or caption contradicts a fact ("the image is virtual" beside facts `real, inverted`) | an accuracy failure, as today |

For the judge, `validator` writes each diagram's kind, params and facts into the chapter's prompt as a short
"Figure n shows" block of text. No picture is sent, so the judge needs no vision model and ADR 0005 Decision 7's
`standIn` rule never applies: a diagram is not an image. How often the judge catches a contradiction is `UNVERIFIED`
until the judge's evaluation measures it ([Revisit when](#revisit-when)). That the drawing matches its facts is not the
judge's to see: `diagrams`' tests prove each kind against textbook results (the prototype's six, E3), as code.

## Fallback

- **An unsupported kind** cannot be emitted: `kind` is an enum in the writer's schema. If a provider's schema mode
  lets one through, `book-model.validate` refuses it, and `diagrams.draw` returns
  `{error: "unsupported kind: …", fallback: "empty-place"}` (E3).
- **Impossible data** (out of range, a parallel group of one) fails the first free check and the part is regenerated
  (feature-04 AC18). If the last regeneration still fails only on its diagram, the place is set to `null` (feature-05 AC22: the text closes
  up) and the report records `diagram-dropped` with the reason. The book is not failed for a figure.
- **A diagram the catalogue lacks** (a prism today): the writer's prompt lists the catalogue and forbids asking the
  image model for a ray diagram, circuit, field or graph; the place stays empty and the text carries the content. The
  image model stays for illustrations that claim no exactness (a scene, an object), under ADR 0005.

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| **CeTZ**, the Typst drawing package (0.5.3, Typst ≥ 0.15.0, LGPL-3.0-or-later, E7) | Not run: Typst fetches it from the network on first use (E8) and none was cached here. On the design: the physics would be written in Typst inside `render`'s adapter, so the facts the judge and the caption check need would be computed twice (JS and Typst) or not at all; and a second pin beside ADR 0003 Decision 8's, whose upgrade must re-run with every Typst upgrade. Its gain is drawing comfort (anchors, arcs), which four primitives did without for three kinds | A kind needs what the four primitives lack (plot axes with ticks, 3D projection), **and** CeTZ's per-figure time in the app's template is measured within [Revisit when](#revisit-when)'s bound; it would then draw from `diagrams`' facts, not compute them |
| **SVG made in code**, embedded with Typst's `image()` | Measured: faster (2.1 against 7.1 ms a figure, E4), but every figure's colour lands as ICC-based sRGB (3,996 operators, an RGB profile, no CMYK in the 69-figure book, E2), which breaks ADR 0003 Decision 4's print rule (CMYK, no ICC). A Hindi label, `प्रतिरोध`, is mis-shaped (E5); Typst's own `text` shapes it | A printer accepts RGB with an ICC profile (`p4-10`'s question) **and** SVG text shapes Indic scripts. EPUB (ADR 0003 Decision 7) may still emit SVG from the same drawing: `emit-svg.mjs` is 21 lines |
| **The image model** (ADR 0005) | No provider is chosen; only the placeholder exists (ADR 0005 Decision 5). The vendor's own limits: it "may have difficulty placing elements precisely … in structured or layout-sensitive compositions" and "can still struggle with precise text placement" (E9). A raster figure gives the judge nothing to check but pixels, and a wrong diagram teaches a wrong rule (I11's reason, E1) | A model that draws to a given geometry **and** whose output can be checked against the data without a human; none is known |
| **Geometry written in Typst** (a Typst function per kind in the element library, params in) | The physics would live in `render`'s adapter, outside the app's TypeScript tests; `validator` and the writer's caption need the facts before any render; and it repeats `known-issues-adr.md` §ADR 0003 round 1, finding 3 (values only Typst knows are invisible to `validator`) | Never while `validator` needs the facts |
| **Fixed drawings**: a bundled library of stock diagrams | A stock figure cannot follow the text's numbers (an object at 30 cm with f = 10 cm), so figure and text disagree, the error class this ADR exists to stop; licences per figure | A curriculum's figure that has no parameters at all (a labelled eye), which could join the catalogue as a kind with none |
| **Another drawing engine** (TikZ with LaTeX, matplotlib, Graphviz) | A second toolchain on the host beside ADR 0003's one engine; its fonts, CMYK and Hindi shaping untested (`UNVERIFIED`); not tried | Typst cannot draw a kind that one of them can, measured |
| **The kinds inside `layout`**, not a module of their own | `validator` may already call `layout`, so no new call would be needed; but physics is not page composition, the writer's catalogue and the judge's facts are not `layout`'s, and a change to a kind's physics would touch the busiest module | The module-map card judges one more module dearer than the mix; nothing else in this ADR changes |
| **Fallback to a placeholder or an image** | A placeholder in a shipped book; an image model's guess at a circuit is the wrong-rule risk itself | Never for technical diagrams |

## Consequences

**Accepted costs**
- Each kind is code with tests: the prototype's three took 308 lines of JS together (`diagrams.mjs`, the free check
  included). Lenses, a glass slab, a prism, a bar magnet, a straight wire and graphs remain; their effort is `UNVERIFIED`.
- The writer is held to the catalogue: a figure it lacks is left out, not improvised.
- 7.1 ms of compile a figure (E4): 69 figures add about 0.49 s to a render, against today's 83-131 s for 300 pages
  (E10); `UNVERIFIED` inside the app's template until the `render` card measures it.
- Ray diagrams scale heights apart from distances; the map is affine, so rays still cross where the formula puts the
  image (E6), but angles are not to scale.

**Constraints this imposes**
- No module but `diagrams` computes a diagram's geometry or facts; no module but `render` names Typst. `layout` and
  `validator` call `diagrams`; nobody calls the image model for a kind in the catalogue.
- **Draw once per version.** The solenoid's geometry took 88.6 ms (E6); a fit cycle renders up to 2 (n + 1) + 1 times
  (E10). Recomputed per render, 69 such figures would cost 69 × 88.6 ms = 6.1 s a render. `layout` keeps each
  drawing per diagram data for the job; the fit loop changes words, not diagram data.
- The writer's diagram schema must pass `book-model.strictSchema` for the text AI's schema mode (ADR 0009). Whether that
  mode accepts `oneOf` of `const`-tagged objects is `UNVERIFIED`; if not, the writer's copy is flattened and
  `book-model.validate` holds the full shape.
- Labels stay text in the theme's font and the book's language, never drawn as shapes.

**What follows (AC4). Named here, not seeded: the planner seeds code cards after acceptance.**
- **Spec change**, one card, not yet carded (proposed `p2-f06-drawn-diagrams`): feature-06, technical diagrams are not
  images (never made by the image model, outside the tier's image count, not swapped); feature-05, an optional place
  may hold a diagram figure whose caption states its numbers, and AC22's fill order counts images only; feature-04,
  the two free checks and the facts in the judge's accuracy check; feature-07, the caption is editable, the diagram's
  data is not (v1).
- **Schema**: book-schema 1.2 as [The diagram data](#the-diagram-data), with fixtures; not yet carded.
- **Module map**: a `diagrams` row (rank 0); `layout → diagrams` and `validator → diagrams` allowed; `RenderInput`
  gains the `drawing` element; `render`'s element library draws four primitives. To the next module-map card.
- **Code, after acceptance**: `diagrams` (the three kinds, the solenoid's lines closed, `widthMm` for narrow frames),
  `layout` (the `drawing` element, tokens, the per-job keep), `render` (the Typst primitives; per-figure time measured
  in the app's template), `writer` (catalogue and schema; whether a regeneration's prompt carries the facts is its plan's), `validator`
  (free checks, facts to the judge).
- Which kinds come next is the curriculum's (`p2-q3`).

## Context

- **The gap.** A demo-made Class 10 optics book had no diagrams at all; the reviewed reference had 69 (E1, I11). No
  check caught it: the demo makes none, the app has placeholders, the image model is deferred.
- **Wrong is worse than none.** A ray diagram whose rays miss the image, or a circuit whose current runs from the short
  plate, teaches a wrong rule to a student; image models state they place elements imprecisely in layout-sensitive
  pictures (E9).
- **The engine and its rules.** Typst 0.15.1 makes every PDF; print files are CMYK with no ICC profile; no module but
  `render` names Typst; the version is pinned (ADR 0003 Decisions 1, 2, 4, 8). Typst's own shapes meet the CMYK rule
  (E2); SVG does not.
- **Render time is already the tight resource** (E10): a figure method must add little to a compile and must not pass
  large inputs to Typst functions.
- **Cost (N1).** A drawn diagram costs no paid call; locally and on a server it is compile time only.

## Choices delegated by the owner

Owner autopilot: each is "owner-delegated 2026-12-30: recommended option", for the owner's bulk review at the gate.

| # | Choice | Recommended, taken | The other option |
|---|---|---|---|
| O1 | Where diagrams sit | The existing optional places, one figure each | More than one per section, or in questions (a schema and layout change) |
| O2 | The tier's image count | Diagrams do not count (no paid call) | Count them, which would cap diagrams by tier |
| O3 | Editing | Caption editable; data changed only by a rewrite (v1) | An editor for each kind's params |
| O4 | First catalogue | The three prototyped kinds; next by curriculum | Launch with lenses, prism and graphs too |
| O5 | Refused data | Rewrite, then leave the place empty and record it | Fail the book; or ask the image model |

## Evidence

Measurements: `prototypes/drawn-diagrams/` (README §Results), Typst 0.15.1, binary sha256 `a6fb5786…6b46`, stamp
`2026-12-30T17:31:58.594Z`, 7 runs per document, load 9.9-10.8.

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | The demo book has no diagrams; the reference had 69; no check caught it | `prototypes/book-quality-review/README.md` I11 and §Goal of this card | 2026-12-30 |
| E2 | Native shapes write DeviceCMYK only (40/31/68 `k`/`K`, 0 RGB, 0 ICC); SVG writes ICC-based sRGB only (40/59/68 `sc`/`scn`, `/N 3` profile, 0 CMYK); 69-figure book: 4,272 CMYK / 0 RGB against 3,996 sRGB | `results/colour.csv` by `check-pdf.py` via `bench.mjs` | 2026-12-30 |
| E3 | Physics and fallbacks: six-position mirror table, convex mirror, 4 Ω / 1.5 A, solenoid north end both senses, centre/end field 1.895; unsupported kind and impossible data refused; caption check catches "25 cm" | `node --test test.mjs`: 6 pass; `results/facts.json` | 2026-12-30 |
| E4 | Per figure in a 69-figure book: native 7.1 ms (0.631 s vs 0.141 s), SVG 2.1 ms (0.289 s); one-figure documents 0.029-0.041 s, an empty one 0.026 s | `results/timings.csv`, `results/summary.txt` by `summarise.mjs` | 2026-12-30 |
| E5 | `प्रतिरोध R1` shaped by native `text`, mis-shaped inside SVG (Kohinoor Devanagari, by eye) | `results/png/hindi-labels-native.png`, `results/png/hindi-labels-svg.png` | 2026-12-30 |
| E6 | Geometry medians: mirror 0.075 ms, circuit 0.037 ms, solenoid 88.6 ms; affine height scale | `results/geometry.csv`; `diagrams.mjs` `mirrorRays` | 2026-12-30 |
| E7 | CeTZ 0.5.3: "a drawing API inspired by TikZ and Processing", needs Typst 0.15.0, LGPL-3.0-or-later | https://typst.app/universe/package/cetz | 2026-12-30 |
| E8 | `@preview` packages are downloaded on demand and cached; a cached one needs no network | https://github.com/typst/packages | 2026-12-30 |
| E9 | Image model limits: "may have difficulty placing elements precisely … in structured or layout-sensitive compositions"; "can still struggle with precise text placement" | https://developers.openai.com/api/docs/guides/image-generation §Limitations | 2026-12-30 |
| E10 | App render of 300 pages 83-131 s; up to 2 (n + 1) + 1 renders an attempt; cause: whole input passed to every function | `adr/known-issues-adr.md` §ADR 0003 time per book, re-measured | 2026-12-30 |
| E11 | Typst draws curves from `curve.move`, `curve.line` and Bézier segments | https://typst.app/docs/reference/visualize/curve/ | 2026-12-30 |

## Revisit when

- The `render` card measures more than **50 ms a figure** in the app's template (69 figures over 3.5 s a render).
- The judge's evaluation finds it misses more than **1 in 10** seeded figure-text contradictions.
- A kind needs plot axes, 3D or another shape the four primitives cannot draw: weigh CeTZ, measured.
- `p4-10`'s printers accept RGB, or the EPUB ADR wants vector figures: emit SVG from the same drawing for that file.
- The curriculum (`p2-q3`) needs more than one figure a section, or figures in questions (O1).
- A Typst upgrade (ADR 0003 Decision 8): re-run `bench.mjs` for colour and shaping before it merges.
