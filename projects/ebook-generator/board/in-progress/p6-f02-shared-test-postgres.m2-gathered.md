---
id: p6-f02-shared-test-postgres.m2-gathered
title: "Shared test Postgres: the owner's cleanup keeps its lock until the folder is gone, and the SIGTERM test shows it hit a starting owner"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: Low
modules: [ebook-app/test/helpers/pg.ts, ebook-app/test/pg-shared.test.ts]
depends_on: [p6-f02-shared-test-postgres.m1-gathered]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-30T21:21:27+0530
branch: card/p6-f02-shared-test-postgres.m2-gathered
created: 2026-12-30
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-77b1158a: filed from `p6-f02-shared-test-postgres.m1-gathered` round 1 findings 2 and 3.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
