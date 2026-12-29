---
id: p6-f03-08-attempt-policy-tests
title: "Write failing tests for an order job's attempts, deadlines, events and save"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: review
modules: [ebook-app/tests/f03-generation, ebook-app/tests/PENDING]
depends_on: [p6-f02-07-per-book-payment]
milestone: M2
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-747442ec
claimed_at: 2026-12-29T23:42:33+0530
branch: card/p6-f03-08-attempt-policy-tests
created: 2026-12-29
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (test-first card) on 2026-12-30: 5 items fixed in the first pass
  (the key check counted the module's own queue keys, now only `generation:<jobId>:late|succeeded|ended`; the render fake took the last
  caller's job when two ran, now the book is found by its order's topic; a sealed save's file check assumed an empty blob folder; the
  quiet check waited on a retry row an hour away; a type error in `startup.test.ts` that `next build` found). Each test's name begins with its
  card and AC; all 36 fail today with a message naming the missing behaviour, none with an import error; `tests/PENDING` lists the suite.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund path: `JobEnded` decides an order's refund). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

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
