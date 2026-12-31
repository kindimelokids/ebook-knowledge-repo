---
id: bug-pg-shared-orphan-runner-flake
title: "Shared test Postgres: the test 'High 1: a file whose runner was SIGKILLed before its first startTestPg starts and joins no cluster' times out now and then under load"
phase: 8
agent: implementer
reviewer: reviewer-code
status: done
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
review_round: 1
review_lines: 1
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
7. [Root cause](#root-cause)
8. [Pre-flight](#pre-flight)
9. [Review](#review)
10. [Handoff log](#handoff-log)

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

- [x] AC1 — The timing dependency is reproduced deterministically, by injecting the timing (not by repeating runs), with a
  test committed before the fix that fails on the current code; the root cause is named on the card with that evidence.
- [x] AC2 — Fixed in whichever file holds it; `High 1` is not weakened: it still checks that the orphan is given no
  database, gets a "runner" error, and that no cluster, folder or owner is left. Raising the timeout is not the fix.
- [x] AC3 — `test/pg-shared.test.ts` passes 50 runs in a row under load (load method recorded), every run exit 0 and the
  same test count. `npx tsc --noEmit` exits 0. Full suite: the GitHub run URL for the branch head, Success.
- [x] AC4 — The handoff log names the root cause, not the symptom.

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

## Root cause

Two things together; neither fails alone.

1. **A dead runner that is not reaped yet counts as alive.** The runner is SIGKILLed by the test process, its parent, which
   reaps it on its own event loop; on a loaded machine that comes late. Until then the runner is a zombie, and
   `kill(pid, 0)` still succeeds on it (checked on this Mac with perl: `kill 0` ok on a `Z` process, `ESRCH` after the
   reap). The orphan's first test ends as soon as it is re-parented, at the runner's death, not its reap; so its second
   test's `startTestPg` saw the runner alive, made the run folder, spawned an owner (which, the runner still a zombie,
   began `initdb`: seen in the scratch run) and slept 50 ms for the next round.
2. **The orphan dies at the first turn of its event loop.** It reports to the dead runner over a stdout pipe; the report
   of its first test fails with `EPIPE`, nobody handles the error, and the process ends (`uncaughtException: write EPIPE`,
   logged by a preload). With no sleep (the runner already reaped) the second test answers inside the same turn and the
   test passes; any wait, even `setTimeout(0)` (tried: 0, 20, 50, 200 ms), loses the answer every time.

So under load (late reap) the orphan slept, died and never wrote `result`: the 40 s timeout. Had it lived, it would have
been given a database by a cluster started for a dead runner (shown with the EPIPE guard and the old code).

Fix: `pg.ts` `runnerGone`: a `node --test` file whose parent is no longer the runner it was loaded under has lost that
runner, reaped or not. The orphan fixture now ignores stdout errors, so a regression shows as the wrong answer, not a
timeout. Residual, not fixed: an owner (its parent is the file, not the runner) still takes an unreaped runner for alive
until it is reaped; it then stops and cleans up as before.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 1 item fixed (the run-5 read of a half-written file).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review bug-pg-shared-orphan-runner-flake at `049b76e` (base `05f550d`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 26 file(s), 26 pass, 0 fail: `test/ai-text-metering.test.ts` pass, `test/billing.test.ts` pass, `test/catalog.test.ts` pass, `test/content-policy-disclaimer.test.ts` pass, `test/content-policy-refused-topics.test.ts` pass, `test/content-policy.test.ts` pass, `test/db.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/images.test.ts` pass, `test/instrumentation.test.ts` pass, `test/jobs.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library.test.ts` pass, `test/metering.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/pg-shared.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/start-up-database.test.ts` pass, `test/validator.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/pg-shared.test.ts:395` "High 1 (flake)" with `HOLDER` (`:375`): the runner's parent SIGKILLs it and keeps its own event loop still until the orphan answers, so the runner stays dead and unreaped (the test asserts `held` = `{ zombie: true }`). Committed alone at `05d9710`, before the fix; on that code it failed in 40354 ms with `timed out waiting for the orphaned second test to answer`, the reported message. With the fixture's EPIPE guard (`8e16b50`) and the old `pg.ts` it fails as `the orphan was given a database: postgres://...` (run by hand, pg.ts reverted in the worktree). Root cause: §Root cause below | yes |
  | AC2 | `test/helpers/pg.ts:42` `runnerGone`, used at `:98`: a file of `node --test` also takes its runner for gone once `process.ppid` is no longer the runner it was loaded under. `High 1` (`:325`) keeps all its asserts (no `url`, `/runner/`, no owner, folder or `--run-owner` left); only its reads wait for a whole file (`whole`, `:312`) and its fixture ignores stdout errors (`:229`). No timeout raised | yes |
  | AC3 | `test/pg-shared.test.ts` 50 runs in a row at `049b76e`: 50/50 exit 0, `tests 30 pass 30 fail 0` each, 27-90 s per run, `High 1 (flake)` 0.4-1.3 s. Load: the shared Mac's own (other sessions), no load generator (coordinator rule 2026-12-31); 1-minute load 5.70-38.41 at the runs' starts and ends, a run started only below 30 (8 waits). An earlier series at `8e16b50` failed run 5 (`Unexpected end of JSON input`: a read of a file still being written, fixed by `whole` at `049b76e`). `npx tsc --noEmit` exit 0. Full suite: https://github.com/kindimelokids/ebook-app/actions/runs/52867492902 Success on `049b76e` | yes |
  | AC4 | Handoff log, 2026-12-31 line "root cause" | yes |

  ```
  pre-review bug-pg-shared-orphan-runner-flake: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-36/bug-pg-shared-orphan-runner-flake
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 26 test file(s) are this card's: test/ai-text-metering.test.ts test/billing.test.ts test/catalog.test.ts test/content-policy-disclaimer.test.ts test/content-policy-refused-topics.test.ts test/content-policy.test.ts test/db.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/images.test.ts test/instrumentation.test.ts test/jobs.test.ts test/library-download-local.test.ts test/library.test.ts test/metering.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/pg-shared.test.ts test/start-up-database-app.test.ts test/start-up-database.test.ts test/validator.test.ts test/worker-entry.test.ts test/worker-render.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f02-quote/catalog-quote.test.ts tests/f02-quote/price-held.test.ts tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts tests/f09-refund/alerts.test.ts tests/f09-refund/answers.test.ts tests/f09-refund/capture-nudge-past-mark.test.ts tests/f09-refund/capture-nudge.test.ts tests/f09-refund/close-race.test.ts tests/f09-refund/decide.test.ts tests/f09-refund/invariants.test.ts tests/f09-refund/issue.test.ts tests/f09-refund/owner.test.ts tests/f09-refund/startup.test.ts tests/f09-refund/sweep-and-stop.test.ts
  PASS (t) test/ai-text-metering.test.ts
  PASS (t) test/billing.test.ts
  PASS (t) test/catalog.test.ts
  PASS (t) test/content-policy-disclaimer.test.ts
  PASS (t) test/content-policy-refused-topics.test.ts
  PASS (t) test/content-policy.test.ts
  PASS (t) test/db.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/images.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/jobs.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library.test.ts
  PASS (t) test/metering.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/pg-shared.test.ts
  PASS (t) test/start-up-database-app.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/validator.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  REVIEW light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review bug-pg-shared-orphan-runner-flake: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/helpers/pg.ts:43 | No test covers the `watch === RUNNER` guard. With the guard removed, both High 1 tests still passed (mutant M3). | Say a test file's child inherits both `NODE_TEST_CONTEXT` and `EBOOK_TEST_PG_RUN`, and that child outlives the test file. Without the guard, the child would take its live runner for gone. Nothing would catch it if someone removed the guard. This is rare and has not been seen. |

Notes:
- Root cause correct: a zombie still answers kill(pid, 0); unhandled EPIPE on the orphan's stdout ends it on a later loop turn. M2 (drop the ppid clause) fails the new test with "the orphan was given a database".
- Parent-pid check sound; cannot make a live runner look gone: ppid is live and changes only when the parent dies; launchd or subreaper re-parenting both give ppid != RUNNER; pid reuse cannot fool it; --test-isolation=none leaves the clause off; --test-concurrency keeps files as direct children; grandchildren are kept off by the guard.
- pg-shared.test.ts 3 runs, 30/30 each, at load 9.4-29.3; tsc clean; pre-review light, all checks pass.
- Mutants: M2 killed; M3 survived (finding 1); M5 survived as expected.
- Not a finding: HOLDER's zombie assertion can never fail; harmless.
````

  Low 1 folded test-first (coordinator exception to rule 6, 2026-12-31): app `3340d0a`, `test/pg-shared.test.ts` "Low 1 (round 1 of the orphan flake)": a test file's child that inherits `NODE_TEST_CONTEXT` and the run's key and outlives the file still gets a database from its live runner. Kills M3: with the guard removed it fails with "the child took its live runner for gone". `pg-shared.test.ts` 31/31.
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: filed while running AC3 of `bug-pg-shared-start-error-flake-recurs`
  (implementer rule: an unrelated bug noticed is filed, not fixed). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: pre-review at `049b76e`: OK, all checks passed; the card's tests 26 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: root cause: a runner that is dead but not yet reaped (its parent, under
  load, slow to reap) still answers `kill(pid, 0)`, so the orphan's `startTestPg` took it for alive, started an owner and
  waited; meanwhile the orphan's unhandled `EPIPE` on its stdout to the dead runner ended it before it answered. Fixed in
  `pg.ts` (`runnerGone`: the file's parent is no longer its runner); staged by `HOLDER`, which keeps the runner a zombie.
  App branch `card/bug-pg-shared-orphan-runner-flake` at `049b76e`; CI Success run 52867492902. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). 
- Closure: Passed (round 1 `VERDICT: PASS`, one Low), 2026-12-31. Low 1 folded (coordinator exception to rule 6). Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `e4e991c` on the app's master, branch head `78762af`. coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52878964963 (`78762af`, Success), and on the merge commit https://github.com/kindimelokids/ebook-app/actions/runs/52880441241 (`e4e991c`, Success). Merge suite: `test/pg-shared.test.ts`, 31 of 31.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 1 PASS; Low folded
