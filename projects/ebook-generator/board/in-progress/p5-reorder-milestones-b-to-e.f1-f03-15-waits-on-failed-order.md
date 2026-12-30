---
id: p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order
title: "B's `f03-15` needs C's `f02-15` failed-order handler, which now follows it"
phase: 5
agent: planner
status: in-progress
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/plans/feature-02-order.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/plans/feature-08-library.md, projects/ebook-generator/board/todo/p6-f03-15-library-being-made.md, projects/ebook-generator/board/todo/p6-f02-15-failed-order-refund.md, projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md, projects/ebook-generator/board/todo/p6-f03-13-progress-page.md, projects/ebook-generator/board/todo/p6-f08-02-remake-tests.md, projects/ebook-generator/board/todo/p6-f08-04-download-a-version.md, projects/ebook-generator/board/todo/p6-f08-05-book-page.md, projects/ebook-generator/board/todo/p6-f08-06-my-library-list.md, projects/ebook-generator/board/todo/p6-f08-07-remake-a-missing-file.md]
depends_on: []
repo: knowledge-repo
severity: High
milestone: B
reviewer: reviewer-plan
parent: p5-reorder-milestones-b-to-e
depth: 1
source: review of p5-reorder-milestones-b-to-e round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-5f62ec3d
claimed_at: 2026-12-30T14:30:26+0530
branch: 
---

# p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order — fix surviving finding: f03-15-waits-on-failed-order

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

Round 2 of `p5-reorder-milestones-b-to-e`, unedited:

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | board/todo/p6-f03-15-library-being-made.md:36, :42 (AC3); p6-f02-15-failed-order-refund.md:47 (AC2); p6-f02-09-price-shown-and-held.md (depends_on `p6-f08-07`) | Round 2 puts all of C's chain after B's `f08-07` (`f02-09` → `f08-07`). This reverses a real test need on B's path. `f03-15` (B, path step 6) AC3 is "when `p6-f02-15`'s handler marks the order failed, then in that same `db.tx` `orders` calls `library.dropUnmade`". `f02-15` AC2 likewise calls `f03-15`'s `dropUnmade` "a later step" in its own `db.tx`. Up to `0b99cbe8`, `f03-15` reached `f02-15` through its dependencies. Now `f02-15` reaches `f03-15`. The Why (:36) names only module serialisation. AC2 says a real need moves the waiting card. | A B session claims `f03-15` and finds no `JobEnded` handler, no failed mark and no `billing.refund` (C's `f09-03`, `f02-15`). It cannot test AC3 without writing C's handler inside a B card. The alternative is FAIL or split. B's path stops at step 6 until C's chain, which now starts after B's last card, gets past `f02-15`. The 0/0 count holds on `depends_on`, but B still cannot finish before C. That was round 1's High 1 and 2. |

## Reproduction

```sh
cd projects/ebook-generator/board/todo
grep -n '^milestone\|^depends_on' p6-f03-15-library-being-made.md p6-f08-02-remake-tests.md \
  p6-f08-07-remake-a-missing-file.md p6-f02-09-price-shown-and-held.md p6-f02-10-sensitive-tick-or-confirm.md \
  p6-f02-11-pay-accepts-order.md p6-f02-13-deadline-tests.md p6-f02-15-failed-order-refund.md
grep -n 'p6-f02-15' p6-f03-15-library-being-made.md     # AC3 names f02-15's handler
grep -n 'dropUnmade' p6-f02-15-failed-order-refund.md   # AC2 calls f03-15's dropUnmade
```

Observed 2026-12-30 (at `73c794f8`): the B card `f03-15` (AC3) needs the C card `f02-15`'s `JobEnded` handler and failed
mark, but the dependency path runs the other way: `f02-15` (C) → `f02-13` (C) → `f02-11` (C) → `f02-10` (C) →
`f02-09` (C) → `f08-07` (B) → `f08-02` (B) → `f03-15` (B). `f03-15` does not reach `f02-15`. The B cards downstream
of `f03-15` are `f08-02`, `-04`, `-05`, `-06`, `-07`.

## Acceptance criteria

- [ ] AC1 — Given `p6-f03-15` AC3 and `p6-f02-15` AC2 (the reproduction), then the B card no longer needs a C
      card's work that runs after it, in one of two ways, the choice and its reason in this card's log: (a) `f03-15`
      moves to C per the parent's AC2 and depends, directly or through its dependencies, on `f02-15`; each of its B
      dependents (`f08-02`, `-04` to `-07`) either keeps B by no longer depending on it, or moves to C as well; or
      (b) `f03-15` stays B and none of its criteria needs `f02-15`'s handler, because the drop-on-failure clause is
      carried by a card that is in C and reaches `f02-15` (a changed criterion is recorded as an exception to the
      parent's "no criteria change", by coordinator decision). Shown by the reproduction: no B card's criterion names
      work of a C card it does not reach.
- [ ] AC2 — The class: every `todo/` B card's acceptance criteria and Why are searched for a C, D or E card's id,
      handler, module or suite (`grep -n 'p6-f0[1-9]\|p6-f1[0-2]'` over B's cards, then each hit checked against
      `depends_on`); each hit that is a real need and is not reached is listed in this card's log and fixed the same
      way, or named as already covered by `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`.
- [ ] AC3 — Given the board after the fix, then (a) the backward-edge count stays 0: no `todo/` card of milestone X
      depends, directly or through its dependencies, on a card of a later milestone (A < B < C < D < E < F, `side`
      unordered), by the parent's measure (its handoff log), counts before and after in this card's log; (b) no cycle;
      (c) no new module collision: the collision pairs, compared with `comm` against the count at this card's claim,
      show 0 added; (d) every edited card's `## Why these dependencies` names the module or criterion behind each
      changed edge and gets a dated log line, and the phase table and §Module exclusivity map of every edited feature
      plan match `depends_on`; (e) `plans/milestones.md` (at most 300 lines) records each moved card in §Dependency
      conflicts and §B/§C (Delivers, Demo, path), with the B and C chains measured again, and `plans/INDEX.md`'s row
      is current. Only files in `modules:` are edited; one more is a re-cut (claim-protocol §Module exclusivity).
- [ ] AC4 — A regression check fails without the fix: the reproduction above, run at the parent's tip (`73c794f8`),
      shows the dependency path in the Observed line; run after the fix it shows the state AC1 requires. Both outputs
      are in this card's handoff log.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p6-f03-15-library-being-made.md` | the waiting card, AC3, Why |
| `projects/ebook-generator/board/todo/p6-f02-15-failed-order-refund.md` | the handler it needs, AC2 |
| `projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md` | the edge `f02-09` → `f08-07` that put C after B |
| front matter and `## Why these dependencies` of `p6-f03-13`, `p6-f08-02`, `-04`, `-05`, `-06`, `-07` | the cards on the path and downstream |
| `projects/ebook-generator/plans/milestones.md` §B, §C, §Dependency conflicts | where moves are recorded |
| `projects/ebook-generator/plans/feature-02-order.md`, `feature-03-generation.md`, `feature-08-library.md` §Phase table, §Module exclusivity map | AC3 (d) |
| `factory/skills/plan-feature/SKILL.md` §Module exclusivity | the collision rule |
| `projects/ebook-generator/board/done/p5-reorder-milestones-b-to-e.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- `f08-07`'s need of `notifications` → `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`.
- Round 2's Medium and Low findings 3-9 → `plans/known-issues-plans.md` §p5-reorder-milestones-b-to-e round 2.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: pending — **not** a reviewer who graded either round of `p5-reorder-milestones-b-to-e`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: created by split.sh from p5-reorder-milestones-b-to-e round 2 (depth 1).
- 2026-12-30 (planner, closing the parent): finding, reproduction and criteria filled in; milestone B, reviewer `reviewer-plan`.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: claimed.
