---
id: p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications
title: "B's `f08-07` extends C's `notifications` module before `f03-09` creates it"
phase: 5
agent: planner
status: in-progress
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/plans/feature-02-order.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/plans/feature-08-library.md, projects/ebook-generator/plans/feature-04-validator.md, projects/ebook-generator/board/todo/p6-f08-07-remake-a-missing-file.md, projects/ebook-generator/board/todo/p6-f08-02-remake-tests.md, projects/ebook-generator/board/todo/p6-f08-06-my-library-list.md, projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md, projects/ebook-generator/board/todo/p6-f03-09-notify-by-email-and-in-app.md, projects/ebook-generator/board/todo/p6-f03-14-ready-notice.md, projects/ebook-generator/board/todo/p6-f04-12-passed-and-disclaimer-shown.md]
depends_on: [p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order]
repo: knowledge-repo
severity: High
milestone: B
reviewer: reviewer-plan
parent: p5-reorder-milestones-b-to-e
depth: 1
source: review of p5-reorder-milestones-b-to-e round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-6ecbcbef
claimed_at: 2026-12-30T15:00:42+0530
branch: 
---

# p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications — fix surviving finding: f08-07-needs-notifications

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
> | 2 | High | board/todo/p6-f08-07-remake-a-missing-file.md:36, :40, :42-43 (AC1, AC3, AC4); p6-f08-02-remake-tests.md:43 (AC4); plans/feature-08-library.md:76; ebook-app `src/modules/` (no `notifications`, no `messaging`) | It is the same cause on `notifications`. `f08-07` (B, the last step of B's path) extends `notifications.notify` with `{key, inAppOnly}`. AC3 and AC4 send `file-ready` and `file-not-available` through it. AC1 needs "the tests `p6-f03-09` and `p6-f03-14` wrote" to pass unchanged. `notify` and the module are created by C's `f03-09`, which now follows `f08-07`. The feature-08 map (:76) now reads "m/notifications: 07, then C's f03-09", so the module is extended before it exists. `f08-07`'s Why (:36), which this card did not edit, still says that its closure holds `p6-f04-12`, "last on `notifications`". That is false now: `f04-12` and `f03-09` are both downstream. | When B's last card is claimed, `ebook-app/src/modules/notifications` does not exist (checked at `c969741`), and neither does the email path through `messaging`. `f08-07` cannot meet AC1, AC3 or AC4 unless it builds `f03-09`'s module. B's demo step "delete a stored file and see it remade" (milestones.md §B) therefore waits on C's `f03-09`, 5 cards into a chain that starts after `f08-07`. B does not close. |

## Reproduction

```sh
cd projects/ebook-generator
grep -n '^milestone\|^depends_on' board/todo/p6-f08-07-remake-a-missing-file.md board/todo/p6-f02-09-price-shown-and-held.md \
  board/todo/p6-f02-10-sensitive-tick-or-confirm.md board/todo/p6-f02-11-pay-accepts-order.md \
  board/todo/p6-f02-12-order-record.md board/todo/p6-f03-09-notify-by-email-and-in-app.md
grep -n 'notify\|p6-f03-09\|p6-f03-14\|p6-f04-12' board/todo/p6-f08-07-remake-a-missing-file.md   # Why, AC1, AC3, AC4
grep -n 'm/notifications' plans/feature-08-library.md
ls ../../../ebook-app/src/modules/ | grep -c 'notifications\|messaging'   # 0
```

Observed 2026-12-30 (at `73c794f8`): the B card `f08-07` (AC1, AC3, AC4) extends `notifications.notify` and needs the
suites of `f03-09` and `f03-14`, but the path runs the other way: `f03-09` (C) → `f02-12` (C) → `f02-11` (C) →
`f02-10` (C) → `f02-09` (C) → `f08-07` (B). `ebook-app/src/modules/` has no `notifications` or `messaging`; the
feature-08 map reads "m/notifications | 07, then C's f03-09, f03-14, f04-12".

## Acceptance criteria

- [ ] AC1 — Given `p6-f08-07` AC1, AC3 and AC4 (the reproduction), then the B card no longer needs a C card's
      work that runs after it, in one of two ways, the choice and its reason in this card's log: (a) `f08-07` moves
      to C per the parent's AC2, after `f03-09` and `f03-14` (and `f04-12` if it stays last on `notifications`
      before it), with the edge `f02-09` → `f08-07` replaced so no cycle forms, and B's demo step "delete a stored
      file and see it remade" moved to §C in `plans/milestones.md`; or (b) `f08-07` stays B and none of its criteria
      needs `notifications` or the `f03-09`/`f03-14` suites, because the notice clauses are carried by a card that is
      in C and reaches `f03-09` (a changed criterion is recorded as an exception to the parent's "no criteria
      change", by coordinator decision). Either way `f08-07`'s Why and the feature-08 map's `m/notifications` row
      name a creator of the module that comes first. Shown by the reproduction: no B card extends or tests a module
      whose creating card it does not reach.
- [ ] AC2 — The class: for every module a `todo/` B card holds, the card that creates it (no directory under
      `ebook-app/src/modules/` yet) is found, and each B card that holds a module whose creator is a later-milestone
      card it does not reach is listed in this card's log and fixed the same way.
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
| `projects/ebook-generator/board/todo/p6-f08-07-remake-a-missing-file.md` | the waiting card: Why, AC1, AC3, AC4 |
| `projects/ebook-generator/board/todo/p6-f03-09-notify-by-email-and-in-app.md` | creates `notifications`, `messaging` |
| front matter and `## Why these dependencies` of `p6-f02-09`, `p6-f03-14`, `p6-f04-12`, `p6-f08-02`, `p6-f08-06` | the edge `f02-09` → `f08-07` and the `notifications` chain |
| `projects/ebook-generator/plans/feature-08-library.md` §Module exclusivity map (row `m/notifications`) | the map the finding names |
| `projects/ebook-generator/plans/milestones.md` §B, §C, §Dependency conflicts | where moves are recorded |
| `projects/ebook-generator/plans/feature-02-order.md`, `feature-03-generation.md`, `feature-04-validator.md` §Phase table, §Module exclusivity map | AC3 (d) |
| `factory/skills/plan-feature/SKILL.md` §Module exclusivity | the collision rule |
| `projects/ebook-generator/board/done/p5-reorder-milestones-b-to-e.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- `f03-15`'s need of `f02-15` → `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order` (this card waits on it: both edit `f02-09`, `f08-07` and the plans).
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
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
