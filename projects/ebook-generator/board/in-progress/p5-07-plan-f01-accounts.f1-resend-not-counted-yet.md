---
id: p5-07-plan-f01-accounts.f1-resend-not-counted-yet
title: Fix surviving finding — resend-not-counted-yet
phase: 5
agent: planner
status: in-progress
reviewer: reviewer-plan
modules: [projects/ebook-generator/plans/feature-01-accounts.md, projects/ebook-generator/board/todo/p6-f01-01-sign-in-tests.md, projects/ebook-generator/board/todo/p6-f01-04-email-link-sign-in.md, projects/ebook-generator/board/todo/p6-f01-05-limits-on-link-requests.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p5-07-plan-f01-accounts
depth: 1
source: review of p5-07-plan-f01-accounts round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T07:26:28+0530
branch: 
---

# p5-07-plan-f01-accounts.f1-resend-not-counted-yet — fix surviving finding: resend-not-counted-yet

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

Paste the reviewer's row and its concrete failure from `p5-07-plan-f01-accounts`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | `board/todo/p6-f01-01-sign-in-tests.md:54-55` (AC1 group); `p6-f01-04-email-link-sign-in.md:49-51, :68-69`; `p6-f01-05-limits-on-link-requests.md:47, :55` | This is new in the H2 fix, and it repeats round-1 H1's defect. Card 01's AC1 group now tests that "`{resendOf}` sends a new link to the same address, **counted by L2**". Card 04 must pass the AC1 group unchanged (04 AC5), but L2 is card 05's work (05 AC2, "a resend counts"). Card 05 passes only the AC4 group. Card 04 AC1 also says the resend goes "through the same limits", which do not exist until card 05. | Card 01's test-writer puts the resend-counted check in `f01-ac1-…`, as the card's group rule requires (`:45-47`). The only way to see the count is an L2 `429` after the resend. At card 04 (phase 13) there is no L2, so that test cannot pass. The implementer then has the round-1 choices again: build part of card 05 early, edit 01's tests (Risk 8 forbids it), or fail AC5 in review. |

## Reproduction

```sh
cd projects/ebook-generator/board/todo
grep -n "counted by L2" p6-f01-01-sign-in-tests.md                 # in the AC1 group's criterion
grep -n "passes AC1 and AC3\|AC1 and AC3 groups" p6-f01-01-sign-in-tests.md p6-f01-04-email-link-sign-in.md
grep -n "through the same limits" p6-f01-04-email-link-sign-in.md   # 04 AC1 names limits 05 builds
grep -n "AC4 group" p6-f01-05-limits-on-link-requests.md            # 05 passes only AC4
```

Observed 2026-12-29: at `45dfe010` each grep matches: 01 AC1 holds "counted by L2", 04 must pass the AC1 group unchanged and says
"through the same limits", while L2 arrives only with card 05, which passes only the AC4 group. The test cannot pass at
card 04.

## Acceptance criteria

- [ ] AC1 — Given the four greps of the reproduction, when they are run after the fix, then "counted by L2" (or any
      limit check on a resend) appears only in card 01's AC4 group, which card 05 passes; card 01's AC1 group and card
      04's criteria name no limit (L1-L3) that card 04 cannot reach; and card 05 AC2 and AC5 state that a resend
      (`{resendOf}`) counts against L2 like a request by address, tested in the AC4 group. The plan's §Accounts
      interface, test-first note and Risk 16 say the same.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p6-f01-01-sign-in-tests.md` §Acceptance criteria | the AC1 and AC4 groups |
| `projects/ebook-generator/board/todo/p6-f01-04-email-link-sign-in.md` §Acceptance criteria (AC1, AC5) | the resend and the groups it passes |
| `projects/ebook-generator/board/todo/p6-f01-05-limits-on-link-requests.md` §Acceptance criteria (AC2, AC5) | L2 and the group it passes |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Phase table (test-first note), §Accounts interface, §Risks row 16 | the plan's statement of the same |
| `factory/agents/planner.md`, `factory/agents/reviewer-plan.md` | role; the pre-flight checklist |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (the feature's list; header names `accounts`) |
| `projects/ebook-generator/board/done/p5-07-plan-f01-accounts.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p5-07-plan-f01-accounts`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: created by split.sh from p5-07-plan-f01-accounts round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
