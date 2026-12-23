---
id: p3-01-screen-inventory.m3-failed-order-record-and-a15-notice
title: "Screen list: a failed order's record on A10; A15's retired-model notice in a state"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/screens-actions.md, projects/ebook-generator/design/screens-part-a.md, projects/ebook-generator/design/INDEX.md]
depends_on: [p3-01-screen-inventory.m2-order-record-and-swap-notice]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:30:04+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-01-screen-inventory.m3-failed-order-record-and-a15-notice — Screen list: a failed order's record on A10; A15's retired-model notice in a state

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The review of `p3-01-screen-inventory.m2-order-record-and-swap-notice` passed with one Medium and one Low (quoted on `board/done/p3-01-screen-inventory.m2-order-record-and-swap-notice.md`). The list author's reading of the Medium, recorded here as the author's and not the owner's: f02 AC29 covers every accepted order, and f03 AC17's "only that the order ended" stops further attempt and stage changes, not the record; so an order that failed and was refunded still shows its record where it ends, on A10.

## Acceptance criteria

- [x] AC1 — A10's Fatal error line carries the f02 AC29 record for an order that ended as in f03 AC14 or AC15, beside what was returned (f03 AC16); F2.29's row says so.
- [x] AC2 — One of A15's six state lines says where the retired-model notice appears before a swap is confirmed and that the user can cancel at no cost (f06 AC36, f07 AC25a).
- [x] AC3 — Counts and line counts in design/INDEX.md exact; every file within 300 lines.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-01-screen-inventory.m2-order-record-and-swap-notice.md` | the findings |
| `projects/ebook-generator/design/` | the list |
| `projects/ebook-generator/specs/features/` | f02 AC29, f03 AC14-AC17, f06 AC36, f07 AC25a |

## Out of scope

- Drawing screens → the direction cards.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 0 items fixed (none needed).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 1 Low), reviewer-design, 2026-12-23, pinned ce4b059
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | screens-part-a.md:169 | A15 Success omits f07 AC25a's second half: once confirmed, every AI image and restyled upload is remade with the tier's current model |
  AC1-AC3 met; 184 actions, 228 states (68 not applicable); line counts exact. The reviewer finds the author's reading of f02 AC29 for a failed order consistent with the spec.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-01-screen-inventory.m2-order-record-and-swap-notice` round 1.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. A10 Fatal error now shows the order record beside what was returned (f02 AC29, f03 AC14-AC17); A15 Success says where the retired-model notice with its free cancel appears (f06 AC36, f07 AC25a). 184 actions, 228 states unchanged. Placement in A15 Success and repeating the A10 record are the author's choices.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; finding 1 filed as `p3-01-screen-inventory.m4-swap-outcome-and-a06-reason`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
