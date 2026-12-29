---
id: p6-f03-17c-render-in-worker
title: "The worker renders with the real Typst and names a missing Typst or font at start-up"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/worker, ebook-app/test/worker-render.test.ts]
depends_on: [p6-f03-05-render-screen-pdf, p6-f03-17a-worker-entry-and-dev]
milestone: A
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-30
---

# p6-f03-17c-render-in-worker — The worker renders with Typst, and refuses to start without it

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

So that the owner's `npm run dev` makes a real PDF, the worker built by `p6-f03-17a` gets `p6-f03-05`'s real Typst
`render` in the slot 17a leaves for it, and runs `render`'s start-up check first: a missing Typst 0.15.1 binary or a
missing course-theme font stops the worker with a message naming it, before any job is taken. Coordinator decision
(2026-12-30, owner-delegated: recommended option), from `p5-replan-milestones-a-f` round 2, finding 1.

## Why these dependencies

`p6-f03-05-render-screen-pdf` creates `render`, its Typst adapter and its start-up check (AC5).
`p6-f03-17a-worker-entry-and-dev` creates `src/worker/index.ts` with a named, unwired slot for `render` (same
module, `src/worker`). `p6-f03-17-one-attempt-in-the-worker` follows this card, so its worker runs on the real render.

## Acceptance criteria

- [ ] AC1 — Given the worker starts in any mode, then it builds `render` with the Typst adapter from its settings (the
  binary's path and the theme font folder, `p6-f03-05` AC5) in 17a's slot, and `generation` receives that `render`;
  no fake render is reachable outside the test runner.
- [ ] AC2 — Given start-up, when the Typst binary is missing, of another version or hash, or a course-theme font file
  is missing, then the worker stops before taking a job, with `render`'s message naming what is missing (the path, the
  version wanted, each font file); a test shows each case with a temporary settings folder.
- [ ] AC3 — Given Typst and the fonts present (the test reports itself skipped, with the reason, on a host without
  them), then the started worker renders a small Course book through the real adapter to a PDF with a page count.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/board/done/p6-f03-05-render-screen-pdf.md` §Acceptance criteria | the check and the adapter |
| `projects/ebook-generator/board/done/p6-f03-17a-worker-entry-and-dev.md` §Acceptance criteria | the slot |
| `projects/ebook-generator/plans/milestones.md` §A My first book, locally | the owner's Typst and font step |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision | Decisions 1, 3, 8 |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `app`, `render`), §Files no module owns | the worker entry; test files |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9 | finding 4: `render`'s adapter wired into the worker |

## Out of scope

- `blob-store` and every other adapter → `p6-f03-17a` (AC2), `p6-f03-worker-adapters` (C). The web process renders
  nothing.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f1-render-in-worker`): seeded for
  milestone A by the coordinator's decision. Not claimed.
