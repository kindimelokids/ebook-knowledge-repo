---
id: p6-f03-17a-worker-entry-and-dev
title: "npm run dev starts the web process and a worker that reaches the same database, AI and setups"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/worker, ebook-app/src/instrumentation.ts, ebook-app/package.json, ebook-app/package-lock.json, ebook-app/test/worker-entry.test.ts, ebook-app/test/start-up-database.test.ts, ebook-app/test/package-scripts.test.ts]
depends_on: []
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-30T02:11:34+0530
branch: card/p6-f03-17a-worker-entry-and-dev
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p6-f03-17a-worker-entry-and-dev — `npm run dev` starts the web process and its worker

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

The owner types `npm run dev` once and gets both processes milestone A needs: the web process as today, and the worker
(`src/worker/index.ts`, map row `app`, decision D1 of 2026-12-30), which reaches the same database, chooses its AI by
the same rule as the web, runs the same `setup()` calls, and stops visibly if it dies. A named exception to cutting by
behaviour (coordinator decision 2026-12-30, round 1 of `p5-replan-milestones-a-f`, finding 3): it is the start-up half
of "one attempt in the worker", built beside `p6-f03-04` and `-05` so that A's path does not wait for it.

## Why these dependencies

None open. It holds no module that `p6-f03-04`, `-05` or `-10` holds. `p6-f03-17-one-attempt-in-the-worker` follows it
(it adds `generation.setup()` and the `generation.attempts` handler to what this card starts).

## Acceptance criteria

- [x] AC1 — Given the worker starts, then it gets its database as the web process does (`DATABASE_URL`, else local
  mode's embedded Postgres through `src/instrumentation.ts`'s `databaseUrl`), and waits for it, with a bound and a
  clear message when it is never reached, if the worker starts before the web process has started Postgres
  (`known-issues-f02.md` §p6-f02-recut-05 round 2, finding 6 (b)).
- [x] AC2 — Given its settings, then the worker reads `.env.local` as `next dev` does, and builds its AI with
  `makeAi(env)` from `src/app/ai.ts`, the web's own rule: in local mode the no-network fake unless `AI_LIVE=on`, then
  the provider `settingsFromEnv(env)` names (DeepSeek by default); `images` by setting (`p6-f03-03` AC4) and `blob-store`
  with its local folder (`known-issues-f03.md` §4, finding 4); `render` is a named slot left unwired, which
  `p6-f03-17c-render-in-worker` fills with the Typst adapter once `p6-f03-05` exists. A test shows web and worker pick
  the same AI for the same env. No agent edits `.env.local`: `AI_LIVE=on` and the key are the owner's
  (`plans/milestones.md` §A, the demo).
- [x] AC3 — Given start-up in either role, then both run one list of `setup()` calls: the web's present four, then
  `validator`'s, `library`'s and `images`' (built, done), in the order `test/start-up-database.test.ts` checks, so a
  setup added to the list later runs in both; the worker's `jobs` instance is built in the worker role; a second start
  on the same database is ready again.
- [x] AC4 — Given `npm run dev`, then it starts `APP_MODE=local next dev` and the worker, with no new npm dependency;
  when the worker exits, both stop and the worker's error is shown (no restart: `known-issues-adr.md` §ADR 0002 round
  1, finding 5); `test/package-scripts.test.ts` checks the script.
- [x] AC5 — Given a fresh test database, then a test starts the worker entry as Node runs it, with no bundler
  (`known-issues-architecture-part2.md` §7, finding 2), sees it ready, and stops it with nothing left running.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/milestones.md` §A My first book, locally | the demo, and the owner's one-time setup |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `app`, `jobs`, `db`), §Files no module owns | the worker entry; test files (c), (d) |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision | the worker process |
| `ebook-app/src/app/ai.ts`, `ebook-app/src/instrumentation.ts` | the AI rule and the start-up this card shares |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p6-f02-recut-05 round 2, findings 5-7 | AC1; finding 7 is AC2's adapters |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9 | AC2's adapters (finding 4) |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9; §ADR 0002 fix card .f1-retention-sweep, finding 6 | AC4 (finding 5); a Mac asleep mid-job (finding 3); `jobs`' migration before pg-boss's schema |
| `projects/ebook-generator/architecture/known-issues-architecture-part2.md` §2 (items 1, 2), §7, §11 (finding 8), §17, §18 | the worker's half of start-up; pool size; how the worker loads TypeScript; `AI_LIVE`; test-file rule (d) |

## Out of scope

- `generation.setup()`, the `generation.attempts` handler → `p6-f03-17`. A worker that restarts itself, the owner
  alert, the worker's start-up disclaimer check, billing subscriptions → `p6-f02-11` (C).
- Every other adapter by setting (`p6-f03-worker-adapters`, C). The map's `app` row → the next card that holds
  `architecture/module-map.md` (`plans/known-issues-plans.md` §9).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 1 item fixed (AC3's test did not show
  the worker role; it now asserts the `jobs.lost` schedule, which only a worker makes, and fails with `role: 'web'`).
- App branch `card/p6-f03-17a-worker-entry-and-dev` at `ed2be94` (after the suite: one doc-comment commit naming the render
  slot's card, `tsc` and `test/worker-entry.test.ts` 9 of 9 rerun on it), based on origin/master `40a7efe`; tests first at `b92f243`.
- Full `npm test` 543 of 543 pass; `tsc --noEmit` clean; `npm run build` succeeds (run one at a time, after the last commit).
- Smoke run, this Mac, free ports, no `.env.local`: `APP_MODE=local IMAGE_PROVIDER=placeholder node src/worker/dev.ts`
  printed `worker ready`, `/new` answered 200, SIGTERM ended runner, web, worker and Postgres. Without `IMAGE_PROVIDER` the
  worker printed its one-line error, the runner said "The worker stopped (exit code 1) … Stopping the web process too",
  exit 1, nothing left running.
- `pre-review.sh` output:
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f03-17a-worker-entry-and-dev: all checks passed
  ```
- Round 2 pre-flight, 2026-12-30: branch rebased onto origin/master `c61c7b8`, now at `0b0f9be`; round-1 tests first at
  `a70f9ff` (H1 two `loadEnvFiles` modes and a spawned worker under `NODE_ENV=test`; M2, M3 and M4 failed or were missing;
  the M3 tests passed on the old code, being coverage, and fail on a mutant dropping `57P03` or the database wait). Full `npm test`
  588 of 588; `tsc --noEmit` clean; `npm run build` succeeds, one at a time. `pre-review.sh`: (a)-(e) PASS, "OK pre-review
  p6-f03-17a-worker-entry-and-dev: all checks passed". Trees clean and pushed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: FAIL, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 high). Verdict verbatim:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/worker/index.ts:20-29 (`ENV_FILES`, `loadEnvFiles`), :76 | AC2 says the worker reads its settings "as `next dev` does", but it reads `.env.local` (and `.env.development*`) whatever `NODE_ENV` is. Next's loader (`@next/env` `loadEnvConfig`) uses mode `test` when `NODE_ENV=test`: it skips `.env.local` and reads `.env.test.local`, `.env.test`, `.env`. Shown on a synthetic folder holding `.env.local` with `IMAGE_PROVIDER=placeholder` and `AI_LIVE=on`, run with `NODE_ENV=test`: Next loaded no files and set neither variable; `loadEnvFiles` set both. | The pending suite on master, `tests/f03-generation/startup.test.ts:62`, starts the worker with `cwd` the repo root and `NODE_ENV: 'test'`. Its case at `:94` expects "IMAGE_PROVIDER unset → the worker stops". The owner's checkout has a `.env.local`, and this card's handoff tells the owner to put `IMAGE_PROVIDER=placeholder` in it. There the worker picks that value up, becomes ready instead of exiting, and the case fails on its 90 s wait (p6-f03-12's run). Card worktrees have no `.env.local`, so no implementer or reviewer will see it. Second effect: the demo's `AI_LIVE=on` and the owner's real key, both in `.env.local`, reach any worker a test starts from the repo root. Only a test that blanks them is safe, which `test/helpers/server.ts:39-41` does for the web. When p6-f03-17 runs attempts in a spawned worker, the owner's `npm test` can make paid DeepSeek calls. |
| 2 | Medium | src/worker/dev.ts:19 | `runBoth` has no `'error'` listener on either child. A spawn failure (ENOENT) throws an uncaught exception in the runner and leaves the other child running. | Reproduced with the web command missing: the runner crashed with "Unhandled 'error' event … spawn ENOENT", exit 1, and the stand-in worker kept running with parent 1. Real trigger: `node src/worker/dev.ts` (the handoff's own smoke command) from a shell whose PATH lacks `node_modules/.bin`. The orphaned worker waits 120 s in local mode, or runs indefinitely when `DATABASE_URL` is set. That breaks "either exiting stops the other". |
| 3 | Medium | src/instrumentation.ts:47-48 | The wait on `3D000` (database not created yet) and `57P03` (starting up) has no test. A mutant that drops `3D000` survives the suite; the AC1 test only reaches the window by timing luck. | If that branch regresses, the first `npm run dev` on a fresh `LOCAL_PG_DIR` fails some of the time. That happens when the worker polls between the web's `server.start()` and its `create database ebook`. The worker then refuses with the misleading "LOCAL_PG_PORT … is answered by a server that is not this checkout's Postgres (database "ebook" does not exist)". |
| 4 | Medium | src/instrumentation.ts:68 | The worker-mode refusal of another checkout's Postgres (`real(found) !== real(dir)`) has no test. A mutant that deletes it survives. | If that check regresses, a worker whose `LOCAL_PG_PORT` is answered by another checkout's Postgres runs every `setup()` migration and installs pg-boss's schema in that checkout's `ebook` database. Only after that does the web refuse and the runner stop both. |
| 5 | Low | src/worker/index.ts:43-46 | "Reads every setting first, so a missing one stops it before anything is opened" has no test. A mutant that moves `images.settingsFromEnv` after `databaseUrl` and `db.connect` survives. | In local mode with no web running, a missing `IMAGE_PROVIDER` would be reported only after the 120 s database wait. |
| 6 | Low | src/worker/dev.ts (the `process.on('SIGINT', stopBoth)` line) | The runner's SIGINT handler has no test. A mutant that removes it survives. | Little effect: Ctrl-C sends SIGINT to the whole process group anyway (checked live: nothing was left). A runner sent SIGINT alone, without its group, would die and leave both children running. |
| 7 | Low | src/instrumentation.ts:87 | The comment says the exit hook's SIGTERM is one "a waiting worker handles itself". The worker installs its handlers only after `worker ready`. The hook's harm was to the ready worker (exit 143 instead of 0); mutant M15 confirms that. | A reader who later moves the import back for the web believes only the waiting phase matters. |

Notes: Diff 40a7efe..ed2be94, 7 files, all declared, tests first. Trial merge onto 894c19f: 569 tests, 568 pass, 0 fail, 1 skip; tsc clean; build 0. Live npm run dev stopped four ways, with nothing left. Mutants: 20 of 24 killed; the survivors are #3-#6. Web and worker share makeAi. The fake AI cannot make a book in 17a. The worker never starts Postgres. The lazy import does not affect the web or the shared test Postgres. No key printed. `worker ready` does not say whether the AI is fake or live (for p6-f03-17).
````

- Round 2: PASS, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 high). Verdict verbatim:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/instrumentation.ts:60 | In the waiting loop, nothing tests the immediate refusal of a probe error that is neither "nothing listens" nor 57P03. A mutant that deletes the `throw taken(...)` line, so every error counts as "starting", survives all 15 tests in `test/worker-entry.test.ts`. | If that regresses, a server on `LOCAL_PG_PORT` that is not Postgres, or a Postgres with another password, makes the worker wait 120 s and then say "No database answered", instead of refusing at once and naming the port. The harm is small: the web refuses at once and the runner stops both. |
| 2 | Low | src/instrumentation.ts:64 | Nothing tests the `real()` (realpath) side of the other-checkout check. A mutant that compares the raw strings (`found !== dir`) survives. I ran the current code live and it accepts this checkout's own Postgres in all four spellings I tried: a symlink on the web side, a symlink on the worker side, `/tmp` against `/private/tmp`, and a path with `x/..` in it. | If that regresses, a Postgres of this checkout left running from a start through another spelling of its path (a symlinked checkout, `/tmp` against `/private/tmp`) is refused by the worker as "another checkout's", and `npm run dev` stops. |

Notes: Diff c61c7b8..0b0f9be, 7 files, all declared, tests first. Not a chain card. H1 closed: `loadEnvConfig(dir, true)`; under NODE_ENV=test no .env.local value is read; the pending startup.test case passes with the file present; precedence matches Next. Mutants: 7 of 9 killed; the survivors are the two Lows. M3 has no race (the probe connects to `postgres`; migrations take an advisory lock). Live npm run dev was stopped five ways, with nothing left. Trial merge: 588 tests, 587 pass, 0 fail, 1 skip; tsc clean; build 0.
````

Closure: Passed. Round 2 Lows 1-2 appended to `p6-f03-17a-worker-entry-and-dev.m1-gathered` (AC4, AC5); round 1 Lows 5-7 are its AC1-AC3.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f` round 1, finding 3): split out of
  `p6-f03-17` by the coordinator's decision (owner-delegated: recommended option). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f1-render-in-worker`; coordinator decision, owner-delegated: recommended option): AC2's `render` part becomes a named slot this card leaves unwired, for `p6-f03-17c` (`render` does not exist until `p6-f03-05`; round 2, finding 1). The implementer was told so by the coordinator. Nothing else changed.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: coordinator decision 2026-12-30 (owner-delegated: recommended option), quoted:
  "A plan review found that `p6-f03-17a` cannot wire `render`: the `render` module (`p6-f03-05`) is not built yet, and 17a
  does not depend on it. In 17a, wire every adapter except the Typst `render`, and leave a clearly named slot for it. The
  real render wiring and the f03-05 AC5 start-up check (naming a missing Typst or fonts) move to a new split fix card
  that depends on f03-05 and 17a." The slot: `startWorker`'s doc comment in `src/worker/index.ts` names it and
  `p6-f03-17c-render-in-worker`, beside `images.connect` and `blobs.connect`. No render code was written.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915 (implementer): built, released to review. What and why:
  - `src/worker/index.ts`: `startWorker(env, {fetch?, record?}) → {ai, jobs, stop}` and its `node` entry. Reads every
    setting first (`images.settingsFromEnv`, `makeAi`, `LOCAL_BLOB_DIR`), then the database, then the shared setups,
    `createJobs({role: 'worker'}).start()`, `images.connect`, `blob-store` on `localFolder(LOCAL_BLOB_DIR || .tmp/blobs)`.
    `loadEnvFiles(dir, env)` reads `.env.development.local`, `.env.local`, `.env.development`, `.env` as `next dev`
    does (shell wins, first file wins; no `$VAR` expansion, which Next's loader does). Ready line: `worker ready`.
  - `src/worker/dev.ts`: `npm run dev` = `APP_MODE=local node src/worker/dev.ts`, which runs `next dev` and the worker;
    either exiting stops the other and the runner exits with its code; no restart.
  - `src/instrumentation.ts`: `SETUP_MODULES` (the four, then `validator`, `library`, `images`) and `setUpModules(load)`,
    run by `register` and the worker. `databaseUrl(env, {waitMs})` (the worker's form) starts no Postgres and creates no
    database: it waits for the web's, so the two never race to start one; past the bound (120 s) it refuses naming
    `LOCAL_PG_PORT` and `npm run dev`. `embedded-postgres` is now imported only when starting one: its exit hook turned
    a waiting worker's SIGTERM into exit 143.
  - New settings, for the next map/surface sync (`plans/known-issues-plans.md` §9 carries the `app` row):
    `LOCAL_BLOB_DIR` (blob-store's local folder, default `.tmp/blobs`, git-ignored); `f08-12` should read the same one.
  - For the owner's one-time setup (milestones §A): ADR 0005 Decision 6a needs `IMAGE_PROVIDER=placeholder` in
    `ebook-app/.env.local`; without it the worker stops at start, and `npm run dev` with it. `milestones.md` §A's setup
    list does not name it yet.
  - Pre-existing, not this card's: `next dev` and `next build` warn about Node modules in `instrumentation.ts` for the
    edge runtime (the file's own comment records it).
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). implementation complete; 543/543, tsc, build green; render slot for p6-f03-17c
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: released to in-progress/. round 1 FAIL on H1; fixing H1 and M2-M4 (coordinator decision)
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915 (implementer, round 1 fixes): coordinator decision 2026-12-30: fix H1 and
  Mediums 2-4 in this loop (a recorded exception to rule 6); Lows 5-7 seeded as `p6-f03-17a-worker-entry-and-dev.m1-gathered`
  (depends on `p6-f03-17c-render-in-worker`, which shares `src/worker`).
  - H1: `loadEnvFiles(dir)` now calls `@next/env`'s `loadEnvConfig(dir, true)` (installed with `next`; not added to
    `package.json`, by the coordinator's decision), so under `NODE_ENV=test` `.env.local` is never read. The test helper that
    spawns the worker sets `NODE_ENV=test` and passes only PATH, HOME, TMPDIR and what the test names, so no `.env.local`
    and no shell key reach a worker a test starts.
  - M2: `runBoth` listens for `'error'` on both children; one that cannot start is reported ("The web process did not start:
    … ENOENT"), counts as exit 1, and the other is stopped.
  - M3/M4: the waiting `databaseUrl` asks the `postgres` database for the data folder first, so another checkout's server is
    refused at once (no `setup()` runs there); it then waits while the server is starting (57P03) or `ebook` does not exist yet
    (a query, no longer the 3D000 error). Tests: a stand-in server answering 57P03; a real cluster whose `ebook` was dropped
    and made again; the shared test cluster as another checkout's.
  - `plans/milestones.md` §A setup now names `IMAGE_PROVIDER=placeholder` (no in-flight card held `plans/`).
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 2). round 1 H1 and M2-M4 fixed; 588/588, tsc, build green
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: closed. Round 2 PASS; merged by `merge-card.sh` into ebook-app master at
  `09f1005` (it lost one race to `p6-f08-12`'s merge and re-merged; its suite 601 pass, 0 fail, 1 skip). Follow-ups:
  `p6-f03-17a-worker-entry-and-dev.m1-gathered` (round 1 Lows 5-7, round 2 Lows 1-2). Next on the path: `p6-f03-17`
  builds on `startWorker`'s `{ai, jobs}`; `p6-f03-17c` fills the `render` slot.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: released to done/. Passed: round 2 VERDICT: PASS
