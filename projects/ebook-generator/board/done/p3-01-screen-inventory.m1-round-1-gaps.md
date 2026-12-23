---
id: p3-01-screen-inventory.m1-round-1-gaps
title: "Close the screen list's round-1 Medium and Low gaps"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/screens.md, projects/ebook-generator/design/screens-part-a.md, projects/ebook-generator/design/screens-part-b.md, projects/ebook-generator/design/INDEX.md]
depends_on: [p3-01-screen-inventory]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:02:20+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-01-screen-inventory.m1-round-1-gaps — Close the screen list's round-1 Medium and Low gaps

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-01` found ten Medium and two Low gaps in the screen list (findings 3 to 14), and round 2 one Medium and one Low, all quoted on `board/done/p3-01-screen-inventory.md`. The direction cards draw exactly what the list says, so these are closed before they start: missing actions and states are added, and wrong state placements and sources are corrected.

## Acceptance criteria

- [x] AC1 — Findings 3, 4, 5, 8, 9, 10 and 11 are each closed by an action or state, with its source, on the right screen. These are: verification-pending sign-in on A03 (f01 AC6); the language picker on sign-in (f01 AC2); an accepted order's record on a screen after acceptance (f02 AC29); the paid-swap and all-images-remade notices in A18 (f07 AC37, f06 AC36, f10 AC13a); the swap upload's rights tick on A15 (f06 AC30); "undo cancel" re-registering with extra authentication on B04 (f09 AC18); and a fix's warnings on B09 (f10 AC13, AC33).
- [x] AC2 — Findings 6 and 7 put A12's "not available yet" and A17's report with problems in the states f08 and f07 give them.
- [x] AC3 — Finding 12 removes the B11 counts and the live costs on B17, or marks them as the list author's choice, not the spec's. Finding 13 corrects the source of "too few credits". Finding 14 says, in `design/INDEX.md`, that each part's card ticks the actions whose screen is in its part.
- [x] AC5 — Round 2's findings are closed too: F11.21 drops "search" or marks it the author's choice (no source requires a book search; f11 AC13 searches accounts only), and B14's register name and B11's "books" link say that B14 holds the book list.
- [x] AC4 — The counts in `design/INDEX.md` and `screens.md` match the list, and every document stays within 300 lines; split the §Actions table into its own file if `screens.md` would pass 300.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `factory/agents/reviewer-design.md` | the checklist |
| `board/done/p3-01-screen-inventory.md` | the round-1 findings, verbatim |
| `projects/ebook-generator/design/` | the list |
| `projects/ebook-generator/specs/features/` | the criteria the findings cite |

## Out of scope

- Drawing screens → the direction cards.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 1 items fixed (a line-count error in design/INDEX.md).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 2 Low), reviewer-design, 2026-12-23, pinned 74f91e0
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | screens-part-a.md:114; screens-actions.md:84 | F2.29's record (f02 AC29) is written in A10's "not applicable" Empty line; a delivered or refunded book has no screen showing what was ordered |
  | 2 | Low | screens-part-a.md:205 | A18's post-swap "all images remade" notice is cited to f06 AC36, which asks for it only before a swap is confirmed |
  | 3 | Low | board/todo/p3-02…p3-07 | the direction cards load only screens.md; the actions now live in screens-actions.md |
  All 14 findings in scope checked against their criteria; 183 actions, 228 states (68 not applicable); no action lost; line counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-01-screen-inventory` round 1 (findings 3 to 14).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2's two findings added as AC5.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Each fix checked against its cited criterion; actions, states and line counts re-counted. 183 actions, 228 states (68 not applicable); screens-actions.md split out of screens.md. Author's choices: F2.29 on A10; F9.13 reworded, not split; B17's empty line left as it is.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; finding 3 fixed on the direction cards; findings 1-2 filed as `.m2-order-record-and-swap-notice`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
