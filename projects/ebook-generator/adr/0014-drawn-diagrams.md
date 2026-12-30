---
id: 0014
title: Draw a book's technical diagrams in code from typed data, with Typst's own shapes, never with the image model
status: accepted   # owner (amit) accepted 2026-12-31
date: 2026-12-30
deciders: s-Prashants-MacBook-Pro-0e0fb9a0, amit (owner-delegated 2026-12-30: recommended option)
modules: [diagrams (proposed, new), book-model, writer, layout, render, validator, generation, images, languages]
supersedes:
---

# ADR-0014 — Draw a book's technical diagrams in code from typed data, with Typst's own shapes

## INDEX
1. [Decision](#decision) — read this alone if you only need the outcome
2. [The diagram data](#the-diagram-data) — AC3: the proposed addition to the book schema, its readers, who owns the kinds
3. [How the judge checks a diagram](#how-the-judge-checks-a-diagram) — AC3
4. [Fallback](#fallback) — AC3: an unsupported kind or impossible data (changes feature-04 AC18's outcome)
5. [Alternatives rejected](#alternatives-rejected) — CeTZ, SVG made in code, the image model, and four more
6. [Consequences](#consequences) — costs, constraints, and what follows (AC4)
7. [Context](#context) — the forces
8. [Choices delegated by the owner](#choices-delegated-by-the-owner)
9. [Evidence](#evidence) — measurements (`prototypes/drawn-diagrams`) and sources
10. [Revisit when](#revisit-when)

## Decision

1. **A technical diagram is data, not a picture.** For a ray diagram, a circuit, a field-line figure or a graph the
   writer emits a `Diagram`: a `kind` from a fixed catalogue, its numeric `params`, and optional `labels` in the book
   language. It sits beside a course section's or a how-to step's `figure`, in a new optional field `diagram`, with
   that place's `figure` then `null` ([The diagram data](#the-diagram-data)). The image model (ADR 0005) never makes one.
2. **Our code draws it, exactly, and one module owns the kinds.** A pure, vendor-neutral module (proposed name
   `diagrams`, **rank 1**, no I/O) holds the whole catalogue. Per kind it checks the params, computes the **facts**
   (the mirror formula's image distance, the circuit's current, the solenoid's north end) and returns an engine-neutral
   **drawing**: millimetres, four primitives (`line`, `poly`, `circle`, `text`), each with a paint token (`ink`,
   `accent`, `muted`). Its interface: `catalogue()` (each kind's name, description, label keys and params as a JSON
   Schema fragment, as data), `validate(diagram)`, `draw(diagram, {widthMm}) → {facts, drawing} | {error}`,
   `numbersNotInFacts(text, diagram, facts, unitWords)`. `book-model` checks only the generic shape. A new kind is one
   function, its params fragment and its physics tests, in `diagrams` alone: a fixed switch, no registry or plugin.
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

A proposed addition to `architecture/book-schema.md` / `book-schema.json`, schema **1.2**, **minor by that file's
§Versioning**: it only adds an optional field. No field is renamed, retyped or loosened into a `oneOf`; `Figure` and
`image` keep their required status; no enum gains a value (`kind` is a string); so every 1.x document stays valid and
every 1.x reader's guarantees hold. For the schema card to write and validate; this ADR fixes its shape.

```json
"DiagramFigure": {"type": "object", "additionalProperties": false, "required": ["diagram", "caption"],
  "properties": {"diagram": {"$ref": "#/$defs/Diagram"}, "caption": {"$ref": "#/$defs/Text"}}},
"Diagram": {"type": "object", "additionalProperties": false, "required": ["kind", "params"],
  "properties": {"kind": {"type": "string", "pattern": "^[a-z][a-z0-9-]{1,47}$"},
                 "params": {"type": "object"},
                 "labels": {"type": "object", "additionalProperties": {"$ref": "#/$defs/Text"}}}}
```

Course `sections` items and how-to `steps` items each gain `"diagram": {"$ref": "#/$defs/DiagramFigure"}`, optional,
and `"if": {"required": ["diagram"]}, "then": {"properties": {"figure": {"type": "null"}}}`: one figure a place (O1).
`if`/`then`, not `dependentSchemas`, because the app's checker (`book-model/schema-check.ts`) enforces the first and
refuses the second (`known-issues-adr.md` §ADR 0014 round 2, finding 2, folded here). A 1.1 document has no `diagram`,
so the rule never touches it. `kind` and `params` are checked by `diagrams.validate`, not
by the book schema ([Who owns the kinds](#who-owns-the-kinds)).

| Kind | `params` (the catalogue's fragment, owned by `diagrams`) | Label keys |
|---|---|---|
| `mirror-rays` | `mirror` `concave`/`convex`; `focalLengthCm` (0, 500]; `objectDistanceCm` (0, 500] or `"infinity"`; `objectHeightCm` (0, 500], unused at infinity. Magnitudes: signs are the code's (New Cartesian), as a sign a writer gets wrong would draw a wrong rule | `objectTop`, `objectFoot`, `imageTop`, `imageFoot`, `pole`, `focus`, `centre` |
| `circuit-series-parallel` | `cellVolts` (0, 1000]; `series` 0-3 and `parallel` 0 or 2-4 of `{label, ohms > 0}`, at least one; `ammeter` optional | the items' `label` |
| `field-lines-solenoid` | `turns` integer 3-20; `lengthToRadius` 1-10; `currentSeenFromRightEnd` `anticlockwise`/`clockwise` | `north`, `south` |

The facts are never stored: a pure function of the data, recomputed by whoever needs them.

**Readers of a section's figure today** (app `origin/master` at `f8c2f1e`, re-checked at `c6cbc2b`, read-only grep).
None breaks on 1.2, because `figure` keeps its shape; each must learn `diagram` before any writer emits one:

| Reader | What it does now | Upgrade it needs |
|---|---|---|
| `src/modules/layout/templates/course.ts:36`, `layout/types.ts:68` | maps `section.figure.image` to the `RenderInput` figure | map `section.diagram` to a `drawing` element (type added) |
| `src/modules/render/adapters/typst/book.typ:284-288` | draws `s.figure.image` and its caption | draw a `drawing`'s four primitives and its caption |
| `src/modules/validator/index.ts:99-100` | a non-null figure without a made picture is `image-missing` | unchanged for `figure`; add the two diagram free checks |
| `src/modules/validator/judge.ts:41` | strips `figure` from the judge's view | also strip `diagram`, and add its facts as text |
| `src/modules/generation/places.ts:28-29`, `generation/attempt.ts:54-55` | lists every section as a `section-figure` place and fills it with a picture | skip a section holding a `diagram`; keep the writer's diagram; the drop (Fallback) |
| `src/modules/writer/schemas.ts:44-53` (`chapterSchema`) | clones the whole course section from the book schema and removes only `figure`, so any optional field 1.2 adds reaches the writer's schema the day the schema ships | **in the schema card itself**: also strip `diagram` and the section's `if`/`then`, as it strips `figure`; the writer's own diagram card, last, replaces the strip with `diagrams.catalogue()` |
| `src/modules/writer/schemas.ts:146-159` (`howToSchema`, card `p6-f05-03-write-how-to-book`, branch at `7e7cfba`) | clones the whole how-to chapter and keeps an allow-list of step properties (`title`, `text`, then `figureDescription`), so `diagram` itself is not offered; but the step's `if`/`then` is left in the JSON-mode schema | the same, **in the schema card itself**: strip a step's `diagram` and its `if`/`then`, and keep the no-`diagram` test over it. The branch's code comment saying 1.2's `diagram` is handled is not enough: the leftover `if`/`then` still names `diagram` (round 2 of `.f1-writer-rollout`, Medium 1) |

**The schema card's writer strip covers every writer schema that clones a book-schema place at the schema card's
base**: today `chapterSchema` (course sections) and `howToSchema` (how-to steps). Its rule: at that base, grep
`writer` for `structuredClone` of `bookSchema` parts and for parts of `bookSchema.$defs` reused by reference, and strip
`diagram` with its `if`/`then` from each one that reaches a section or a step. Its test: **no writer schema, in JSON or
strict mode, contains `diagram`**, the check `assertNoDiagramAnywhere` in the prototype (E14), run over every exported
writer schema so a new one is caught without being named.

**Rollout order**, each step merged before the next starts (except as said for 2 and 3): (1) the **schema card**, 1.2
with the writer strip of every place above in the same change, so no writer ever offers `diagram`; (2) the **readers**
(`layout`, `render`, `validator`, `generation`); (3) **`diagrams`** (the catalogue, `validate`, `draw`); (4) the
**writer's diagram card**, which removes the strip. No stored document holds a `diagram` before (4), and every reader
knows one by then. (2) and (3) may interleave: `diagrams` depends on no reader, while `layout`'s `drawing` element and
`validator`'s free checks call it. The order's guarantee is (1) first and (4) last.

**Strict mode is safe with the strip.** `strictSchema` (`schema-check.ts:371`) makes every property in `properties`
required; a stripped property is not in `properties`, so it cannot become required, and `if`/`then` are dropped by
both the strip and strict mode's keyword list. Without the strip, strict mode would require a free-form `diagram` in
every course section and every how-to step (step `required` becomes `title, text, diagram, figureDescription`).
Checked by `prototypes/drawn-diagrams/writer-strip.test.mjs` (E14): with a figure-only strip, `diagram` is offered in
JSON mode and required in strict mode, for both; with the schema card's strip, neither; on 1.1 nothing changes.

**The same leak elsewhere** (`writer/schemas.ts` at `c6cbc2b` and on the how-to branch, `validator/judge.ts`):
`caseSchema` reuses a case part's items and `extrasSchema` the `Extras` defs by reference, so an optional field added
there would leak too; 1.2 adds none there. `outlineSchema`, `caseOutlineSchema` and `backCoverSchema` list their
fields one by one and reach only `Text`: no leak. No picture-book writer schema exists yet; the grep rule above
catches it if it exists by the schema card's base. `validator/judge.ts:41` is data, not a schema: it drops `figure`
from what the judge reads, and must drop `diagram` (its reader row above) before step (4).

### Who owns the kinds

`diagrams` is rank 1, above `book-model` (rank 0), so it may `import type` the `Diagram` shape from it; `book-model`
names no kind. Calls into it all point down, as the module map requires: `writer` (3) → `diagrams.catalogue()` for the
prompt and its structured-output schema, `layout` (3) → `draw`, `validator` (4) → `validate`, `draw`,
`numbersNotInFacts`. **Adding a kind** changes `diagrams` alone: the writer reads the catalogue as data, the book
schema accepts any `kind` string, and `validator` refuses what `diagrams.validate` refuses. **Versioning:** the
catalogue carries its own version; a kind's params may only gain an optional field or loosen a range; any other change
is a new kind name (`mirror-rays-2`). A retired kind leaves the writer's catalogue but stays drawable for ever, so a
stored version never changes meaning (F07 AC2) and no book schema version moves.

## How the judge checks a diagram

| Check | Where | Fails when | On failure |
|---|---|---|---|
| **Free, no model**: the data draws | `validator` calls `diagrams.validate` and `draw` | it returns `{error}` (an unsupported kind, impossible data) | as any failed free check: the part is regenerated (feature-04 AC18, up to 2 times within the attempt) |
| **Free, no model**: the caption's numbers | `validator` calls `diagrams.numbersNotInFacts(caption, …, unitWords)` with the book language's unit words from `languages` | a number with a unit word in the caption is not in the data or the facts, to 1% ("25 cm", "25 सेमी" against an image at 15 cm are caught, E3) | the same |
| **Judge (model)**: the words agree with the figure | the judge's accuracy check, per chapter | the section's text or caption contradicts a fact ("the image is virtual" beside facts `real, inverted`) | an accuracy failure, as today |

For the judge, `validator` writes each diagram's kind, params and facts into the chapter's prompt as a short
"Figure n shows" block of text. No picture is sent, so the judge needs no vision model and ADR 0005 Decision 7's
`standIn` rule never applies: a diagram is not an image. **Unit words are per language**, owned by `languages` beside
its other words, each mapped to a canonical unit and factor. Hindi, from the prototype's table: सेमी, से.मी.,
सेंटीमीटर (cm); मी, मीटर (× 100 cm); ओम, Ω; वोल्ट (V); एम्पियर, ऐम्पियर (A); Devanagari digits read as digits (E3).
A language with no table yet gets only the symbols (cm, Ω, V, A), and its captions lean on the judge alone. How often the judge catches a contradiction is `UNVERIFIED`
until the judge's evaluation measures it ([Revisit when](#revisit-when)). That the drawing matches its facts is not the
judge's to see: `diagrams`' tests prove each kind against textbook results (the prototype's nine, E3), as code.

## Fallback

- **An unsupported kind** is not offered: the writer's schema lists only `diagrams.catalogue()`'s kinds. If a
  provider's schema mode lets another through, `book-model` accepts the string but `diagrams.validate` and `draw` return
  `{error: "unsupported kind: …", fallback: "empty-place"}` (E3).
- **Impossible data** (out of range, a parallel group of one) fails the first free check and the part is regenerated
  (feature-04 AC18). If the last regeneration still fails only on its diagram, `generation` removes the `diagram`
  (the place closes up, as feature-05 AC22's unfilled place), records `diagram-dropped` with the reason in the
  version's report, and the part passes on its other checks. The book is not failed for a figure: a change to AC18.
- **A diagram the catalogue lacks** (a prism today): the writer's prompt lists the catalogue and forbids asking the
  image model for a ray diagram, circuit, field or graph; the place stays empty and the text carries the content. The
  image model stays for illustrations that claim no exactness (a scene, an object), under ADR 0005.

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| **CeTZ**, the Typst drawing package (0.5.3, Typst ≥ 0.15.0, LGPL-3.0-or-later, E7) | Not run: Typst fetches it from the network on first use (E8) and none was cached here. On the design: the physics would be written in Typst inside `render`'s adapter, so the facts the judge and the caption check need would be computed twice (JS and Typst) or not at all; and a second pin beside ADR 0003 Decision 8's, whose upgrade must re-run with every Typst upgrade. Its gain is drawing comfort (anchors, arcs), which four primitives did without for three kinds | A kind needs what the four primitives lack (plot axes with ticks, 3D projection), **and** CeTZ's per-figure time in the app's template is measured within [Revisit when](#revisit-when)'s bound; it would then draw from `diagrams`' facts, not compute them |
| **SVG made in code**, embedded with Typst's `image()` | Measured: faster (2.1 against 7.1 ms a figure, E4), but every figure's colour lands in ICC-based spaces, sRGB and ICC Gray (3,996 operators, one RGB and one Gray profile, no CMYK in the 69-figure book, E2), which breaks ADR 0003 Decision 4's print rule (CMYK, no ICC). A Hindi label, `प्रतिरोध`, is mis-shaped (E5); Typst's own `text` shapes it | A printer accepts RGB with an ICC profile (`p4-10`'s question) **and** SVG text shapes Indic scripts. EPUB (ADR 0003 Decision 7) may still emit SVG from the same drawing: `emit-svg.mjs` is 21 lines |
| **The image model** (ADR 0005) | No provider is chosen; only the placeholder exists (ADR 0005 Decision 5). The vendor's own limits: it "may have difficulty placing elements precisely … in structured or layout-sensitive compositions" and "can still struggle with precise text placement" (E9). A raster figure gives the judge nothing to check but pixels, and a wrong diagram teaches a wrong rule (I11's reason, E1) | A model that draws to a given geometry **and** whose output can be checked against the data without a human; none is known |
| **Geometry written in Typst** (a Typst function per kind in the element library, params in) | The physics would live in `render`'s adapter, outside the app's TypeScript tests; `validator` and the writer's caption need the facts before any render; and it repeats `known-issues-adr.md` §ADR 0003 round 1, finding 3 (values only Typst knows are invisible to `validator`) | Never while `validator` needs the facts |
| **Fixed drawings**: a bundled library of stock diagrams | A stock figure cannot follow the text's numbers (an object at 30 cm with f = 10 cm), so figure and text disagree, the error class this ADR exists to stop; licences per figure | A curriculum's figure that has no parameters at all (a labelled eye), which could join the catalogue as a kind with none |
| **Another drawing engine** (TikZ with LaTeX, matplotlib, Graphviz) | A second toolchain on the host beside ADR 0003's one engine; its fonts, CMYK and Hindi shaping untested (`UNVERIFIED`); not tried | Typst cannot draw a kind that one of them can, measured |
| **The kinds inside `layout`**, not a module of their own | `validator` may already call `layout`, so no new call would be needed; but physics is not page composition, the writer's catalogue and the judge's facts are not `layout`'s, and a change to a kind's physics would touch the busiest module | The module-map card judges one more module dearer than the mix; nothing else in this ADR changes |
| **Each kind in the book schema** (a `oneOf` of `const`-tagged kinds in `book-model`) | Two owners of one catalogue: a kind added to `diagrams` alone is refused by `book-model`, a new `kind` value is a major version under §Versioning, and `diagrams` and `book-model` could not share it across one rank | The text AI's schema mode needs the full shape in the book schema itself; then `diagrams` would generate that fragment, still the one owner |
| **`Figure` holding `image` or `diagram`** (a `oneOf` in `Figure`) | Changes `image` from required to one branch: a major version, and today's readers (`course.ts:36`, `validator/index.ts:100`) would throw or report a missing picture on the first diagram (round 1, High 1) | A 2.0 schema for other reasons, with its `book-model` upgrade |
| **Fallback to a placeholder or an image** | A placeholder in a shipped book; an image model's guess at a circuit is the wrong-rule risk itself | Never for technical diagrams |

## Consequences

**Accepted costs**
- Each kind is code with tests: the prototype's three took 362 lines of JS together (`diagrams.mjs`, the free check
  and unit tables included). Lenses, a glass slab, a prism, a bar magnet, a straight wire and graphs remain; their effort is `UNVERIFIED`.
- The writer is held to the catalogue: a figure it lacks is left out, not improvised.
- 7.1 ms of compile a figure (E4): 69 figures add about 0.49 s to a render, against today's 83-131 s for 300 pages
  (E10); `UNVERIFIED` inside the app's template until the `render` card measures it.
- Ray diagrams scale heights apart from distances; the map is affine, so rays still cross where the formula puts the
  image (E6), but angles are not to scale.

**Constraints this imposes**
- No module but `diagrams` computes a diagram's geometry or facts or lists the kinds; no module but `render` names
  Typst. `writer`, `layout` and `validator` call `diagrams`; nobody calls the image model for a kind in the catalogue.
- **Draw once per version.** The solenoid's geometry took 88.6 ms (E6); a fit cycle renders up to 2 (n + 1) + 1 times
  (E10). Recomputed per render, 69 such figures would cost 69 × 88.6 ms = 6.1 s a render. So `diagrams.draw`
  memoizes, inside `diagrams`, keyed by the canonical JSON of `(diagram, widthMm)`: a pure function, so a hit is
  always right, needs no job id in `layout.compose`, and is shared safely within a process. Bound: least recently used,
  **256 entries**; the largest drawing measured is 14,546 bytes as JSON (E12), so about 3.7 MB of JSON a process; the
  in-memory size is larger by a factor not measured (`UNVERIFIED`). The fit loop changes words, not diagram data.
- The writer's diagram schema, built from the catalogue, must pass `book-model.strictSchema` for the text AI's schema
  mode (ADR 0009). Whether that mode accepts an `anyOf` of `const`-tagged kinds is `UNVERIFIED`; if not, the writer's
  copy is flattened and `diagrams.validate` holds the full shape.
- Labels stay text in the theme's font and the book's language, never drawn as shapes.

**What follows (AC4). Named here, not seeded: the planner seeds code cards after acceptance.**
- **Spec change**, one card, not yet carded (proposed `p2-f06-drawn-diagrams`): feature-06, technical diagrams are not
  images (never made by the image model, outside the tier's image count, not swapped); feature-05, an optional place
  may hold a diagram figure whose caption states its numbers, and AC22's fill order counts images only and skips a
  place a diagram fills; feature-04, the two free checks, the facts in the judge's accuracy check, and **AC18's
  outcome**: a part whose only failure after its last regeneration is its diagram passes with the diagram dropped and
  `diagram-dropped` recorded; feature-07, the caption is editable, the diagram's data is not (v1).
- **Schema**: book-schema 1.2 (minor) as [The diagram data](#the-diagram-data), with fixtures, `DiagramFigure.caption`
  in book-schema.md's editable-fields table, and the writer strip of `diagram` from every writer schema that clones a
  place, with its no-`diagram` test, in the same change (rollout step 1);
  not yet carded.
- **Module map**: a `diagrams` row (rank 1, may `import type` from `book-model`); `writer → diagrams`, `layout →
  diagrams`, `validator → diagrams` allowed; `RenderInput` gains the `drawing` element; `render`'s element library
  draws four primitives; `languages` gains unit words. To the next module-map card.
- **Code, after acceptance**, in the rollout order above (the writer last): `diagrams` (the catalogue and its
  version, the three kinds, the memo, the solenoid's lines closed, `widthMm` for narrow frames), `layout` (the
  `drawing` element, tokens), `render` (the Typst primitives; per-figure time in the app's template), `validator`
  (free checks, facts to the judge), `generation` (skip a section with a diagram when placing pictures; the drop and
  its `diagram-dropped` record), `images` (nothing if `generation` passes it only the places left; else skip the
  places a diagram fills), `languages` (unit words, English and Hindi first), and last `writer` (catalogue and schema;
  whether a regeneration's prompt carries the facts is its plan's).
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
| O6 | Round 1 directions (schema shape, catalogue owner, AC18, unit words, memo) | As [The diagram data](#the-diagram-data), [Who owns the kinds](#who-owns-the-kinds), the memo above | 2.0 schema; `diagrams` below `book-model`; a cache passed by `generation` |

## Evidence

Measurements: `prototypes/drawn-diagrams/` (README §Results), Typst 0.15.1, binary sha256 `a6fb5786…6b46`, timing
stamp `2026-12-30T17:31:58.594Z`, 7 runs per document, load 9.9-10.8; colour, PNGs and sizes re-made at stamp
`2026-12-30T17:49:16.653Z` (round 1 fixes; colour counts unchanged).

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | The demo book has no diagrams; the reference had 69; no check caught it | `prototypes/book-quality-review/README.md` I11 and §Goal of this card | 2026-12-30 |
| E2 | Native shapes write DeviceCMYK only (40/31/68 `k`/`K`, 0 RGB, 0 ICC); SVG writes only ICC-based colour (40/59/68 `sc`/`scn`; one RGB `/N 3` and one Gray `/N 1` profile; 0 CMYK); 69-figure book: 4,272 CMYK / 0 RGB against 3,996 ICC-based | `results/colour.csv` by `check-pdf.py` via `bench.mjs` | 2026-12-30 |
| E3 | Physics and fallbacks: the concave mirror's six positions (infinity, beyond C, at C, between C and F, at F, inside F), at F and at infinity also as drawn rays (parallel out; all through F), convex mirror, 4 Ω / 1.5 A, solenoid north end both senses, centre/end field 1.895; unsupported kind and impossible data refused; caption check catches "25 cm" and "25 सेमी", reads Devanagari digits and metres | `node --test test.mjs`: 9 pass; `results/facts.json`. The table is derived from the mirror formula; its match with the NCERT textbook's table is `UNVERIFIED` (official PDF not fetched) | 2026-12-30 |
| E4 | Per figure in a 69-figure book: native 7.1 ms (0.631 s vs 0.141 s), SVG 2.1 ms (0.289 s); one-figure documents 0.029-0.041 s, an empty one 0.026 s | `results/timings.csv`, `results/summary.txt` by `summarise.mjs` | 2026-12-30 |
| E5 | `प्रतिरोध R1` shaped by native `text`, mis-shaped inside SVG (Kohinoor Devanagari, by eye) | `results/png/hindi-labels-native.png`, `results/png/hindi-labels-svg.png` | 2026-12-30 |
| E6 | Geometry medians: mirror 0.075 ms, circuit 0.037 ms, solenoid 88.6 ms; affine height scale | `results/geometry.csv`; `diagrams.mjs` `mirrorRays` | 2026-12-30 |
| E7 | CeTZ 0.5.3: "a drawing API inspired by TikZ and Processing", needs Typst 0.15.0, LGPL-3.0-or-later | https://typst.app/universe/package/cetz | 2026-12-30 |
| E8 | `@preview` packages are downloaded on demand and cached; a cached one needs no network | https://github.com/typst/packages | 2026-12-30 |
| E9 | Image model limits: "may have difficulty placing elements precisely … in structured or layout-sensitive compositions"; "can still struggle with precise text placement" | https://developers.openai.com/api/docs/guides/image-generation §Limitations | 2026-12-30 |
| E10 | App render of 300 pages 83-131 s; up to 2 (n + 1) + 1 renders an attempt; cause: whole input passed to every function | `adr/known-issues-adr.md` §ADR 0003 time per book, re-measured | 2026-12-30 |
| E11 | Typst draws curves from `curve.move`, `curve.line` and Bézier segments | https://typst.app/docs/reference/visualize/curve/ | 2026-12-30 |
| E12 | Drawing sizes as JSON: 2,023-13,605 bytes for the samples; largest of the 69 book figures 14,546, all 69 together 430,035 | `results/drawing-bytes.csv` by `build.mjs` | 2026-12-30 |
| E13 | Today's readers of a section's `figure` | `git grep` on `ebook-app` `origin/master` `f8c2f1e` and `c6cbc2b`, the files and lines in the readers' table | 2026-12-30 |
| E14 | The writer strip and strict mode, for course sections and how-to steps: 8 tests pass; with a figure-only strip `assertNoDiagramAnywhere` throws for both writer schemas in JSON and strict mode | `node --test prototypes/drawn-diagrams/writer-strip.test.mjs` (`writer-strip.mjs` copies `writer/schemas.ts:44-53` at `c6cbc2b`, `:146-152` on `card/p6-f05-03-write-how-to-book` at `95d10b1` (the branch's figure-only strip, since replaced by an allow-list at `7e7cfba`), `schema-check.ts:336-375` at `c6cbc2b`; reads `architecture/book-schema.json`, byte-identical to the app's) | 2026-12-30 |

## Revisit when

- The `render` card measures more than **50 ms a figure** in the app's template (69 figures over 3.5 s a render).
- The judge's evaluation finds it misses more than **1 in 10** seeded figure-text contradictions.
- A kind needs plot axes, 3D or another shape the four primitives cannot draw: weigh CeTZ, measured.
- `p4-10`'s printers accept RGB, or the EPUB ADR wants vector figures: emit SVG from the same drawing for that file.
- The curriculum (`p2-q3`) needs more than one figure a section, or figures in questions (O1).
- A Typst upgrade (ADR 0003 Decision 8): re-run `bench.mjs` for colour and shaping before it merges.
- The memo's hit rate or memory, measured in the worker, says 256 entries is wrong.
