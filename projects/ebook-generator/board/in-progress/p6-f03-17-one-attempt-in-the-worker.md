---
id: p6-f03-17-one-attempt-in-the-worker
title: "Make an order's book in one attempt in the worker: checked, saved in the library, or failed with its reason"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/generation, ebook-app/src/worker, ebook-app/src/instrumentation.ts, ebook-app/test/generation-one-attempt.test.ts, ebook-app/test/worker-entry.test.ts, ebook-app/test/start-up-database.test.ts, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme, p6-f03-17a-worker-entry-and-dev, p6-f03-17c-render-in-worker]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-747442ec
claimed_at: 2026-12-30T11:05:19+0530
branch: card/p6-f03-17-one-attempt-in-the-worker
created: 2026-12-30
---

# p6-f03-17-one-attempt-in-the-worker — One attempt, in the worker, to a saved book or a clear failure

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

Milestone A's generation path: `generation.start` records a job, the worker runs exactly one attempt
(`p6-f03-10`'s), checks it (free checks, then the AI judge), and saves a passing book in the library, or ends the job
with a failure record that says what failed. No second attempt, no deadline acts, no event, no refund: those are the
attempt policy (`p6-f03-11`, `-12`, C), which builds on this path. Writing a failing part again is `p6-f03-17b` (A),
beside `p6-f02-17`. The worker entry and `npm run dev` are `p6-f03-17a`'s.

## Why these dependencies

`p6-f03-10-attempt-makes-book` creates `generation`, its tables and the attempt this card runs (same module).
`p6-f03-17a-worker-entry-and-dev` creates the worker entry and the one `setup()` list this card adds
`generation.setup()` to. `p6-f03-06` (`freeChecks`), `p6-f03-07` (`judge`), `p6-f03-02` (`library.addVersion`) are
done. `p6-f03-17b`, then `p6-f03-11` and `-12` (C), follow this card on `generation`; `p6-f03-08`'s suite is C's, as
its tests drive `JobSucceeded`, timers and the seal, which no one-attempt path has (`plans/milestones.md` §A).

## Acceptance criteria

- [ ] AC1 — Given a caller's `db.tx`, when it calls `generation.start(jobSpec, policy)` with plan §Generation
  interface's shapes, then the job and its attempt 1 are recorded and the attempt enqueued on `generation.attempts` only
  if the transaction commits; `start` refuses, recording nothing, a missing or invalid time, `lateAt >= endAt` and
  `maxAttempts < 1` (D2); the worker runs that one attempt, no second attempt starts whatever `maxAttempts` says, and
  `lateAt` and `endAt` are kept with nothing acting on them. `jobSpec.author` (the order's author name, feature-02 D4)
  is required: `start` refuses, recording nothing, a missing or blank one; the attempt sets `cover.author` to it, in
  place of `p6-f03-10`'s `''`, so the cover, title page, copyright holder and back cover name it (feature-05 AC4-AC6,
  D8); a test reads it back from the kept version's `cover.author`.
- [ ] AC2 — Given a rendered attempt, then `freeChecks` (its `ctx.createdAt` the version time from
  `book-model.versionTime`) and then `judge` (with each picture's `standIn` mark) run; a passing book is saved by
  `library.addVersion` outside any `db.tx` (origin `order`, the check record, `originRef` job and attempt, the same
  `createdAt`) and the job is marked succeeded with its version. A test boots the worker entry on a fresh database and
  runs one job on fakes to a kept version, with no paid call.
- [ ] AC3 — Given an attempt that fails (writing, or a picture after its retries; outside N to N+2 at the fit limit; a
  check failing, or the checks `unavailable`; the last crash retry used), then nothing of it is in the library
  (feature-03 AC16), the job is marked ended with reason `attempts-failed` and a failure record (the stage, and for a
  check the check and the part), and `status(jobId)` returns plan §Generation interface's shape plus that record.
- [ ] AC4 — Given a crash after the version commits and before the job is marked, then the job never ends failed with
  a version kept: either the version and the job's success commit in one transaction, or `giveUp` and a second run
  first look for the version kept under this attempt's `originRef` and mark the job succeeded with it
  (`known-issues-f03.md` §9, finding 3); a second run of the same attempt records one outcome and keeps at most one
  version (`known-issues-adr.md` §ADR 0002 round 1, finding 3). `generation.setup()` defines `generation.attempts`
  with ADR 0002's settings (2 crash retries that resume the same attempt, expiry 3,600 s, `giveUp` as AC3), and joins
  `p6-f03-17a`'s `setup()` list in the order `test/start-up-database.test.ts` checks; the worker hands the `render` that
  `p6-f03-17c` exposes on it to `generation`, so the attempt renders with the real Typst adapter outside tests.
- [ ] AC5 — Given a judge report naming a sensitive kind (`medical`, `legal`, `financial`) for any chapter, then the
  attempt fails as AC3 with the reason that books on those topics are not offered yet, and nothing is saved: A makes
  no disclaimer page (`p6-f04-05`, C, replaces this refusal; `known-issues-f04.md` §10).
- [ ] AC6 — Given `p6-f03-10`'s `test/generation.test.ts` (its `JobSpec`s at :148 and :649 on that card's branch), then
  every `JobSpec` it builds carries `author`, so type-checking (`next build`, `tsconfig.json` includes `test/**`) passes
  with `author` required as AC1 makes it, never optional (`p5-author-name-on-the-book` round 1, finding 1).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` AC4-AC6, D8 | where `cover.author` shows (AC1) |
| `projects/ebook-generator/plans/milestones.md` §A My first book, locally | what A leaves to C |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface | `start`, `status`, `createGeneration`, the queues |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `jobs`, `library`, `validator`, `app`), §Rules every module keeps, §Files no module owns | interfaces, rule 9, test files |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision, §Queues, capacity and the scheduler | the queue settings |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §C. AI judge | AC2, AC5 |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Progress | the stages `status` names |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 2, findings 3-7; §…f2-fence-decides-outcome round 1, findings 2, 4-6; §…f2-fence-decides-outcome round 2, findings 1-5 | AC4 (§9 finding 3); a re-run's file left in `blob-store` (§5 finding 3, §8 finding 2) |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9; §ADR 0002 fix card .f1-retention-sweep, findings 1-6; §ADR 0002 §Queues, the generation timer queue | AC4's second run; success-path deletes fenced to the attempt; the timer queue is C's |
| `projects/ebook-generator/architecture/known-issues-architecture-part2.md` §1, §2 (item 3), §10, §12 | `createdAt` on every `addVersion`; `originRef`'s shape; `images.make`'s answer |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p6-f03-07-ai-judge round 1, finding 4 | AC5: judged kinds can be steered; A refuses any |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` whole | by the rule (header names `generation`); none changes AC1-AC5 |

## Out of scope

- Writing a failing part again within the 2-change budget → `p6-f03-17b` (A).
- Attempts 2 to `maxAttempts`, `lateAt` and `endAt` acting, `JobLate`, `JobSucceeded`, `JobEnded`, `stop`, the seal,
  `generation.events` and `generation.timers` → `p6-f03-11`, `-12` (C), passing `p6-f03-08`'s suite on this path.
- The worker entry, its adapters, `npm run dev` → `p6-f03-17a`; the real Typst `render` in it → `p6-f03-17c`. The map's `generation` row (`status`'s failure record;
  `start` acting on attempt 1 only until C) → the next card that holds `architecture/module-map.md`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log


- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): seeded for milestone A (owner
  decision 2026-12-30: one attempt only, a failure shown clearly, no retries or deadlines). `p6-f03-11` and `-12` could
  not be cut to one attempt: `p6-f03-08`'s tests for both drive `start` with a policy, `JobSucceeded` and the seal.
  Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (`p5-replan-milestones-a-f` round 1, findings 1, 3, 6): split by the
  coordinator's decision (owner-delegated: recommended option). The worker entry, adapters and `npm run dev` moved to
  `p6-f03-17a` (this card depends on it); rewriting a failing part moved to `p6-f03-17b`; AC4 is
  `known-issues-f03.md` §9 finding 3; AC5 refuses a judged sensitive kind. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f1-render-in-worker`; coordinator decision, owner-delegated: recommended option): `depends_on` adds `p6-f03-17c-render-in-worker`, so the worker this card runs in has the real `render`. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f1-render-in-worker` round 1; coordinator decision, owner-delegated: recommended option): AC4 adds handing the worker's exposed `render` (`p6-f03-17c`) to `generation`; 17c no longer does it, as `generation` is not there at its step.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30: recommended option): AC1 gains `jobSpec.author`, required by `start` and put in `cover.author` (`p6-f03-10` round 1, finding 6). Merged into AC1, as the card already has 5 ACs; `p6-f03-08…m1-gathered` AC3 adds `author` to the C suite's spec.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book` round 1, coordinator decision 2026-12-30: fixed in the loop, a recorded exception to rule 6): finding 1: `modules:` adds `ebook-app/test/generation.test.ts` (free once `p6-f03-10` closes; this card depends on it); AC6 gives every `JobSpec` in it `author`.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: claimed.
