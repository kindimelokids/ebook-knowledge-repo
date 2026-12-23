---
id: p3-01-screen-inventory.m5-a06-no-plan-wording
title: "Screen list: A06's reason without an added rule"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/screens-part-a.md]
depends_on: [p3-01-screen-inventory.m4-swap-outcome-and-a06-reason]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:06:20+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-01-screen-inventory.m5-a06-no-plan-wording — Screen list: A06's reason without an added rule

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-01-screen-inventory.m4-swap-outcome-and-a06-reason` found a Low: A06 Empty's reason adds "(0 when none)" to f01 AC19's wording, a rule the spec does not give.

## Acceptance criteria

- [x] AC1 — A06 Empty's reason says only what f01 AC19 says.
- [x] AC2 — Line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-01-screen-inventory.m4-swap-outcome-and-a06-reason.md` | the finding |
| `projects/ebook-generator/design/screens-part-a.md` | the output |

## Out of scope

- Anything else.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 1 items fixed (the added rule).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 findings), reviewer-design, 2026-12-23, pinned c49ca76
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | (none) | | | |
  screens-part-a.md:74 matches f01 AC19; nothing else changed; 205 lines.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-01-screen-inventory.m4-swap-outcome-and-a06-reason` round 1.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. A06 Empty's reason drops '(0 when none)' and reads as f01 AC19; 205 lines unchanged.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
