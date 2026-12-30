---
id: p6-f02-shared-test-postgres.m1-gathered
title: "Shared test Postgres: runner re-check in the wait loop, SIGTERM during start, three cleanup branches pinned by tests"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/helpers/pg.ts, ebook-app/test/pg-shared.test.ts]
depends_on: [p6-f02-shared-test-postgres]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-77b1158a
claimed_at: 2026-12-30T15:26:21+0530
branch: card/p6-f02-shared-test-postgres.m1-gathered
created: 2026-12-30
milestone: side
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-f577650c: filed from `p6-f02-shared-test-postgres` round 2 findings 1-3.
- 2026-12-30 s-Prashants-MacBook-Pro-77b1158a: claimed.
