---
id: p6-f03-08-attempt-policy-tests.m1-gathered
title: "Plan f03: timers' concurrency, event times as ISO strings, the stage rule, and one stronger image-total check"
phase: 6
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/plans/known-issues-plans-part2.md, ebook-app/tests/f03-generation]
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
- Round 1: PASS, 2026-12-30 (`reviewer-plan`). Verdict, verbatim. Findings 1-5 (1 Medium, 4 Low) are in `plans/known-issues-plans-part2.md`.

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/plans/feature-03-generation.md:199-203 | The accounting added by this card says it read only the sections "whose tag names `generation`, `app` or this plan" (adr §7, plans §17, architecture-part2 §18). It then skips "every other list or section" in one blanket line, without naming each list, and the skip reason ("names only features and modules this edit does not touch") is false. `known-issues-plans.md` and `known-issues-architecture-part2.md` were found after the 2026-12-29 accounting (18 lists then, 20 now). Sections of both are tagged `generation`: plans §3 and §9; architecture-part2 §1, §2, §7 and §12. §7 (`architecture/known-issues-architecture-part2.md:122`) is recorded "for `p6-f02-11` and `p6-f03-12` (the worker entry and start-up)". Review-loop §Finding every list steps 3-4 require those sections to be loaded and each entry accounted for. | The `setup()` calls, register order and runtime for the worker entry (architecture-part2 §7, findings 2-4) and plans §3 and §9 are neither a criterion, a spec edit, nor dropped with a reason. The next planner reading this plan sees no disposition for them. §12 asks for a fix to the plan's `images.make` row, which this card edited. |
| 2 | Low | plans/feature-03-generation.md:40 vs :78-100 | Phase-table row 8 now lists `src/worker`, but the exclusivity map has no `src/worker` row. The card dropped the entry (architecture-part2 §18) with a reason, but the plan's table and map now disagree. I checked: 12 shares `src/worker` with `p6-f03-17a…m1`, `p6-f03-worker-adapters`, `p6-f03-17c…m1` and other cards, and `depends_on` does not order the pairs. This was true before the card; `claim.sh` holds them at claim time. | A reader trusting the map sees `src/worker` unchecked. |
| 3 | Low | projects/ebook-generator/board/todo/p6-f03-10-attempt-makes-book.m1-gathered.md (depends_on, last log line) | The new edge `10.m1 → 08.m1` is justified by "the stage rule AC4 reads". The AC4 that reads the stage rule is the done `p6-f03-10`'s. This card's own AC4 is about picture-retry mutants and does not need the plan row to be tested. The edge is harmless: 10.m1 is `side`, 08.m1 is `C`, and nothing depends on 10.m1. | A side card waits on a C card without a testable need. No stall found. |
| 4 | Low | projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md AC4, AC5, last log line | AC4 and AC5 gain criterion text (ISO strings, at least 2 handlers). The log line says "`modules:` unchanged" and "AC1 stays unchanged" but does not say AC4 and AC5 were reworded. The edit is within what the card allowed: AC1 and AC2 need the plan's `generation.timers` and event-time wording to reach the implementer card. | A later session reading the log does not know 12's criteria moved. |
| 5 | Low | projects/ebook-generator/plans/milestones.md:29 (not edited) | The new C card `08a` is not counted. The C row says "45" open cards and chain 33 (its own cards 24). The chain gains `08.m1 → 08a → 11` and `08a → 12`. The card's modules do not include `milestones.md`. | The milestone counts are stale by one card. |

Notes:
- AC1: met. The `generation.timers` row (plan, row at line 58) says at least 2 handlers at once, and VERIFY.md item 4 says the same. Verified in app commit 2cdc955, which touches only `tests/f03-generation/VERIFY.md` (+2 lines). `p6-f03-12` AC5 carries it.
- AC2: met. The `JobLate`, `JobSucceeded` and `JobEnded` rows say ISO strings. `p6-f02-13` loads §Generation interface, so it sees them. Its AC2 policy times stay `Date`, which is a different thing.
- AC3: met by a new card. `08a` AC1 and AC2 match master (`support.ts:147-148`, `:405`, `attempts.test.ts:145`; `author` is absent from `spec` today).
- AC4: met. The stage rule is in the `status` row. `p6-f03-14`'s `depends_on` is `p6-f03-13` only, as the plans §17 f3 spec edit says.
- AC5: met by `08a` AC3. The stub entry exists on master, and `test/worker-entry.test.ts` uses `STUB_TYPST`. The card's AC5 allowed "`p6-f03-12` or a new card after this one".
- Exclusivity (Python script, prefix-aware, over 153 cards in todo, in-progress and review): `08a`'s two modules collide only with `08.m1`, which `08a` depends on. No other card holds `tests/f03-generation` or `worker-stub-entry.ts`. Nothing else holds the plan file. I found no unordered pair introduced by this card; the pre-existing pairs on `src/app`, `src/worker` and `generation` are not this card's.
- Dependencies: the edges are `08a→08.m1`, `10.m1→08.m1`, `f02-13→08.m1`, `11→08a` and `12→08a`. No cycle (reachability checked on all six cards). Milestones: `08a`, `f02-13`, `11` and `12` are C, `08.m1` is C, and the other dependencies are A, B or M2. The only cross-milestone edge is `10.m1` (`side`) to `08.m1` (C), and nothing depends on `10.m1`.
- Plan is 246 lines and its INDEX (7 headings) matches the headings. `known-issues-rule.sh` is ok, and the `find` returns 20 lists, as the card says. `08a` has 4 ACs, fields complete, `Files to load` names files, and its `depends_on` is set. Every other touched file is at most 134 lines. I did not run any tests.
````

Closure: Passed. Findings 1-5 to `plans/known-issues-plans-part2.md`.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-747442ec (test-writer): filed from `p6-f03-08-attempt-policy-tests` round 2 findings 1-4. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (coordinator decision, owner-delegated): AC5 adds Medium 1 of the `p6-f03-17c-render-in-worker` round 1 verdict (PASS, 2026-12-30), routed here because this card holds `ebook-app/tests/f03-generation`; `p6-f03-12`'s `modules:` are unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30: recommended option): AC3 adds `author` to the suite's `jobSpec`, as `start` requires it from `p6-f03-17` on. Merged into AC3, as the card already has 5 ACs.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book` round 1, coordinator decision 2026-12-30: fixed in the loop, a recorded exception to rule 6): finding 11: the plan's module path gains the `projects/ebook-generator/` prefix, so `claim.sh`'s prefix compare sees it. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner; owner-delegated 2026-12-30: recommended option): AC1-AC5 done; AC3's test edit and AC5's start-up fix go to the new card `p6-f03-08a-suite-author-image-total-start-up` (a planner writes no test code; AC5 allowed a new card after this one). Also edited: phase-table rows 6 (new 08a), 7 and 8 (depends on 08a; row 8 names `src/worker`), 11 (`f01-04` dropped from its Depends on: the card depends on `p6-f03-13` only; known-issues-plans §17 finding 3), the exclusivity map's `tests/f03-generation` row, and the known-issues accounting. `depends_on` gains this card on `p6-f03-10...m1-gathered`, `p6-f02-13-deadline-tests`, and 08a on `p6-f03-11`, `p6-f03-12`. App branch `card/p6-f03-08-attempt-policy-tests.m1-gathered` (commit `2cdc955`, VERIFY.md only) is pushed and waits for the merge.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner, closing; coordinator decision, owner-delegated 2026-12-30: recommended option): `modules:` gains `plans/known-issues-plans.md` (at 300 lines, only read) and the new `plans/known-issues-plans-part2.md`, which holds round 1's findings 1-5 verbatim (rule 6; a product-document card). `plans/INDEX.md` row 13 added. `known-issues-rule.sh` ok; review-loop §Finding every list's `find ... -name 'known-issues-*.md'` returns the new file (21 lists now). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (closing): coordinator 2026-12-30: doc-only diff, narrow merge suite under host load. The full suite timed out at load about 850 (10 load failures in unrelated suites, no result); the kept merge worktree was removed with `git worktree remove`, and `merge-card.sh --suite 'npx tsc --noEmit'` merged `card/p6-f03-08-attempt-policy-tests.m1-gathered` (VERIFY.md only, `2cdc955`) into app master as `0e2152b8`.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: released to done/. round 1 PASS; findings to known-issues-plans-part2
