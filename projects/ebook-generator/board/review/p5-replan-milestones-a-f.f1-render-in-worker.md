---
id: p5-replan-milestones-a-f.f1-render-in-worker
title: Fix surviving finding — render-in-worker
phase: 5
agent: planner
status: review
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/board/HANDOFF.md, projects/ebook-generator/board/todo/p6-f03-17c-render-in-worker.md, projects/ebook-generator/board/in-progress/p6-f03-17a-worker-entry-and-dev.md, projects/ebook-generator/board/todo/p6-f03-17-one-attempt-in-the-worker.md, projects/ebook-generator/board/todo/p6-f03-05-render-screen-pdf.md, projects/ebook-generator/board/todo/p6-f03-worker-adapters.md, projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md, projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p5-replan-milestones-a-f
depth: 1
milestone: A
source: review of p5-replan-milestones-a-f round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-30T02:20:07+0530
branch: 
review_round: 1
review_lines: 1
---

# p5-replan-milestones-a-f.f1-render-in-worker — fix surviving finding: render-in-worker

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p5-replan-milestones-a-f`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f03-17a-worker-entry-and-dev.md:9 (`depends_on: []`), :40, :49 (AC2 "`render` with Typst"); p6-f03-17-one-attempt-in-the-worker.md:97 (Out of scope: "The worker entry, its adapters … → `p6-f03-17a`"); p6-f03-05-render-screen-pdf.md AC5 ("Given start-up … stops it") | 17a must wire `render` into the worker, but `render` is created by `p6-f03-05`, and 17a has no dependency on it. ebook-app master `40a7efe` has no `src/modules/render`. f03-17 gives every adapter to 17a. f03-05 holds only `render` and `render.test.ts`. So no A card both can build the Typst render into the worker and is told to, and none calls f03-05 AC5's check at start-up. | An implementer claims 17a now, as HANDOFF says they may. AC2's render part can be neither built nor tested. If 17a closes without it, f03-17's worker test still passes on fakes, and no A card adds the real Typst render. The owner's `npm run dev` worker then has no real render, so every book fails at "files" or the worker crashes. A missing Typst or font is never named at start-up, so round 1's M8 fix is never reached. `p6-f03-worker-adapters` (C) believes f03-17 did this wiring (row 3). |

Folded in by the coordinator (2026-12-30, owner-delegated): round 2's

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | board/todo/p6-f03-worker-adapters.md:69; p6-f02-11-pay-accepts-order.md:112; p6-f03-12-attempts-to-the-callers-policy.md:96 | These log lines, written before the split, still say `p6-f03-17` creates the worker entry and the `render` and `blob-store` adapters ("its AC4"). Since round 1 that is 17a (AC2); f03-17's AC4 is now the crash rule. | The C implementers of the adapters card, f02-11 and f03-12 check f03-17 for wiring it does not have. |

## Reproduction

```sh
grep -n 'depends_on\|render' projects/ebook-generator/board/in-progress/p6-f03-17a-worker-entry-and-dev.md
git -C ../ebook-app ls-tree --name-only origin/master src/modules/ | grep -c render   # 0: render does not exist yet
grep -n 'p6-f03-17' projects/ebook-generator/board/todo/{p6-f03-worker-adapters,p6-f02-11-pay-accepts-order,p6-f03-12-attempts-to-the-callers-policy}.md
```

Observed 2026-12-30: 17a (no dependencies) is told to wire `render`, which `p6-f03-05` creates later; no A card calls f03-05 AC5's start-up check in the worker; the three C log lines credit `p6-f03-17` with the worker entry and adapters.

## Acceptance criteria

- [x] AC1 — Given the coordinator's decision (2026-12-30, owner-delegated), then `board/todo/p6-f03-17c-render-in-worker.md`
  exists, milestone A, every field filled: it wires the real Typst `render` into `src/worker/index.ts` (the named slot
  17a leaves) and calls `p6-f03-05` AC5's start-up check, so a missing Typst or font is named at worker start-up;
  `depends_on` `p6-f03-05` and `p6-f03-17a`; `p6-f03-17` depends on it.
- [x] AC2 — Given `p6-f03-17a` (in progress), then its AC2 says `render` is a named slot it leaves unwired, for
  `p6-f03-17c`, with a log line; nothing else in it changes.
- [x] AC3 — Given the three C log lines (Medium 3), then each names `p6-f03-17a` (the worker entry, `blob-store`) and
  `p6-f03-17c` (`render`) instead of `p6-f03-17`, and `p6-f03-17`'s present AC4 is no longer cited for wiring.
- [x] AC4 — Given `plans/milestones.md`, then A's tables include `p6-f03-17c`, the counts and chains are re-measured, and
  the `f03-04` statement says it was built whole, English and Hindi, with no `f03-04a` (round 2, Medium 4); HANDOFF
  §Next action names 17c; HANDOFF and milestones stay at most 300 lines; `plans/INDEX.md` counts exact.
- [x] AC5 — Given the collision script on the board after AC1-AC4, then 0 pairs touch an A card and no cycle exists.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/in-progress/p6-f03-17a-worker-entry-and-dev.md`, `board/todo/p6-f03-05-render-screen-pdf.md`, `board/todo/p6-f03-17-one-attempt-in-the-worker.md` | the defect |
| `projects/ebook-generator/plans/milestones.md` §A, §In-flight cards, §Decisions and accounting | AC4 |
| `projects/ebook-generator/architecture/module-map.md` §Files no module owns | 17c's test files |
| `projects/ebook-generator/board/done/p5-replan-milestones-a-f.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- English-only enforcement in A → `p5-replan-milestones-a-f.f2-english-only-in-a`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-30, 1 item fixed: 17c's AC3 cited ADR 0010 for a skip rule it does not state; reworded. Collision script: 0 pairs on A's cards; no cycle; every open card has a milestone; chains A 5, B 46, C 37, D 51, E 52; `known-issues-rule.sh` passes; milestones 282 lines, HANDOFF 300.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high`. Author: `planner`, Opus 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p5-replan-milestones-a-f`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: created by split.sh from p5-replan-milestones-a-f round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner): done AC1-AC5. Seeded `p6-f03-17c-render-in-worker` (A;
  after `p6-f03-05`, `p6-f03-17a`; `p6-f03-17` now depends on it); 17a's AC2 leaves `render` as a named slot (log
  line); the three C log lines name 17a and 17c; f03-05 log line; milestones §A, §In-flight, §Decisions and HANDOFF
  §Next action updated, `f03-04` stated as built whole (no `f03-04a`). A's chain stays 5. Next: `reviewer-plan`, Opus
  5.5 at `high`, fresh (graded neither round of the parent).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). f03-17c seeded; A chain 5; reviewer-plan Opus 5.5 high, fresh
