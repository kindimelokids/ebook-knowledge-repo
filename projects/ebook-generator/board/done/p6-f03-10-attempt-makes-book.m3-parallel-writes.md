---
id: p6-f03-10-attempt-makes-book.m3-parallel-writes
title: "Write chapters, make pictures and rewrite parts several at a time"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/generation, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.m1-gathered]
milestone: A
repo: ebook-app
severity: Medium
source: p4-premium-attempt-time-measured round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-31T01:39:25+0530
branch: card/p6-f03-10-attempt-makes-book.m3-parallel-writes
review_round: 2
review_lines: 1
---

# p6-f03-10-attempt-makes-book.m3-parallel-writes — Write chapters, make pictures and rewrite parts several at a time

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p4-premium-attempt-time-measured` (`prototypes/render-time/README.md` §A whole Premium attempt). The attempt writes its 46 parts, makes
its 46 pictures and judges its 45 chapters one call after another (`attempt.ts`), so at the real text's per-call times the writing alone is
17.4 min (11.7 min at 1.0 call a part, `UNVERIFIED`) of N2's 30, and a whole 300-page Premium attempt does not fit. Write chapters, make
pictures and judge parts several at a time, with a bounded concurrency (a setting, default 6), keeping each part's retries, the metering and the
idempotent steps. By that card's model, a Premium 300-page attempt then fits N2.

Re-cut 2026-12-31 (owner-delegated: recommended option): this card is `generation`'s part only. Judging chapters several at a time
went to `p6-f03-10-attempt-makes-book.m5-parallel-judge` (`validator`), and the worker reading the setting at start-up went to
`p6-f03-10-attempt-makes-book.m6-worker-concurrency` (`src/worker`, the module map's `generation` row).

## Acceptance criteria

- [ ] AC1 — Given a fake writer and fake picture maker with a per-call delay, when an attempt of n chapters runs with concurrency k,
  then its wall time is at most about ceil(n/k) x the call time for each of the three stages inside `generation`: the first writes, the
  pictures, and each run of a fit change's or a check's rewrites (a test with delays, with a stated margin). The judge's own chapters are
  `p6-f03-10-attempt-makes-book.m5-parallel-judge`'s (re-cut 2026-12-31).
- [ ] AC2 — Then the stored parts are in the same order as before (chapter order, picture order), whatever order the calls finish in; a step a
  crash retry already finished is not run again; metering records each call once.
- [ ] AC3 — Then a part that fails fails only itself: its retries and regenerations are its own, and the other parts' results are kept.
- [ ] AC4 — The concurrency is `generation`'s own setting: `GenerationDeps.concurrency`, default 6, checked by `createGeneration` at start-up
  (a whole number, 1 or more), and `generation.settingsFromEnv(env)` reads and checks `GENERATION_CONCURRENCY`; 1 gives today's order of
  calls. The worker passing it (`src/worker/index.ts`) and the module map's row are
  `p6-f03-10-attempt-makes-book.m6-worker-concurrency`'s (re-cut 2026-12-31).
- [ ] AC5 — Re-run `projects/ebook-generator/prototypes/render-time/attempt-time.ts` (README §A whole Premium attempt) against the card's
  merge and commit the new rows and summary; state whether a 300-page Premium attempt now fits N2 with the real per-call times
  (`attempt-summary.py`), each real-adapter figure tagged measured or `UNVERIFIED`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/generation/attempt.ts`, `run.ts`, `store.ts` | the sequential `for` loops, the steps |
| `ebook-app/test/generation.test.ts` | the tests this must keep passing |
| `projects/ebook-generator/prototypes/render-time/README.md` §A whole Premium attempt | the measurement and the arithmetic |

## Out of scope

A real picture's time (`p4-09`); the fit's first plan; the writer's own retries (`writer`); a second attempt's policy.
Judging a book's chapters several at a time inside `validator`'s `judge` → `p6-f03-10-attempt-makes-book.m5-parallel-judge`.
The worker passing `settingsFromEnv(env)` to `createGeneration`, and the module map's `generation` row → `p6-f03-10-attempt-makes-book.m6-worker-concurrency`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 2 items fixed (`aa8832b`, `5471d85`: tests of how many at once, and of the fit's rewrites in the order asked, that a loaded machine made flaky). After the re-cut (planner, 2026-12-31) AC1-AC5 are met as written; origin/master merged in at `7a788af` (no file of `generation` changed). Round 1's findings 1-5 folded as tests only at `bb2e13f`, each test failing under the reviewer's mutant for it (run by hand, src restored); finding 6 accepted as stated. Full suite in CI on `bb2e13f`: Success, https://github.com/kindimelokids/ebook-app/actions/runs/52835529093 (earlier on `7a788af`: run 52830665867, Success).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-10-attempt-makes-book.m3-parallel-writes at `bb2e13f` (base `211e6bd`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 160 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 5 file(s), 5 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/worker-entry.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/generation.test.ts:1150` m3 AC1: with concurrency 4, the 12 first writes and the 12 pictures each take ceil(12/4) x the call time, 4 at a time (pass, 4d8fab0); `test/generation.test.ts:1163` m3 AC1: a fit change writes its first chapter alone, to learn the writer's bias, then the others 4 at a time; each chapter's regenerations are its own (pass, 3cfee74); `test/generation.test.ts:1179` m3 AC1: a check round's rewrites run 4 at a time, after the first alone, each kept in its place; then the book is checked again (pass, bb2e13f); `test/generation.test.ts:1201` m3 AC1: at concurrency 4 the style guide is asked once, by the first picture, and shared by the pictures under way beside it (pass, bb2e13f) | yes |
  | AC2 | `test/generation.test.ts:1213` m3 AC2: whatever order the calls finish in, the chapters are kept in chapter order and each picture in its place, as at concurrency 1 (pass, 4d8fab0); `test/generation.test.ts:1237` m3 AC2: after a crash in one write of several under way, the writes that finished are not run again; the rest go on (pass, 4d8fab0); `test/generation.test.ts:1260` m3 AC2: at concurrency 3, metering records each AI call, picture and render once (the real writer, a fake text AI, the real placeholder) (pass, 4d8fab0) | yes |
  | AC3 | `test/generation.test.ts:1304` m3 AC3: a write that fails fails only itself: the writes under way finish and are kept, the attempt fails naming that part (pass, 4d8fab0); `test/generation.test.ts:1325` m3 AC3: when two writes fail, the attempt names the first in book order, even when a later one fails first (pass, bb2e13f); `test/generation.test.ts:1347` m3 AC3: a picture that fails fails only itself: its tries are its own, the pictures under way are kept, the attempt fails naming its place (pass, 4d8fab0) | yes |
  | AC4 | `test/generation.test.ts:1364` m3 AC4: GENERATION_CONCURRENCY is read and checked at start-up: a whole number, 1 or more, default 6 (pass, 4d8fab0); `test/generation.test.ts:1384` m3 AC4: without a setting an attempt writes and draws 6 at a time (pass, 4d8fab0); `test/generation.test.ts:1392` m3 AC4: concurrency 1 gives today's order of calls, one after another, whatever each call's time (pass, 4d8fab0) | yes |
  | AC5 | knowledge-repo `8ec4a135`: `prototypes/render-time/parallel.md` (the answer, each figure tagged measured or `UNVERIFIED`), `parallel-runs.csv` and `parallel-events.csv` (4 attempts, 2026-12-30 18:48-19:31 UTC), `attempt-summary.md` §Several at a time (`attempt-summary.py`), `attempt-time.ts` (a CASE's concurrency, the fakes' per-call waits `FAKE_*_MS`). Run on the card's branch head `3cfee74` (src as at `bb2e13f`: `5471d85` and `bb2e13f` changed tests only, and the merge of origin/master at `7a788af` changes no file of `generation`, `validator` or `render`), not on a merge: the card is not merged. Answer: yes, a 300-page Premium attempt fits N2 by this model, 6.8-10.4 min without picture time (measured, with calls.csv's measured per-call times waited), leaving 148-175 s a picture, 6 at a time; a real picture's time and the providers at 6 calls at once are `UNVERIFIED` | yes |

  ```
  pre-review p6-f03-10-attempt-makes-book.m3-parallel-writes: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-39/p6-f03-10-attempt-makes-book.m3-parallel-writes
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (4d8fab0) precedes the first commit that touches src/ (3cfee74)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 5 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/orders-local-make.test.ts test/worker-entry.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/worker-entry.test.ts
  REVIEW light (effort medium): 160 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f03-10-attempt-makes-book.m3-parallel-writes: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Round 1:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/generation.test.ts:1144-1171 (no test for `rewrite` at src/modules/generation/attempt.ts:224) | AC1 asks for "a test with delays, with a stated margin" for each of three stages: the first writes, the pictures, and "each run of a fit change's **or a check's** rewrites". The tests cover the first writes, the pictures and a fit change. Nothing tests a check round's rewrites several at a time. The pre-flight AC1 row cites only the fit-change test. | Mutant: in `rewrite`, replace `await writeAgain(verdict.rewrite.map(...), ...)` with `for (const { partRef } of verdict.rewrite) await writeAgain([partRef], ...)`, so a check round's rewrites run one after another. All of generation.test.ts, generation-rewrite.test.ts and generation-one-attempt.test.ts still pass (132 pass, 0 fail). A regression that puts the judge-failed chapters back in sequence (45 x 15 s) would ship unnoticed. |
| 2 | Medium | test/generation.test.ts:1264-1300; src/modules/generation/parallel.ts:21 | "The first failure in book order is the attempt's" (parallel.ts doc comment, attempt.ts:72) is not tested. In both AC3 tests the failing part is also the first to fail in time. | Mutant: `throw errors.values().next().value` (the first failure in time instead of the lowest index). generation.test.ts still passes (75/75). If a later part failed first, the attempt would then report that part. |
| 3 | Medium | test/generation.test.ts:233 (concurrency 1 only); src/modules/generation/attempt.ts:153-156 | "The style guide is fetched only once" is asserted only at concurrency 1, where it held before this card too. | Mutant that brings back the old await-then-assign pattern (each picture under way fetches the guide itself): all 3 generation test files pass. The effect is k-1 extra `styleGuide` calls per attempt. `images.styleGuide` is idempotent (`on conflict do nothing`), so this costs extra queries, not wrong output. |
| 4 | Medium | test/generation.test.ts:1201-1204 (`inWaves` upper bound) | The time tests' upper bound is (waves + 2) x 150 ms = 750 ms. Measured walls were 457-500 ms at load 12, so the headroom is about 250 ms, and that headroom absorbs the steps' database work between waves. The lower bound (waves x 150 - 5) is solid. | No failure observed: 6 repeated runs and the full card run all passed. On this shared Mac, which reaches load 70+, slower database round-trips between waves could exceed 750 ms. That would fail the merge-time suite run (`release.sh ... done --merge`). |
| 5 | Low | src/modules/generation/settings.ts:23 | Nothing tests the `^\d+$` check in `settingsFromEnv`. | Mutant that removes the regex: the m3 tests pass, and `GENERATION_CONCURRENCY=1e3` or `0x10` would be accepted as 1000 or 16. |
| 6 | Low | src/modules/generation/attempt.ts:196-197 vs AC1 | A fit change's first rewrite runs alone, so a fit change takes 1 + ceil((r-1)/k) waves rather than "about ceil(r/k)": 9 waves instead of 8 at r=45, k=6, about 15 s more each time. The test (`1 + Math.ceil(7 / 4)`) and parallel.md both state this. | About 15 s more per fit change than AC1's figure. This is stated in the work and is not a defect in behaviour. |

Notes:
- Full tier; read attempt.ts, store.ts, parallel.ts, settings.ts, the index.ts/types.ts diffs and the test diff. Tests first (4d8fab0 before 3cfee74). CI 52830665867 success on 7a788af.
- Card test files: 281 tests, 198 pass, 0 fail, 83 skipped. Mutants for lanes, waiting, the limit and first-chapter-alone all caught; findings 1, 2, 3 and 5 survived.
- The code checks out: at most k at once, book order kept, failure handling correct, per-call picture tries, shared style-guide promise, no unhandled rejections or leaked parts, shared state safe, k=1 gives the old order.
- AC5 (8ec4a135) arithmetic checks out.
````

- Round 2:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/generation.test.ts:1143-1146 (`inWaves`, upper bound (waves + 4) x DELAY) with test/generation.test.ts:1189 (`atOnce <= 4 && > 1`) | For a fit change and a check round, the rewrite tests prove the rewrites run more than 1 at a time, at most 4 at a time, and not one after another. They do not prove the rewrites run k at a time. With 8 calls in 3 expected waves, the widened margin accepts up to 7 waves. Nothing gates the rewrites at exactly k, as the AC4 tests do for the first writes and the pictures. | I ran a mutant that writes rewrites 2 at a time instead of k (`runsOf(2, parts` in `writeAgain`). generation.test.ts, generation-rewrite.test.ts and generation-one-attempt.test.ts all still pass: 135 pass, 0 fail. The rewrites take about 5 waves (about 750 ms), under the 1050 ms bound. At k=6 and r=45 that is 23 waves instead of 9, about 3.5 min more per fit change, and nothing catches it. No real code path produces this today, so it is a Medium and goes to a follow-up card. |

Notes:
- Full tier. bb2e13f changes only test/generation.test.ts (+68/-6); no src change since 7a788af. CI run 52835529093 success at bb2e13f.
- All 13 m3 tests pass; pre-review.sh --tests: 5 of 5 card test files pass.
- All four round-1 mutants now fail one test each (rewrites one at a time; first failure in time; style guide fetched per picture; regex removed). Src restored after each.
- Timing robust: walls 456-509 ms against a 1050 ms bound at load 19-21; serial execution always fails.
- Not chain card; no tests/PENDING line; round-1 L6 accepted as stated.
- Not checked: the M2 test's precondition order under severe timer lag (margins 40 and 80 ms).
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: filed from `p4-premium-attempt-time-measured` round 1 on the coordinator's instruction (owner-delegated 2026-12-30: recommended option). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: pre-review at `3cfee74`: FAIL, 1 problem(s); the card's tests 4 pass, 1 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: pre-review at `aa8832b`: FAIL, 1 problem(s); the card's tests 4 pass, 1 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: pre-review at `5471d85`: OK, all checks passed; the card's tests 5 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: **discovery: released to `todo/` for the planner to re-cut** (`implementer.md` §Scope discipline, `claim-protocol.md`). **Do not claim it before the re-cut.** Branch `card/p6-f03-10-attempt-makes-book.m3-parallel-writes` at `5471d85`, pushed; the full suite in CI on it, Success: https://github.com/kindimelokids/ebook-app/actions/runs/52827333001 (and Success on `aa8832b`, run 52826181088, whose `src/` is the same). Built in `generation` only: the first writes (chapters, then the back cover begun last), the pictures and each run of rewrites go `concurrency` at a time (`atMost`, `parallel.ts`), kept in book order whatever order they finish in; a failing part stops new ones, those under way finish and are kept, and the first failure in book order is the attempt's; before the writer's bias is known a fit change's first chapter is written alone (without it two fit tests missed N to N+2 at 6 at a time); `GenerationDeps.concurrency` (default 6, checked in `createGeneration`) and `settingsFromEnv(env)` (`GENERATION_CONCURRENCY`). AC2, AC3 and AC5 met. Two parts need modules this card does not declare, so they are not done:
  1. **AC1's third stage, the judge.** Its chapters are asked one after another inside `validator` (`src/modules/validator/judge.ts`, `judge()`), and `generation` calls `validator.judge` once a check round; `test/generation-rewrite.test.ts` and `test/generation-one-attempt.test.ts` count one judge call a round, so judging from `generation` chapter by chapter would break them. Proposed: a card on `ebook-app/src/modules/validator` and its tests that asks a book's chapters k at a time inside `judge` (the same one call a round, so those tests stand); 53 s a round today (45 x 1.18 s).
  2. **AC4's start-up reading.** `src/worker/index.ts` (`ebook-app/src/worker`) passes no `concurrency`, so the worker runs at 6 whatever `GENERATION_CONCURRENCY` says; it should pass `...generation.settingsFromEnv(env)` to `createGeneration`, and the module map's `generation` row add `concurrency` and `settingsFromEnv`.
  Proposed re-cut: this card's AC1 narrowed to the writes, pictures and rewrites and AC4 to `generation`'s own setting, then to review as it stands; the judge and the worker's wiring as cards of their own.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to todo/. discovery: AC1's judge needs validator, AC4's reading the worker; re-cut by the planner (handoff log)
- 2026-12-31 planner (re-cut, owner-delegated 2026-12-31: recommended option): AC1 narrowed to the first writes, the pictures and the rewrites, AC4 to `generation`'s own setting (`GenerationDeps.concurrency`, `settingsFromEnv`); `modules:` unchanged. The judge went to `p6-f03-10-attempt-makes-book.m5-parallel-judge`, the worker's wiring and the module-map row to `p6-f03-10-attempt-makes-book.m6-worker-concurrency`, both in `todo/`, both depending on this card. By the 2026-12-31 discovery and pre-review at `5471d85`, the branch meets AC1-AC5 as now written; the AC table above predates the re-cut, so re-run `pre-review.sh --write` before `release.sh ... review`. **Whoever resumes: in ebook-app run `git branch card/p6-f03-10-attempt-makes-book.m3-parallel-writes origin/card/p6-f03-10-attempt-makes-book.m3-parallel-writes` before `worktree.sh create`**, so the worktree starts at `5471d85`, not a fresh branch off master.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: pre-review at `7a788af`: OK, all checks passed; the card's tests 5 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to in-progress/. round 1 FAIL
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: pre-review at `bb2e13f`: OK, all checks passed; the card's tests 5 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: round 1 FAIL (1 High, 3 Medium, 2 Low) answered with tests only, in `bb2e13f` (`test/generation.test.ts`; no src change). High 1: a check round's rewrites 4 at a time, through `createAttempt` with a `Verify` (8 rewrites in 1 + ceil(7/4) waves, more than 1 at once). Folded on the coordinator's exception to rule 6 (2026-12-31): M2, two writes failing, a later one first in time, the attempt naming the earlier; M3, one `styleGuide` call at concurrency 4 with a slow guide; M4, `inWaves`' upper bound widened to (waves + 4) x DELAY, the lower bound kept, and each stage checked to have more calls than waves + 4; L5, `settingsFromEnv` refuses `1e3` and `0x10`. Each new test was run against the reviewer's mutant for its finding (rewrite one part at a time; the first failure in time; await-then-assign style guide; the regex removed) and failed, src restored after. L6 (a fit change's or check round's first rewrite alone: 1 + ceil((r-1)/k) waves, about 15 s more each time at r=45, k=6) accepted as stated: it is stated in the tests and `parallel.md`, not a defect in behaviour.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 2). 
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: Closure: Passed (round 2 `VERDICT: PASS`, 1 Medium filed as `p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test`). origin/master merged into the branch (`e1b9e19`, then `d3d3064`, then `6dbc9fc`, as master moved during CI); merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, AI keys emptied, `--tested 6dbc9fc`) as `a4733c3` on the app's master. coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52842951227 (`6dbc9fc`, Success). The narrow suite: `node --test` on the card's 5 test files, 201 pass, 0 fail.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to done/. round 2 PASS; 1 follow-up
