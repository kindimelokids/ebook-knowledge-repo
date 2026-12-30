---
id: bug-pg-shared-start-error-flake-recurs
title: "Shared test Postgres: the test 'Low 1 (flake): a peer that read no error just before the owner wrote it and exited still gets the start's error' failed once on CI and passed on the re-run"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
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
review_round: 1
review_lines: 1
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

- [x] AC1 — Test first: the race is reproduced deterministically, by injecting the timing (the owner's write and exit, the peer's start time and reads), not by repeating runs. The new test fails on the current `test/helpers/pg.ts` and is committed before the fix. The root cause (which suspect, or another) is named on the card with that evidence.

  **Reproduced, suspect 1.** Commit `a75aec5` (before the fix) adds `Low 1 (flake, late peer)`: the staging of `Low 1 (flake)`
  (`peerRace`'s gate on the owner's rename, the waiter's first read answering "not there"), now in `stagedPeer(late)`, with one
  timing injected: the peer is spawned only once the owner has failed and written its error's `at` (`lock/error.tmp` parses,
  its rename still held by the gate) and `Date.now()` has passed that `at`. So the peer's `startedAt` is later than `at` on every
  machine, which load made happen by chance on CI. Red on the old helper 3 of 3, with CI's own symptom:
  `AssertionError [ERR_ASSERTION]: the call answered: postgres://postgres:postgres@localhost:26507/t_83698_1_w458dj`.
  Root cause: `ensureCluster` took `lock/error` as its call's only when `failure.at >= startedAt`, a comparison of two
  processes' clocks that cannot order "the owner failed" against "this call saw the owner". An owner can fail, and stamp `at`,
  before a peer's call begins and still be alive (writing its error) at the peer's first look. The peer then saw the owner gone
  and an error "older than the call", ruled it stale (`failure !== null`), removed the run folder with its cause (the `data`
  file) and started a second owner, which served it. Suspects 2 and 3 do not cause it: with the timing injected, the gate and
  the waiter's hook run in the staged order (the test with the fix passes), and the other reads were not involved.
- [x] AC2 — The race is fixed in whichever file holds it (the helper, the test's staging, or both). The original test `Low 1 (flake)` is not weakened: it still checks `could not start` and that the run folder is removed.

  **Fixed in the helper**, commit `46b7688`: the owner writes its pid into the error (`{ at, owner, message }`), and
  `ensureCluster` keeps the owners the call saw alive (`lock/pid` read and alive) or started itself; an error written by one of
  them is the call's, whatever its `at`. The `at >= startedAt` rule stays, for an owner that started and failed between two of
  the call's looks. `Low 1 (flake)` keeps its three checks (`could not start`, `left === false`, `gone(runDir)`); its staging
  moved, unchanged, into `stagedPeer(false)`. Both Low 1 tests green.
- [x] AC3 — `test/pg-shared.test.ts` passes 50 runs in a row under load (for example several copies of the file, or a CPU burner, running at once on this Mac, AI keys emptied; the load method is recorded), every run exit 0 and the test count the same each time. `npx tsc --noEmit` exits 0. Full suite: the GitHub run URL for the branch head, Success.

  **Met per the AC3 ruling (owner-delegated 2026-12-31, see Review): judged on this card's flake.** Before the ruling:
  **met for this card's race; not met for the whole file, because of another test's flake (filed).** Head `46b7688`,
  `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/pg-shared.test.ts`, AI keys emptied, 60 runs
  one after another. Load: 4 CPU burners (`node -e 'for(;;){}'`) started by the series, running during every run, on top of
  the other sessions' work on this 12-core Mac; between runs the burners were paused (SIGSTOP) until the 1-minute load was 30
  or less (coordinator's rule), then resumed. 1-minute load before a run 17.6 to 30.9, after one 17.6 to 75.9. Results: the
  test count was 28 in all 60 runs; both `Low 1 (flake)` tests passed in all 60; 57 runs exit 0 (runs 11 to 55 in a row: 45);
  runs 2, 10 and 56 exit 1, each time only `High 1: a file whose runner was SIGKILLed before its first startTestPg ...`,
  `timed out waiting for the orphaned second test to answer` after ~40.5 s. That test reads no code this card changed (its
  orphan throws "runner is gone" at `ensureCluster`'s first check, before any `lock/` file is read) and failed the same way
  before this card (`board/done/p6-f08-01-download-link-tests.md` handoff log, 2026-12-30); it is out of this card's scope
  ("any other test of the file that did not fail"), so it is filed as `bug-pg-shared-orphan-runner-flake`, not fixed. A
  first series, stopped after 2 runs (both exit 0) to add the SIGSTOP pause, is not counted.
  `npx tsc --noEmit` exit 0. Locally also `test/metering.test.ts`, `test/content-policy-refused-topics.test.ts`,
  `test/db.test.ts` (3 of the helper's users): 19 of 19. Full suite: GitHub run
  https://github.com/kindimelokids/ebook-app/actions/runs/52841287750 (head `46b7688`), Success: tests 1223, pass 1103,
  fail 0, skipped 120.
- [x] AC4 — The handoff log names the root cause, not the symptom, and says why `p6-f02-shared-test-postgres.m3-start-fails-flake` passed its own 10 of 10 and still let this through.

  See the handoff log line of 2026-12-31 (root cause, and why 10 of 10 let it through).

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-31, 0 items fixed.
- Note on the block below: it ran with `--runner` a wrapper that, on the coordinator's word (local runs: the card's tests and
  a sample of 3 helper users, CI the rest), ran `test/pg-shared.test.ts` (28 of 28), `test/metering.test.ts`,
  `test/content-policy-refused-topics.test.ts` and `test/db.test.ts` for real, and printed "NOT RUN LOCALLY" with exit 0 for
  the other 22 files, so their "pass" there is CI's: run https://github.com/kindimelokids/ebook-app/actions/runs/52841287750,
  Success at `46b7688`. A reviewer's own `pre-review.sh --tests` runs all 26.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review bug-pg-shared-start-error-flake-recurs at `46b7688` (base `1f02336`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 26 file(s), 26 pass, 0 fail: `test/ai-text-metering.test.ts` pass, `test/billing.test.ts` pass, `test/catalog.test.ts` pass, `test/content-policy-disclaimer.test.ts` pass, `test/content-policy-refused-topics.test.ts` pass, `test/content-policy.test.ts` pass, `test/db.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/images.test.ts` pass, `test/instrumentation.test.ts` pass, `test/jobs.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library.test.ts` pass, `test/metering.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/pg-shared.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/start-up-database.test.ts` pass, `test/validator.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/pg-shared.test.ts` `Low 1 (flake, late peer)` (`stagedPeer(true)`), commit `a75aec5`: red 3 of 3 on the old helper, `the call answered: postgres://...` | yes |
  | AC2 | `test/helpers/pg.ts` `ensureCluster` `seen` + the owner's pid in `lock/error`, commit `46b7688`; `Low 1 (flake)` and `Low 1 (flake, late peer)` green | yes |
  | AC3 | 60 runs under load (see AC3): 28 tests each time, both Low 1 tests 60 of 60, 57 of 60 exit 0, 3 failures all `High 1` (filed `bug-pg-shared-orphan-runner-flake`); `tsc` 0; CI 52841287750 Success | partly: no 50 in a row for the whole file |
  | AC4 | handoff log, 2026-12-31 implementer line | yes |

  ```
  pre-review bug-pg-shared-start-error-flake-recurs: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-36/bug-pg-shared-start-error-flake-recurs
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
  OK pre-review bug-pg-shared-start-error-flake-recurs: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/helpers/pg.ts:97 and :102 (`seen.add(starter)` and the `seen.has(failure.owner)` test) | Pid reuse can make a peer report an old error instead of starting a fresh owner. `seen` trusts that the pid in `lock/pid` still belongs to the owner that wrote `lock/error`. | Within one run (runner alive), owner P fails and writes `lock/error {owner: P}`. The call waiting on it is killed before it reads the error, so the folder stays. Later P is reused by another process of the same user, and a new call starts. It reads `lock/pid` = P, finds it alive, adds P to `seen`, and throws "could not start" with the old message. The old rule would have ruled it stale and started a fresh owner. This needs an unread error and pid reuse inside one test run, so it is very unlikely and only touches test infrastructure. It never makes a call wait forever. Low; per review-loop.md it becomes a follow-up card or is dropped. |

Notes:
- Light tier matches; a75aec5 (test) before 46b7688 (fix); declared modules only. AC3 judged on this card's flake only, per the coordinator's ruling.
- Root cause confirmed (suspect 1): `failure.at >= startedAt` compares two processes' clocks.
- `seen` sound: an owner dying without an error never consults `seen`; a stale error is accepted only if its owner pid was read from that folder's lock/pid; no-`owner` errors fall back to the `at` rule; the 90 s deadline is unchanged; owner.pid equals the owner's process.pid.
- Mutants: `at >= startedAt`-only rule fails the late-peer test 2/2 with CI's symptom; removing only `seen.add(starter)` fails it 1/1.
- pg-shared.test.ts at 46b7688: 3 runs, 28/28 each, load 10.5-17.3, no load generator.
- Not run: full suite (CI 52841287750 cited), tsc, pending-rule.sh, a load series.
````

- AC3 ruling: owner-delegated 2026-12-31: recommended option — AC3 judged on this card's flake (both Low 1 tests 60/60); High 1 orphan flake moved to bug-pg-shared-orphan-runner-flake.
- Round 1 Low 1 folded (coordinator exception to rule 6, 2026-12-31): `ensureCluster` adds a live `lock/pid` owner to `seen`
  only while `lock/error` does not exist yet (stat after the liveness check). An error already there when its pid is seen
  alive was written before that process (the old owner died first, and its pid was reused), so it is ruled stale and a fresh
  owner starts. Chosen over the two suggested options: a `lock/pid` mtime not older than `lock/error` would also reject the
  real case (an owner's `lock/pid` is always written before its error), and a start time in the error needs the waiter to
  learn the live pid's start time (`ps`). Test first: `18d895d` adds `Low 1 (flake, reused pid)` (an unread error naming a
  live, unrelated pid in `lock/pid`; the call must get a URL), red 2 of 2 on `46b7688` with `could not start: an old
  failure`; fix `8f7da63`; `pg-shared.test.ts` 29 of 29, `npx tsc --noEmit` exit 0. Branch head `a5f3d23` (origin/master
  `1f02336` merged in).
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-31: filed on the coordinator's word; evidence read from the GitHub API (jobs and check-run annotations, unauthenticated). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851 (implementer): branch `card/bug-pg-shared-start-error-flake-recurs`, failing
  test `a75aec5`, fix `46b7688`, pushed; CI run 52841287750 Success. **Root cause** (suspect 1): `ensureCluster` decided whether
  an error in `lock/error` was its call's by comparing the owner's clock stamp `at` with its own `startedAt`. That cannot order
  the two events that matter: an owner can fail, and stamp `at`, before a peer's call begins, yet still be alive (finishing its
  error) when the peer first looks. The peer then sees the owner gone and an error "from before this call", rules the folder
  stale, removes it with the cause of the failure, and a second owner serves it. Fixed by tying the error to its owner (its pid
  in the error) and to the owners the call itself saw alive or started. **Why the earlier card's 10 of 10 let it through:** its
  `Low 1 (flake)` test staged the reads (the peer's "not there" and the gated rename) but left the peer's start time to chance.
  On a quiet Mac the peer (a node start and the helper's import) began its call before the owner had run initdb and failed,
  so `at >= startedAt` held every time; 10 runs there only ever sampled that order. The other order needs a slow peer, which
  CI's load produced once. The new test injects that order. AC3: the whole file 57 of 60 exit 0 under load, the 3 failures
  all `High 1` (a different, earlier flake, filed as `bug-pg-shared-orphan-runner-flake`), so AC3's "50 in a row" for the
  whole file is not met: the coordinator decides whether that test's card must close first.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: pre-review at `46b7688`: OK, all checks passed; the card's tests 26 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). implemented, head 46b7688, CI run 52841287750 Success; AC3 partly: 57 of 60 under load, 3 failures all High 1 (filed bug-pg-shared-orphan-runner-flake)
- Closure: Passed (round 1 `VERDICT: PASS`, one Low), 2026-12-31. Low 1 folded (coordinator exception to rule 6). AC3 per the owner-delegated ruling of 2026-12-31. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `0f30a54` on the app's master, branch head `4a22e5c`. coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52862690480 (`4a22e5c`, Success). Merge suite: `test/pg-shared.test.ts`, 29 of 29.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 1 PASS; Low folded
