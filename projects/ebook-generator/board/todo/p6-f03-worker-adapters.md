---
id: p6-f03-worker-adapters
title: "The worker process wires render's Typst adapter and blob-store's local-folder adapter"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/worker, ebook-app/test/worker-adapters.test.ts]
depends_on: [p6-f02-11-pay-accepts-order, p6-f03-02-first-version-in-library, p6-f03-05-render-screen-pdf]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f03-worker-adapters: Worker wiring of render and blob-store adapters

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

This card closes f03 §p5-02 round 1 finding 4 (worker wiring) and `p6-f02-recut-05` round 2 finding 7, which are carried in
`specs/features/known-issues-f02.md`. No card wired `render`'s Typst adapter and `blob-store`'s local-folder adapter into
the worker process. Coordinator decision 2026-12-29, owner-delegated: recommended option.

## Acceptance criteria

- [ ] AC1. The worker entry that `p6-f02-11` creates builds `render` with its Typst adapter and `blob-store` with its
  local-folder adapter, as the module map's rows for those modules say. A job the worker runs can render a PDF and store
  it. A test starts the worker entry and runs one render-and-store job against the fakes or the local adapters, with no
  paid call.
- [ ] AC2. The worker entry is `ebook-app/src/worker/index.ts` (map row `app`), which `p6-f02-11` creates; this card's
  wiring is there, and `modules:` holds `ebook-app/src/worker`.

## Files to load

| File | Why |
|---|---|
| `architecture/module-map.md` | rows `render`, `blob-store`, `jobs`; the worker entry |
| the worker entry from `p6-f02-11` | the place to wire |

## Out of scope

- New render or storage behaviour.

## Pre-flight

- [ ] Walked `factory/agents/reviewer-code.md`'s checklist, with an AC-to-evidence table.

## Review

- Round 1:
- Round 2:

## Handoff log

- 2026-12-29 coordinator: seeded from `p6-f02-recut-05` round 2 finding 7. Added to `p6-f03-16-*`'s `depends_on`.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/worker-adapters.test.ts`. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-generation-interface-decisions`, coordinator decision D1 of 2026-12-30, owner-delegated; `p6-f03-08` round 1 finding 4): AC2 no longer waits to learn the path: the worker entry is `src/worker/index.ts`, already this card's `modules:` entry.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: C`. `p6-f03-17a-worker-entry-and-dev` (A) creates the worker entry with `blob-store`'s local-folder adapter (its AC2), and `p6-f03-17c-render-in-worker` (A) wires `render`'s Typst adapter into it (corrected 2026-12-30, `p5-replan-milestones-a-f.f1-render-in-worker`), the wiring AC1 asks for; this card checks it against AC1-AC2 and adds what is missing. No criterion changed.
