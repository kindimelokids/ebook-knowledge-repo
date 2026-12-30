---
id: bug-pg-shared-start-error-flake-recurs
title: "Shared test Postgres: the test 'Low 1 (flake): a peer that read no error just before the owner wrote it and exited still gets the start's error' failed once on CI and passed on the re-run"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: Low
modules: [ebook-app/test/pg-shared.test.ts, ebook-app/test/helpers/pg.ts]
depends_on: []
milestone: side
repo: ebook-app
found_by: coordinator
found_at: 2026-12-30
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T02:37:36+0530
branch: card/bug-pg-shared-start-error-flake-recurs
---

# bug-pg-shared-start-error-flake-recurs — the start-error flake of `pg-shared.test.ts` is back

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Reproduction](#reproduction)
2. [Expected vs actual](#expected-vs-actual)
3. [Evidence](#evidence)
4. [Acceptance criteria](#acceptance-criteria)
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## Reproduction

Not reproduced yet; that is AC1. The failure happened once on CI, and a re-run passed.

1. Run `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/pg-shared.test.ts` in `ebook-app`, AI keys emptied, on a loaded machine.
2. The test at `test/pg-shared.test.ts:458`, "Low 1 (flake): a peer that read no error just before the owner wrote it and exited still gets the start's error", fails now and then.

Environment: GitHub Actions (ubuntu runner), 2026-12-30, run 52834802919.

## Expected vs actual

- **Expected:** `p6-f02-shared-test-postgres.m3-start-fails-flake` (done, round 1 PASS, Low 1 folded, "10 runs in a row") closed this race: a peer that read no error just before the owner wrote it and exited gets `could not start`, every time.
- **Actual:** the peer's call returned a database URL (a second owner started in a folder with nothing wrong and succeeded), so `assert.match(peer.said.error ?? '', /could not start/)` failed with `the call answered: ***localhost:37771/t_6972_1_uv897o`.
- **Blast radius:** test infrastructure only. A red CI run on a card that did not touch this code, and a re-run to clear it. No app code, user data or money.

## Evidence

- Failed run: https://github.com/kindimelokids/ebook-app/actions/runs/52834802919 (job https://github.com/kindimelokids/ebook-app/actions/runs/52834802919/job/163553320362), head `75bb4b1` of branch `card/bug-chrome-profile-rm-enotempty`, attempt 1, 2026-12-30 20:34 to 20:41 UTC. That card's change is unrelated to this test; a re-run passed.
- Job log: log not readable without auth (`api.github.com/.../jobs/163553320362/logs` answers HTTP 403 unauthenticated). The check-run annotations are readable and say: `Failed test: Low 1 (flake): a peer that read no error just before the owner wrote it and exited still gets the start's error`, `AssertionError [ERR_ASSERTION]: the call answered: ***localhost:37771/t_6972_1_uv897o`, `test/pg-shared.test.ts` line 458; counts `tests 1222, pass 1101, fail 1`.
- Earlier card: `board/done/p6-f02-shared-test-postgres.m3-start-fails-flake.md` (its Low 1 fold, branch head `0fb19ee`, merged as `c6cbc2b`) made `ensureCluster` (`test/helpers/pg.ts`) read the owner's liveness, then `cluster.json`, then whether `lock/error` exists, then its text. The fold was shown green 10 of 10 runs on a quiet Mac, not under load.
- First seen: 2026-12-30, frequency: 1 failure in 1 CI run of this head (unknown rate beyond that).
- Suspects, read only from `origin/master`, none confirmed (naming the real one is AC1):
  1. `ensureCluster` accepts an error only when `failure.at >= startedAt`. The owner stamps `at` (`Date.now()`) when its start fails, before the test's gated `renameSync` waits for the peer's first read, so a peer that starts slowly under load can have `startedAt` later than `at` and treat the visible error as one "from before this call" (`stale`), remove the folder and start a second owner that succeeds.
  2. The staging itself (`peerRace` in the test): its waiter hook fires on the first read of `lock/error` once `lock/pid` exists, and its owner hook waits at most 30 s (1500 x 20 ms) for the gate. A slow or loaded start could leave the two hooks out of step so the staged order is not the one the test claims.
  3. Another read in `ensureCluster` that is not covered by the Low 1 fold (`readPid`, `readCluster`, the `modified` calls) losing the same kind of race.

## Acceptance criteria

- [ ] AC1 — Test first: the race is reproduced deterministically, by injecting the timing (the owner's write and exit, the peer's start time and reads), not by repeating runs. The new test fails on the current `test/helpers/pg.ts` and is committed before the fix. The root cause (which suspect, or another) is named on the card with that evidence.
- [ ] AC2 — The race is fixed in whichever file holds it (the helper, the test's staging, or both). The original test `Low 1 (flake)` is not weakened: it still checks `could not start` and that the run folder is removed.
- [ ] AC3 — `test/pg-shared.test.ts` passes 50 runs in a row under load (for example several copies of the file, or a CPU burner, running at once on this Mac, AI keys emptied; the load method is recorded), every run exit 0 and the test count the same each time. `npx tsc --noEmit` exits 0. Full suite: the GitHub run URL for the branch head, Success.
- [ ] AC4 — The handoff log names the root cause, not the symptom, and says why `p6-f02-shared-test-postgres.m3-start-fails-flake` passed its own 10 of 10 and still let this through.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` (§Which gate applies) | the gate for a code card |
| `projects/ebook-generator/board/done/p6-f02-shared-test-postgres.m3-start-fails-flake.md` | the earlier fix and its evidence |
| `ebook-app/test/pg-shared.test.ts` (`peerRace`, `ownerOf`, `child`, the test at line 458) | the failing test and its staging |
| `ebook-app/test/helpers/pg.ts` (`ensureCluster`, `readFailure`, the owner's catch branch near line 225) | where the race may live |

## Out of scope

- The runner, its flags, which files are tests, a second way to reach a database (ADR 0010 Decision 8).
- Any other test of the file that did not fail.
- Retrying the test or raising its timeout as the fix: it hides the race.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-31: filed on the coordinator's word; evidence read from the GitHub API (jobs and check-run annotations, unauthenticated). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
