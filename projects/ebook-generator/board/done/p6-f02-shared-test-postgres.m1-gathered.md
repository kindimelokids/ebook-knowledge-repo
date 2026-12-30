---
id: p6-f02-shared-test-postgres.m1-gathered
title: "Shared test Postgres: runner re-check in the wait loop, SIGTERM during start, three cleanup branches pinned by tests"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/helpers/pg.ts, ebook-app/test/pg-shared.test.ts]
depends_on: [p6-f02-shared-test-postgres]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-77b1158a
claimed_at: 2026-12-30T15:26:21+0530
branch: card/p6-f02-shared-test-postgres.m1-gathered
created: 2026-12-30
milestone: side
review_round: 1
review_lines: 1
---

# p6-f02-shared-test-postgres.m1-gathered — Lows 1-3 of round 2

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

Source: `p6-f02-shared-test-postgres` round 2 (PASS, 2026-12-30), findings 1-3 (Low), verbatim on its done card.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Low), `test/helpers/pg.ts:80-115` (runner checked once, before the loop) with `:156-159` (owner exits at once if its runner is gone): "If the runner dies after the waiter's check but before the owner's own check (the owner's boot, about 100-300 ms), each owner removes the run folder and exits. The waiter then makes a new lock and spawns another owner, and this repeats until the 90 s deadline. It does not check the runner again inside the loop." Concrete failure: "Simulated by tying the run key to a 50 ms process: `startTestPg` took 90.0 s, ps saw 136 owner processes, and it then threw "did not come up" instead of "runner is gone". Nothing was left. Six real tries that SIGKILLed the runner during `startTestPg` did not hit this window, because the orphan usually dies of EPIPE first." A test shows that a runner that dies mid-call gives "runner is gone" at once, with no repeated owners.
- [ ] AC2 — Finding 2 (Low), `test/helpers/pg.ts:100` (the waiter's stale `rmSync`) with `:174` (the `exit` handler is set only after `start()`): "A SIGTERM to an owner while it is still starting kills it before its `exit` cleanup exists, and initdb keeps writing to `data/`. The waiter's stale-folder `rmSync` then races initdb. The owner is detached, so this needs a deliberate signal." Concrete failure: "1 of 9 tries: `startTestPg` rejected with "ENOTEMPTY, Directory not empty" and an empty `ebook-pg-run-p40035` folder stayed in TMPDIR. In the other 8 the waiter cleared the folder and a new owner served it." A test shows a SIGTERM during start leaves no folder and does not fail the caller.
- [ ] AC3 — Finding 3 (Low), `test/pg-shared.test.ts` (Medium 2 / High 1 cases) against `pg.ts:99`, `:156-159`, `:179`: "Three cleanup branches are not pinned by a test. Removing any one of them leaves the suite green." Concrete failure: "Mutants that survived: M7a (unreadable `lock/error` clause removed): a plain-text stale error is then cleared only by the 30 s old-lock rule, and the file takes 70 s instead of 40 s, still green. M8 (owner's runner check removed). M10 (owner keeps `data` after a failed start). None of these is wrong behaviour today." Each of the three has a test that fails when its branch is removed.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-shared-test-postgres.md` | §Review: the round 2 verdict |
| `ebook-app/test/helpers/pg.ts` | the helper |
| `ebook-app/test/pg-shared.test.ts` | its tests |

## Out of scope

- The runner, its flags, which files are tests, a second way to reach a database (ADR 0010 Decision 8).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.
- `pre-review.sh`: PASS (a)-(e), "all checks passed". Branch `card/p6-f02-shared-test-postgres.m1-gathered`, head `c62d3e5`
  (rebased on ebook-app origin/master `740e411`; tests first `a938a7f`, red on the old helper; then the helper).

| AC | Evidence | Met? |
|---|---|---|
| AC1 (Low 1) | `pg.ts` `ensureCluster` checks the runner at the top of every round of the wait loop, not once before it. Test `Low 1: a runner that dies while startTestPg waits...`: a child keys its run to a process of its own and ends it as soon as an owner starts; the call must reject with "is gone", in under 30 s, with at most one owner started, and nothing left. Old helper: red (78.8 s, threw "did not come up"/ repeated owners until the 90 s deadline). New: green (2.5 s). | yes |
| AC2 (Low 2) | `ownRun` now sets its `exit` cleanup before anything starts, answers SIGINT/SIGTERM/SIGHUP itself (it removes embedded-postgres's exit-hook listeners, which exit without waiting for initdb), and on a signal waits for the start in progress, skips `start()`, stops, and exits, so the folder is removed by the owner and no initdb outlives it. Tests: `Low 2: SIGTERM to an owner that is still starting leaves no folder, no initdb and no Postgres` (red on the old helper: folder left, 48 s timeout; green 8.6 s) and `Low 2: SIGTERM to the owner while it starts does not fail the caller` (red on the old helper: the caller threw "could not start ... lock file postmaster.pid already exists", the finding's race; green 21.8 s). | yes |
| AC3 (Low 3) | Three tests, each shown red against a mutant of `pg.ts`: M7a (unreadable `lock/error` clause removed): `Medium 2: an error file left by an earlier run...` now also requires the answer in under 28 s and fails (82 s, the 30 s old-lock rule). M8 (owner's runner check removed): `Low 3 (the owner's runner check)` fails (an owner for a dead runner started initdb). M10 (owner keeps `data` after a failed start): `Low 3 (the owner's failed start)` fails. All three green on the real helper. | yes |

- Gates: `pg-shared.test.ts` 21/21 on the rebased head (5 new); `tsc --noEmit` 0; `npm run build` 0. Full `npm test` on the branch
  before the rebase: 892 tests, 716 pass, 72 fail, 104 skipped/pending; all 72 are in 8 files and all are the machine's SysV
  shared memory running out (`shmget ... No space left on device`, 132 occurrences; `kern.sysv.shmmni` is 32 and other
  sessions' Postgres servers held 25-30 of them) in `pg-shared`, `order-form-app`, `orders-local-make`,
  `orders-not-offered-yet`, `orders-topic-refusal`, `server-helper`, `start-up-database` and `render`. Those 8 files re-run
  alone with `--test-concurrency=1` once segments were free: 151 tests, 132 pass, 0 fail (19 skipped); `pg-shared` alone 21/21
  twice. No `ebook-pg-run-*` folder, owner or Postgres of this run was left.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/pg-shared.test.ts:360 | The M7a check uses a fixed 28 s limit, so whether it passes depends on machine load. The mutant always takes at least 30 s plus a cluster start, but the correct helper takes one cluster start, and that start can be slower than 28 s on this Mac. No fixed time limit fixes this. The implementation commit c62d3e5 also raised the limit from the 25 s set in a938a7f. | During this review, another session's owner (run p93278) took 57 s from writing `lock/pid` (17:38:17) to writing `cluster.json` (17:39:14). The card's own M7a figure, 82 s, is about 30 s plus a start of roughly 50 s. Under that load the correct helper fails with "the stale error held the start for N ms". My runs of the correct helper: 6.5 s and 12.8 s. Mutant: 33.6 s. |
| 2 | Low | test/helpers/pg.ts:156-157 with :95-105 | When the owner exits, its cleanup deletes the whole run folder in one recursive call. On this APFS disk the folder lists `lock` before `data`, so `lock` is gone while the owner is still deleting the roughly 1000 files in `data/`. In that window the waiter finds no `lock/pid`, creates a new lock and starts owner B. | After a SIGTERM during start: owner A removes `lock`. The waiter, which checks every 50 ms, starts owner B. If B's initdb begins before A has finished deleting `data/`, initdb fails, `lock/error` is written, and the caller throws "could not start". This is the outcome AC2 rules out. A's final removal of the folder also fails (ENOTEMPTY). I did not reproduce it: the Low 2 pair passed 7 times out of 7, because B takes at least ~150 ms to boot. |
| 3 | Low | test/pg-shared.test.ts:414-433 | The test "Low 2: SIGTERM to the owner while it starts does not fail the caller" never checks that the signal reached an owner that was still starting. For example, it does not check that a second owner served the caller. | If initdb and start finish within the 100 ms polling step after `data/` appears, the first owner is already serving and the caller already has its URL. The test then passes without testing the fix. |

Notes:
- Scope: 740e411..c62d3e5; only `test/helpers/pg.ts` and `test/pg-shared.test.ts`, the declared modules.
- `tsc --noEmit` exits 0 at both commits. At a938a7f: 18/21 pass, the 3 failures naming the missing behaviour. At c62d3e5: 21/21 (87.9 s); the Low 2 pair passed 6 more re-runs.
- Mutants: M8, M10 and M7a each fail their test (M7a at 33 552 ms).
- Signal handling is correct; no initdb outlives the owner on SIGINT, SIGTERM or SIGHUP. A SIGKILL during initdb still leaves initdb running (out of scope).
- No harm to other runs: the owner and the waiter touch only their own run folder. Full suite not run.
````

  Coordinator exception to rule 6 (2026-12-30): Medium 1 is folded in this loop, because a flaky test in `npm test` costs every
  later card. Lows 2 and 3 are `p6-f02-shared-test-postgres.m2-gathered`.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-f577650c: filed from `p6-f02-shared-test-postgres` round 2 findings 1-3.
- 2026-12-30 s-Prashants-MacBook-Pro-77b1158a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-77b1158a (implementer): done on `card/p6-f02-shared-test-postgres.m1-gathered` (head `c62d3e5`),
  `test/helpers/pg.ts` and `test/pg-shared.test.ts` only. Needs reviewer-code. Not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-77b1158a: released to review/ (round 1). branch card/p6-f02-shared-test-postgres.m1-gathered c62d3e5
- 2026-12-30 s-Prashants-MacBook-Pro-77b1158a (implementer, Medium 1 folded, `d158fd9`, rebased head unchanged below it): the stale-error test
  no longer compares a call's elapsed time with a constant that a slow cluster start can pass. The child now polls (5 ms) for
  the stale `lock/error` and reports `staleGoneMs`, the time until the helper's first round removed it; the test needs under
  20 s, where the 30 s old-lock rule is the only other way it goes. What is timed is one decision of the helper, never a
  cluster start. M7a (unreadable-error clause removed) still fails it (38.6 s); the real helper passes it, and
  `pg-shared.test.ts` passed 21/21 three times in a row (no `shmget` errors). `tsc` 0; `pre-review.sh` all PASS.
- 2026-12-30 s-Prashants-MacBook-Pro-77b1158a: merged into ebook-app master at `fb61417d` (branch head `d158fd9`) with `merge-card.sh`, `FACTORY_MERGE_INSTALL='npm ci --offline'`, the AI keys emptied. Suite: `npx tsc --noEmit` and `test/pg-shared.test.ts` with `--test-concurrency=1`: 21/21. coordinator 2026-12-30: narrow merge suite under host load.

Closure: Passed round 1. Medium 1 folded in this loop (coordinator exception to rule 6); Lows 2 and 3 to `p6-f02-shared-test-postgres.m2-gathered`; merged at fb61417d in ebook-app master.
- 2026-12-30 s-Prashants-MacBook-Pro-77b1158a: released to done/. round 1 PASS; M1 folded; Lows to .m2
