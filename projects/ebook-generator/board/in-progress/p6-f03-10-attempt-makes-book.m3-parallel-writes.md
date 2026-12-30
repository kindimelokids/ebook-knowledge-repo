---
id: p6-f03-10-attempt-makes-book.m3-parallel-writes
title: "Write chapters, make pictures and judge parts several at a time"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/generation, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.m1-gathered]
milestone: A
repo: ebook-app
severity: Medium
source: p4-premium-attempt-time-measured round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-31T00:00:23+0530
branch: card/p6-f03-10-attempt-makes-book.m3-parallel-writes
review_round: 0
review_lines: 1
---

# p6-f03-10-attempt-makes-book.m3-parallel-writes — Write chapters, make pictures and judge parts several at a time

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

## Acceptance criteria

- [ ] AC1 — Given a fake writer, fake picture maker and fake judge with a per-call delay, when an attempt of n chapters runs with concurrency k,
  then its wall time is at most about ceil(n/k) x the call time for each of the three stages (a test with delays, with a stated margin).
- [ ] AC2 — Then the stored parts are in the same order as before (chapter order, picture order), whatever order the calls finish in; a step a
  crash retry already finished is not run again; metering records each call once.
- [ ] AC3 — Then a part that fails fails only itself: its retries and regenerations are its own, and the other parts' results are kept.
- [ ] AC4 — The concurrency is a setting, default 6, validated at start-up like the other settings; 1 gives today's order of calls.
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

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: filed from `p4-premium-attempt-time-measured` round 1 on the coordinator's instruction (owner-delegated 2026-12-30: recommended option). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: claimed.
