---
id: p6-f03-10-attempt-makes-book.m6-worker-concurrency
title: "The worker reads GENERATION_CONCURRENCY at start-up and makes generation with it"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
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
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 1 item fixed (a `generation` namespace import would sit in the TDZ of `startWorker`'s own `let generation`: imported as `settingsFromEnv as generationSettingsFromEnv` instead).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-10-attempt-makes-book.m6-worker-concurrency at `9dfa8a3` (base `7e45251`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 6 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 5 file(s), 5 pass, 0 fail: `test/orders-local-make.test.ts` pass, `test/package-scripts.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/worker-concurrency.test.ts:105` m6 AC1: with GENERATION_CONCURRENCY=3 the worker's generation writes 3 parts at a time (pass, 2e12951); `test/worker-concurrency.test.ts:109` m6 AC1: with no GENERATION_CONCURRENCY the worker's generation writes 6 parts at a time (pass, 2e12951) | yes |
  | AC2 | `test/worker-concurrency.test.ts:134` m6 AC2: GENERATION_CONCURRENCY=${bad} stops the worker at start-up, naming the setting, before the database is connected (pass, 2e12951) | yes |
  | AC3 | `src/worker/index.ts:60` reads `generationSettingsFromEnv(env)` (the module's `settingsFromEnv`, renamed at the import, line 10, because `startWorker`'s own `let generation` would hide a namespace `generation`) right after `images.settingsFromEnv` and `render.settingsFromEnv`; `:92` spreads it into `createGeneration`; `test/worker-entry.test.ts` unchanged (`git diff 1f02336..9dfa8a3 -- test/worker-entry.test.ts` is empty) and passes above and in the full-suite CI run https://github.com/kindimelokids/ebook-app/actions/runs/52860890554 (Success on `9dfa8a3`) | yes |
  | AC4 | knowledge-repo `198fb844`: `module-map.md` `generation` row: `settingsFromEnv(env) → {concurrency}` beside `setup()` and `concurrency?` among `createGeneration`'s arguments (whole number, 1 or more, default 6, writes, pictures and rewrites that many at a time); `app` row: the worker entry reads `GENERATION_CONCURRENCY` with `images`' and `render`'s settings and makes `generation` with `generation.settingsFromEnv(env)`; the reading line names this card and ebook-app `9dfa8a3` | yes |

  ```
  pre-review p6-f03-10-attempt-makes-book.m6-worker-concurrency: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-41/p6-f03-10-attempt-makes-book.m6-worker-concurrency
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (2e12951) precedes the first commit that touches src/ (9dfa8a3)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 5 test file(s) are this card's: test/orders-local-make.test.ts test/package-scripts.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/startup.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/package-scripts.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  REVIEW light (effort medium): 6 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f03-10-attempt-makes-book.m6-worker-concurrency: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | ebook-app test/worker-concurrency.test.ts:24,66 | The AC1 tests pass only if all k parts are inside `fetch` during the same 150 ms window. Before it reaches `fetch`, each part runs a `step()` database lookup (attempt.ts, `write`/`atMost`). | No failure seen. It passed at a load of 20 to 30 here, in CI, and in pre-review. In theory, if Postgres is starved so the k-th part's lookup ends more than 150 ms after the first part's fetch starts, the peak falls below 3 or 6. That would be a false failure, never a false pass. |
| 2 | Low | ebook-app test/worker-concurrency.test.ts:133-146 | If a regression accepts `0` in `settingsFromEnv`, the AC2 test for `0` does not fail cleanly. It hangs until its 30 s timeout because `setUpModules` queries a server that never answers. The worker stays connected, so the `-1`, `2.5` and `six` tests that follow also fail. | The mutant is still caught (4 failures). The cost is a slow, confusing failure report. No failure scenario identified beyond that. |

Notes:
- Judge concurrency omitted: acceptable per the card's Out of scope; the worker's validator keeps the default of 6, so GENERATION_CONCURRENCY=1 still judges 6 chapters at once (worth knowing for m5's follow-up). Not a finding.
- settingsFromEnv and createGeneration refuse the same values; the error names GENERATION_CONCURRENCY and the raw value; 0, -1, 2.5, six all fail before db.connect.
- AC3 import rename acceptable (a `generation` namespace would hit startWorker's uninitialised `let generation`).
- Light tier matches; diff 1f02336..9dfa8a3 touches declared modules only; tests first (2e12951); module map 198fb844 meets AC4.
- worker-concurrency and worker-entry pass; CI 52860890554 for the rest.
- Mutants caught: ignore the setting; read it after db.connect; accept 0.
````

- Round 1 folds (coordinator exception to rule 6, 2026-12-31): L1 folded, app commit `dc5abde`: AC1's fake AI holds each chapter and back cover at a barrier until the expected number are under way (at most 5 s), then 150 ms more, so a database step between parts cannot lower the peak, and a part begun beyond the concurrency still raises it. L2 folded, same commit: each AC2 case races its start-up against a 5 s refusal limit, then closes the stand-in server before `db.close()`, so a start that did not refuse lets go of the database; under a scratch mutant that accepts `0` (not committed), the `0` case fails in 7 s naming the 5 s limit, and `-1`, `2.5` and `six` still pass.
- Closure: Passed (round 1 `VERDICT: PASS`, L1 and L2 folded under a coordinator exception to rule 6), 2026-12-31. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--ci`) as `05f550d` on the app's master, branch head `30a507a`. coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52868316754 (`30a507a`, Success). Merge suite: `test/worker-concurrency.test.ts`, 6 of 6.

## Handoff log

- 2026-12-31 planner: filed by the re-cut of `p6-f03-10-attempt-makes-book.m3-parallel-writes` (owner-delegated 2026-12-31: recommended option). Not claimed. `modules:` names `src/worker/index.ts`, not `src/worker`, and a new test file, not `test/worker-entry.test.ts`; the open cards that declare `ebook-app/src/worker` (none in flight, none claimable on 2026-12-31) can still not be in flight with it together, which `claim.sh` refuses (exit 3).
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: pre-review at `9dfa8a3`: OK, all checks passed; the card's tests 5 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 1). CI https://github.com/kindimelokids/ebook-app/actions/runs/52860890554 Success on 9dfa8a3; tier light
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: round 1 PASS, L1 and L2 folded (`dc5abde`). Merge attempts: CI Success on `3ab4203` (run 52865737388) and `cc3c3eb` (run 52867062271), each overtaken by a master move before the merge; the third, `30a507a` (run 52868316754), merged as `05f550d`.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: released to done/. round 1 PASS; Lows folded
