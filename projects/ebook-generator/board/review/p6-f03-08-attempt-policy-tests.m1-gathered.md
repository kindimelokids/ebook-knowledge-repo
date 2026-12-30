---
id: p6-f03-08-attempt-policy-tests.m1-gathered
title: "Plan f03: timers' concurrency, event times as ISO strings, the stage rule, and one stronger image-total check"
phase: 6
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/plans/feature-03-generation.md, ebook-app/tests/f03-generation]
depends_on: []
milestone: C
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-6ecbcbef
claimed_at: 2026-12-30T15:32:56+0530
branch: card/p6-f03-08-attempt-policy-tests.m1-gathered
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f03-08-attempt-policy-tests.m1-gathered — Plan f03: timers' concurrency, event times, the stage rule, image-total check

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p6-f03-08-attempt-policy-tests` round 2 (PASS), findings 1-4, verbatim on its card.
Two plan-row additions (1, 2), one plan-row addition for the stage rule (4), and one note for `p6-f03-10` (3).
Run before `p6-f03-12` is claimed (finding 1) and before `p6-f02-13` is claimed (finding 2).

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium): `plans/feature-03-generation.md`'s `generation.timers` row says the queue runs at least 2 handlers at once
  (the job-row test needs the late and end timers to wait on the job's lock at the same time), and `tests/f03-generation/VERIFY.md`
  Settled interfaces item 4 says the same. Failure it prevents: a model whose `generation.timers` runs 1 handler at a time passes 40 of 41
  and fails the job-row test: "timed out after 20000 ms waiting for: 3 lock requests waiting: the late and end timers, queued behind
  the success step".
- [ ] AC2 — Finding 2 (Medium): the plan's three event rows (`JobLate`, `JobSucceeded`, `JobEnded`) say "event times are ISO 8601 strings"
  (`at` on all three, and `JobLate.lateAt` as the policy time's `toISOString()`). Failure it prevents: `p6-f02-13`, which reads the plan
  and not VERIFY.md, fakes `at` as a `Date` or a number; `orders` passes its own suite and breaks on the real payload.
- [ ] AC3 — Finding 3 (Low): in `ebook-app/tests/f03-generation/attempts.test.ts:145` (with `support.ts:147-148`, 3 chapters, T = 5) the check
  "images.total is m = max(T, 1 + chapters)" cannot fail for a model that uses T alone, because max(5, 4) = 5. One
  `startJob(w, {imageCount: 2})` makes it real. This is a note for `p6-f03-10`, whose AC1 and AC4 own m; the test change is made there or here,
  not both. And `support.ts:405`'s `spec` carries `author` (a non-empty name), which `generation.start` requires from
  `p6-f03-17` AC1 on (`p5-author-name-on-the-book`); `save.test.ts` reads it back once, as the kept version's `cover.author`.
- [ ] AC4 — Finding 4 (Low): the stage rule (`checking` covers render, free checks and judge; `files` covers the PDF put in the library;
  `ready` once succeeded) is written in the plan's `status` row, where `p6-f03-13` and `p6-f03-10` AC4 read it. It agrees with feature-03 AC1
  and p6-f03-11 AC5.
- [ ] AC5 — Medium 1 of `p6-f03-17c-render-in-worker` round 1 (2026-12-30), verbatim:

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 1 | Medium | `tests/f03-generation/startup.test.ts:59` (pending); board `todo/p6-f03-12-attempts-to-the-callers-policy.md` | The author's warning that the pending start-up suite will now stop at the render check is written only in this card's handoff log. `p6-f03-12` will un-pend that suite and owns its AC5/AC6, but its card does not mention the check. Its `modules:` also hold neither `tests/f03-generation/startup.test.ts` nor `test/helpers/worker-stub-entry.ts`, so it cannot make the fix itself. Nothing on `p6-f03-11` covers it either. The hand-off is not enough. | I spawned the real entry on the trial merge exactly as `startup.test.ts` does (cwd the repo root, `NODE_ENV=test`, no `RENDER_*`). It exits 1 with "The renderer cannot start: RENDER_TYPST_PATH is not set ... RENDER_FONT_DIR is not set". When `p6-f03-12` un-pends the suite, its AC5/AC6 test fails with "exited with 1 before it was ready", whatever `generation` does. Fixing it needs a test file outside that card's modules. The AC5 IMAGE_PROVIDER test still passes, because the images settings are read first. Route: a follow-up card, or a coordinator edit adding the test file and the stub entry to `p6-f03-12`'s `modules:` with a hand-off line. |

  Coordinator decision (owner-delegated, 2026-12-30): the planner gives the un-pending card (p6-f03-12, or a new card after this one) both `ebook-app/tests/f03-generation/startup.test.ts` and `ebook-app/test/helpers/worker-stub-entry.ts`, with an AC that the suite starts the worker through the stub entry with stub `RENDER_*` settings.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `plans/feature-03-generation.md` | §Generation interface: the `status`, `generation.timers` and event rows |
| `board/done/p6-f03-08-attempt-policy-tests.md` | §Review: round 2 verdict, findings 1-4 |
| `ebook-app/tests/f03-generation/VERIFY.md` | Settled interfaces items 4 and 9 |

## Out of scope

- Any change to the tests' behaviour other than AC3's one call.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-30, 4 items fixed (own check: the plan's accounting had no entry for the lists this edit read, now added; phase-table row 8 listed `src/app` only and row 11 still listed `f01-04`; `p6-f03-11` and `p6-f02-13` and `p6-f03-10` had no edge to the edits they read; `p6-f03-12` AC4 and AC5 did not state the ISO strings and the 2-handler rule).

  | AC | Evidence | Met? |
  |---|---|---|
  | AC1 | `plans/feature-03-generation.md` `generation.timers` row now says the queue runs at least 2 handlers at once, and why (the late and end timers wait on the job's lock together; `deadlines.test.ts`); `tests/f03-generation/VERIFY.md` Settled interfaces item 4 says the same (app branch `card/p6-f03-08-attempt-policy-tests.m1-gathered`, commit `2cdc955`, pushed). `p6-f03-12` AC5 carries it as a criterion | Met |
  | AC2 | the `JobLate` row says `lateAt` is the policy time's `toISOString()` and that event times are ISO 8601 strings; the `JobSucceeded` and `JobEnded` rows say `at` is an ISO 8601 string. `p6-f02-13` now depends on this card and its log says to fake them as strings; `p6-f03-12` AC4 states it | Met |
  | AC3 | a planning card writes no test code, so the test edit is a new card, `p6-f03-08a-suite-author-image-total-start-up` (test-writer; `tests/f03-generation`, `test/helpers/worker-stub-entry.ts`), AC1 (`startJob(w, {imageCount: 2})`, `images.total` 4) and AC2 (`author` in `support.ts`'s spec, read back once from `save.test.ts` as `cover.author`). `p6-f03-10`'s log says the check is not its job and it keeps m in its own test; made there or here, not both | Met |
  | AC4 | the `generation.status` row now holds the stage rule (`checking` = render, free checks, judge; `files` = the PDF put in the library; `ready` once succeeded), agreeing with feature-03 AC1 and `p6-f03-11` AC5; it says `p6-f03-10` AC4 and `p6-f03-13` read it there | Met |
  | AC5 | the coordinator's decision allowed `p6-f03-12` or a new card after this one: the new card `p6-f03-08a...` AC3 holds `startup.test.ts` (via `tests/f03-generation`) and `test/helpers/worker-stub-entry.ts`, and its AC says the suite starts the worker through the stub entry with stub `RENDER_*` settings, the unset-`IMAGE_PROVIDER` test still naming `IMAGE_PROVIDER`. `p6-f03-12` and `p6-f03-11` depend on it, so the suite is fixed before either starts (claim.sh also holds them while this card holds `tests/f03-generation`). Collision check over `todo/`, `in-progress/` and `review/`: no other card holds `tests/f03-generation`, `worker-stub-entry.ts` or the plan | Met |

  No test or build was run: the card changes a plan, card files and one markdown file.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `medium`. Author: `planner`, Opus 5.5 at `medium`.
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-747442ec (test-writer): filed from `p6-f03-08-attempt-policy-tests` round 2 findings 1-4. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (coordinator decision, owner-delegated): AC5 adds Medium 1 of the `p6-f03-17c-render-in-worker` round 1 verdict (PASS, 2026-12-30), routed here because this card holds `ebook-app/tests/f03-generation`; `p6-f03-12`'s `modules:` are unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30: recommended option): AC3 adds `author` to the suite's `jobSpec`, as `start` requires it from `p6-f03-17` on. Merged into AC3, as the card already has 5 ACs.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book` round 1, coordinator decision 2026-12-30: fixed in the loop, a recorded exception to rule 6): finding 11: the plan's module path gains the `projects/ebook-generator/` prefix, so `claim.sh`'s prefix compare sees it. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner; owner-delegated 2026-12-30: recommended option): AC1-AC5 done; AC3's test edit and AC5's start-up fix go to the new card `p6-f03-08a-suite-author-image-total-start-up` (a planner writes no test code; AC5 allowed a new card after this one). Also edited: phase-table rows 6 (new 08a), 7 and 8 (depends on 08a; row 8 names `src/worker`), 11 (`f01-04` dropped from its Depends on: the card depends on `p6-f03-13` only; known-issues-plans §17 finding 3), the exclusivity map's `tests/f03-generation` row, and the known-issues accounting. `depends_on` gains this card on `p6-f03-10...m1-gathered`, `p6-f02-13-deadline-tests`, and 08a on `p6-f03-11`, `p6-f03-12`. App branch `card/p6-f03-08-attempt-policy-tests.m1-gathered` (commit `2cdc955`, VERIFY.md only) is pushed and waits for the merge.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: released to review/ (round 1). 
