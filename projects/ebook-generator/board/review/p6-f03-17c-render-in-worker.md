---
id: p6-f03-17c-render-in-worker
title: "The worker renders with the real Typst and names a missing Typst or font at start-up"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/worker, ebook-app/test/worker-render.test.ts, ebook-app/test/worker-entry.test.ts, ebook-app/test/helpers/stub-typst.mjs, ebook-app/test/helpers/worker-stub-entry.ts]
depends_on: [p6-f03-05-render-screen-pdf, p6-f03-17a-worker-entry-and-dev]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-5f62ec3d
claimed_at: 2026-12-30T05:42:36+0530
branch: card/p6-f03-17c-render-in-worker
created: 2026-12-30
review_round: 1
review_lines: 1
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

So that the owner's `npm run dev` makes a real PDF, the worker built by `p6-f03-17a` builds `p6-f03-05`'s Typst
`render` adapter in the slot 17a leaves for it and exposes it on the started worker, and runs `render`'s start-up check
first: a missing Typst 0.15.1 binary or a missing course-theme font stops the worker with a message naming it, before
any job is taken. Handing that `render` to `generation` is `p6-f03-17` AC4's (`generation` does not exist yet here). Coordinator decision
(2026-12-30, owner-delegated: recommended option), from `p5-replan-milestones-a-f` round 2, finding 1.

## Why these dependencies

`p6-f03-05-render-screen-pdf` creates `render`, its Typst adapter and its start-up check (AC5).
`p6-f03-17a-worker-entry-and-dev` creates `src/worker/index.ts` with a named, unwired slot for `render` (same
module, `src/worker`). `p6-f03-17-one-attempt-in-the-worker` follows this card (also on `test/worker-entry.test.ts`) and hands the exposed
`render` to `generation`; this card needs no `p6-f03-10`.

## Acceptance criteria

- [ ] AC1 — Given the worker starts in any mode, then it builds `render` with `p6-f03-05`'s Typst adapter from its
  settings (the binary's path and the theme font folder, `p6-f03-05` AC5) in 17a's slot and exposes it on the started
  worker, as 17a exposes its AI; no fake render is reachable outside the test process: a spawned worker gets the same
  Typst adapter, pointed by those same settings at a stub binary.
- [ ] AC2 — Given start-up, when the Typst binary is missing, of another version or hash, or a course-theme font file
  is missing, then the worker stops before taking a job, with `render`'s message naming what is missing (the path, the
  version wanted, each font file); a test spawns a worker with no Typst and sees it stop at start-up naming it, and a
  test shows each other case with a temporary settings folder.
- [ ] AC3 — Given `test/helpers/stub-typst.mjs`, a tiny script that answers the version check as `typst 0.15.1` and
  writes a small PDF, then the spawns in `test/worker-entry.test.ts` (ready, second start, waits for Postgres, clean
  stop) point the Typst path and font folder settings at it and a temporary font folder and stay green on a host with
  no Typst; and a test renders a small Course book through the started worker's exposed `render` to a PDF with a page
  count (the stub's; with the real Typst and fonts present, the real one, else that run reports itself skipped with the
  reason). The stub passes the hash check only through a `startWorker` option, passed as `fetch` is today, that
  `src/worker/index.ts` hands to `render`'s check argument. The spawns run `test/helpers/worker-stub-entry.ts`, which
  starts the worker through `src/worker/index.ts`'s own exported start with the stub's hash as that option. AC2's
  no-Typst spawn runs `src/worker/index.ts` itself. No setting, file or argument the real entry reads can change the
  expected hash, and every other worker start in that file (spawned or in-process) is given the stub.
  `src/worker/index.ts` exports its `main` with an optional `startWorker` options parameter that the real entry never
  fills; `worker-stub-entry.ts` calls that `main`, so every spawn exercises the real ready line, error line, exit code
  and signal handling.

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 2 items fixed (a type error in
  `test/worker-render.test.ts` that failed `tsc` and `next build`; its real-Typst run used `t.skip()`, now the `skip:` option
  with its reason, as `test/render.test.ts`).
- Branch `card/p6-f03-17c-render-in-worker` (pushed), 4 commits on `origin/master` 2088475: tests first (d2add61), then `src/`.
- Failing first: at d2add61 the suites fail on `main` not exported; with only `main` exported (scratch copy, not committed),
  `test/worker-render.test.ts` fails on behaviour: 4 of 4 (`the worker kept running` x3, `worker.render is not a function`).
- `npm test`: 646 tests, 637 pass, 0 fail, 9 skipped (the real-Typst runs: this host's RENDER_TYPST_PATH and
  RENDER_FONT_DIR are unset). `npx tsc --noEmit`: exit 0. `npm run build`: exit 0. Run one at a time.
- `pre-review.sh`:
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f03-17c-render-in-worker: all checks passed
  ```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f1-render-in-worker`): seeded for
  milestone A by the coordinator's decision. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f1-render-in-worker` round 1; coordinator decision, owner-delegated: recommended option): AC1 exposes `render` on the started worker instead of handing it to `generation` (that is `p6-f03-17` AC4); spawned tests use a stub Typst under `test/helpers/` through the owner's own settings; `modules:` adds `test/worker-entry.test.ts` and the stub; AC2 adds a no-Typst spawn test (round 1, findings 1-3).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f1-render-in-worker.f1-hash-seam`; coordinator decision, owner-delegated: recommended option, the round 2 reviewer's wording): `modules:` adds `test/helpers/worker-stub-entry.ts`; AC3's last sentence now names the `startWorker` hash option, the test-only entry, and every worker start in `worker-entry.test.ts` (round 2, findings 1-2).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f1-render-in-worker.f1-hash-seam` round 1 Medium 1; coordinator decision, owner-delegated: recorded exception to rule 6): AC3 adds that the stub entry calls the exported `main`, so the spawns test the real ready line, error line, exit code and signal handling.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (implementer): built. `startWorker` reads settings, then runs
  `render.checkEngine` before the database is opened, builds `createRender({engine, inTx: db.inTx})` and exposes it as
  `worker.render`; `main(options?)` exported, the real entry passes none; `StartOptions.engineSha256` is the only way to
  another hash. Tests: `test/worker-render.test.ts` (AC1-AC3), `test/worker-entry.test.ts` (every start on the stub; AC2's
  no-Typst spawn on the real entry, the database left empty). Note for `p6-f03-12` (not this card's module):
  `tests/f03-generation/startup.test.ts` (pending) spawns the real entry with no RENDER_* settings, so once un-pended its
  AC5/AC6 start will stop at the render check; it needs `test/helpers/worker-stub-entry.ts` and the stub settings. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to review/ (round 1). implementation complete; full suite, tsc, build green; pre-review OK
