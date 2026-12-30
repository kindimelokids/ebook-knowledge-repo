---
id: p6-f03-17-one-attempt-in-the-worker
title: "Make an order's book in one attempt in the worker: checked, saved in the library, or failed with its reason"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/generation, ebook-app/src/worker, ebook-app/src/instrumentation.ts, ebook-app/test/generation-one-attempt.test.ts, ebook-app/test/worker-entry.test.ts, ebook-app/test/start-up-database.test.ts, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme, p6-f03-17a-worker-entry-and-dev, p6-f03-17c-render-in-worker]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-747442ec
claimed_at: 2026-12-30T11:05:19+0530
branch: card/p6-f03-17-one-attempt-in-the-worker
created: 2026-12-30
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (Code — an implementation card) on 2026-12-30, 2 items fixed:
  a refusal case the test's default parameter hid (`null` policy), and the worker connecting `images` and `blob-store` only after
  `jobs.start()`, so an attempt taken at once could find them unconnected (moved before it, `cd91325`).

Branch `card/p6-f03-17-one-attempt-in-the-worker`, head `cd91325`, on origin/master `f5f8e38`. Tests first: `3666cce` (tests only,
failing: 23 of 24 in `test/generation-one-attempt.test.ts`, 2 in `test/generation.test.ts`), then `26296dd` (two test corrections),
`7503015` (code), `cd91325` (worker order). Test files are `test/…` in the app worktree.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `test/generation-one-attempt.test.ts:198` (real `jobs`, web role: a rolled-back `db.tx` leaves no job, attempt or `pgboss.job` row; a committed one leaves one of each, payload `{jobId, attempt: 1}`), `:227` (12 refusals: no/invalid/non-Date time, `lateAt >= endAt`, `maxAttempts` 0 and 1.5, no policy, no/empty/blank author; nothing recorded or enqueued), `:253` (one entry, key `generation:<id>:attempt:1`, in the caller's tx; two runs start no attempt 2 with `maxAttempts` 4; `late_at`, `end_at` kept; `late` false after both passed), `:276` (kept version's `cover.author` is `jobSpec.author`). Code `src/modules/generation/index.ts:36` (`refuse`), `:54` (`start`), `job.ts:12`, `attempt.ts:42` | Met |
| AC2 | `test/generation-one-attempt.test.ts:290` (render, then `freeChecks` with `ctx.createdAt` = `versionTime(now)`, then `judge` with each place's `standIn`; none in a `db.tx`), `:311` (`addVersion`: origin `order`, check record with both reports, `origin_job`/`origin_attempt`, same `created_at`; status `succeeded`, `ready`, `versionId`); `test/worker-entry.test.ts:480` (`startWorker` on a fresh `startTestPg` database, fake provider behind `fetch`, placeholder pictures: one job to a kept version, `cover.author` set, no network). Code `src/modules/generation/run.ts:35` (`check`), `:86` (`run`) | Met |
| AC3 | `test/generation-one-attempt.test.ts:354` (writer; full `status` shape plus `failure`), `:373` (picture after its retries), `:377` (page fit), `:381` (free check: `check` `overflow`, the part, the report's `failures`; the judge not called), `:391` (judge fails a chapter), `:398` (judge `unavailable`), `:407` (last crash retry: `giveUp` ends it, `kind` `crash`, stage reached), `:429` (a run still going after `giveUp` keeps nothing: `seal`). Each asserts no `library_versions` row and no new file under `library/`. Code `src/modules/generation/job.ts:49` (`end`), `:61` (`statusOf`), `types.ts` `AttemptFailure` | Met |
| AC4 | `test/generation-one-attempt.test.ts:459` (queue `generation.attempts`, owner `generation`, `{retryLimit: 2, retryDelaySeconds: 0, expireSeconds: 3600, concurrency: 2}` + `giveUp`; no other queue), `:469` (crash retry resumes: no step run twice), `:489` (crash after the version commits, before the mark: `giveUp` → `library.seal` answers `kept` → succeeded with it), `:505` (the retry instead: `addVersion` answers the kept version, no second file, judge not called again), `:519` (two runs at once: one version, one outcome), `:532`; `test/start-up-database.test.ts:66` and `test/worker-entry.test.ts:128` (setup order ends `…, images, generation`); `test/worker-entry.test.ts:480` (`pgboss.queue` row: retry 2, delay 0, expiry 3600, dead letter `jobs.giveup`), `:515` (no `render` given: the worker's own Typst adapter, the stub's 2 pages end the job `page-fit`, "has 2 pages"). Code `src/modules/generation/run.ts:14`, `index.ts:52`, `src/worker/index.ts:80-86`, `src/instrumentation.ts:135` | Met |
| AC5 | `test/generation-one-attempt.test.ts:545` (×3: `medical`, `legal`, `financial` on chapter 2: ended, `check` `sensitive`, the part, reason "…not offered yet" naming the kind; nothing kept). Code `src/modules/generation/run.ts:20`, `:59-70` | Met |
| AC6 | `test/generation.test.ts`: every `JobSpec` carries `author` (the `world` spec, and the two built inline); `author` required in `src/modules/generation/types.ts` `JobSpec`. `npx tsc --noEmit -p .` exit 0; `npm run build` exit 0 (only the 4 known edge-runtime warnings of `instrumentation.ts`) | Met |

Runs at `cd91325`: `npm test` 832 tests, 729 pass, 0 fail, 103 skipped (the real-engine tests with no Typst set), exit 0. Real
Typst 0.15.1 (the verified binary and font copies in the session scratchpad): `RENDER_TYPST_PATH=… RENDER_FONT_DIR=… node --test
test/generation.test.ts` 138 of 138 pass, none skipped. Also, by a scratch script (not committed), one order job through
`startWorker` on the real Typst with the pinned sha256 and a fake provider writing to the asked words: `succeeded`, `ready`, 4
chapters, 5 pictures, `cover.author` "Asha Rao", origin `order`, 1 file, check record passed, 7 s.

`pre-review.sh` at `cd91325`:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f03-17-one-attempt-in-the-worker: all checks passed
```

Choices the reviewer should know:
- `createGeneration` is now `async` (it awaits `jobs.defineQueue`, as `createBilling` does); `setup()` stays the migrations only, in
  the start-up list; the queue is defined by `createGeneration`, which holds `jobs` (plan §Generation interface's `createGeneration`
  row). `attempt` stays on the returned object (p6-f03-10's tests call it).
- `status` now needs a started job (`null` otherwise), so p6-f03-10's three status tests start their job with `start` first.
- A failing end and the last step both go through `end`: under the job's row lock, `library.seal` first (a version kept → succeeded
  with it; else the seal, so a save still under way keeps nothing), then the failure and `attempts-failed`. The free checks and the
  judge are recorded steps, so a retry does not pay for the judge again.
- `addVersion` gets `disclaimerRev` 0: A makes no disclaimer page; a refusal by the library ends the job (`kind` `save`).
- `StartOptions.render` (tests only, like `engineSha256`) lets the worker test fit a book the stub Typst's 2 pages cannot.

Not in this card, for the map and follow-ups: the map's `generation` row (`createGeneration` async, `Policy`, `status`'s `failure`,
`AttemptFailure`'s `check`/`crash`/`save`, `start` acting on attempt 1 only) is the next card holding `architecture/module-map.md`
(Out of scope). `generation_jobs` holds the user's id and author name: `account-deletion.md` has no row for it and `generation` no
`eraseUser` yet (rule 8). The local text AI (`src/app/local-ai.ts`) answers topic checks only, so a job on it fails at writing
(`p6-f02-17` refuses on the fake AI).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

VERDICT: PASS — 2026-12-30, reviewer-code (Opus 5.5, high), on cd91325 (base origin/master f5f8e38)

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/generation/index.ts:37-42 (`refuse`) | `start` checks only that the author is a non-blank string. The book schema's `Text` (book-schema.json:31-34) refuses line breaks, so an author name `start` accepts can still be one the schema rejects. | An order whose author is "Asha\nRao" is accepted. The whole book is then written, illustrated and rendered (paid AI calls). The `schema` free check fails on `cover.author`, and the job ends `attempts-failed`. `start` could have refused it with nothing recorded. |
| 2 | Low | src/modules/generation/run.ts:110-117 (`giveUp`), job.ts:49-58 | A check failure (free check, judge, sensitive) is only written to the attempt inside `end`'s transaction. If `end` itself crashes on every retry, `giveUp` cannot find it and records a `crash`. | A database blip during `end` on all 3 runs of a book with an overflow on chapter 2. `status` then says "crash at checking … crash retries are used" instead of "the overflow check failed on chapter 2", and the user sees the wrong reason. |
| 3 | Low | src/modules/generation/job.ts:73 (`statusOf`) | `failure` is shown while `state` is still `running`. That happens when the attempt has recorded its own failure but `end` has not committed yet, or keeps crashing. | Between the attempt's `fail()` and `end()` (or for up to 3 crashing runs), a progress screen polling `status` gets `{state: 'running', failure: {...}}`. A screen that branches on `state` shows "still making"; one that branches on `failure` shows "failed" before the job has ended. |
| 4 | Low | card AC4 vs src/modules/generation/index.ts:49-52 | AC4 says `generation.setup()` defines `generation.attempts`. The code defines it in `createGeneration`, which is what plan §Generation interface's `createGeneration` row says; `setup()` stays the migrations only. The test at test/generation-one-attempt.test.ts:459 is named for `createGeneration`. | No failure scenario identified. The queue is defined before `jobs.start()` in the worker, as the plan requires. The card text and the plan disagree, and a later reader may look for the queue in `setup()`. |

Notes:
- Tests: full `npm test` in a scratch worktree at cd91325 ran 832 tests: 728 pass, 0 fail, 104 skipped, exit 0. The one skip more than the author's run is the schema-copy test: it needs the knowledge repo next to the app checkout, and the scratch worktree is elsewhere. Real Typst 0.15.1 (the verified binary and fonts): `test/generation.test.ts` 138 of 138 pass. `npx tsc --noEmit -p .` exit 0. `pre-review.sh` passes all 5 checks. A trial merge onto origin/master was clean (12 files) and was aborted. `chain.sh` exits 3: this is not a split-code chain card.
- Tests first: at 3666cce the new suite fails 23 of 24, for missing behaviour (18 × "gen.start is not a function", 3 × "relation generation_jobs does not exist"), not import errors. Mutation check on a scratch copy: removing the seal-`kept` branch in `end` fails the AC4 "crash after the version commits" test, and removing the sensitive check fails all 3 AC5 tests.
- Crash retries and locks are safe: only `end` holds both the job lock and the book lock, taking the job lock first, so there is no deadlock. A second run of the same attempt gets one outcome and at most one version, and `addVersion` removes the extra file of a duplicate save. Only declared modules are touched.
- Not a finding, already recorded in the card's own notes, but it still needs a follow-up card: `generation_jobs` stores `user_id` and the author's name, yet has no row in account-deletion.md and `generation` has no `eraseUser`. That breaks module map rule 8.
- Not built (the code was read only): build-time `next build`, and a live worker run on the real Typst. The worker tests use the stub Typst. All scratch worktrees are removed, and both repos are clean.
````

- The bare `VERDICT: PASS` line at the top of the fence was added by the closer so the scripts read the verdict (review-loop.md §The verdict: alone on its line); the reviewer's block below it is verbatim.
- Follow-up: findings 1-4 (one Medium, three Low) are `p6-f03-17-one-attempt-in-the-worker.m1-gathered` (`todo/`), with the account-deletion gap of the notes.
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `b75b469` on the app's master (suite 832: 728 pass, 104 skip, 0 fail). Medium 1 and Lows 2-4, with the account-deletion gap (AC5) and the map sync note (AC6), filed as `p6-f03-17-one-attempt-in-the-worker.m1-gathered`.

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
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: released to review/ (round 1). done: one attempt in the worker (start, checks, save or failure record, status, queue + giveUp, worker wiring), branch card/p6-f03-17-one-attempt-in-the-worker at cd91325, npm test 729 pass 0 fail 103 skipped, tsc and build green, real-Typst generation tests 138/138; next: reviewer-code round 1
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: released to done/. Passed round 1; merged b75b469; findings to .m1-gathered
