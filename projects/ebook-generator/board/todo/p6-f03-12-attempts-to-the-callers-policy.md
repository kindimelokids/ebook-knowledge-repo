---
id: p6-f03-12-attempts-to-the-callers-policy
title: "An order job runs attempts to its caller's policy, says when it is late, and ends delivered or ended, never both"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/composition.ts, ebook-app/src/modules/generation, ebook-app/src/instrumentation.ts, ebook-app/src/worker, ebook-app/test/start-up-database.test.ts, ebook-app/tests/PENDING]
depends_on: [p6-f03-11-save-only-a-passing-book, p6-f03-08-attempt-policy-tests, p6-f03-08a-suite-author-image-total-start-up, p6-f03-09-notify-by-email-and-in-app]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f03-12-attempts-to-the-callers-policy — Run attempts to the caller's policy; end delivered or ended, never both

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

`generation.start(jobSpec, policy)`, `stop(jobId)`, `status(jobId)` and the events `JobLate`, `JobSucceeded`, `JobEnded`, as plan §Generation interface fixes them: a failed attempt starts the next while the job runs, up to `maxAttempts`; at `lateAt` a running job says it is late; at `endAt` or on `stop` its attempt is stopped and the job ends. Its queues are registered in the worker entry with the image and text-AI settings. Because `JobEnded` decides an order's refund (`p6-f02-15`), this is refund-path code.

## Why these dependencies

`p6-f03-11` (the attempt, same module), `p6-f03-08` (the failing tests), `p6-f03-09` (the card before this one on `src/app`, after `p6-f02-12`). `p6-f02-14` waits for this card (plan Risk 1).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/composition.ts`. Where a sentence above says `src/app`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f03-11-save-only-a-passing-book` (`generation`); `p6-f03-08-attempt-policy-tests` (done); `p6-f03-08a-suite-author-image-total-start-up` (done); `p6-f03-09-notify-by-email-and-in-app` (`src/app/composition.ts`, `src/worker`).

## Acceptance criteria

- [ ] AC1 — Given `p6-f03-08`'s tests for this card, when it ends, then each passes, unchanged.
- [ ] AC2 — Given a caller's `db.tx`, when it calls `start(jobSpec, {maxAttempts, lateAt, endAt})`, then the job, attempt 1 and the `lateAt` and `endAt` timers (delayed entries on `generation.timers`, AC5; ADR 0002 §Queues lists no settings for it) are recorded only if it commits; a failed attempt starts the next with no action from the user while the job runs, and after the last fails `JobEnded` with reason `attempts-failed` follows (feature-03 AC11).
- [ ] AC3 — Given `lateAt` passing, `endAt` passing, `stop(jobId)` or the last attempt failing, then each takes the job's row lock and acts only on a job still running: `JobLate` once; or, for an end, `library.seal(bookId, jobId)` in that transaction: `kept` marks the job succeeded and publishes `JobSucceeded`; `sealed` stops the attempt, starts none and publishes `JobEnded` with reason `deadline`, `stopped` or `attempts-failed`, so the order ends within 24 hours; `stop` answers `succeeded`, `stopped`, or for a job no longer running `succeeded` or `ended` (plan Risk 3; feature-03 AC12, AC15, AC17, D6; N4).
- [ ] AC4 — Given any job, then exactly one of `JobSucceeded` (after the version is kept) or `JobEnded` is published, each keyed on `generation.events` with exactly plan §Generation interface's fields, `at` and `lateAt` as ISO 8601 strings; a second run of the same attempt (a monitor retry while the first runs) records one outcome, and a made book never gets `JobEnded` (`known-issues-adr.md` §ADR 0002 round 1, finding 3; fix card .f1-retention-sweep, finding 1).
- [ ] AC5 — Given the worker entry (`src/worker/index.ts`), then `generation.attempts` (2 crash retries, expiry 3,600 s, `giveUp` records the attempt failed) and `generation.events` (5,000 tries) are defined with ADR 0002's settings, and `generation.timers` (the `lateAt` and `endAt` entries, no attempt on it) with settings written beside the call, as ADR 0002 lists none, and running at least 2 handlers at once (a late and an end timer wait on one job's lock together; `deadlines.test.ts`), all registered there, with the `images` adapter chosen from settings (`p6-f03-03` AC4) so start-up stops when it is unset; `status(jobId)` returns plan §Generation interface's shape.
- [ ] AC6 — Given web and worker start-up, then each calls `validator.setup()`, `library.setup()` and `generation.setup()` (each that exists) after `db.connect`; proven by a test that boots each role against a fresh database and finds their tables (`validator_reports` among them).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface, §Risks rows 1-3 | the contract the f02 cards also read |
| `projects/ebook-generator/board/done/p6-f03-08-attempt-policy-tests.md` §Handoff log | the command and the expected failures |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC11-AC13, AC15, AC17), §Open questions (D6) | the behaviour |
| `projects/ebook-generator/specs/SPEC.md` §F3 (failure modes), §Non-functional requirements (N4) | nothing left hanging |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `jobs`), §Allowed calls (row `generation`); `projects/ebook-generator/architecture/module-map-choices.md` (A4) | policy is the caller's |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision, §Queues, capacity and the scheduler, §The core-first slice, traced | queues, timers, restarts |
| `projects/ebook-generator/adr/0005-image-ai.md` §Choosing the adapter by setting | the image setting |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §3, §5 | by the rule (`generation`); accounted in the plan |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` whole | by the rule (its header names the generation module); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `generation`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | findings 1-3, 5: the `endAt` timer's queue and bound, the post-lock read, a kept version with no success, `stop`'s map text |

Known-issues lists by the rule for `generation`, `app` (re-run 2026-12-29): the three above.

## Out of scope

- What `orders` does with the events → `p6-f02-14`, `p6-f02-15`, `p6-f03-14`, `p6-f03-15`.
- Preview, rewrite, check and fix jobs → their features' plans.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund path: `JobEnded` decides an order's refund). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: p5-02 round 1, High 2: AC3 follows feature-03 D6 revised, agreeing with AC15 and `p6-f02-13`.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome`: AC3: late, end, `stop` and the last failure act under the job's lock only while it runs; `stop` answers `succeeded` (plan Risk 3).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome` round 1 fix: AC3 ends seal the job's saves; `stop` answers `succeeded`, `stopped` or `ended` (plan Risk 3 (g)).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: coordinator's delegated edit (`p5-02-plan-f03-generation.f2-fence-decides-outcome` round 2): loads `known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5; Medium 1 (which queue the `endAt` timer runs on, and its bound against AC15/Q9) and Medium 2 (post-lock fresh read) must be settled by this card's author and reviewer.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f03-08`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 1 finding 8): Files to load points the map's §Choices at `module-map-choices.md`, where A1-A21 moved. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915 (implementer, `p6-f03-06-free-checks-decide` round 1 Medium 3; coordinator decision 2026-12-29, owner-delegated: recommended option): `ebook-app/src/instrumentation.ts` added to `modules:` and AC6 added, so the start-up calls `validator.setup()` (and `library`'s and `generation`'s) before the first `freeChecks` call that stores a report. No other criterion changed. Not claimed.
- 2026-12-30 coordinator (owner-delegated: recommended option): added `ebook-app/test/start-up-database.test.ts` and `ebook-app/tests/PENDING` to `modules:`. AC6 adds `setup()` calls that break that test's exact module list (p6-f02-map-test-file-rows round 1, finding 2), and this card ends the `tests/f03-generation` PENDING line.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-generation-interface-decisions`, coordinator decision D1 of 2026-12-30, owner-delegated; `p6-f03-08` round 1 finding 4): AC5's worker entry is `src/worker`, not `src/app`; `ebook-app/src/worker` added to `modules:`. Its other decisions (D2-D5: `Date` policy times and `start`'s refusals, no attempt cap, `createGeneration`'s `validator: {judge}` with `freeChecks` apart, the third queue `generation.timers`) are in plan §Generation interface and map row `generation`, which this card already builds to; AC5 also defines `generation.timers`, whose settings ADR 0002 lacks (`adr/known-issues-adr.md` §ADR 0002 §Queues, the generation timer queue). No other criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-generation-interface-decisions` round 1 Low 5): AC2's timers now point at `generation.timers` (AC5), not ADR 0002 §Queues, which lists none.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: C`. `p6-f03-17-one-attempt-in-the-worker` (A, upstream through `p6-f03-11`) creates `generation.start` and `status` for one attempt and the `generation.attempts` queue; `p6-f03-17a-worker-entry-and-dev` and `p6-f03-17c-render-in-worker` (A) create the worker entry and its `render` (corrected 2026-12-30, `p5-replan-milestones-a-f.f1-render-in-worker`); this card adds attempts 2 to `maxAttempts`, the timers, the events and `stop`, and passes `p6-f03-08`'s suite. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (coordinator decision, owner-delegated; `p6-f03-17c-render-in-worker` round 1 Medium 1): the worker now runs `render`'s Typst and font check at start-up, so `tests/f03-generation/startup.test.ts` will stop at that check until AC5 of `p6-f03-08-attempt-policy-tests.m1-gathered` is done. `modules:` unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner, `p6-f03-08-attempt-policy-tests.m1-gathered`; owner-delegated 2026-12-30: recommended option): `depends_on` gains `p6-f03-08a-suite-author-image-total-start-up`, which makes `tests/f03-generation/startup.test.ts` start the worker through `test/helpers/worker-stub-entry.ts` with stub `RENDER_*` settings (the render check of `p6-f03-17c` would otherwise stop AC5's and AC6's start-up test, whatever `generation` does), gives the suite's jobs an `author`, and makes its `images.total` check real. AC1 stays "unchanged": the suite is already fixed when this card starts. `modules:` unchanged. Plan §Generation interface now says: `generation.timers` runs at least 2 handlers at once (AC5 sets it so), and event times (`at`, `lateAt`) are ISO 8601 strings (AC4).
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5; ADR 0011 and ADR 0013 accepted): modules: `src/app` → `src/app/composition.ts`. Why gains the entry behind each edge. No criterion changed.
