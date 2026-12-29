---
id: p6-f02-shared-test-postgres
title: "One Postgres per test run: each test file gets its own database on one shared cluster"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/helpers/pg.ts, ebook-app/test/pg-shared.test.ts]
depends_on: []
milestone: M1
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f577650c
claimed_at: 2026-12-29T23:04:18+0530
branch: card/p6-f02-shared-test-postgres
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-shared-test-postgres — one Postgres cluster per `npm test`, one database per test file

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`startTestPg` (`test/helpers/pg.ts`) runs `initdb` and starts a new embedded Postgres for every caller, and ten test
files call it, so one `npm test` starts ten or more clusters. One cluster per run, with a fresh database per call, makes
the suite faster and stops leaked clusters, while each test file still sees only its own data (owner 2026-12-29: faster
delivery without lowering quality; coordinator decision, owner-delegated, recommended option).

## Acceptance criteria

- [x] AC1 — Given one `npm test` run (and one hand run of `node --import ./test/helpers/tsx-register.ts --test <files>`),
  when any number of test files call `startTestPg`, then at most one embedded Postgres cluster is started for the run, and
  each call answers a `url` to a database created for that call alone (a schema per call is acceptable only if every
  caller's SQL is proved to stay inside it).
- [x] AC2 — Test isolation is kept: a test shows that two callers in one run, one writing a row and one reading the same
  table, see different data, and that dropping or migrating in one leaves the other unchanged. `stop()` drops only that
  caller's database.
- [x] AC3 — When the run ends, normally, on a failed test, or on SIGINT, no Postgres process, data folder or SysV shared
  memory segment of the run is left (checked with `ps`, the temp folder and `ipcs -m` before and after).
- [x] AC4 — `startTestPg`'s signature and answer shape are unchanged, so no test file changes; every existing test passes,
  and the card records `npm test` wall time before and after on this Mac.
- [x] AC5 — ADR 0010 Decision 8 holds: the card states, with its reason, that its design is neither a runner change
  (the runner, its flags including `--test-concurrency=1`, which files are tests, the `tests/PENDING` rules) nor a second
  way to reach a database. If it would be either, the card stops before code and is released to the planner, who seeds
  the superseding ADR card first.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `projects/ebook-generator/adr/0010-test-tooling.md` §Decision (items 1-4, 8, 9) | how `npm test` runs files; what needs a new ADR |
| `ebook-app/test/helpers/pg.ts` | `startTestPg` |
| `ebook-app/package.json` (the `test` script) | where a run-wide start and stop could go |
| `ebook-app/test/db.test.ts` | one caller, to see the usage |

## Out of scope

- The app's own start-up database (`test/helpers/local-pg.ts`, `src/instrumentation.ts`) → none yet.
- Running test files in parallel: a runner change (ADR 0010 Decision 8) → none yet.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 1 item fixed (a `tsc` error in
  the new test's `spawn` env type, found by `tsc` and fixed before release).
- Measured on this Mac, `npm test`, one at a time, other sessions' work running alongside (so both are noisy):
  - **Before** (master `0550379`): 294 s wall, 280 tests pass; peak 3 embedded Postgres postmasters at once on this
    host (`ps`, sampled every 0.3 s; this count includes other sessions' test runs, which shared the Mac); each of the
    9 test files that call `startTestPg` ran its own `initdb` and cluster, so 9 clusters per run.
  - **After**: 262 s wall (-32 s, -11%), 291 tests pass (11 new, plus 1 unrelated failure below on a first run);
    peak 2 postmasters (the run's one, plus the one each of `pg-shared.test.ts`'s three fixture runs starts for itself);
    1 cluster for the 9 callers.
    The first full run had 1 failure, `test/start-up-database-app.test.ts` AC4 ("left its temporary folder"): it
    compares the `ebook-app-pg-*` folders of the temp dir before and after, and another session's app start-up created
    one in between. The file passed alone straight after (4/4); it does not use `startTestPg`.
  - AC3 checked by test (`ps`, the run folder, and `ipcs -m -p` for the postmaster's pid: after a normal end, a failed
    test and SIGINT to the runner) and by hand: no `ebook-pg-run-*` folder or process after the runs. The owner stops
    the cluster within about 1 s of the runner's end (it polls every 100 ms), so a check made in that second can still see it.
  - `tsc --noEmit` clean; `npm run build` exit 0 (its `node:url` Edge Runtime warning in `src/instrumentation.ts` is
    not from this card); `git status` clean.
- AC5 (ADR 0010 Decision 8): not a runner change: `node:test`, its flags (`--import` hook, `--test-concurrency=1`), which
  files are tests and the `tests/PENDING` rules are untouched; `package.json` is unchanged. Not a second way to reach a
  database: it is still `embedded-postgres` through `startTestPg`, and callers still get a `url` from it (the tests'
  own `pg` client use is as in `db`-adjacent tests already on master). No new ADR needed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: FAIL, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | `test/helpers/pg.ts` `runKey` (`process.env.NODE_TEST_CONTEXT ? process.ppid : process.pid`), with `alive()` counting EPERM as alive | If the runner is SIGKILLed while a test file has not yet made its first `startTestPg` call, the file keeps running as an orphan. Its `process.ppid` is then 1, so the key is `p1` and the owner watches launchd. `kill(1,0)` returns EPERM, which counts as "alive", so the owner never stops. The handoff log says SIGKILL is handled; here it is not. | Reproduced: a fixture whose second test calls `startTestPg`, with `node --test` SIGKILLed 1.5 s in. Owner (watch pid `1`), postgres 42266, its SysV segment and `$TMPDIR/ebook-pg-run-p1` were all still there 72 s later and would have stayed until a reboot or a manual kill. Every later orphan from any checkout would join that cluster. In `npm test` the window is real: `start-up-database.test.ts` and `start-up-database-app.test.ts` only call `startTestPg` after long earlier tests. |
| 2 | Medium | `test/helpers/pg.ts` `ownRun` catch block, and `ensureCluster` checking for `lock/error` before anything else | When the start fails, the owner writes `lock/error` and exits without removing `runDir`. If initdb had already run, the data folder stays too. A later run whose runner gets the same pid (pids wrap about every 5 min here, at about 310/s) reads that stale error and throws at once. | Reproduced: forced an initdb failure and the folder with `lock/error` stayed. Then a stale `ebook-pg-run-p99990/lock/error` with `EBOOK_TEST_PG_RUN=p99990` made `startTestPg()` reject straight away with "The shared test Postgres could not start: stale: ...". Every database test in such a run would fail for a reason that has nothing to do with it. |
| 3 | Medium | `test/helpers/pg.ts` `finish` and the SIGTERM/SIGINT handlers | embedded-postgres registers its own `exit-hook` for SIGINT/SIGTERM. That hook stops the cluster and calls `process.exit` before `finish` reaches `rmSync(runDir)`, so the folder is sometimes left. | SIGTERM to an owner left `cluster.json` and `lock/` behind in 2 of 5 tries (the `p1` owner, and the `p30218` owner while I cleaned up after a mutant). Together with pid reuse this feeds the stale-folder case in #2. |
| 4 | Medium | `test/pg-shared.test.ts` "stop() drops the database even while a connection of the caller is still open" | When the assertion fails, `open.end()` never runs and the open client keeps the file alive. With no per-file timeout, a regression in `stop()` makes the run hang instead of failing. | Mutants M1 (`stop()` drops nothing) and M2 (no `with (force)`) were caught, but each file then hung until my 200 s guard killed it (199.9 s). `npm test` would never finish. |
| 5 | Medium | ADR 0010 Decision 6 and E8 (knowledge repo) | The ADR still says `startTestPg()` "starts one in a temp folder on a random port and deletes it on `stop()`". After this card that is false: one cluster per run, and `stop()` drops only the caller's database. | A test author following Decision 6 who calls `stop()` to simulate the database going down will get "database does not exist", not a server that has gone. The ADR is still `proposed`, so the wording can be corrected. |

Notes: Diff 0550379..eb34bfa, two declared files only; tests first (388d533); no new dependency or runner change. pg-shared alone 11/11. Trial merge onto 1ab38d1: npm test 347 (345 pass, 1 fail = start-up-database-app AC4 machine-wide tmpdir flake, 1 skip), tsc 0, build 0; aborted. Isolation: no cluster-level state used; 6 mutants caught (stop no-op, no force, no watch, no rmdir, own-pid key, one shared db name). Two concurrent runs got two clusters, both 87/87. SIGKILL after joining, SIGINT to group, SIGHUP, normal end, failed test: nothing left within 3 s. Only leak is #1. Ordinary pid reuse not realistic. f02-pay worker-kill uses its own copy (pending p6-f02-11). Speed about 10% faster on the same test set (noisy, load 13-24).
````

  Coordinator decision 2026-12-30 (owner-delegated): Mediums 2, 3 and 4 share the file and feed the same leak or hang,
  so they are fixed in this loop as a recorded exception to rule 6; Medium 5 goes to `known-issues-architecture-part2.md`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC5): seeded in M1's hardening pass. The
  new test file is `ebook-app/test/pg-shared.test.ts`. `package.json` is in `modules:` because a run-wide start may need
  the `test` script; it holds this card apart from `p6-f02-07-per-book-payment` and `p6-f02-pending-test-suites.m2-gathered`.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c (implementer): built on `card/p6-f02-shared-test-postgres` (ebook-app,
  commits `388d533` tests first, failing; then the helper). Design: the first `startTestPg` of a run starts a detached
  owner process (`test/helpers/pg.ts` run as a script, `--run-owner`) that holds one cluster in
  `<tmp>/ebook-pg-run-<key>/`, key = the runner's pid (`NODE_TEST_CONTEXT` set) or the process's own pid (bare `node file`);
  a lock directory makes the start race-free for files started together; callers `create database` their own and `stop()`
  does `drop database ... with (force)`. The owner polls the runner's pid every 100 ms and stops the cluster and removes the
  folder when it is gone (end, failure, SIGINT, SIGKILL). `EBOOK_TEST_PG_RUN` is set in the process, so a child a test
  spawns joins the same run. Added export `testPgRunDir()`. `tests/f02-pay/support.ts` and `tests/f02-quote/support.ts` have
  their own `startTestPg` copies (pending suites, outside `modules:`); they still start a cluster each when their cards land.
  Needs reviewer-code (implementation kind). Not merged.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 1). 
- 2026-12-29 coordinator: `ebook-app/package.json` dropped from `modules:`. The branch never changed it, and the claim was holding `p6-f03-03-placeholder-pictures`.
- 2026-12-30 s-Prashants-MacBook-Pro-f577650c: released to in-progress/. 
