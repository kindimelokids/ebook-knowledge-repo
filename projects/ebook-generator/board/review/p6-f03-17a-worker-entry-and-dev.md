---
id: p6-f03-17a-worker-entry-and-dev
title: "npm run dev starts the web process and a worker that reaches the same database, AI and setups"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/worker, ebook-app/src/instrumentation.ts, ebook-app/package.json, ebook-app/package-lock.json, ebook-app/test/worker-entry.test.ts, ebook-app/test/start-up-database.test.ts, ebook-app/test/package-scripts.test.ts]
depends_on: []
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-30T02:11:34+0530
branch: card/p6-f03-17a-worker-entry-and-dev
created: 2026-12-30
review_round: 1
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

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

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
