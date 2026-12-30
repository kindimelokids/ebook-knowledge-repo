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
review_round: 1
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

| AC | Evidence | Met |
|---|---|---|
| AC1 | `adr/0014-drawn-diagrams.md`: INDEX first, `status: proposed`, 220 lines. §Alternatives rejected weighs CeTZ (sources E7, E8: not run, no download allowed), SVG made in code (measured E2, E4, E5), the image model (ADR 0005, vendor's limits E9), and four more | yes |
| AC2 | `prototypes/drawn-diagrams/README.md` §The data, the output, the time: concave mirror (f 10, u 30), series-parallel circuit (2 + 6‖3 Ω, 6 V), solenoid (10 turns) drawn from `data/*.json`; PNGs in `results/png/`; times from `results/timings.csv` (stamp `2026-12-30T17:31:58.594Z`), `results/geometry.csv`; `node --test test.mjs` 6 pass | yes |
| AC3 | ADR §The diagram data (schema 1.2 shape for `architecture/book-schema.md`), §How the judge checks a diagram (two free checks, facts to the judge as text), §Fallback (refused → regenerated → empty place, never the image model) | yes |
| AC4 | ADR §Consequences, What follows: the spec card (feature-06 with 04, 05, 07), schema, module map, and the `diagrams`, `layout`, `render`, `writer`, `validator` code named, none seeded | yes |

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. ADR number
  0014 is the next free one on 2026-12-30; take the next free number if it has gone. Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: ADR 0014 (proposed) and `prototypes/drawn-diagrams` written; Typst 0.15.1
  from the session scratch (binary sha256 `a6fb5786…6b46`, ADR 0003's pin), nothing downloaded, no AI call. Choices O1-O5
  owner-delegated 2026-12-30: recommended option. Not run: CeTZ (a network package), the image model (no provider).
  Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 1). ADR 0014 proposed; prototype in prototypes/drawn-diagrams; Pre-flight filled
