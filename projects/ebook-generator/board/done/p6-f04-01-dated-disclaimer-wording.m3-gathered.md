---
id: p6-f04-01-dated-disclaimer-wording.m3-gathered
title: "A register test that refuses a non-local mode with a draft in force"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/instrumentation.test.ts]
depends_on: [p6-f04-01-dated-disclaimer-wording.m2-gathered]
milestone: side
repo: ebook-app
severity: Medium
source: review of p6-f04-01-dated-disclaimer-wording.m2-gathered round 1, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-30T15:22:00+0530
branch: card/p6-f04-01-dated-disclaimer-wording.m3-gathered
review_round: 1
review_lines: 1
---

# p6-f04-01-dated-disclaimer-wording.m3-gathered — `register` refuses a non-local mode while a draft wording is in force

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: finding 1 of `p6-f04-01-dated-disclaimer-wording.m2-gathered` round 1 (PASS, 2026-12-29). Source: that card's §Review, verbatim below. Models: implementer Sonnet 5.5 at `high`, reviewer `reviewer-code` Opus 5.5 at `high`.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium), word for word, in the table below. Done when `test/instrumentation.test.ts` has a test that makes `register()` read a non-local `APP_MODE` at its guard and see it refuse with a draft wording in force, and the two mutants named in the finding (`mode: 'local'` hard-coded in `register`, and `.catch(() => {})` on the guard) each make it fail. The finding's probe is one way: set `APP_MODE=local` and `DATABASE_URL` to a `startTestPg` URL, call `register()`, then set `APP_MODE=production` before its first `await` resumes. The test may use any way that reaches the guard. Only the test file changes. This card merges before `p6-f01-06`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/instrumentation.test.ts (AC1, AC6 (m2) test); card Pre-flight line 90 and mutant row "`register` passes `'local'` as the mode always" | AC1 asks that `register` refuse to start when the mode is not local, but no test covers that refusal. The card says no `register` test can see it. That is wrong: a test can be written today. A probe set `APP_MODE=local` and `DATABASE_URL` to a `startTestPg` URL, called `register()`, then set `APP_MODE=production` before the first `await` resumed. It rejects with /draft/ on the current code. It also kills both `register` mutants that survive the shipped suite: `mode: 'local'` hard-coded, and `.catch(() => {})` on the guard. | `p6-f02-11` AC5 edits this `register` next: it adds `billing.setup()` and a `jobs` instance. If that edit hard-codes the mode or catches the guard's throw, every test still passes. Once `p6-f01-06` AC5 stops refusing the stand-in outside local mode, the web process then starts in production with all six draft wordings in force. Follow-up card on `test/instrumentation.test.ts`, to merge before `p6-f01-06`. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/instrumentation.ts` | `register`, where the guard is called |
| `ebook-app/test/instrumentation.test.ts` | the file to change |
| `ebook-app/test/helpers/pg.ts` | `startTestPg` |

## Out of scope

- Any file but `test/instrumentation.test.ts`. A change to `register` or to `guardDraftsAtStart`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation) on 2026-12-30, 0 items fixed.

| AC | Evidence | Met? |
|---|---|---|
| AC1: a test makes `register()` read a non-local `APP_MODE` at its guard and refuse with a draft wording in force | `test/instrumentation.test.ts`, test "AC1 (m3)": `APP_MODE=local` and `DATABASE_URL` of a `startTestPg` database, `register()` called, `APP_MODE=production` set before its first `await` resumes; asserts it rejects with /draft/ and that no draft warning was printed. Passes alone: 3 of 3 in the file. | Met |
| AC1: mutant `mode: 'local'` hard-coded in `register` makes it fail | Scratch edit of `src/instrumentation.ts` (reverted, tree clean): `guardDraftsAtStart({ mode: 'local', ... })`. The m3 test failed, 0 pass 1 fail. | Met |
| AC1: mutant `.catch(() => {})` on the guard makes it fail | Scratch edit (reverted): `guardDraftsAtStart({...}).catch(() => {})`. The m3 test failed, 0 pass 1 fail. | Met |
| AC1: only the test file changes | `git diff origin/master...HEAD --stat`: `test/instrumentation.test.ts` only. `pre-review.sh`: all 5 checks PASS (a to e). | Met |

Full suite (`npm test`, load average about 800 on the machine): 888 tests, 747 pass, 103 skipped, 35 fail, 3 cancelled. The 35 failures are all in `order-form-app` (28: "Chrome did not start"), `orders-local-make` (5), `orders-topic-refusal` (2), `pg-shared` (2: "could not create shared memory segment") and `render` (1: 60 s timeout), none of which this change touches. Each file passes when run alone: `order-form-app` 28 of 28, `render` 30 of 30, `pg-shared` 16 of 16, `orders-local-make` and `orders-topic-refusal` together with `--test-concurrency=1` 51 of 51. `tsc --noEmit` clean. `npm run build` not run: no app code changed.

pre-review.sh final output:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) no commit touches src/, so there is nothing the tests must precede
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f04-01-dated-disclaimer-wording.m3-gathered: all checks passed
```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| – | – | – | No Critical, High or Medium findings. | – |

Notes:
- Scope: one file, `test/instrumentation.test.ts` (+23 lines), the declared module. `npx tsc --noEmit` clean. The m3 test passed 5 of 5 runs; the whole file 3 of 3. Full suite not run.
- Timing is deterministic: `register()` runs synchronously up to `await databaseUrl()`, the `await` yields to the microtask queue, and the test sets `APP_MODE=production` in the next synchronous statements. No timer, I/O or scheduler involved.
- Mutant 1 (`mode: 'local'` hard-coded at the guard) and Mutant 2 (`.catch(() => {})` on the guard) each fail the test with "Missing expected rejection".
- Unmutated: passes, rejects with /draft/, and asserts no draft warning was printed.
- Cleanup: the `finally` block restores the `console.warn` mock, awaits `pg.stop()`, and restores or deletes `APP_MODE` and `DATABASE_URL` correctly. No env leaks between tests.
- Not verified: the card's 35 full-suite failures, and the commit order (pre-review.sh reported passed).
````


- Closure: Passed. No findings; merged at 02480b6.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9 (implementer): seeded from `p6-f04-01-dated-disclaimer-wording.m2-gathered` round 1, finding 1. Not claimed. Coordinator decision 2026-12-29 (owner-delegated): added to `p6-f01-06`'s `depends_on`, so it merges before f01-06.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer): added one test to `test/instrumentation.test.ts`, commit 2e4834d on `card/p6-f04-01-dated-disclaimer-wording.m3-gathered`. It passes against the current `register` and fails under both named mutants (checked by scratch edits to `src/instrumentation.ts`, reverted). The card is a test over code that already behaves, so there was no failing-first run on the real code; the mutants stand in for it. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). 
- 2026-12-30 coordinator: narrow merge suite under host load (`npx tsc --noEmit` and `test/instrumentation.test.ts`, 3 of 3, via `merge-card.sh` with `FACTORY_MERGE_INSTALL='npm ci --offline'` and the AI keys emptied). Merged into app master at 02480b6.

- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 1 PASS
