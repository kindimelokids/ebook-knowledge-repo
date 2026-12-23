---
id: p3-01-screen-inventory.m4-swap-outcome-and-a06-reason
title: "Screen list: the retired-model swap's outcome on A15; A06's empty-state reason"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/screens-part-a.md, projects/ebook-generator/design/INDEX.md]
depends_on: [p3-01-screen-inventory.m3-failed-order-record-and-a15-notice]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:45:41+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-01-screen-inventory.m4-swap-outcome-and-a06-reason — Screen list: the retired-model swap's outcome on A15; A06's empty-state reason

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Two small corrections to the list: the `.m3` review's Low (A15 Success leaves out that a confirmed retired-model swap remakes every AI image and restyled upload with the tier's current model, f07 AC25a, f06 AC36), and, found while fixing direction 1, A06's Empty reason still says "0 credits and no plan included" where f01 AC19 has the screen always list the user's unspent credits.

## Acceptance criteria

- [x] AC1 — A15 Success says that once a retired-model swap is confirmed, the saved version has every AI image and restyled upload remade with the tier's current model (f07 AC25a, f06 AC36).
- [x] AC2 — A06's Empty "not applicable" reason agrees with f01 AC19.
- [x] AC3 — Counts and line counts in design/INDEX.md exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-01-screen-inventory.m3-failed-order-record-and-a15-notice.md` | the finding |
| `projects/ebook-generator/design/` | the list |

## Out of scope

- Drawing screens.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Low), reviewer-design, 2026-12-23, pinned 693e0bc
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | screens-part-a.md:74 | A06 Empty's reason adds "(0 when none)", which f01 AC19 does not say |
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-01-screen-inventory.m3-failed-order-record-and-a15-notice` round 1 and from `p3-02` round-1 fixing.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. A15 Success states the remake with the tier's current model after a confirmed retired-model swap (f07 AC25a, f06 AC36); A06 Empty's reason matches f01 AC19; counts unchanged.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; the Low filed as `p3-01-screen-inventory.m5-a06-no-plan-wording`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
