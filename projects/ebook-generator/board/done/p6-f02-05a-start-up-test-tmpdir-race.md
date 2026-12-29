---
id: p6-f02-05a-start-up-test-tmpdir-race
title: "The start-up database test's temporary-folder check compares only the folders its own run created"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/start-up-database-app.test.ts]
depends_on: []
milestone: M1
repo: ebook-app
severity: Medium
source: closure of p6-f04-01-dated-disclaimer-wording.m2-gathered, 2026-12-29 (reviewer note and coordinator)
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-29T23:42:11+0530
branch: card/p6-f02-05a-start-up-test-tmpdir-race
review_round: 1
review_lines: 1
---

# p6-f02-05a-start-up-test-tmpdir-race — the AC4 "left its temporary folder" check ignores other sessions' folders

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`test/start-up-database-app.test.ts` AC4 lists every `ebook-app-pg-*` folder in the shared temporary directory before and after the app run and requires the two lists to be equal. Another session's start-up creating or removing such a folder in between fails it: the trial merge of `p6-f04-01-dated-disclaimer-wording.m2-gathered` failed there (alone it passed 4/4). Models: implementer Sonnet 5.5 at `medium`, reviewer `reviewer-code` Opus 5.5 at `medium`.

## Acceptance criteria

- [ ] AC1 — The AC4 "left its temporary folder" check (`test/start-up-database-app.test.ts:55`) compares only folders that this test run created, not the whole shared temporary directory. Done when it fails if the app that did not start leaves its own folder, and passes while another session's `ebook-app-pg-*` folders appear and disappear. Prove it by running another session's start-up alongside (for example `startApp()` in a second process, started and stopped during the test's run) and the test passing; and by a mutant that leaves the app's own folder behind making it fail.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/test/start-up-database-app.test.ts` | the file to change, AC4 at line 55 |
| `ebook-app/test/helpers/server.ts` | where `startApp` makes the `ebook-app-pg-` folder (read only) |

## Out of scope

- Any file but `test/start-up-database-app.test.ts`, `startApp`'s naming included.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.
- Tests first: commit 1 adds a test where a foreign `ebook-app-pg-*` folder appears during the refused start-up; it failed on the old check (actual `['ebook-app-pg-foreign-<pid>']`, expected `[]`). Commit 2 runs the attempt with `TMPDIR` set to a folder only that call uses and checks that folder is empty.
- Mutant: `startApp` no longer removing its folder makes the AC4 tests fail ("the app that did not start left its temporary folder"); reverted.
- `npm test` 288/288, `tsc --noEmit` 0, `npm run build` ok, one at a time. The fixed file run 10 times in a row, 5/5 each, while a second `npm test` ran on a copy (its only failure was the copy having no `.git`).
- pre-review.sh: `OK pre-review p6-f02-05a-start-up-test-tmpdir-race: all checks passed` (a-e PASS).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `test/start-up-database-app.test.ts` `assertRefusedAndClean` (the `readdirSync(own)` check) | The test never confirms that the app's folder was actually made inside `own`. It only works because `startApp` (`test/helpers/server.ts:28`) calls `tmpdir()` at the moment it runs. | I checked it with a mutant. I made `startApp` keep its folder after a refused start, and also made it read `tmpdir()` once when the file loads, before the test sets `TMPDIR`. Both AC4 tests then **pass** even though the folder is left behind: two empty `ebook-app-pg-*` folders stayed in the shared temp folder (I deleted them). So a later refactor of the helper would quietly make AC4 check nothing. Today it is not a failure: the helper does read `TMPDIR` each time it runs. Follow-up card. |
| 2 | Low | `test/start-up-database-app.test.ts:86` (`p6-f02-05a AC1`) | The card's AC asks for a test where other folders "appear and disappear", proven by a real `startApp` in a second process. The test only creates a folder with `mkdirSync`, and never removes one or runs a second `startApp` while the check runs. | Nothing fails because of it: with the check limited to the run's own folder, a folder disappearing is just as irrelevant as one appearing. My concurrency run below also covers the real case with live start-ups. Follow-up card. |

Notes: Scope 7533b8d (test-first) then 1ee8db2 (fix); only the declared file changed, no new dependency. AC4 guarantee: the app's folder is created at <own>/ebook-app-pg-*, and child processes report os.tmpdir() = <own>. The author's mutant (settle() not removing the folder) fails both AC4 tests, so it is killed. Concurrency: the fixed file ran 10 times while a full npm test ran back to back in a second worktree; 10/10 runs passed 5/5, and both concurrent suites passed (389 tests, 388 pass, 1 skip). Trial merge onto 5fb0163: npm test 389 (388 pass, 0 fail, 1 skip), tsc 0, build 0; merge aborted. The "LOCAL_PG_PORT with another folder's data" failures are this same test on master, without the fix. Nothing in test/ or tests/ lists the machine-wide temp folder any more.
````

- Closure: Passed round 1; findings 1 and 2 to `.m1-gathered`; merged at b527063.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9 (implementer): seeded at the closure of `p6-f04-01-dated-disclaimer-wording.m2-gathered` (the flake its reviewer's trial merge and merge-card hit). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9 (implementer): built; only `test/start-up-database-app.test.ts` changed. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 1). fixed; temp-folder check scoped to the run's own TMPDIR folder
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: round 1 PASS; merged at b527063; closed.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: released to done/. Passed: round 1 VERDICT: PASS
