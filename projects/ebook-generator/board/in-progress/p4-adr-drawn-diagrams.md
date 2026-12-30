---
id: p4-adr-drawn-diagrams
title: "Decide how a book's technical diagrams (ray diagrams, circuits, field lines, graphs) are drawn by code from parameters"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0014-drawn-diagrams.md, projects/ebook-generator/prototypes/drawn-diagrams]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-30T22:50:48+0530
branch: 
created: 2026-12-30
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

- [ ] AC1 — `adr/0014-drawn-diagrams.md` exists, index-first, `proposed`, and compares at least: Typst drawing packages
  (e.g. CeTZ), SVG made in code, and an image model (ADR 0005); each with sources or measurements, never estimates.
- [ ] AC2 — A prototype in `prototypes/drawn-diagrams/` draws from data: a concave-mirror ray diagram for a given object
  distance and focal length, a series-parallel circuit, and field lines of a solenoid; the README shows the data, the
  output and the time to render each.
- [ ] AC3 — The ADR states the diagram data's shape as a proposed addition to the book schema (`architecture/book-schema.md`),
  how the judge checks a diagram against its text, and what a diagram kind not supported falls back to.
- [ ] AC4 — It names the spec change and cards that would follow (feature-06, `layout`, `render`), without seeding code cards.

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

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. ADR number
  0014 is the next free one on 2026-12-30; take the next free number if it has gone. Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
