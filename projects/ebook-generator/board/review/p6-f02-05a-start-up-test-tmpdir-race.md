---
id: p6-f02-05a-start-up-test-tmpdir-race
title: "The start-up database test's temporary-folder check compares only the folders its own run created"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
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
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9 (implementer): seeded at the closure of `p6-f04-01-dated-disclaimer-wording.m2-gathered` (the flake its reviewer's trial merge and merge-card hit). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9 (implementer): built; only `test/start-up-database-app.test.ts` changed. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 1). fixed; temp-folder check scoped to the run's own TMPDIR folder
