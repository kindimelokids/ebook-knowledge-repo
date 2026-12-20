---
id: p0f-06-module-exclusivity-at-claim-time
title: Enforce module exclusivity when a card is claimed, not only when it is planned
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 1, 2026-12-19 (findings 13)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:39:48+0530
branch: card/p0f-06-module-exclusivity-at-claim-time
review_round: 1
---

# p0f-06-module-exclusivity-at-claim-time — Enforce module exclusivity when a card is claimed, not only when it is planned

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`claim.sh` enforces `depends_on` but never compares `modules` against cards already in `in-progress/`. Exclusivity rests entirely on the planner and `reviewer-plan` — and the bug-card path bypasses both: the monitor files a Critical bug straight into `todo/` to "preempt planned work". If that bug touches a module a card in `in-progress/` already holds, nothing refuses the claim, and two sessions edit one module concurrently — which `reviewer-code` then grades as Critical after the damage is done.

## Acceptance criteria

- [x] AC1 — Claiming a card whose `modules` intersect those of a card in `in-progress/` is refused, naming both card ids and the shared module.
- [x] AC2 — Cards with `modules: []` (research, docs, planning) are unaffected.
- [x] AC3 — The refusal is distinguishable from a dependency refusal, so a session knows whether to wait or to pick another card.
- [x] AC4 — A regression test claims two cards sharing a module and asserts the second is refused.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/claim.sh` | where the check belongs |
| `factory/standards/claim-protocol.md` | the module-exclusivity section |
| `factory/templates/bug-card.md` | the path that bypasses planning |

## Out of scope

- Changing how the planner schedules; this is a second line of defence, not a replacement.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `claim.sh` refuses, naming both cards and the module | `tests/board-scripts.sh` "06 AC1" |
| 2 | An empty list matches nothing | The 8 cards of "02 AC3" are claimed side by side |
| 3 | Exit 3, printed as `HELD`; a dependency is exit 1. In `claim-protocol.md#exit-codes` | "06 AC3" |
| 4 | 5 checks fail on the old scripts | "06 AC4" |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | split.sh:171; templates/fix-card.md:27 | Fix cards always get `modules: []`, whatever the parent declares | Two fix cards of a `core/pdf` card were claimed by two sessions at once |
| 2 | Low | lib.sh, fm_list | `modules` as a YAML block list reads as empty, without a warning | Two cards with the same module both claimed |
```

- Round 2: pending

Medium and Low findings are carried by `p0f-33-claim-release-split-leftovers`.

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Cards in `review/` count as well as `in-progress/`, because a FAIL sends a card back without a new claim. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
