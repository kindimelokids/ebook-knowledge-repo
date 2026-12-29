---
id: p4-a22-languages-only
title: "Narrow ADR 0011 to languages per feature, keeping src/app whole, with an edge list diff_up.py proves"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0011-app-route-split.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-choices.md, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/prototypes/app-route-split, projects/ebook-generator/prototypes/INDEX.md, projects/ebook-generator/board/todo/p5-milestone-reorder.md]
depends_on: []
milestone: M2
repo: knowledge-repo
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T23:15:00+0530
branch: 
---

# p4-a22-languages-only — ADR 0011: `languages` per feature, `src/app` whole

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-a22-app-route-split.f1-upstream-closure-proven` round 1 finding 1 measured that all of ADR 0011's gain (52 → 47) comes
from splitting `languages` per feature; the `src/app` route split adds re-moduling work and stop-and-release risk for no
chain gain. Coordinator decision 2026-12-29 (owner-delegated, recommended option): narrow ADR 0011, still `proposed`, to
`languages` per feature with `src/app` kept whole, and `ui-kit` whole, so the planner re-modules only the catalogue.

## Acceptance criteria

- [ ] AC1 — ADR 0011's route split (Decisions 1-2 and §Route folders) moves to Alternatives rejected, with the measured
      reason and a Revisit trigger; the ADR, `module-map.md` and `module-map-choices.md` A22 say `src/app` stays whole.
- [ ] AC2 — Decisions 3-4 (`_wiring` files, the worker's folder read) are kept only if still needed with `src/app` whole;
      otherwise rejected, with the reason.
- [ ] AC3 — The edge list and whitelist are re-derived for `languages` per feature with `src/app` whole; `diff_up.py`
      passes on them (and still fails on round 2's list); the chain is stated in ADR E1, the README and `run-output.txt`.
- [ ] AC4 — `p5-milestone-reorder`'s ACs carry the M4 → M3 add and the instruction that the re-module card re-derives the
      list with `measure.py -v` and passes `diff_up.py` before applying it; its stale Files to load path is fixed.
- [ ] AC5 — `ui-kit` stays whole; the ui-kit option's number is marked as having no closure proof (f1 finding 3).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/adr/0011-app-route-split.md` | the ADR to narrow |
| `projects/ebook-generator/prototypes/app-route-split/` (README, `measure.py`, `diff_up.py`) | the measurement |
| `projects/ebook-generator/board/done/p4-a22-app-route-split.f1-upstream-closure-proven.md` §Review | findings 1-5 |
| `projects/ebook-generator/architecture/module-map.md` §Files no module owns; `module-map-choices.md` A22 | the text to narrow |
| `projects/ebook-generator/board/todo/p5-milestone-reorder.md` | AC4 |

## Out of scope

- Re-moduling any card → the card `p5-milestone-reorder` AC5 seeds.
- The catalogue restructure code card → cut by that planner step.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card and prototype) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `medium`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: seeded from the coordinator's decision on f1 round 1 finding 1 (2026-12-29).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
