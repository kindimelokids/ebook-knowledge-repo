---
id: p6-f02-migrations-path-bundles.m1-gathered
title: "instrumentation.ts: update the register comment about the bundler and the migrations path"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/instrumentation.ts]
depends_on: [p6-f02-migrations-path-bundles, p6-f03-17-one-attempt-in-the-worker]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-b1f31906
claimed_at: 2026-12-30T15:14:25+0530
branch: card/p6-f02-migrations-path-bundles.m1-gathered
created: 2026-12-29
milestone: side
review_round: 1
review_lines: 1
---

# p6-f02-migrations-path-bundles.m1-gathered — instrumentation.ts: update the register comment

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f02-migrations-path-bundles` round 1 (PASS), finding 1 (Low), verbatim on its done card.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Low): the comment on `register` (about lines 91-94) no longer says the bundler cannot follow
  `new URL('./migrations', import.meta.url)` in metering, catalog and content-policy, since they no longer use it. It keeps
  the true reason: a bundled copy would have its own `db`. Comment only; no behaviour change.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/instrumentation.ts` | the comment |
| `board/done/p6-f02-migrations-path-bundles.md` | §Review finding 1 |

## Out of scope

- The edge-runtime warnings on `instrumentation.ts`, unless this card is the next to hold it and the planner says so.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s Implementation card checklist on 2026-12-30, 0 items fixed (comment-only diff, one declared module, no dead code or dependency; no test-first possible, see pre-review (c) below).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `src/instrumentation.ts` `register` doc comment (commit 14a7f9f, +2/-4, comment only): the `new URL('./migrations', import.meta.url)` bundler reason is gone; the true reason (a bundled copy would hold its own `db`) and the "nothing here is relied on from a route" line stay. `grep new URL src` finds none in metering, catalog or content-policy. No code line changed. | Yes |

- Branch `card/p6-f02-migrations-path-bundles.m1-gathered`, head 14a7f9f, cut from origin/master c969741 (no fast-forward needed).
- `npm test`: 887 tests, 764 pass, 103 skipped (env), 18 fail, 2 cancelled in the full run on a machine at load average 600-900 (timeouts: dev-server start 120 s, test-app starts, SIGINT/SIGTERM timing). All 18 failures were in test/agents-md-untouched, orders-not-offered-yet, orders-topic-refusal, pg-shared, render, worker-entry. Re-run of those six files alone: 115 tests, 96 pass, 0 fail, 0 cancelled, 19 skipped. A comment edit cannot change them.
- `tsc --noEmit`: exit 0. `npm run build`: exit 0, 0 "Can't resolve".
- `pre-review.sh`: PASS (a), (b), (d), (e). FAIL (c) "no tests-only commit before the src commit": expected, the card is a comment-only change with no behaviour to test; there is no test to write first.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| - | - | - | No Critical, High, Medium or Low findings. | - |

Notes:
- AC1 is met, and the new comment is true. Metering (`index.ts:8`), catalog (`index.ts:31`) and content-policy (`index.ts:20`) all find their migrations with `join(dirname(fileURLToPath(import.meta.url)), 'migrations')`. `grep "new URL("` finds no use in those three modules. The only `new URL('./migrations', ...)` text left in `src` is in "Not ..." comments in library, billing, jobs/pg-boss and orders. The comment keeps the true reason, that a bundled copy would have its own `db`.
- `git diff c969741 14a7f9f` changes only `src/instrumentation.ts`: +2/-4, and every changed line is inside the `register` doc comment. No code line changed. The one module matches the card's declared module.
- `pre-review.sh` check (c) failing is acceptable. A comment-only change has no behaviour to test, so a tests-only commit before it cannot exist. The card records this under Pre-flight.
- `npx tsc --noEmit` with the AI keys emptied exited 0.
- I did not run tests or the build, as instructed. I rely on the card's own reported results for them, and a comment edit cannot affect them.
````
- Round 2:
- Closure: Passed; merged at 4615e81.

## Handoff log

- 2026-12-29 implementer: filed from `p6-f02-migrations-path-bundles` round 1 finding 1.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `depends_on` adds `p6-f03-17-one-attempt-in-the-worker`, the A card on `src/instrumentation.ts`, so this hardening runs after it (collision check, `plans/milestones.md` §A). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-b1f31906: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b1f31906: released to review/ (round 1). 
- 2026-12-30 coordinator: narrow merge suite (comment-only change; host load). Merged with `npx tsc --noEmit` only, exit 0.
- 2026-12-30 s-Prashants-MacBook-Pro-b1f31906: released to done/. round 1 PASS
