---
id: p6-f03-08-attempt-policy-tests
title: "Write failing tests for an order job's attempts, deadlines, events and save"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: done
modules: [ebook-app/tests/f03-generation, ebook-app/tests/PENDING]
depends_on: [p6-f02-07-per-book-payment]
milestone: C
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-747442ec
claimed_at: 2026-12-29T23:42:33+0530
branch: card/p6-f03-08-attempt-policy-tests
created: 2026-12-29
review_round: 2
review_lines: 2
---

# p6-f03-08-attempt-policy-tests — Write failing tests for an order job's attempts, deadlines, events and save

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

A test-first card: a failing suite in `ebook-app/tests/f03-generation/` for `generation`'s save of a passing book and its attempts to the caller's policy (cards `p6-f03-11` and `p6-f03-12`), before they exist. Timers, a duplicate run after a Mac sleep and "delivered or ended, never both" are not obvious, so they come first. Written against plan §Generation interface, the payloads `p6-f02-13` reads too.

## Why these dependencies

`p6-f02-07-per-book-payment` creates `jobs` and its fakes, which the suite drives.

## Acceptance criteria

- [x] AC1 — Given the criteria of `p6-f03-11` and `p6-f03-12`, when the suite runs, then each has a test named after it, and each fails with a message naming the missing behaviour, not an import error.
- [x] AC2 — Given the invariants, then the suite states and asserts them: at most `maxAttempts` attempts; exactly one of `JobSucceeded` or `JobEnded` per job, each published under the job's lock while it runs, an end sealing the job's saves first (plan Risk 3); `JobLate` at most once and never after either; no attempt starts and no version is kept after an end or `stop`: a later save answers `sealed` and keeps nothing (feature-03 AC15, AC17, D6); a version exists only for a succeeded job; each event carries exactly the fields of plan §Generation interface.
- [x] AC3 — Given fixtures with an injected clock for the attempts, `endAt` a few seconds from the database's clock for the save cases (the timer is the only clock), and the writer, image, render (its bytes not a PDF, or a PDF with no text, so `template` is `not-checked`: `plans/feature-04-validator.md` Risk 12) and judge fakes (passes on attempt 1 at 10 minutes; passes on attempt 3 at 31 minutes; all 4 fail by 20 minutes; still running at 24 hours; a version kept just before the `endAt` timer's seal: delivered; the seal first: the save answers `sealed`, refunded; a save step resumed past the mark: the kept version or `sealed`, as the end recorded; `stop` during a save: `succeeded` or `stopped`, never both; a chapter failing the judge 3 times; a book still outside N to N+2 at the fit limit), when the suite runs, then each ends as feature-03 AC6a, AC11, AC12, AC13, AC15 and AC17 say.
- [x] AC4 — Given a `generation.attempts` job the monitor retries while its first run is still going (a Mac sleep, `known-issues-adr.md` §ADR 0002 round 1, finding 3), when both runs finish, then the suite expects one outcome: a made book gets `JobSucceeded` and never `JobEnded` (§ADR 0002 fix card .f1-retention-sweep, finding 1).
- [x] AC5 — Given the finished suite, then the exact command to run it and the expected failures are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface, §Risks row 3 | the cards and payloads under test; the one decider |
| `projects/ebook-generator/board/todo/p6-f03-11-save-only-a-passing-book.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria, §Open questions (D2, D3, D6) | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `jobs`); `projects/ebook-generator/architecture/module-map-choices.md` (A4) | the interfaces |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Queues, capacity and the scheduler (row `generation.attempts`), §The core-first slice, traced | queues, restarts |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9; §ADR 0002 fix card .f1-retention-sweep, round 1, findings 1-6 | by the rule (`generation`); AC4 |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` whole | by the rule (its header names the generation module); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `generation`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | findings 1-3: test the overlapping seal/save interleaving, the timer's queue and bound, and a kept version with no success |

Known-issues lists by the rule for the suite's subject, `generation` (re-run 2026-12-29): the three above.

## Out of scope

- Making them pass → `p6-f03-11`, `p6-f03-12`. What `orders` does with the events → `p6-f02-13`'s suite.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (test-first card) on 2026-12-30, round 1: 5 items fixed in the first pass
  (the key check counted the module's own queue keys, now only `generation:<jobId>:late|succeeded|ended`; the render fake took the last
  caller's job when two ran, now the book is found by its order's topic; a sealed save's file check assumed an empty blob folder; the
  quiet check waited on a retry row an hour away; a type error in `startup.test.ts` that `next build` found).
- [x] Round 2 (2026-12-30), Highs 1-7 and Lows 9-10: each fixed and each killed by a throwaway wrong model of `generation` (written only to
  run the suite, removed before the commit). Kills: H1 a `start` with no `lateAt < endAt` check fails the malformed-policy test, and the race
  tests now use valid policies (`nearPolicy` asserts it); H2 a model that ignores `ok` fails the `images` answers test; H3, H4 a worker
  entry with no `IMAGE_PROVIDER` check fails the unset test (the worker is spawned with `IMAGE_PROVIDER=placeholder`, at `src/worker/index.ts`, D1);
  H5 a late timer that reads the job before taking its lock fails the new job-row test (the lock is taken after the row exists, success queued first);
  H6 a model that ignores `freeChecks`' `passed` fails the overflow test (and `image-missing` and the never-passing book are tests too); H7 a model that
  never sets the `files` stage fails the `files` check; L10 a generic error fails the check that a refusal names its field. With D3 there is no cap
  (`maxAttempts` 5 runs 5 attempts). The unmutated model passed all 41 tests.
## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund path: `JobEnded` decides an order's refund). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: FAIL, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 high). Highs 1-7 fixed in round 2; Medium 8 goes to the planner card; Lows 9, 10 fixed.
- Round 2: PASS, 2026-12-30 (verdict below, after round 1's).
- Closure: Passed round 2; Mediums 1-2 and Lows 3-4 to `p6-f03-08-attempt-policy-tests.m1-gathered`; the writer `Feedback` note logged on `p6-f03-11` and `p6-f03-17b`; merged at 0f82c58.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | tests/f03-generation/save.test.ts:199, :222, :289 vs attempts.test.ts:44, :52 | The three race tests start jobs with `nearPolicy({lateMs: 60_000, endMs: 6000/3500/4000})`, so `lateAt` comes after `endAt`. The malformed-policy test requires `start` to refuse exactly that policy ("lateAt after endAt"). The suite contradicts itself. | A throwaway model that refuses lateAt >= endAt fails all three race tests ("TypeError: malformed policy" from startJob). The same model without that check passes them and fails attempts.test.ts:52 ("Missing expected rejection: start accepted a policy with lateAt after endAt"). No implementation that uses the suite's own rule can pass all 36 tests unchanged (p6-f03-11 and -12 AC1). |
| 2 | High | tests/f03-generation/support.ts:197-203 (images fake) vs master src/modules/images/types.ts:28 | The fake `make` returns `{bytes, standIn}`. The `images` module merged since (p6-f03-03, after base ff73cb0) returns `{ok: true, assetId, bytes, standIn}` or `{ok: false, failure}`. Its review says callers need `assetId` for `Image.asset`. | A model written to master's `images` (a falsy `ok` fails the attempt; the asset is `assetId`) never succeeds against the fake. I ran it: "p6-f03-11 AC3: the save keeps the content…" timed out waiting for JobSucceeded. To pass the suite, an implementer would have to ignore `ok` and invent asset ids, and that breaks with the real `images`. |
| 3 | High | tests/f03-generation/startup.test.ts:62-66 | The worker test spawns the entry with only DATABASE_URL, APP_MODE and DEEPSEEK_API_KEY set, and no IMAGE_PROVIDER. p6-f03-12 AC5 requires the worker to choose `images` from settings "so start-up stops when it is unset". p6-f03-03 AC4 refuses an unset IMAGE_PROVIDER. | A correct p6-f03-12 worker exits at start-up in this test: "the worker entry exited with 1 before it was ready". p6-f03-12 then cannot meet both AC1 (pass unchanged) and AC5. |
| 4 | High | tests/f03-generation/startup.test.ts:58-62; VERIFY.md:94 | The test makes `src/worker/index.ts`, run under the test helper tsx-register, the worker entry. No document settles that path. ADR 0011 (proposed) Decision 2 leaves it to p6-f02-11, with p6-f03-worker-adapters AC2 setting it. The "Decision 4" the test cites is now the `languages` sweep; the src/worker choice was dropped in 05341f0c. p6-f03-12 AC5 and p6-f02-14 AC5 say the worker entry is "(`src/app`)". p6-f03-12's `modules:` (src/app, generation, instrumentation.ts) does not include src/worker. | If p6-f02-11 puts the entry under src/app, as those two cards read, this test fails with "does not exist" for good. If it is at src/worker/index.ts, p6-f03-12 must edit a module it did not declare to add the setup() calls and queues. |
| 5 | High | tests/f03-generation/deadlines.test.ts:191-192; support.ts:508-513 | `holdJobLocks` runs `select … from generation_jobs for update` before `startJob` inserts the job's row, so that row is never locked and nothing waits. The finding-2 "job row" test therefore never exercises the path it is named for: an outcome read after the lock is granted. | A model whose late timer reads the job's state before taking the lock passes all 13 tests in deadlines and events. A throwaway copy of this test that takes the lock after the row exists (3 lock waiters) catches it: "JobLate was published after the job's outcome". So p6-f03-08 AC2's "JobLate … never after either, under the job's lock" has no test that can fail. |
| 6 | High | tests/f03-generation/support.ts:219 (`overflows: []`); save.test.ts (no free-check failure case) | No fixture makes `freeChecks` fail on anything but the page count. The render fake always reports no overflows, and the content is always valid. | A model that calls freeChecks and ignores `passed` passes all 21 tests in save and attempts; the one failure is finding 1. A p6-f03-11 that saves a book whose freeChecks reports an `overflow` or `image-missing` passes the suite and delivers it, against p6-f03-11 AC2 and feature-03 AC7. The regeneration of a part that fails a free check is untested too. |
| 7 | High | tests/f03-generation/attempts.test.ts:158-170 | The test is named after p6-f03-11 AC5: status shows "checking" and "making the file" as they happen. It asserts only `stage === 'checking'`. No test anywhere asserts the `files` stage. | A model that never sets stage `files` passes. p6-f03-11 can close with "making the file" never shown (feature-03 AC1). Graded High, not Critical by default, because the end-to-end card would see it. |
| 8 | Medium | VERIFY.md:79-90 (Settled interfaces 1, 2, 3) | Choices that live only in VERIFY.md: a third queue for the timers, which neither the map's `generation` row (two queues) nor ADR 0002 §Queues (no settings for it) lists; ISO-string policy times; and `createGeneration({…, validator: {freeChecks, judge}})`, although master's `createValidator` gives `{judge}` and `freeChecks` is a plain function (A16). p6-f02-13 and -14 load plan §Generation interface, not this file. | p6-f02-13 writes its expectations with `lateAt` as a Date or epoch milliseconds, and p6-f02-14 builds to them. A `start` built to this suite refuses that policy as "not a time", so every order acceptance throws. Coordinator: copy these into the map, the plan and an ADR 0002 row. |
| 9 | Low | tests/f03-generation/attempts.test.ts:40 | `maxAttempts: 5` must be refused, so `generation` caps attempts at 4, although map A4 makes retries the caller's policy. | No failure today. A later caller (edits or fixes) with another count would be refused. |
| 10 | Low | tests/f03-generation/attempts.test.ts:52 | `assert.rejects(…, () => true)` accepts any error, including one unrelated to the policy. | A `start` that throws on a bug for these inputs passes the refusal check. |

Notes: 36 of 36 fail today for the right reasons, with no import error. On the trial merge onto e34f84d, npm test passed 455 with the suite pending; tsc and build were clean. Wrong models caught: retries forever, never seals, announces twice, late timer ignoring state, no running check, giveUp ignoring a kept version, timers on generation.attempts, unbounded regeneration, end ignoring kept, an extra event field, no policy check. Not caught: findings 5, 6 and 7. Timing held under parallel load. Worker path is unsettled (needs a coordinator decision). The PENDING line is valid.
````


- Round 2: PASS, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 xhigh). Verdict, verbatim. Mediums 1-2 and Lows 3-4 go to `p6-f03-08-attempt-policy-tests.m1-gathered`.

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | tests/f03-generation/deadlines.test.ts:202 (`waitForLockWaiters(3)`); VERIFY.md:97-98 (Settled interfaces 4) | The job-row test needs the late and end timers to wait on the job's lock at the same time. So `generation.timers` must run at least 2 handlers at once. No document says so: p6-f03-12 AC5 and the plan leave the timers' settings to the implementer ("written beside the call"). | A model whose `generation.timers` runs 1 handler at a time passes 40 of 41 and fails this test: "timed out after 20000 ms waiting for: 3 lock requests waiting: the late and end timers, queued behind the success step". The implementer can comply by raising the setting, but the rule should be written in VERIFY item 4 and in the plan's `generation.timers` row. |
| 2 | Medium | events.test.ts:33, :40, :42; deadlines.test.ts:26, :48; VERIFY.md:71-73, :96 | The suite requires event times as ISO strings: `at` on all three events, and `JobLate.lateAt` as the policy time's `toISOString()`. Only VERIFY.md says so. Plan §Generation interface and the map give these fields no type. | A model that publishes `lateAt` as epoch milliseconds fails "p6-f03-12 AC4: each event carries exactly…" (deepEqual). `p6-f02-13`, which reads the plan and not VERIFY.md, can fake `at` as a `Date` or a number. `orders` would then pass its own suite and break on the real payload. The coordinator should add "event times are ISO 8601 strings" to the plan's three event rows. |
| 3 | Low | attempts.test.ts:145 with support.ts:147-148 (3 chapters, T = 5) | The check "images.total is m = max(T, 1 + chapters)" cannot fail for a model that uses T alone, because max(5, 4) = 5. | A model with `images.total = imageCount` passes all 8 attempts tests. `p6-f03-10` AC1 and AC4 own m and write their own tests, so the next step should catch it. One `startJob(w, {imageCount: 2})` would make this check real. |
| 4 | Low | VERIFY.md:108-109 (Settled interfaces 9, the stage rule) | The stage rule exists only in VERIFY.md. Checked against feature-03 AC1 (checking, then making the files, then ready) and p6-f03-11 AC5: it agrees with both. The tests assert only `checking` while the judge runs (attempts.test.ts:166) and `files` while the PDF is put (:176). Both readings satisfy those. | None. A model that shows `files` during each render passes 8 of 8. For `p6-f03-13` and `p6-f03-10` AC4, the rule belongs in the plan's `status` row. |

Notes: 41 of 41 fail for the right reasons, with no import error. A throwaway correct model passed 41 of 41, so round 1 findings 1 and 2 are closed. All round 1 wrong models are now caught. maxAttempts 1 with far-off times is covered. Timing held, with 4 suites and 3 whole-suite copies in parallel. Trial merge onto 40a7efe: 533 tests, 532 pass, 0 fail, 1 skip; PENDING skips f02-quote, f02-pay and f03-generation; tsc 0; build 0. Outside this card: master's writer `Feedback` is `{targetWords?}` only, but p6-f03-11 AC2 (and save.test.ts:34) pass the judge's reason as feedback, and p6-f03-11 declares only `generation`.
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: p5-02 round 1, High 2: AC2 and AC3 follow feature-03 D6 revised (a save fenced at commit), agreeing with AC15 and `p6-f02-13`'s "not made at 24 hours: refunded".
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome`: AC2 asserts one decider; AC3 adds the three cases and sets `endAt` by the database's clock (plan Risk 3).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome` round 1 fix: AC2, AC3 follow the seal (plan Risk 3 (g)).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: coordinator's delegated edit (`p5-02-plan-f03-generation.f2-fence-decides-outcome` round 2): loads `known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5; Medium 2 (post-lock fresh read, tested by overlapping the seal and the save) and Medium 1 (which queue the `endAt` timer runs on, and its bound against AC15/Q9) must be settled by this card's author and reviewer.
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC3: the render fake returns non-PDF or text-free bytes (`plans/feature-04-validator.md` Risk 12, coordinator note). No other criterion changed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 1 finding 8): Files to load points the map's §Choices at `module-map-choices.md`, where A1-A21 moved. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-747442ec: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec (test-writer): **done, awaiting review.** Branch `card/p6-f03-08-attempt-policy-tests` of `ebook-app`, one commit `77278e2`
  on `origin/master` `ff73cb0` (the library, `jobs` and `blob-store` it drives are there). Files: `tests/f03-generation/{support,attempts,deadlines,save,events,startup}.test.ts|ts`,
  `VERIFY.md` (fixtures, invariants, output contract, **Settled interfaces**), and one line in `tests/PENDING`.
  **Command** (from `ebook-app`, needs no key and no network; embedded Postgres, about 30 s now, about 5 minutes once `generation` exists):
  `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f03-generation/**/*.test.ts'` (`npm test` skips the directory while its PENDING line stands).
  **Expected failures today: 36 of 36 fail, 0 pass** (attempts 8, deadlines 9, save 13, events 4, startup 2): 34 with
  "<behaviour>: the module generation is not built (src/modules/generation/index.ts does not exist); p6-f03-11 and p6-f03-12 make this pass"; the web start-up test with
  "web start-up did not create validator_reports, library_books, ..., generation_jobs" (`register()` calls neither `validator.setup()` nor `library.setup()` yet); the worker test with
  "the worker entry src/worker/index.ts does not exist (ADR 0011 Decision 4)". Counts are those of the run.
  **Checked against a model, not committed:** a throwaway `generation` written only to prove the suite's mechanics (never in the diff, removed before the commit) passed every
  test of `attempts`, `deadlines`, `save` and `events` (34 of 34; `startup` needs the real entries), and three mutations of it failed the intended tests: no kept-version check
  when an attempt is given up (finding 3), no running check between steps (AC17), a late timer that ignores the job's state (D3).
  **For the reviewer, three things.** (1) `tests/PENDING` is outside the card's `modules: tests/f03-generation`, so `pre-review.sh` fails check (a) on it and passes (b)-(e); the line is
  what the instruction "follow the tests/PENDING rules" and the runner require (a failing suite listed nowhere fails `npm test` on master), and `p6-f02-04` closed the same way, its line planned
  by another card; a coordinator may add `ebook-app/tests/PENDING` to `modules:` or accept it. (2) Plan Risk 3's open Mediums are settled in the suite, VERIFY.md §Settled interfaces 3, 6, 7:
  the timers run on a queue of their own that attempts never occupy, bound `endAt` + 5 s in the test (production: one 2 s poll); a kept version whose success was not published is
  announced, never followed by a second attempt; `seal` reads after the lock (the overlap test queues the seal behind the save at the book's row lock). (3) The interface names the
  map leaves open (`createGeneration({now, jobs, writer, images, layout, render, validator})`, `on`, ISO policy times, `src/worker/index.ts`) are in VERIFY.md §Settled interfaces and in one place of `support.ts`;
  `p6-f03-11` and `-12` build to them or the reviewer reopens them here. Full `npm test` on this branch: 369 pass, 1 fail (`test/start-up-database-app.test.ts` AC4, "left its temporary folder":
  the tmpdir race `p6-f02-05a-start-up-test-tmpdir-race` fixes, other sessions' `ebook-app-pg-*` folders in the shared tmp; not this card). `tsc` and `next build` pass.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: released to review/ (round 1). failing suite written: 36 tests, all fail naming the missing behaviour
- 2026-12-30 coordinator (owner-delegated: recommended option): `ebook-app/tests/PENDING` added to `modules:`. The card has to add its suite's PENDING line, and no active card holds the file. This clears pre-review (a).
- 2026-12-30 coordinator decisions (owner-delegated, recommended option) for round 2: D1 worker entry `ebook-app/src/worker/index.ts`; D2 policy times are `Date` objects, `start` refuses a missing or invalid time, `lateAt >= endAt`, `maxAttempts` < 1; D3 no fixed attempt cap in `generation` (map A4); D4 `createGeneration` takes `validator: {judge}` as master's `createValidator` returns it and `freeChecks` as a separate plain function (A16); D5 the timers' own queue stays.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: released to in-progress/. round 1 FAIL: fixing Highs 1-7
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec (test-writer, round 2): **Highs 1-7 and Lows 9-10 fixed, awaiting round 2.** Branch rebased onto `origin/master` (real `images`, `validator`) and
  force-pushed with lease; one commit. Medium 8 is the planner card's. **Command:** `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f03-generation/**/*.test.ts'` from `ebook-app`.
  **Expected failures today: 41 of 41 fail, 0 pass** (attempts 8, deadlines 9, save 17, events 4, startup 3): 38 "...: the module generation is not built (src/modules/generation/index.ts does not exist)",
  the web start-up test "did not create validator_reports, library_books, ..., generation_jobs", the two worker tests "the worker entry src/worker/index.ts does not exist (coordinator decision D1)".
  D1-D5 are in `VERIFY.md` §Settled interfaces (D2 Date times and refusals, D3 no cap, D4 `validator: {judge}` plus `freeChecks`, D5 timers' queue); the stage rule (checking while render, free checks and judge run, `files` while the
  PDF is put in the library) is mine, item 9. Full `npm test` 457 pass, 0 fail; `tsc` and `next build` clean; `pre-review.sh` passes (a) to (e).
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: released to review/ (round 2). round 2: Highs 1-7 and Lows 9-10 fixed, 41 failing tests
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: released to done/. Passed: round 2 VERDICT: PASS
