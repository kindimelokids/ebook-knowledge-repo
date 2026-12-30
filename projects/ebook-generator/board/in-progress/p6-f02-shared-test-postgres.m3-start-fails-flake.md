---
id: p6-f02-shared-test-postgres.m3-start-fails-flake
title: "Shared test Postgres: the test 'Medium 2: a start that fails removes the run folder' failed once on CI and passed on the re-run"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: Low
modules: [ebook-app/test/helpers/pg.ts, ebook-app/test/pg-shared.test.ts]
depends_on: [p6-f02-shared-test-postgres.m2-gathered]
milestone: side
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-30T22:27:04+0530
branch: card/p6-f02-shared-test-postgres.m3-start-fails-flake
---

# p6-f02-shared-test-postgres.m3-start-fails-flake — a flaky test in `pg-shared.test.ts`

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

Source: found while closing `p6-f02-shared-test-postgres.m2-gathered` (2026-12-30). `test/pg-shared.test.ts:354`, the test
"Medium 2: a start that fails removes the run folder and its data, and says why", failed once on GitHub run 52790418582
(https://github.com/kindimelokids/ebook-app/actions/runs/52790418582), at a commit unrelated to this helper, and passed on the re-run.
A test that fails by chance costs every later card a re-run.

## Acceptance criteria

- [ ] AC1 — The timing dependency of that test (the helper's wait, the folder's removal, or the test's own check) is found and named on the card, with the evidence (the CI log of the failed run, or a local run that reproduces it).
- [ ] AC2 — The test is made deterministic: it no longer depends on the machine's speed or load for its result. Test first where a test can show the cause; otherwise name why not.
- [ ] AC3 — The test, or the pair of tests around it that share the cause, is green 10 of 10 runs in a row, the count recorded on the card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/test/helpers/pg.ts` | the helper |
| `ebook-app/test/pg-shared.test.ts` | its tests |

## Out of scope

- The runner, its flags, which files are tests, a second way to reach a database (ADR 0010 Decision 8).
- Any other test of the file that did not fail.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30: filed while closing `p6-f02-shared-test-postgres.m2-gathered` (coordinator instruction).
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
