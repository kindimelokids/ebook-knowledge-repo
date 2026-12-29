---
id: p6-f02-shared-test-postgres
title: "One Postgres per test run: each test file gets its own database on one shared cluster"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/helpers/pg.ts, ebook-app/test/pg-shared.test.ts, ebook-app/package.json]
depends_on: []
milestone: M1
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f577650c
claimed_at: 2026-12-29T23:04:18+0530
branch: card/p6-f02-shared-test-postgres
created: 2026-12-29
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

- [ ] AC1 — Given one `npm test` run (and one hand run of `node --import ./test/helpers/tsx-register.ts --test <files>`),
  when any number of test files call `startTestPg`, then at most one embedded Postgres cluster is started for the run, and
  each call answers a `url` to a database created for that call alone (a schema per call is acceptable only if every
  caller's SQL is proved to stay inside it).
- [ ] AC2 — Test isolation is kept: a test shows that two callers in one run, one writing a row and one reading the same
  table, see different data, and that dropping or migrating in one leaves the other unchanged. `stop()` drops only that
  caller's database.
- [ ] AC3 — When the run ends, normally, on a failed test, or on SIGINT, no Postgres process, data folder or SysV shared
  memory segment of the run is left (checked with `ps`, the temp folder and `ipcs -m` before and after).
- [ ] AC4 — `startTestPg`'s signature and answer shape are unchanged, so no test file changes; every existing test passes,
  and the card records `npm test` wall time before and after on this Mac.
- [ ] AC5 — ADR 0010 Decision 8 holds: the card states, with its reason, that its design is neither a runner change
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC5): seeded in M1's hardening pass. The
  new test file is `ebook-app/test/pg-shared.test.ts`. `package.json` is in `modules:` because a run-wide start may need
  the `test` script; it holds this card apart from `p6-f02-07-per-book-payment` and `p6-f02-pending-test-suites.m2-gathered`.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: claimed.
