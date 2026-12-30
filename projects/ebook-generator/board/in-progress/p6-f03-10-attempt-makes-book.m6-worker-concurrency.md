---
id: p6-f03-10-attempt-makes-book.m6-worker-concurrency
title: "The worker reads GENERATION_CONCURRENCY at start-up and makes generation with it"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/worker/index.ts, ebook-app/test/worker-concurrency.test.ts, projects/ebook-generator/architecture/module-map.md]
depends_on: [p6-f03-10-attempt-makes-book.m3-parallel-writes]
milestone: A
repo: both
severity: Medium
source: re-cut of p6-f03-10-attempt-makes-book.m3-parallel-writes (AC4's start-up reading), 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-31T04:42:04+0530
branch: card/p6-f03-10-attempt-makes-book.m6-worker-concurrency
---

# p6-f03-10-attempt-makes-book.m6-worker-concurrency — The worker reads the generation concurrency at start-up

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: the re-cut of `p6-f03-10-attempt-makes-book.m3-parallel-writes` (its handoff log, 2026-12-31 discovery; owner-delegated 2026-12-31:
recommended option). m3 built `GenerationDeps.concurrency` (default 6) and `generation.settingsFromEnv(env)` (`GENERATION_CONCURRENCY`), but
`src/worker/index.ts` passes neither, so the worker runs at 6 whatever the setting says. After this card the worker reads the setting at start-up
like `images` and `render` settings, and the module map's `generation` row says so.

## Acceptance criteria

- [ ] AC1 — Given `GENERATION_CONCURRENCY=3`, when the worker starts (`startWorker(env, options)`), then the `generation` it makes runs 3 at
  a time; given no setting, 6.
- [ ] AC2 — Given `GENERATION_CONCURRENCY` that is not a whole number of 1 or more (`0`, `-1`, `2.5`, `six`), then start-up refuses with a message
  naming the setting, before `db.connect`, as it does for a bad `images` or `render` setting.
- [ ] AC3 — The worker passes `...generation.settingsFromEnv(env)` to `createGeneration`, read with the other settings near the top of
  `startWorker`; the tests of `test/worker-entry.test.ts` pass unchanged.
- [ ] AC4 — `projects/ebook-generator/architecture/module-map.md`'s `generation` row lists `concurrency` among `createGeneration`'s arguments
  (whole number, 1 or more, default 6: writes, pictures and rewrites that many at a time) and `settingsFromEnv(env)` (reads and checks
  `GENERATION_CONCURRENCY`) beside `setup`; the `app` row's worker entry names `GENERATION_CONCURRENCY` among the settings it reads; the
  map's reading line names this card and the ebook-app commit read.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/worker/index.ts` (`startWorker`, the settings read and `createGeneration`) | the wiring |
| `ebook-app/src/modules/generation/index.ts` (`settingsFromEnv`, `GenerationDeps`, on m3's merge) | what to pass |
| `ebook-app/test/worker-entry.test.ts` lines 1-70 and 149-185 (AC4: a worker that cannot start says why) | how a start-up setting is tested today; copy its shape into the new file |
| `projects/ebook-generator/architecture/module-map.md` lines 1-15, the `generation` row and the `app` row | the rows to edit |

## Out of scope

- A judge concurrency read from the environment → `p6-f03-10-attempt-makes-book.m5-parallel-judge` Out of scope.
- The web's composition (`src/app/composition.ts`): its `generation` runs no attempt.
- `poolMax`, `alertOwner` and other settings the worker does not pass yet → `p6-f02-11` AC6.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 planner: filed by the re-cut of `p6-f03-10-attempt-makes-book.m3-parallel-writes` (owner-delegated 2026-12-31: recommended option). Not claimed. `modules:` names `src/worker/index.ts`, not `src/worker`, and a new test file, not `test/worker-entry.test.ts`; the open cards that declare `ebook-app/src/worker` (none in flight, none claimable on 2026-12-31) can still not be in flight with it together, which `claim.sh` refuses (exit 3).
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
