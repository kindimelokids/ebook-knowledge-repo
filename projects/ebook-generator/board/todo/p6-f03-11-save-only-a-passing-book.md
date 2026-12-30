---
id: p6-f03-11-save-only-a-passing-book
title: "An attempt saves the book only once the validator passes it, regenerating a failing part up to twice"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/generation, ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme, p6-f03-07-ai-judge, p6-f03-02-first-version-in-library, p6-f03-08-attempt-policy-tests, p6-f03-08a-suite-author-image-total-start-up, p6-f03-17b-rewrite-a-failing-part, p6-f05-09-attempt-makes-every-type, p6-f05-12-app-on-book-schema-2]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f03-11-save-only-a-passing-book — Save the book only once the validator passes it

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

After the render, the attempt runs the free checks and the AI judge; a failing part is regenerated up to twice within the attempt (R49), and a book that passes is saved in the library as version 1, with its pass and its screen PDF. Nothing of a failed attempt reaches the library.

## Why these dependencies

`p6-f03-10` (the attempt, same module), `p6-f03-07` (the judge, after `p6-f03-06`'s free checks), `p6-f03-02` (`addVersion`), `p6-f03-08` (the failing tests). `p6-f05-09-attempt-makes-every-type` (B) is the card before this one on `generation` and, through `p6-f05-05`, on `writer` (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

## Acceptance criteria

- [ ] AC1 — Given `p6-f03-08`'s tests for this card, when it ends, then each passes, unchanged.
- [ ] AC2 — Given a rendered attempt, when it is checked, then `validator.freeChecks` runs, then `validator.judge` with each picture's `standIn` mark; a failing part is regenerated with the report's reason as feedback and checked again, its fit changes and these together at most 2 (feature-04 AC18, AC19); still failing, or the checks `unavailable`, the attempt fails (AC20, AC21; feature-03 AC11).
- [ ] AC3 — Given a passing attempt, when it saves, then `library.addVersion` runs outside any `db.tx` (its own short transaction, map rule 9) with the content, the screen PDF, origin `order`, the check record showing the pass and `originRef` = job and attempt; on a version, one `db.tx` takes the job's row lock and, if the job is running, marks it succeeded and publishes `JobSucceeded` (feature-03 AC7); answered `sealed`, the attempt keeps nothing and stops, the job's end already recorded by `p6-f03-12` (plan Risk 3; D6). Only this step and 12's `seal` answering `kept` mark a job succeeded.
- [ ] AC4 — Given the save step repeated after a crash or by a second run of the attempt, then `addVersion` returns the version kept, with no second file, or answers `sealed`, and a job no longer running publishes nothing again (`p6-f03-02` AC3; ADR 0002 Decision 4; plan Risk 3).
- [ ] AC5 — Given a failed attempt, then nothing of it is in the library (feature-03 AC16; feature-04 AC22), and `status` shows "checking" and "making the file" as they happen (AC1).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface, §Risks row 3 | checks, save, status; the one decider |
| `projects/ebook-generator/board/done/p6-f03-08-attempt-policy-tests.md` §Handoff log | the command and the expected failures |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC7, AC11, AC16) | the behaviour |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §D. Regeneration and attempts | regeneration and the attempt's failure |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `validator`, `library`), §Rules every module keeps (6, 9) | interfaces, no save in a tx |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface | `freeChecks`' 4th argument and `results`; `judge`'s `marks` (map A15) |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §3, §5 | by the rule (`generation`); accounted in the plan |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` whole | by the rule (its header names the generation module); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `generation`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | findings 1-3: the save against the timer, the post-lock read, a kept version with no success |

Known-issues lists by the rule for `generation` (re-run 2026-12-29): the three above.

## Out of scope

- The disclaimer page the judge's kinds may add → `p5-03`. Attempts, timers and events → `p6-f03-12`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund path: its transition decides delivered or refunded, plan Risk 3). Author: `implementer`, Sonnet 5.5 at `high` (HANDOFF §Decisions 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: p5-02 round 1, High 2: AC3 passes the commit fence (feature-03 D6 revised).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome`: AC3 saves under the job's lock with the database clock; AC4 says what a repeat answers past the mark; review at `xhigh`, author `high` (plan Risk 3).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome` round 1 fix: AC3 saves in `library`'s own transaction, then records success under the job's lock; AC4 `sealed` (plan Risk 3 (g)).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: coordinator's delegated edit (`p5-02-plan-f03-generation.f2-fence-decides-outcome` round 2): loads `known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5; Medium 2 (post-lock fresh read) and Medium 1 (the `endAt` timer's queue and bound against AC15/Q9) must be settled by this card's author and reviewer.
- 2026-12-29 p5-10-pre-build-coordinator-edits: Files to load gains `plans/feature-04-validator.md` §Validator interface (f04 plan Risk 8). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f03-08`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`), and every `library.addVersion` call this card makes or tests passes `{originRef, createdAt}`, stored as `Version.createdAt`, never stamped by `library` (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: C`. `depends_on` adds `p6-f03-17-one-attempt-in-the-worker` (A), the card before this one on `generation`: it builds one attempt's checks, the regeneration inside the attempt and the save. `p6-f03-08`'s save tests drive `generation.start` and `JobSucceeded`, which only `p6-f03-12` completes, so this card cannot close on one attempt alone; it makes those tests pass on 17's path, adding the published success and the seal. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f` round 1, finding 3): `depends_on` follows `p6-f03-17b-rewrite-a-failing-part` instead of `p6-f03-17` (`p6-f03-17` was split; 17b is now the last A card on `generation`). 17b already rewrites a failing part within the 2-change budget: extend it, as with `p6-f03-17`'s save.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec (test-writer, `p6-f03-08-attempt-policy-tests` round 2, reviewer note "outside this card"): master's writer `Feedback` is `{targetWords?}` only, but `p6-f03-11` AC2 (and `tests/f03-generation/save.test.ts:34`) pass the judge's reason as feedback, and `p6-f03-11` declares only `generation`. The writer module needs a `Feedback` field for the reason; `modules:` needs `ebook-app/src/modules/writer`. No criterion changed here.
- 2026-12-30 coordinator decision: this card carries the judge's reason into the writer's `Feedback` (A's `p6-f03-17b` writes a part again with `{targetWords?}` only). Added `ebook-app/src/modules/writer` and `ebook-app/test/writer.test.ts` to `modules:`.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): re-cut into `p5-reorder-milestones-b-to-e`'s `modules:` (round 2): depends_on += `p6-f05-09` (B's card before it on `generation`, `writer`). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner, `p6-f03-08-attempt-policy-tests.m1-gathered`; owner-delegated 2026-12-30: recommended option): `depends_on` gains `p6-f03-08a-suite-author-image-total-start-up`, which edits `save.test.ts` (the kept version's `cover.author` is read back once) and `support.ts` (jobs carry an `author`): AC1 says the suite passes unchanged, so the edits land first. No criterion changed.
- 2026-12-31 planner: `depends_on` + `p6-f05-12-app-on-book-schema-2` (B), which shares `writer`/`book-model` with this card: the pair is ordered B first, not by a B card waiting on a later milestone (`plans/milestones.md` §Dependency conflicts). No criterion changed.
