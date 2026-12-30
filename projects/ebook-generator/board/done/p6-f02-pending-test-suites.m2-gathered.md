---
id: p6-f02-pending-test-suites.m2-gathered
title: "The tests/PENDING runner: four Lows from round 1 of m1-gathered"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
severity: Low
modules: [ebook-app/package.json, ebook-app/test/package-scripts.test.ts]
depends_on: [p6-f02-pending-test-suites.m1-gathered, p6-f03-17-one-attempt-in-the-worker]
milestone: side
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-f4b27b02
claimed_at: 2026-12-30T15:21:26+0530
branch: card/p6-f02-pending-test-suites.m2-gathered
review_round: 1
review_lines: 1
---

# p6-f02-pending-test-suites.m2-gathered — the `tests/PENDING` runner: four Lows from round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p6-f02-pending-test-suites.m1-gathered` passed with four Low findings in the `test` script of `ebook-app/package.json` and its
tests. Fix them test-first (see its verdict, in `board/done/`), in the same style: an inline runner, no new dependency.

## Acceptance criteria

Findings 1, 3 and 4 are verbatim; finding 2's criterion is the one the coordinator set.

- [ ] AC1 — Finding 1: "| 1 | Low | card handoff log (implementer, 2026-12-29), against ebook-app package.json:12 (`exact`) | The test-order slip: commit 7808e52 adds the AC1-4 code and its tests together, so git history cannot show the tests failing first. [...] One claim is false: removing the guard `!!st && st.isDirectory()` fails no test (28/28 pass), and neither does removing half of it. The try/catch catches ENOENT/ENOTDIR first, and `every` stops at the first missing part. The guard is now redundant, and the log overstates its coverage. | No runtime failure. A later reader who trusts the log takes the guard as tested, but deleting it changes nothing that is observed. |" Either remove the redundant guard or add a test that fails without it.
- [ ] AC2 — Finding 2: a line naming a symlinked directory, or a path through one, is refused and named as `tests/PENDING line <n> (...)`. (Today `tests/link -> real` with the line `tests/link  p9-x` prints `skipping tests/link/` and then runs `tests/real/r.test.ts`; `tests/loop -> ..` is accepted although it is the repo root.)
- [ ] AC3 — Finding 3: "| 3 | Low | ebook-app test/package-scripts.test.ts (walk tests) | No test pins that a symlinked `*.test.ts` file still runs. The old glob runs one and so does the new walk | Mutant: add `e.isFile() &&` to the walk's file branch. 28/28 still pass, and a symlinked test file would silently stop running. |"
- [ ] AC4 — Finding 4: "| 4 | Low | ebook-app test/package-scripts.test.ts:84 | AC3 has no test named after it. Its row sits in the parent card's `AC2:` bad-line table ("a directory whose parent does not exist"). The new symlink test is also labelled `AC2:`, which is this card's AC2 and not the parent's. | A reader looking for this card's AC3 finds no `AC3` test, and the two `AC2` labels mean different criteria. Naming only. |"

## Files to load

| Path | Why |
|---|---|
| `ebook-app/package.json` | the `test` script (the runner is its inline `node -e` code) |
| `ebook-app/test/package-scripts.test.ts` | the tests that run the script in a throwaway folder |
| `ebook-app/tests/PENDING` | the format |
| `projects/ebook-generator/board/done/p6-f02-pending-test-suites.m1-gathered.md` | the round 1 verdict |

## Out of scope

- ADR 0010's text; any change to which suites are pending.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation kind) on 2026-12-30, 0 items fixed.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | The guard `!!st && st.isDirectory()` is removed from `exact` in `ebook-app/package.json` (the `readdirSync` of a missing or non-directory parent throws ENOENT/ENOTDIR, which `isDir` catches). No test is added for it: the finding allowed removal, and the bad-line rows (`tests/nope/b`, `tests/live/l.test.ts/b`) still pass without it. `pre-review.sh` (a)-(e) PASS | Met |
| AC2 | `exact` now refuses a part that `lstatSync` says is a symlink. Tests `m2 AC2: npm test refuses ...` (`test/package-scripts.test.ts`): `tests/link  p9-card-one`, `tests/link/sub  ...`, `tests/loop  ...` (loop -> ..) each exit non-zero, name `tests/PENDING line 1 (<line>)`, print no `skipping`, and run no suite. All three failed on commit 506015f (3 fail, 30 pass of 33) and pass on ef06061 (33/33). Mutant: delete the `lstatSync` check, 3 of 3 fail | Met |
| AC3 | Test `m2 AC3: npm test runs a test file that is a symlink, under test/ and under tests/` (a symlinked `*.test.ts` in each place runs). It passes on the old code (it pins what already works). Mutant: add `e.isFile() &&` to the walk's file branch, the test fails (0 pass, 1 fail) | Met |
| AC4 | The parent card's AC3 row moved out of the `AC2:` bad-line table into its own test `m1 AC3: ...`, which also asserts no stack trace. The symlink test relabelled `m1 AC2:`. New tests are `m2 AC2:` and `m2 AC3:`. `grep -n "m1 AC\|m2 AC" test/package-scripts.test.ts` | Met |

Runs (worktree `ebook-app-wt/knowledge-repo-p4-27/p6-f02-pending-test-suites.m2-gathered`, branch head ef06061):
- `test/package-scripts.test.ts` alone: 33 tests, 33 pass (was 29: 3 new `m2 AC2` and 1 `m2 AC3`; the `m1 AC3` row became a test of its own, so the count is unchanged by it).
- `tsc --noEmit`: clean. `npm run build` not run: no app code changed, only the `test` script and its test.
- Full `npm test` (the machine ran about 15 agents in parallel): 891 tests, 763 pass, 24 fail, 1 cancelled, 103 skipped. The 24 failures are in `orders-local-make`, `orders-topic-refusal`, `order-form-app`, the Postgres helper's signal tests, the Typst page-count test and the dev-runner SIGTERM test. Their first error is "The local Postgres did not start ... on LOCAL_PG_PORT" or a headless Chrome that did not answer in 30 s. None reads the `test` script or `tests/PENDING`, and this card's diff touches neither. Not re-run on master.
- `pre-review.sh`: PASS (a) every changed file is under a declared module; PASS (b) no relative new URL; PASS (c) no commit touches src/; PASS (d) no .only/.skip/TODO/FIXME; PASS (e) tree clean. OK.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| – | – | – | No Critical, High, Medium or Low findings. | – |

Notes:
- Scope: package.json `test` script (`exact`) and `test/package-scripts.test.ts`; the diff c969741..ef06061 touches only those two declared files. Test-first order holds (506015f tests, ef06061 code).
- `npx tsc --noEmit` clean. `test/package-scripts.test.ts` 33 of 33.
- The `lstatSync` mutant gives 30 pass, 3 fail: the three `m2 AC2` symlink tests catch it.
- AC1: with the guard gone, `isDir`'s try/catch turns ENOENT/ENOTDIR into a named bad line with no stack trace.
- Real master lines: all three `tests/PENDING` lines parse and `npm test` still skips them.
- AC3 and AC4 met. Full suite not run; no other test file reads the `test` script or `tests/PENDING`.
````

Closure: Passed. No findings; merged at f96ba0a

## Handoff log

- 2026-12-29 implementer of `p6-f02-pending-test-suites.m1-gathered`: seeded from its round 1 findings 1-4, on the coordinator's instruction. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `depends_on` adds `p6-f03-17-one-attempt-in-the-worker`, the A card on `ebook-app/package.json` and `test/package-scripts.test.ts`, so this hardening runs after it (collision check, `plans/milestones.md` §A). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-f4b27b02: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f4b27b02: released to review/ (round 1). AC1-4 done on branch card/p6-f02-pending-test-suites.m2-gathered (ef06061), pushed, not merged
- 2026-12-30 coordinator: merged with a narrow suite (`npx tsc --noEmit` and `test/package-scripts.test.ts`, 33/33) instead of the full `npm test`, under host load. "coordinator 2026-12-30: narrow merge suite under host load".
- 2026-12-30 s-Prashants-MacBook-Pro-f4b27b02: released to done/. round 1 PASS
