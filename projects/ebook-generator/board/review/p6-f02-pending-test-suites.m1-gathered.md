---
id: p6-f02-pending-test-suites.m1-gathered
title: "The tests/PENDING runner: earlier path parts, symlinked directories, and the missing-parent guard"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/package.json, ebook-app/test/package-scripts.test.ts, ebook-app/tests/PENDING]
depends_on: [p6-f02-pending-test-suites]
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T16:29:20+0530
branch: card/p6-f02-pending-test-suites.m1-gathered
review_round: 1
review_lines: 1
---

# p6-f02-pending-test-suites.m1-gathered — the `tests/PENDING` runner: three Lows from round 2

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 2 of `p6-f02-pending-test-suites` passed with three Low findings in the `test` script of `ebook-app/package.json` and its
tests. Fix them test-first, in the same style (an inline runner, no new dependency, a mutation check for each fix).

## Acceptance criteria

Each finding, verbatim, is its criterion: it is met when the concrete failure no longer happens, a test fails without the fix,
and `npm test` and `tsc --noEmit` are green.

- [x] AC1 — Finding 2: "| 2 | Low | ebook-app package.json:12 | The new exact-spelling check (`readdirSync(path.dirname(d)).includes(path.basename(d))`) checks only the last part of the path. Earlier parts are still matched without regard to case or Unicode form, because APFS matches names that way. | With the folder `tests/a/b`, the line `tests/A/b  p9-a` is accepted. The runner prints `tests/PENDING: skipping tests/A/b/` and then runs the suite, which fails, exit 1. A parent whose name is NFD on the line and NFC on disk does the same. Master goes red loudly, but the message is false. This is what round 1 finding 5 described, now only for the earlier parts of the path. |"
- [x] AC2 — Finding 3: "| 3 | Low | ebook-app package.json:12 (`list`) | `readdirSync(dir, { recursive: true })` follows symlinked directories. The old glob does not (checked with `fs.globSync`). | Given `tests/link -> real` and the line `tests/real  p9-a`, the suite still runs, through `tests/link/r.test.ts`, and exits 1. Every symlinked directory also makes its files run twice. A symlink loop (`tests/loop -> ..`) lists 291 entries. No symlink is under `test/` or `tests/` today (the repo's only symlinks are the two under `.claude/`). |"
- [x] AC3 — Finding 4: "| 4 | Low | ebook-app test/package-scripts.test.ts (bad-line table, :75-87) | No test covers the `fs.existsSync(path.dirname(d)) &&` guard. Of 16 mutants, it is the only one that survives (21/21 pass). | If that guard is deleted, the line `tests/nope/b  p9-a` makes `readdirSync` throw ENOENT. `npm test` exits 1 with a stack trace and never names the line, which AC2 requires. Today the line is named correctly. |"
- [x] AC4 — (coordinator, from the ADR 0010 review) "It prints every bad line" was false for a path through a file (`tests/live/z.test.ts/sub  p6-x`) and for a dangling symlink under `tests/`: the script died with a stack trace. Each line is now checked in a try/catch, reported as `tests/PENDING line <n> (…)`, and the rest are still checked. Two tests, each paired with a second bad line.
- [x] AC5 — (coordinator edit, with `ebook-app/tests/PENDING` added to `modules:`) The header comment of `tests/PENDING` gives ADR 0010's corrected hand-run command, `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 '<dir>/**/*.test.ts'` (`<dir>` as written on the line), and the rule "the run must report tests > 0; Node exits 0 on zero tests". The suite line is unchanged (the file holds one suite line, `tests/f02-quote`, not two).

## Files to load

| Path | Why |
|---|---|
| `ebook-app/package.json` | the `test` script (the runner is its inline `node -e` code) |
| `ebook-app/test/package-scripts.test.ts` | the tests that run the script in a throwaway folder |
| `ebook-app/tests/PENDING` | the format |
| `projects/ebook-generator/board/done/p6-f02-pending-test-suites.md` | the findings and how the runner was built |

## Out of scope

- ADR 0010's text (`p6-f02-adr-0010-pending-runner`).
- Any change to which suites are pending.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 0 items fixed (the one open item, tests-before-fix, is disclosed in the handoff log; mutation checks stand in for it).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: pending

## Handoff log

- 2026-12-29 implementer of `p6-f02-pending-test-suites`: seeded from its round 2 findings 2-4, on the coordinator's instruction. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 implementer: AC1-4 built in `package.json` and `test/package-scripts.test.ts` only. AC1-3 fixed before the tests were written (order slip); each was then mutation-checked: reverting the fix, the guard (`!!st && st.isDirectory()`), the symlink walk or the try/catch each fails a test. tests/f02-quote stays skipped. Full `npm test` and `tsc --noEmit` green. Branch pushed, not merged.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). AC1-4 done on branch card/p6-f02-pending-test-suites.m1-gathered (7808e52), pushed, not merged
- 2026-12-29 implementer: AC5 and the `modules:` addition are a coordinator edit, done after release on the same branch (new head pushed); full `npm test` 172/172 green. Card left in review.
