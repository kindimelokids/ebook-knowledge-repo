---
id: p6-f02-shared-test-postgres.m3-start-fails-flake
title: "Shared test Postgres: the test 'Medium 2: a start that fails removes the run folder' failed once on CI and passed on the re-run"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
severity: Low
modules: [ebook-app/test/helpers/pg.ts, ebook-app/test/pg-shared.test.ts]
depends_on: [p6-f02-shared-test-postgres.m2-gathered]
milestone: side
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-30T22:27:04+0530
branch: card/p6-f02-shared-test-postgres.m3-start-fails-flake
review_round: 1
review_lines: 1
---

# p6-f02-shared-test-postgres.m3-start-fails-flake — a flaky test in `pg-shared.test.ts`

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

Source: found while closing `p6-f02-shared-test-postgres.m2-gathered` (2026-12-30). `test/pg-shared.test.ts:354`, the test
"Medium 2: a start that fails removes the run folder and its data, and says why", failed once on GitHub run 52790418582
(https://github.com/kindimelokids/ebook-app/actions/runs/52790418582), at a commit unrelated to this helper, and passed on the re-run.
A test that fails by chance costs every later card a re-run.

## Acceptance criteria

- [x] AC1 — The timing dependency of that test (the helper's wait, the folder's removal, or the test's own check) is found and named on the card, with the evidence (the CI log of the failed run, or a local run that reproduces it).

  **Named.** The helper's owner (`test/helpers/pg.ts`, `ownRun`, the failed-start branch) wrote `lock/error` with one `writeFileSync`,
  which creates the file empty and fills it a moment later. The waiter (`ensureCluster`) polls every 50 ms, and `readFailure` takes
  an empty or half-written file for an unreadable one, so the `stale` rule `modified(lock/error) > 0 && failure === null` treated the
  owner's own, still-unfinished error as an old run's and removed the whole run folder under the owner. The next round started a
  second owner in the now-empty folder; the test's `data` file (the cause of the failure) was gone with the folder, so that owner
  started a cluster and the call returned a URL. The test's check, `/could not start/` against `said.error ?? ''`, then saw an empty
  string. Whether the waiter looks inside the owner's open-to-write gap depends on the machine's speed and load, so it passed on
  most runs and failed once.
  Evidence: the failed run's log (https://github.com/kindimelokids/ebook-app/actions/runs/52790418582, read from its HTML page):
  `Failed test: Medium 2: a start that fails removes the run folder and its data, and says why`, `The input did not match the
  regular expression /could not start/. Input:` followed by an empty input, which is `said.error` undefined (a successful start);
  and a local reproduction, the new test `Medium 2 (flake)` failing 2 of 2 on the unfixed helper (commit 99a0256) with
  `the waiter removed an error file the owner was still writing`.

- [x] AC2 — The test is made deterministic: it no longer depends on the machine's speed or load for its result. Test first where a test can show the cause; otherwise name why not.

  Test first: commit 99a0256 adds `Medium 2 (flake)`, which loads a preload (NODE_OPTIONS, so the owner has it) that makes a write to
  `lock/error` take 1.5 s between creating the file and filling it, so the window is wide on every machine, and asserts that the
  waiter did not remove the file meanwhile and that the call says `could not start`. Red on the old helper, 2 of 2. Commit 5ea4b92
  makes the owner write `lock/error.tmp` whole and rename it to `lock/error` (as `cluster.json` already is), so `lock/error` never
  exists half written; the test is green. The original test is unchanged; it no longer depends on the machine's speed.

- [x] AC3 — The test, or the pair of tests around it that share the cause, is green 10 of 10 runs in a row, the count recorded on the card.

  `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/pg-shared.test.ts`, the whole file (26 tests, the
  failing test and the new one among them), 10 runs in a row on this Mac, AI keys emptied: 10 of 10 exit 0, `tests 26 pass 26 fail 0`
  each time. `npx tsc --noEmit` exits 0. Full suite: GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52799571677 (head 5ea4b92): Success; tsc, npm test and build green; tests 1095, pass 984, fail 0, skipped 111.


## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/test/helpers/pg.ts` | the helper |
| `ebook-app/test/pg-shared.test.ts` | its tests |

## Out of scope

- The runner, its flags, which files are tests, a second way to reach a database (ADR 0010 Decision 8).
- Any other test of the file that did not fail.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.
- pre-review.sh: `PASS (a)` to `(e)`, `TESTS (t)` 26 files, `REVIEW light (effort medium): 0 changed source lines`, `OK pre-review: all checks passed`.
- Residual risk (closed in round 1 by the fold of Low 1, see Review): a waiter that is a peer process, not the owner's parent, could read `lock/error` as missing just before the owner writes it and exits, then see the owner dead and treat the folder as stale. Reading the failure after the owner's liveness check would close it; no card filed, the coordinator decides.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/helpers/pg.ts:90-102 (`ensureCluster`) | Residual peer-waiter race, as the author describes. It is real but narrow and it predates this card. A waiter that is not the owner's parent reads `lock/error` as missing (`failure === null`) at line 90. The owner then writes and renames the error and exits. The waiter then sees `starter` dead at line 98, treats the folder as stale and removes it, so the error is lost. | The failure message is lost and a new owner is started. That owner fails the same way, so the next waiter round reports `could not start`. The cost is one extra start attempt, bounded by the 90 s deadline. It is not wrong behaviour or lost user work. Low, not High. The author did not file a card, so I suggest filing one. Reading the failure after the liveness check would close it. |

Notes:
- Root cause confirmed: an empty or partial `lock/error` was read as an old run's error and the run folder removed under the owner.
- The fix is atomic: `error.tmp` and `error` share `lock/`; `renameSync` is atomic there. A leftover `.tmp` is ignored by `readFailure` and removed with a stale folder.
- With the fix reverted, `Medium 2 (flake)` failed 2 of 2; with it, `pg-shared.test.ts` 26/26. `tsc` exit 0. CI run 52799571677: Success.
- AC3's 10 of 10 not independently re-run (1 run). `pre-review.sh`: REVIEW light, acceptable.
````

- Round 1 Low 1 folded (coordinator exception to rule 6, 2026-12-30), chosen over filing `m4-peer-waiter-race`: `ensureCluster` now reads the owner's liveness first, then `cluster.json`, then whether `lock/error` exists, then its text, so a waiter that is not the owner's parent cannot take the owner's error for a dead run's. This closes a third path the verdict did not name: the file appearing between the failed read and the `modified()` check. Test first, `99a0256`'s successor `f00468b`: `Low 1 (flake)` stages a peer (an owner whose rename of `lock/error` waits for a gate; a waiter whose first read of `lock/error` opens the gate, waits for the owner to exit and answers "not there"); red on the old helper (the call returned a database URL), green after `6d66ece`. `pg-shared.test.ts` 27 of 27, 10 runs in a row, all exit 0; `npx tsc --noEmit` exit 0. Branch head `0fb19ee` (origin/master merged in), GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52804164462 Success (tests 1111, pass 999, fail 0, skipped 112).

## Handoff log

- 2026-12-30: filed while closing `p6-f02-shared-test-postgres.m2-gathered` (coordinator instruction).
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: branch `card/p6-f02-shared-test-postgres.m3-start-fails-flake`, head 5ea4b92, pushed; implemented and released to review/. Choices: atomic write of `lock/error` (tmp + rename) over a retry in the waiter, and the whole-file 10 of 10 as the run count (owner-delegated 2026-12-30: recommended option).
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). implemented, head 5ea4b92, CI run 52799571677 Success
- Closure: Passed (round 1 `VERDICT: PASS`, one Low), 2026-12-30. Low 1 folded (coordinator exception to rule 6). Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `c6cbc2b` on the app's master, branch head `0fb19ee`. coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52804164462 (`0fb19ee`, Success). Merge suite: `npx tsc --noEmit` and `test/pg-shared.test.ts`, 27 of 27.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS; Low folded
