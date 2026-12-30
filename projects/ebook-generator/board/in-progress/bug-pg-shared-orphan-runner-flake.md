---
id: bug-pg-shared-orphan-runner-flake
title: "Shared test Postgres: the test 'High 1: a file whose runner was SIGKILLed before its first startTestPg starts and joins no cluster' times out now and then under load"
phase: 8
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: Low
modules: [ebook-app/test/pg-shared.test.ts, ebook-app/test/helpers/pg.ts]
depends_on: []
milestone: side
repo: ebook-app
found_by: s-Prashants-MacBook-Pro-b97dc851
found_at: 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T05:18:05+0530
branch: card/bug-pg-shared-orphan-runner-flake
---

# bug-pg-shared-orphan-runner-flake — `High 1` of `pg-shared.test.ts` times out under load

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

Not reproduced on demand yet; that is AC1.

1. In `ebook-app`, AI keys emptied, on a machine whose 1-minute load is near or above its core count, run
   `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/pg-shared.test.ts`, many times.
2. Now and then the test at `test/pg-shared.test.ts:313`, "High 1: a file whose runner was SIGKILLed before its first
   startTestPg starts and joins no cluster", fails after about 40 s.

Environment: local Mac (12 cores), 2026-12-31, during the 50-run series of `bug-pg-shared-start-error-flake-recurs`.

## Expected vs actual

- **Expected:** after the fixture's runner is SIGKILLed, the orphaned file's second test calls `startTestPg`, gets
  "runner is gone" and writes `<dir>/result`, every time.
- **Actual:** `AssertionError [ERR_ASSERTION]: timed out waiting for the orphaned second test to answer` (the test's
  `waitFor` default of 40 s; the test took 40565 ms). No `result` file appeared in 40 s.
- **Blast radius:** test infrastructure only: a red local or CI run on a card that did not touch this code, and a re-run.
  No app code, user data or money.

## Evidence

- Failed run: `bug-pg-shared-start-error-flake-recurs`, AC3 series, run 2, 2026-12-31 ~03:00 +0530,
  branch `card/bug-pg-shared-start-error-flake-recurs` at `46b7688`: `tests 28 pass 27 fail 1`, only `High 1` failed; the
  1-minute load went from 30.66 before the run to 73.93 after it (4 CPU burners of that series plus other sessions).
- Seen before: `board/done/p6-f08-01-download-link-tests.md` handoff log (2026-12-30): "`test/pg-shared.test.ts` "High 1 …
  SIGKILLed before its first startTestPg" (passed on re-run)", "timing-bound under ~12 parallel agents".
- Same series: it failed in runs 2, 10 and 56 of 60 (3 of 60), always alone, each time after ~40.5 s; 1-minute load before
  those runs 30.7, 17.6 and 26.2. Load method and logs: `bug-pg-shared-start-error-flake-recurs`, AC3.
- First seen: 2026-12-30; frequency: 3 of 60 runs under load on this Mac.
- Suspect, UNVERIFIED (read only, not reproduced): the orphan is a `node --test` child that reports to the runner over
  stdout. With the runner killed, a report write fails with `EPIPE`; on macOS a pipe write is asynchronous, so the error
  arrives on a later turn and, unhandled, ends the orphan before or after its second test writes `result`, depending on
  timing. Another candidate is the first test's wait for `process.ppid === 1` (up to 20 s) plus the second test's start under
  load exceeding the test's 40 s wait.

## Acceptance criteria

- [ ] AC1 — The timing dependency is reproduced deterministically, by injecting the timing (not by repeating runs), with a
  test committed before the fix that fails on the current code; the root cause is named on the card with that evidence.
- [ ] AC2 — Fixed in whichever file holds it; `High 1` is not weakened: it still checks that the orphan is given no
  database, gets a "runner" error, and that no cluster, folder or owner is left. Raising the timeout is not the fix.
- [ ] AC3 — `test/pg-shared.test.ts` passes 50 runs in a row under load (load method recorded), every run exit 0 and the
  same test count. `npx tsc --noEmit` exits 0. Full suite: the GitHub run URL for the branch head, Success.
- [ ] AC4 — The handoff log names the root cause, not the symptom.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/test/pg-shared.test.ts` (`ORPHAN`, the test at line 313, `waitFor`) | the failing test and its fixture |
| `ebook-app/test/helpers/pg.ts` (`RUNNER`, `runKey`, `ensureCluster`'s runner check) | what the orphan calls |

## Out of scope

- The runner, its flags, which files are tests (ADR 0010 Decision 8).
- Any other test of the file that did not fail.
- Retrying the test or raising its timeout as the fix.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: filed while running AC3 of `bug-pg-shared-start-error-flake-recurs`
  (implementer rule: an unrelated bug noticed is filed, not fixed). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
