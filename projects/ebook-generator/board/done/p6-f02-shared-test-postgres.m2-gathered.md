---
id: p6-f02-shared-test-postgres.m2-gathered
title: "Shared test Postgres: the owner's cleanup keeps its lock until the folder is gone, and the SIGTERM test shows it hit a starting owner"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
severity: Low
modules: [ebook-app/test/helpers/pg.ts, ebook-app/test/pg-shared.test.ts]
depends_on: [p6-f02-shared-test-postgres.m1-gathered]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-30T21:21:27+0530
branch: card/p6-f02-shared-test-postgres.m2-gathered
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p6-f02-shared-test-postgres.m2-gathered — Lows 2 and 3 of round 1 of the m1 card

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

Source: `p6-f02-shared-test-postgres.m1-gathered` round 1 (PASS, 2026-12-30), findings 2 and 3 (Low), verbatim on its done card.
Finding 1 (Medium, the load-dependent time limit) was folded in that card's loop.

## Acceptance criteria

Test first for both: commit the failing test, then the change.

- [ ] AC1 — Round 1 finding 2 (Low) of `p6-f02-shared-test-postgres.m1-gathered`, verbatim below. Done when a waiter cannot start a second owner while the first is still deleting its run folder, and a test shows it (it fails on the helper as it is).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Low | test/helpers/pg.ts:156-157 with :95-105 | When the owner exits, its cleanup deletes the whole run folder in one recursive call. On this APFS disk the folder lists `lock` before `data`, so `lock` is gone while the owner is still deleting the roughly 1000 files in `data/`. In that window the waiter finds no `lock/pid`, creates a new lock and starts owner B. | After a SIGTERM during start: owner A removes `lock`. The waiter, which checks every 50 ms, starts owner B. If B's initdb begins before A has finished deleting `data/`, initdb fails, `lock/error` is written, and the caller throws "could not start". This is the outcome AC2 rules out. A's final removal of the folder also fails (ENOTEMPTY). I did not reproduce it: the Low 2 pair passed 7 times out of 7, because B takes at least ~150 ms to boot. |

- [ ] AC2 — Round 1 finding 3 (Low) of `p6-f02-shared-test-postgres.m1-gathered`, verbatim below. Done when the test fails if the signal did not reach an owner that was still starting (for example, it checks that a second owner served the caller), and it does not pass by luck when the first owner is already serving.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Low | test/pg-shared.test.ts:414-433 | The test "Low 2: SIGTERM to the owner while it starts does not fail the caller" never checks that the signal reached an owner that was still starting. For example, it does not check that a second owner served the caller. | If initdb and start finish within the 100 ms polling step after `data/` appears, the first owner is already serving and the caller already has its URL. The test then passes without testing the fix. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-shared-test-postgres.m1-gathered.md` | §Review: the round 1 verdict |
| `ebook-app/test/helpers/pg.ts` | the helper |
| `ebook-app/test/pg-shared.test.ts` | its tests |

## Out of scope

- The runner, its flags, which files are tests, a second way to reach a database (ADR 0010 Decision 8).
- A SIGKILL during initdb leaving initdb running (noted in the round 1 verdict as out of scope).

## Pre-flight

Round 2 pre-flight (round 1 failed on a High: the AC1 test was timing-dependent). Branch `card/p6-f02-shared-test-postgres.m2-gathered`, head `f8a0707`
(merged with origin/master, `f4296b1`). Choices (owner-delegated 2026-12-30: recommended option): `removeOwnedRunDir(runDir, remove?)` is exported
with an injectable `remover`; the AC1 guard tests the order of removal, not timing; the 6000-file sampler test is dropped (it showed the
lock only by luck, so it is not kept as a guard). Tests first in `2212b9d`, helper in `f8a0707`.

| AC | Evidence | Met |
|---|---|---|
| AC1 | Four tests "Low 2 (AC1)": (1) `removeOwnedRunDir` on a built folder (lock, cluster.json, data with files) with a spying remover: `lock` is removed once, last, and nothing else is in the folder at that call; (2) a lock a waiter makes after the owner's is removed is left in place; (3) a real owner whose runner is gone and (4) a real owner that gets SIGTERM, each run with a `--require` copy of `fs.rmSync` that logs paths: the folder is never removed in one call, and `lock` is the last path removed. Runs of those four tests, 10 each: against the old behaviour (one recursive remove of the folder, same signature) 10 red of 10; against a lock-first mutant 10 red of 10; at head 10 green of 10. At `2212b9d` (tests alone) tests 1 and 2 are red ("the helper does not export removeOwnedRunDir"). Fix: `removeOwnedRunDir` in `test/helpers/pg.ts`. | yes |
| AC2 | Unchanged from round 1 (reviewer: sound, 5/5 idle, 4/4 under load): "Low 2: SIGTERM to the owner while it starts does not fail the caller" checks the first owner never served and a second owner served the caller. | yes |
| Full suite | `npx tsc --noEmit` exit 0; `test/pg-shared.test.ts` 25/25 locally. GitHub run on `f8a0707`: https://github.com/kindimelokids/ebook-app/actions/runs/52791670544, Success (tsc, npm test, build). | yes |

pre-review.sh (final output): `PASS (a)` to `PASS (e)`, `OK pre-review p6-f02-shared-test-postgres.m2-gathered: all checks passed`.

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 1 item fixed (the High of round 1).

## Review

- Reviewer agent: `reviewer-code`
- Round 1: FAIL, 2026-12-30

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/pg-shared.test.ts:472-499 (AC1 test "Low 2: while an owner deletes its run folder, the lock stays until nothing else is left in it"), with test/helpers/pg.ts:154-162 | The AC1 test does not reliably fail without the fix, so AC1's "it fails on the helper as it is" is not met. It passes against the old helper most of the time, and it passes against a helper that removes `lock` first, which is the fault it is named for. The 6000 pad files are in `data/pad`, but embedded-postgres deletes `data/` itself before the helper's cleanup runs. With `persistent: false`, `stop()` runs `fs.rm(databaseDir, {recursive})` at node_modules/embedded-postgres/dist/index.js:267-270. So `lock` is still held while the slow deletion happens. When `removeOwnedRunDir` or the old `rmSync` runs, only `cluster.json` and `lock` are left. That window is a few microseconds, and the sampler hits it by luck. The card's pre-flight claim "fails on `ab3d891`" rests on one lucky run. The finding's own scenario (about 1000 files in `data/` deleted after `lock` is gone) does not happen in this flow. | At ab3d891 (old helper), only that test, repeated 14 times in a scratch copy: it failed 3 times and passed 11 times. Every failure said "...with 1 sample(s) still holding cluster.json". Mutant (the head helper with `rmSync(lock)` first, then everything else): failed 2 of 7 runs, and passed the other 5. The debug output showed about 3000 samples and `unlocked` was 0 or a single `["cluster.json"]`, never `["data","cluster.json"]`. A refactor that reintroduces lock-first deletion would therefore pass this test most of the time, so the guard is mostly decoration. |

Notes:
- Tests ab3d891 before code f035671; diff touches only `test/helpers/pg.ts` and `test/pg-shared.test.ts`. `tsc` exit 0 at both. `pg-shared.test.ts` 22/22 at head. CI run 52785909444: Success on f035671.
- `removeOwnedRunDir` cannot delete a waiter's new lock in the normal path and cannot leave a folder that blocks the next runner. Two pre-existing edge cases (the early-exit branch calling it twice; a waiter's mkdir pair racing `rmdirSync`) are not findings.
- `readdirSync` here lists `cluster.json, data, lock`, so the old `rmSync` did not delete `lock` first on this disk.
- AC2 test sound: 5/5 idle, 4/4 under 36 busy loops on 12 cores (33-41 s). Its failure direction is a false red, never a false green.
````

- Round 2: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| (none Critical or High) | | | | |

Notes:
- Round 2 diff `f4296b1..f8a0707` touches only `test/helpers/pg.ts` and `test/pg-shared.test.ts`; tests 2212b9d before the helper f8a0707. `tsc` exit 0; `pg-shared.test.ts` 25/25. CI run 52791670544: Success on f8a0707 (1028 tests, 917 pass, 0 fail).
- High 1 fixed. "Low 2 (AC1)" tests: head 4/4 green on 6/6 runs; old helper (recursive `rmSync`, remover ignored or used) 0/4 green on 5/5 runs each; lock-first mutant 3/4 red on 5/5 runs (the waiter's-lock test rightly stays green).
- The `--require` preload is not vacuous: both real exit paths are logged; a `rmdirSync(..., {recursive:true})` variant makes all 4 red.
- No production risk: `removeOwnedRunDir` lives only in `test/helpers/pg.ts`; the default remover is unchanged.
- AC2 unchanged from round 1 (sound).
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-77b1158a: filed from `p6-f02-shared-test-postgres.m1-gathered` round 1 findings 2 and 3.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926 (implementer): done on `card/p6-f02-shared-test-postgres.m2-gathered` (head `f035671`), `test/helpers/pg.ts` and `test/pg-shared.test.ts` only. CI Success. Needs reviewer-code. Not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to in-progress/. 
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926 (implementer): round 1 FAIL fixed (the AC1 guard now tests the removal order); head `f8a0707`, CI Success. Needs reviewer-code round 2. Not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 2). 
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: merged into ebook-app master at `f9f2c9c4` (branch head `b092afd`) with `merge-card.sh`, `FACTORY_MERGE_INSTALL='npm ci --offline'`, the AI keys emptied. Suite: `npx tsc --noEmit` and `test/pg-shared.test.ts` with `--test-concurrency=1`: 25/25. coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52794288045

Closure: Passed round 2. Merged at f9f2c9c4 in ebook-app master. The flaky test "Medium 2: a start that fails..." (CI run 52790418582) is `p6-f02-shared-test-postgres.m3-start-fails-flake`.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 2 PASS
