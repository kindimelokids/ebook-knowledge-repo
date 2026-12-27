---
id: p3-01-screen-inventory.m2-order-record-and-swap-notice
title: "Screen list: the order record after delivery; the swap notice's source"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/screens-actions.md, projects/ebook-generator/design/screens-part-a.md, projects/ebook-generator/design/INDEX.md]
depends_on: [p3-01-screen-inventory.m1-round-1-gaps]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:23:35+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-01-screen-inventory.m2-order-record-and-swap-notice — Screen list: the order record after delivery; the swap notice's source

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The review of `p3-01-screen-inventory.m1-round-1-gaps` passed with one Medium and one Low finding on the screen list (quoted on `board/done/p3-01-screen-inventory.m1-round-1-gaps.md`): f02 AC29's record of an accepted order is written into A10's "not applicable" state, so a delivered or refunded book shows no record; and A18 carries a post-swap notice cited to f06 AC36, which asks only for the notice before a swap is confirmed.

## Acceptance criteria

- [x] AC1 — The accepted order's record (f02 AC29) sits in an applicable state of a screen the user reaches for a book in every status: being made, delivered and refunded (A10 and A12, or the screens the author judges right), with its source.
- [x] AC2 — A18's post-swap "all images remade" notice is removed, or marked as the list author's choice and not cited to f06 AC36.
- [x] AC3 — Counts and line counts in design/INDEX.md exact; every file within 300 lines.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-01-screen-inventory.m1-round-1-gaps.md` | the findings |
| `projects/ebook-generator/design/` | the list |
| `projects/ebook-generator/specs/features/feature-02-order.md` | AC29 |

## Out of scope

- Drawing screens → the direction cards.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 3 items fixed (action count in two files, a line count, the INDEX header).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 1 Low), reviewer-design, 2026-12-23, pinned 92b7479
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | screens-part-a.md:118; screens-actions.md:85 | a failed and refunded order (f03 AC14-AC16) never reaches A12, and A10's Fatal error line does not carry the f02 AC29 record |
  | 2 | Low | screens-part-a.md:162-169 | A15's six states do not say where the retired-model notice with its free cancel goes (f06 AC36, f07 AC25a); pre-existing |
  AC1-AC3 met; 184 actions, 228 states (68 not applicable), 38 screens; line counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-01-screen-inventory.m1-round-1-gaps` round 1 (findings 1 and 2).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. F2.29 split: F2.29 on A10 (In progress) and new F2.29a on A12 (Success) for a delivered or refunded book, both f02 AC29; A18's post-swap notice replaced by the fix notice (f10 AC13a). 184 actions, 228 states. The split and the 'a' suffix are the author's choices.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; findings 1-2 filed as `p3-01-screen-inventory.m3-failed-order-record-and-a15-notice`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
