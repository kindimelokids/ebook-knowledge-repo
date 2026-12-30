---
id: p6-f02-pending-test-suites.m2-gathered
title: "The tests/PENDING runner: four Lows from round 1 of m1-gathered"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: Low
modules: [ebook-app/package.json, ebook-app/test/package-scripts.test.ts]
depends_on: [p6-f02-pending-test-suites.m1-gathered, p6-f03-17-one-attempt-in-the-worker]
milestone: side
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-f4b27b02
claimed_at: 2026-12-30T15:21:26+0530
branch: card/p6-f02-pending-test-suites.m2-gathered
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: pending

## Handoff log

- 2026-12-29 implementer of `p6-f02-pending-test-suites.m1-gathered`: seeded from its round 1 findings 1-4, on the coordinator's instruction. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `depends_on` adds `p6-f03-17-one-attempt-in-the-worker`, the A card on `ebook-app/package.json` and `test/package-scripts.test.ts`, so this hardening runs after it (collision check, `plans/milestones.md` §A). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-f4b27b02: claimed.
