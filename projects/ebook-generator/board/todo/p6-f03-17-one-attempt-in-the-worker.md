---
id: p6-f03-17-one-attempt-in-the-worker
title: "Make an order's book in one attempt in the worker: checked, saved in the library, or failed with its reason"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/generation, ebook-app/src/worker, ebook-app/src/instrumentation.ts, ebook-app/package.json, ebook-app/package-lock.json, ebook-app/test/generation-one-attempt.test.ts, ebook-app/test/worker-entry.test.ts, ebook-app/test/start-up-database.test.ts, ebook-app/test/package-scripts.test.ts]
depends_on: [p6-f03-10-attempt-makes-book]
milestone: A
repo: ebook-app
claimed_by:
claimed_at:
branch:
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
(`p6-f03-10`'s), checks it (free checks, then the AI judge, a failing part written again inside the attempt), and saves
a passing book in the library, or ends the job with a failure record that says what failed. No second attempt, no
deadline acts, no event, no refund: those are the attempt policy (`p6-f03-11`, `-12`, C), which builds on this path.
It creates the worker entry `src/worker/index.ts` (map row `app`, decision D1 of 2026-12-30) with the real local
adapters, so `npm run dev` makes a real book with DeepSeek's text and placeholder pictures.

## Why these dependencies

`p6-f03-10-attempt-makes-book` creates `generation`, its tables and the attempt this card runs (same module).
`p6-f03-06` (`freeChecks`), `p6-f03-07` (`judge`), `p6-f03-02` (`library.addVersion`) are done. `p6-f03-11` and `-12`
(C) follow this card on `generation`; `p6-f03-08`'s suite is theirs, as its tests drive `JobSucceeded`, timers and
the seal, which no one-attempt path has (`plans/milestones.md` §A).

## Acceptance criteria

- [ ] AC1 — Given a caller's `db.tx`, when it calls `generation.start(jobSpec, policy)` with plan §Generation
  interface's shapes, then the job and its attempt 1 are recorded and the attempt enqueued on `generation.attempts` only
  if the transaction commits; `start` refuses, recording nothing, a missing or invalid time, `lateAt >= endAt` and
  `maxAttempts < 1` (D2); the worker runs that one attempt, no second attempt starts whatever `maxAttempts` says, and
  `lateAt` and `endAt` are kept with nothing acting on them.
- [ ] AC2 — Given a rendered attempt, then `freeChecks` (its `ctx.createdAt` the version time from
  `book-model.versionTime`) and then `judge` (with each picture's `standIn` mark) run; a failing part is written again
  with the report's reason and checked again, its fit changes and these together at most 2 (feature-04 AC18, AC19); a
  passing book is saved by `library.addVersion` outside any `db.tx` (origin `order`, the check record, `originRef` job
  and attempt, the same `createdAt`), and the job is marked succeeded with its version.
- [ ] AC3 — Given an attempt that fails (writing, or a picture after its retries; outside N to N+2 at the fit limit; a
  part still failing after 2; the checks `unavailable`; the last crash retry used), then nothing of it is in the library
  (feature-03 AC16), the job is marked ended with reason `attempts-failed` and a failure record (the stage, and for a
  check the check and the part), and `status(jobId)` returns plan §Generation interface's shape plus that record. A
  second run of the same attempt (`known-issues-adr.md` §ADR 0002 round 1, finding 3) records one outcome and keeps at
  most one version.
- [ ] AC4 — Given `src/worker/index.ts`, then it gets its database as the web process does (`DATABASE_URL`, else local
  mode's embedded Postgres, waited for if the worker starts first: `known-issues-f02.md` §p6-f02-recut-05 round 2,
  finding 6 (b)); runs the web's `setup()` calls and `validator`'s, `library`'s and `generation`'s; defines
  `generation.attempts` with ADR 0002's settings (2 crash retries that resume the same attempt, expiry 3,600 s, `giveUp`
  ending the job as AC3); builds `writer` and the judge on `ai-text` from settings (DeepSeek by default), `images` by
  setting (`p6-f03-03` AC4), `render` with Typst and `blob-store` with its local folder (`known-issues-f03.md` §4,
  finding 4). A test boots it on a fresh database and runs one job on fakes to a kept version, with no paid call.
- [ ] AC5 — Given `npm run dev`, then it starts the web process and the worker in local mode, and stops with the
  worker's error shown when the worker exits (no restart; `known-issues-adr.md` §ADR 0002 round 1, finding 5); and web
  start-up (`src/instrumentation.ts` `register`) calls `validator.setup()`, `library.setup()` and `generation.setup()`
  after its present `setup()` calls, in the order `test/start-up-database.test.ts` checks.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/milestones.md` §A My first book, locally | what A leaves to C |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface | `start`, `status`, `createGeneration`, the queues |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `jobs`, `library`, `validator`, `app`), §Rules every module keeps, §Files no module owns | interfaces, rule 9, the worker entry, test files |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision, §Queues, capacity and the scheduler | the worker process, the queue settings |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision | DeepSeek for local use, by setting |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §C. AI judge, §D. Regeneration and attempts | AC2, AC3 |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Progress | the stages `status` names |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9; §ADR 0002 fix card .f1-retention-sweep | AC3's second run; success-path deletes fenced to the attempt |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p6-f02-recut-05 round 2, findings 5-7 | AC4's database, the web `jobs` instance (`p6-f02-17`'s) |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9 | AC4's adapters |
| `projects/ebook-generator/architecture/known-issues-architecture-part2.md` §7 | the worker runs TypeScript files: how they load |

## Out of scope

- Attempts 2 to `maxAttempts`, `lateAt` and `endAt` acting, `JobLate`, `JobSucceeded`, `JobEnded`, `stop`, the seal,
  `generation.events` and `generation.timers` → `p6-f03-11`, `-12` (C), passing `p6-f03-08`'s suite on this path.
- A worker that restarts itself, the owner alert, the start-up disclaimer check in the worker → `p6-f02-11` (C).
- The map's `generation` row (`status`'s failure record; `start` acting on attempt 1 only until C) → the next card that
  holds `architecture/module-map.md`.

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
