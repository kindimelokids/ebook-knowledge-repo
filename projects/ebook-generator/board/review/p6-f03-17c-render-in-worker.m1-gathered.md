---
id: p6-f03-17c-render-in-worker.m1-gathered
title: "Worker render follow-ups: a test fixes the render check before the Postgres wait, and one tells the Typst adapter from a hand-written render"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/worker, ebook-app/test/worker-render.test.ts, ebook-app/test/worker-entry.test.ts]
depends_on: [p6-f03-17c-render-in-worker, p6-f03-17-one-attempt-in-the-worker]
milestone: side
repo: ebook-app
severity: Low
source: review of p6-f03-17c-render-in-worker round 1, 2026-12-30, findings 2 and 3
claimed_by: s-Prashants-MacBook-Pro-f577650c
claimed_at: 2026-12-30T14:36:04+0530
branch: card/p6-f03-17c-render-in-worker.m1-gathered
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f03-17c-render-in-worker.m1-gathered — Worker render follow-ups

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

Source: review of `p6-f03-17c-render-in-worker` round 1, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 high), Lows 2 and 3,
copied word for word below (`review-loop.md` §Follow-up cards). Its Medium 1 is a coordinator decision on
`p6-f03-12-attempts-to-the-callers-policy`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Low | `src/worker/index.ts:53-55` | No test fixes the order of the render check and `databaseUrl`'s wait for Postgres. Mutant M6' moved the check after the wait (still before `db.connect`) and every test passed. | A local `npm run dev` with no Typst, where the web never brings its Postgres up: the owner gets the `LOCAL_PG_PORT ... npm run dev` refusal after the 120 s wait, instead of the Typst message at once. |
| 3 | Low | `test/worker-render.test.ts` (AC1, AC3 stub test) | The stub run cannot tell the Typst adapter from a hand-written render that returns a 2-page PDF and meters (mutant M10 survived). No failure scenario identified: `createRender` only accepts an engine that passed the check, so a fake engine cannot be built that way. | None realistic. |

## Why these dependencies

`p6-f03-17c-render-in-worker` wires the check and `render` into `src/worker/index.ts` and writes both test files this card
extends.

## Acceptance criteria

- [x] AC1 — Low 2: a test fails if the render start-up check runs after `databaseUrl`'s wait: a worker in local mode with no
  Typst and no Postgres on `LOCAL_PG_PORT` stops at once with the render message, not after the wait (mutant M6').
- [x] AC2 — Low 3: a test fails if the started worker's `render` is not the Typst adapter at the binary its settings name
  (mutant M10), e.g. the stub records each call it answers and the test sees `compile` and `eval` run by the stub at
  `RENDER_TYPST_PATH` with the theme font folder.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f03-17c-render-in-worker.md` §Acceptance criteria, §Review | the wiring and the findings |
| `ebook-app/src/worker/index.ts` | the start-up order |
| `ebook-app/test/worker-render.test.ts`, `ebook-app/test/worker-entry.test.ts`, `ebook-app/test/helpers/stub-typst.mjs` | the tests to extend, the stub |

## Out of scope

- Any change to `render`'s check or adapter; handing `render` to `generation` (`p6-f03-17`).
- `test/helpers/stub-typst.mjs` is not in `modules:`; if AC2 needs the stub to record its calls, stop and have the planner add it.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 1 item fixed (the AC2 test's failure message when the binary is never run).

Branch `card/p6-f03-17c-render-in-worker.m1-gathered` (tests only: `ebook-app/test/worker-render.test.ts`; no `src/` change, `stub-typst.mjs` untouched).
`npm test`: 889 tests, 786 pass, 0 fail, 103 skipped (the skips are existing; none added). `tsc --noEmit`: clean. `npm run build` not run: no app code touched.
`pre-review.sh`: all five checks PASS.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `test/worker-render.test.ts` test "AC1 (17c.m1 Low 2)": local worker, no DATABASE_URL, a port nothing listens on, no Typst; refuses with the Typst message in under 15 s and never mentions LOCAL_PG_PORT. Mutant M6' (render check moved after `databaseUrl`'s wait) run by hand: this test fails (worker still running at the 30 s bound), all else passes; reverted | yes |
| AC2 | same file, test "AC2 (17c.m1 Low 3)": a copy of the stub that logs its arguments is the worker's RENDER_TYPST_PATH (its own sha256 passed as `engineSha256`); after `worker.render` the log holds `compile` and `eval`, each with `--font-path <the theme font folder>`. Mutant M10 (a hand-written render that never runs Typst) run by hand: this test fails; reverted | yes |

AC2 needed no change to `test/helpers/stub-typst.mjs`: the test writes its own recording copy of the stub in a temp folder. Note: the start-up check only hashes the binary and does not run `--version`, so the log first shows the `compile` call.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: seeded from `p6-f03-17c-render-in-worker` round 1, Lows 2 and 3, by the
  coordinator's instruction. Not claimed.
- 2026-12-30 coordinator: depends_on gains p6-f03-17-one-attempt-in-the-worker, so this side card cannot hold src/worker ahead of milestone A step 4 (raised by p5-author-name-on-the-book).
- 2026-12-30 s-Prashants-MacBook-Pro-f577650c: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 1). 
