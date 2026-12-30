---
id: p6-f02-05a-start-up-test-tmpdir-race.m1-gathered
title: "The start-up test's temporary-folder check proves the app's folder is inside the run's own folder, and a second start-up runs beside it"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/start-up-database-app.test.ts, ebook-app/test/helpers/server.ts]
depends_on: [p6-f02-05a-start-up-test-tmpdir-race]
milestone: side
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-4979b207
claimed_at: 2026-12-30T15:15:33+0530
branch: card/p6-f02-05a-start-up-test-tmpdir-race.m1-gathered
review_round: 1
review_lines: 1
---

# p6-f02-05a-start-up-test-tmpdir-race.m1-gathered — findings gathered from round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: findings 1 (Medium) and 2 (Low) of `p6-f02-05a-start-up-test-tmpdir-race` round 1 (PASS), verbatim from that card's §Review. Models: implementer Sonnet 5.5 at `medium`, reviewer `reviewer-code` Opus 5.5 at `medium`.

## Acceptance criteria

- [ ] AC1 — Medium 1: `test/start-up-database-app.test.ts` `assertRefusedAndClean` (the `readdirSync(own)` check). The test never confirms that the app's folder was actually made inside `own`. It only works because `startApp` (`test/helpers/server.ts:28`) calls `tmpdir()` at the moment it runs. Concrete failure: "I checked it with a mutant. I made `startApp` keep its folder after a refused start, and also made it read `tmpdir()` once when the file loads, before the test sets `TMPDIR`. Both AC4 tests then **pass** even though the folder is left behind: two empty `ebook-app-pg-*` folders stayed in the shared temp folder (I deleted them). So a later refactor of the helper would quietly make AC4 check nothing. Today it is not a failure: the helper does read `TMPDIR` each time it runs."
- [ ] AC2 — Low 2: `test/start-up-database-app.test.ts:86` (`p6-f02-05a AC1`). The card's AC asks for a test where other folders "appear and disappear", proven by a real `startApp` in a second process. The test only creates a folder with `mkdirSync`, and never removes one or runs a second `startApp` while the check runs. Concrete failure: "Nothing fails because of it: with the check limited to the run's own folder, a folder disappearing is just as irrelevant as one appearing. My concurrency run below also covers the real case with live start-ups."

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/*/p6-f02-05a-start-up-test-tmpdir-race.md` §Review | the verdict these rows come from |
| `ebook-app/test/start-up-database-app.test.ts`, `ebook-app/test/helpers/server.ts` | the files to change |

## Out of scope

- Any file but the two in `modules:`.
- Any real SIGKILL of a Postgres, and `ipcrm`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation kind: a test-only change) on 2026-12-30, 0 items fixed.

| AC | Evidence | Met? |
|---|---|---|
| AC1 (Medium 1) | `test/start-up-database-app.test.ts:71-82`: `assertRefusedAndClean` polls `own` every 5 ms while the app starts and asserts an `ebook-app-pg-*` folder was seen there, before the `readdirSync(own)` empty check. Mutant A (`startApp` reads `tmpdir()` once at load, the reviewer's mutant) and mutant B (`removeDir` a no-op, so the folder is kept) were each run with `TMPDIR` pointing at a scratch folder: both fail the AC4 refused-start test and the AC1 test (A: "never made inside the folder the run gave it"; B: "left its temporary folder"). Before this change mutant A passed both. | yes |
| AC2 (Low 2) | `test/start-up-database-app.test.ts:103-139`: `neighbour()` spawns a second node process that calls the real `startApp` in a loop in the shared temporary folder (each call makes an `ebook-app-pg-*` folder and removes it); the test asserts at least one cycle ran during the check. Its app fails at once (`NODE_OPTIONS=--require=/nonexistent`), because two `next dev` in one checkout cannot run together (Next's lock: "Another next dev server is already running", seen when I tried two live ones). Mutant C (the old check, listing the shared folder before and after) fails this test with "left its temporary folder". | yes |

Commands, in `/Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-22/p6-f02-05a-start-up-test-tmpdir-race.m1-gathered` at d298025: `npm test` 887 tests, 784 pass, 0 fail, 103 skipped (none added); `npx tsc --noEmit` 0; `npm run build` 0. `factory/scripts/pre-review.sh`: all five checks PASS. Only `test/start-up-database-app.test.ts` changed; `test/helpers/server.ts` is unchanged.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/start-up-database-app.test.ts:134-138 | The "a second process ran" check (`other.cycles() - before >= 1`) is read once, right after the refused start finishes. It does not wait for a neighbour cycle. | On a heavily loaded machine the refused start could end before the neighbour's first cycle prints. Then AC1 fails with "no start-up of the second process ran". This is a false failure, not a false pass. It did not happen in 3 runs plus 2 mutant runs. The neighbour's cycle is faster than the app's start-up and refusal (about 3 s). |

Notes:
- Scope: AC1 and AC2; the only change is `test/start-up-database-app.test.ts` (d298025 on c969741). Full suite not run.
- `npx tsc --noEmit` exit 0. The file passed 5 of 5 in all 3 runs.
- Mutant A (`tmpdir()` read once at load) and Mutant B (`removeDir` a no-op) each fail both tests: AC1 (Medium 1) met. Mutant C (old before/after listing) fails 3 of 3 while the neighbour runs: AC2 (Low 2) met.
- The 5 ms polling cannot miss the app's folder, which exists for the whole start-up and refusal (about 3 s or more).
- The neighbour is always stopped: `stop()` runs from a `finally`, with a SIGTERM after 30 s. No stray process remained.
- Load sensitivity: the 250 s timeout is generous; the only load risk is finding 1, and it fails safe.
````

- Closure: Passed round 1; the Low folded as a coordinator exception to rule 6 (app 8ae9329); merged at 8e93e16. coordinator 2026-12-30: narrow merge suite under host load (`npx tsc --noEmit` and `test/start-up-database-app.test.ts`, 5 of 5, run with `npm ci --offline` and the AI keys emptied).

## Handoff log

- 2026-12-30: written from `p6-f02-05a-start-up-test-tmpdir-race` round 1, findings 1 and 2. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-4979b207: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-4979b207: branch `card/p6-f02-05a-start-up-test-tmpdir-race.m1-gathered` at d298025 pushed; pre-flight filled; released to review. A first full `npm test` run was void (the machine's 32 shared-memory segments ran out, and two browser test files hung); the second, on a quiet machine, passed.
- 2026-12-30 s-Prashants-MacBook-Pro-4979b207: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-4979b207: round 1 Low folded as a coordinator exception to rule 6 (8ae9329: a bounded 30 s wait for a neighbour cycle); file run twice, 5 of 5 each time.
- 2026-12-30 s-Prashants-MacBook-Pro-4979b207: released to done/. round 1 PASS; Low folded
