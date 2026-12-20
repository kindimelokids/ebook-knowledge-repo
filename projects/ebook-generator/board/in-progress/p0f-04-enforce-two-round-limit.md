---
id: p0f-04-enforce-two-round-limit
title: Enforce the two-round review limit instead of only asserting it
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 1, 2026-12-19 (findings 11)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:39:29+0530
branch: card/p0f-04-enforce-two-round-limit
---

# p0f-04-enforce-two-round-limit — Enforce the two-round review limit instead of only asserting it

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

"Max 2 rounds / no round 3" is stated in six places, but nothing counts rounds. A card can cycle `review -> in-progress -> review` indefinitely: no script, card field, or guard refuses a third round. The rule the entire review loop rests on is prose-only, which is exactly the kind of rule that quietly stops being true under deadline pressure.

## Acceptance criteria

- [ ] AC1 — A card carries a machine-readable round count that `release.sh` increments on each `in-progress -> review` transition.
- [ ] AC2 — A third `-> review` release is refused, and the message names `blocked/` as the correct destination.
- [ ] AC3 — The count is visible on the card, so a reviewer can see which round they are grading without reading git history.
- [ ] AC4 — Regression tests cover rounds 1, 2, and the refused 3.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/release.sh` | where the transition happens |
| `factory/standards/review-loop.md` | the rule being enforced |
| `factory/templates/task-card.md` | where the count lives |

## Out of scope

- Changing what counts as a round, or who may review.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
