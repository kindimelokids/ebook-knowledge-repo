---
id: p6-f03-17c-render-in-worker.m1-gathered
title: "Worker render follow-ups: a test fixes the render check before the Postgres wait, and one tells the Typst adapter from a hand-written render"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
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
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/worker-render.test.ts (AC1 17c.m1 test, `Date.now() - started < 15_000`) | The 15 s bound sits inside startRefused's own 30 s "kept running" bound, so it catches nothing the 30 s bound misses, and it can flake on a loaded host. The 120 s wait mutant already fails at 30 s. | On a host so loaded that spawn, start-up and the `tables()` query take over 15 s, the correct worker fails this test. It passed here at 26.6 s total test time, at a load average of about 550. |

Notes:
- Scope: a test-only diff, `test/worker-render.test.ts` (+60/-1). It stays inside the card's `modules:`. `src/` and `stub-typst.mjs` are untouched. I read both new tests against AC1 and AC2 and graded them independently.
- Trial merge of 9e70f18 onto origin/master c969741 (the branch's own base, so the merge was clean). `tsc --noEmit` printed nothing and exited 0.
- `test/worker-render.test.ts` plus `test/worker-entry.test.ts`: the two new tests passed in an isolated run (`--test-name-pattern='17c.m1'`, 2 of 2, 65 s).
- The combined run took 14.5 minutes at a load average of 550 to 950 (the machine is swamped). `worker-entry.test.ts` failed there, 7 tests: "The shared test Postgres did not come up", plus timeouts in tests that wait on Postgres and the dev runner. This card does not touch that file, and the failures are start-up timeouts from load, not assertion failures about this card's behaviour. I did not re-run them on clean master.
- I could not see worker-render's other tests in the combined run, because the output was cut to a tail. They were already in the branch before this card, and the author reports 786 pass, 0 fail.
- Mutants I re-ran myself on the trial merge, then reverted:
  - M6' (`checkEngine` and `createRender` moved after `databaseUrl`'s wait): the AC1 test fails with "the worker kept running".
  - M10 (the started worker returns a hand-written render, not the Typst adapter): the AC2 test fails with "the binary at RENDER_TYPST_PATH was never run: render is not the Typst adapter".
  - Both mutants pass on the unmutated code, so each test does assert what it is named for.
- Not applicable: test-first evidence. The card says the code was already correct, and the mutants stand in for failing-first.
- All my worktrees are removed. Only my output logs remain in the scratchpad folder `/private/tmp/claude-501/s/911132847170/scratchpad/17c-r1`.
````

- Closure: VERDICT: PASS. The Low (finding 1) is folded here as a recorded exception to rule 6, by the coordinator's instruction, because it is a one-line flake fix: the 15 s bound is dropped and startRefused's 30 s bound kept (branch head e6ef13f). Machine load average 500+, so the full suite was not re-run: `tsc --noEmit` (exit 0) and `--test-name-pattern='17c.m1'` on `test/worker-render.test.ts` with the AI keys emptied (2 of 2 pass); the merge's suite is the same two commands.
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: seeded from `p6-f03-17c-render-in-worker` round 1, Lows 2 and 3, by the
  coordinator's instruction. Not claimed.
- 2026-12-30 coordinator: depends_on gains p6-f03-17-one-attempt-in-the-worker, so this side card cannot hold src/worker ahead of milestone A step 4 (raised by p5-author-name-on-the-book).
- 2026-12-30 s-Prashants-MacBook-Pro-f577650c: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-f577650c: released to done/. round 1 PASS; Low folded
