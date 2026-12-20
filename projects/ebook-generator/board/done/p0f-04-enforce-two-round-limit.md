---
id: p0f-04-enforce-two-round-limit
title: Enforce the two-round review limit instead of only asserting it
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 1, 2026-12-19 (findings 11)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:39:29+0530
branch: card/p0f-04-enforce-two-round-limit
review_round: 1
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

- [x] AC1 — A card carries a machine-readable round count that `release.sh` increments on each `in-progress -> review` transition.
- [x] AC2 — A third `-> review` release is refused, and the message names `split.sh` (owner's decision, 2026-12-19, replacing this criterion's original `blocked/`).
- [x] AC3 — The count is visible on the card, so a reviewer can see which round they are grading without reading git history.
- [x] AC4 — Regression tests cover rounds 1, 2, and the refused 3.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/release.sh` | where the transition happens |
| `factory/standards/review-loop.md` | the rule being enforced |
| `factory/templates/task-card.md` | where the count lives |

## Out of scope

- Changing what counts as a round, or who may review.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `release.sh` writes `review_round` on each `in-progress` to `review` move | `tests/board-scripts.sh` "04 AC1" |
| 2 | A third release to `review/` is refused. So is leaving `review/` for `in-progress/`, `todo/` or `blocked/` once both rounds are graded, because the card could then never be reviewed or split | "04 AC2" |
| 3 | The field is in the frontmatter, and the log line says "(round 2)" | "04 AC3" |
| 4 | 9 checks fail on the old scripts | "04 AC4" |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | release.sh:123-129 | An ungraded round is given back on review -> todo, not on review -> in-progress, unless a BLOCKED verdict is pasted | Release to review, back to in-progress with no verdict, to review again: round 2. The first FAIL then forces a split with no fix step |
```

- Round 2: pending

Medium and Low findings are carried by `p0f-33-claim-release-split-leftovers`.

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. AC2 named `blocked/`, which the owner's decision of 2026-12-19 replaced with the split, so the message names `split.sh`. A round that ends without PASS or FAIL is given back (`review-loop.md`: BLOCKED means "I cannot grade this"). Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
