---
id: p4-adr-drawn-diagrams
title: "Decide how a book's technical diagrams (ray diagrams, circuits, field lines, graphs) are drawn by code from parameters"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0014-drawn-diagrams.md, projects/ebook-generator/prototypes/drawn-diagrams]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-30T22:50:48+0530
branch: 
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p4-adr-drawn-diagrams — Technical diagrams drawn by code

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

A demo optics book had no diagrams at all (`prototypes/book-quality-review/README.md` I11); the reviewed reference had 69.
Image models draw ray diagrams and circuits unreliably, and a wrong diagram teaches a wrong rule. After this card ADR 0014
(proposed) decides how the writer describes a diagram as data (kind and parameters) and how `render` draws it exactly,
with measured evidence and rejected alternatives.

## Acceptance criteria

- [x] AC1 — `adr/0014-drawn-diagrams.md` exists, index-first, `proposed`, and compares at least: Typst drawing packages
  (e.g. CeTZ), SVG made in code, and an image model (ADR 0005); each with sources or measurements, never estimates.
- [x] AC2 — A prototype in `prototypes/drawn-diagrams/` draws from data: a concave-mirror ray diagram for a given object
  distance and focal length, a series-parallel circuit, and field lines of a solenoid; the README shows the data, the
  output and the time to render each.
- [x] AC3 — The ADR states the diagram data's shape as a proposed addition to the book schema (`architecture/book-schema.md`),
  how the judge checks a diagram against its text, and what a diagram kind not supported falls back to.
- [x] AC4 — It names the spec change and cards that would follow (feature-06, `layout`, `render`), without seeding code cards.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/templates/adr.md` | the template |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` §Issues | the evidence |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision | Typst is the renderer |
| `projects/ebook-generator/adr/0005-image-ai.md` §Decision | image model and placeholders |
| `projects/ebook-generator/architecture/book-schema.md` §INDEX, then the figure section it points to | where diagram data would sit |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0003 | by the rule (`render`) |

## Out of scope

- The image model for photos and illustrations → `p4-09-image-consistency`. Code → planner, after the ADR is accepted.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card; prototype run) on 2026-12-30, 5 items fixed:
  the free check's signature aligned with the ADR's interface; spec references made exact (feature-04 AC18, feature-05 AC22);
  an unsourced sentence removed from the README; colour counts restricted to content streams (a stray RGB match came from
  font data); label collisions in the mirror figure (object on F; P on the mirror).

- [x] Round 1 findings fixed on 2026-12-30 (each direction owner-delegated 2026-12-30: recommended option): H1 schema 1.2 is
  a sibling optional `diagram` (minor by §Versioning), the six app readers of `figure` listed with their upgrades; H2
  `diagrams` (rank 1) owns the catalogue, `book-model` generic, `writer → diagrams` named, kinds versioned in `diagrams`;
  M3 AC18's outcome in the spec line, `generation` and `images` under Code; M4 per-language unit words from `languages`,
  Hindi listed and tested; M5 tests first (`cff11a18`), then the infinity case and the at-F drawing; L6 memo in
  `diagrams`, LRU 256, 14,546 bytes largest drawing measured; L7 ICC wording and per-`/N` columns.

| AC | Evidence | Met |
|---|---|---|
| AC1 | `adr/0014-drawn-diagrams.md`: INDEX first, `status: proposed`, 253 lines. §Alternatives rejected weighs CeTZ (sources E7, E8: not run, no download allowed), SVG made in code (measured E2, E4, E5), the image model (ADR 0005, vendor's limits E9), and four more | yes |
| AC2 | `prototypes/drawn-diagrams/README.md` §The data, the output, the time: concave mirror (f 10, u 30), series-parallel circuit (2 + 6‖3 Ω, 6 V), solenoid (10 turns) drawn from `data/*.json`; PNGs in `results/png/`; times from `results/timings.csv` (stamp `2026-12-30T17:31:58.594Z`), `results/geometry.csv`; `node --test test.mjs` 9 pass | yes |
| AC3 | ADR §The diagram data (schema 1.2 shape for `architecture/book-schema.md`), §How the judge checks a diagram (two free checks, facts to the judge as text), §Fallback (refused → regenerated → empty place, never the image model) | yes |
| AC4 | ADR §Consequences, What follows: the spec card (feature-06 with 04, 05, 07), schema, module map, and the `diagrams`, `layout`, `render`, `writer`, `validator` code named, none seeded | yes |

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-30 (`reviewer-architecture`, Opus 5.5 high)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/adr/0014-drawn-diagrams.md:51-52, :55-60 (against architecture/book-schema.md:159-164) | The ADR calls schema 1.2 "additive: every 1.1 book stays valid" and leaves it at that. Under book-schema.md §Versioning, consumers may rely on "required or optional status" for all of 1.x, and a minor version "only adds an optional field or loosens a limit". The proposed `Figure` turns `image` from required into one branch of a `oneOf`. Existing consumers rely on the old status, and the ADR names no audit of them or upgrade for them. | In the app at `ed5970b`, `src/modules/layout/templates/course.ts:47` reads `section.figure.image.asset`, so the first 1.2 figure holding a diagram throws a TypeError in `compose` and the book does not render. `src/modules/validator/index.ts:96` reports the same figure as a missing picture. That is a free-check failure, so the part is regenerated and then dropped. A schema card that follows the ADR's "additive" label ships 1.2 as a minor version without finding these readers. |
| 2 | High | adr/0014-drawn-diagrams.md:31-36 (with :55-79, :143-144, :160) | The catalogue of kinds is defined twice. Decision 2 says the rank-0 `diagrams` module "owns the catalogue", and that "a new kind is one function plus its physics tests". But the schema shape puts each kind's `kind` const, its params and their ranges into book-model's schema too (`Diagram` `oneOf`, `MirrorRaysDiagram`). Both modules are rank 0, and the map forbids calls between modules of the same rank (and allows `import type` only from a lower rank). So neither module can take the catalogue or the `Diagram` type from the other. The writer's prompt "lists the catalogue" (:114), but no `writer → diagrams` edge is named. Under book-schema.md:163, each new `kind` value is also a new enum value, which that file defines as a major version. | Following the ADR, a developer adds `lens-rays` to `diagrams` only. `book-model.validate` then refuses the writer's lens figures, or the writer's schema never offers the kind. Each one is regenerated twice and then set to `null` with `diagram-dropped`. The fallback hides the defect, and every book ships without its lens figures. Adding a kind is one behaviour that forces two modules to change together, and the ADR says the opposite. |
| 3 | Medium | adr/0014-drawn-diagrams.md:111-113, :154-165 | The Fallback changes feature-04 AC18's outcome: after the last regeneration, a part is kept with its place emptied, and the book is not failed. The spec-change line for feature-04 lists only the two free checks and the facts given to the judge. Under "Code", `generation` is not named, although it owns emptying the place and writing `diagram-dropped`. `images` is not named either, although it must skip a place a diagram fills when it fills optional places (AC22). | The spec card edits feature-04 as listed and AC18 stays as it is ("the pass is recorded only for content that passed every check"). A book whose diagram is refused twice then fails its attempt, which contradicts O5. And no card builds the drop. |
| 4 | Medium | adr/0014-drawn-diagrams.md:97; prototypes/drawn-diagrams/diagrams.mjs:302 | The free caption check matches units only as `cm`, `Ω`, `ohm`, `V`, `A`. Nothing in the ADR covers unit words in the book's language, and Hindi is a core language. | A Hindi caption, "प्रतिबिंब 25 सेमी पर बनता है", next to an image at 15 cm passes the free check untouched. Only the judge, whose catch rate is still `UNVERIFIED`, is left to stop it. |
| 5 | Medium | adr/0014-drawn-diagrams.md:203 (E3); prototypes/drawn-diagrams/README.md:28 (R6); test.mjs:10-23 | The "six-position" mirror table is tested at five positions: beyond C, at C, between C and F, at F and inside F. An object at infinity is not tested, and `objectDistanceCm` ≤ 500 cannot express it. The at-F case checks only `position`. | The evidence claims coverage that no committed test gives. A reader takes "the object at infinity" as proven when it cannot even be drawn. |
| 6 | Low | adr/0014-drawn-diagrams.md:145-147 | "`layout` keeps each drawing per diagram data for the job", but `layout.compose(content, format, pictures?)` knows nothing of a job. Where the keep lives, and what bounds its memory, is not stated. | If the keep is not built, the worst case is 93 renders × 6.1 s, about 9.5 min, on top of today's 10.6-13.1 min of render in N2's 30. The ADR does state the constraint, so this is Low. |
| 7 | Low | adr/0014-drawn-diagrams.md:123, :202 (E2); results/colour.csv column `icc_rgb_N3` | The SVG PDFs hold one RGB profile (`/N 3`) and one GRAY profile. The CSV column shows 2 for `/N 3`, a counting artefact of `check-pdf.py`. The grey paints (ink #1a1a1a, muted #8a8a8a) go into the ICC Gray space, not sRGB. | Wording only. The conclusion holds: no CMYK, and ICC profiles present, which breaks ADR 0003 Decision 4. |

Notes:
- Re-ran with Typst 0.15.1 (sha matches): `node --test` 6/6; facts.json identical; colour.csv identical row for row; timings within noise (7.0/2.0 ms per figure, solenoid 91.2 ms).
- Physics checked by hand, all correct (mirror u=30/15/6; 4 Ω, 1.5 A; solenoid N on the right; end-field ratio 1.895 vs analytic 1.893). PNGs inspected.
- E7 and E9 sources fetched and confirmed; E8 not fetched.
- Judged sound: rejected alternatives, `layout` token rule, `render` holding Typst alone, fallback never using the image model, judge getting facts as text. O1-O5 not re-litigated.
````

- Round 2: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. ADR number
  0014 is the next free one on 2026-12-30; take the next free number if it has gone. Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: ADR 0014 (proposed) and `prototypes/drawn-diagrams` written; Typst 0.15.1
  from the session scratch (binary sha256 `a6fb5786…6b46`, ADR 0003's pin), nothing downloaded, no AI call. Choices O1-O5
  owner-delegated 2026-12-30: recommended option. Not run: CeTZ (a network package), the image model (no provider).
  Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 1). ADR 0014 proposed; prototype in prototypes/drawn-diagrams; Pre-flight filled
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to in-progress/. round 1 FAIL: fixing Highs 1-2, Mediums 3-5, Lows 6-7
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: round 1 FAIL (2 High, 3 Medium, 2 Low) recorded; all seven fixed (Pre-flight
  second line); 9 prototype tests pass; colour re-checked (unchanged). Released to review for round 2.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 2). round 1 findings fixed; ready for round 2
