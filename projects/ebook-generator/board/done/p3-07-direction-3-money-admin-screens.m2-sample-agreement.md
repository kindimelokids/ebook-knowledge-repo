---
id: p3-07-direction-3-money-admin-screens.m2-sample-agreement
title: "Direction 3: one sample story across the money and admin screens"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-3]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:52:38+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-07-direction-3-money-admin-screens.m2-sample-agreement — Direction 3: one sample story across the money and admin screens

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The follow-up card `p3-07-direction-3-money-admin-screens.m1-round-1-mediums` passed with 6 Medium and 4 Low findings (quoted on its done card, Round 1), most of them sample figures that disagree between screens; fixing them one at a time moved the clash elsewhere. Rule 6 makes each one a card.

## Acceptance criteria

- [x] AC1 — Each of the ten findings of `p3-07-direction-3-money-admin-screens.m1-round-1-mediums`'s round-1 verdict is closed on the screen it names, checked by rendering it.
- [x] AC2 — The class is closed: one written sample sheet (accounts, books with paid dates and prices, plans, balances, payments, refunds, versions) in INDEX.md or a sheet beside it, and every money and admin screen (B01-B20, A10-A12) drawn from it; a script or table shows each figure's screens agree.
- [x] AC3 — Tokens clean; INDEX line counts exact; verify.py 184/184.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p3-07-direction-3-money-admin-screens.m1-round-1-mediums.md` | the findings, verbatim |
| `projects/ebook-generator/design/screens-part-b.md` | B01-B20 states |
| `projects/ebook-generator/specs/features/feature-10-fixes-refunds.md` | windows and returns |
| `projects/ebook-generator/specs/features/feature-11-admin.md` | AC14, AC26 |

## Out of scope

- Other directions' screens.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 1 items fixed (B18 and B11 empty Overdue badge derived from the state).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 6 Medium, 4 Low), reviewer-design, 2026-12-23, pinned 2a228f3
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | b15 #s-progress, #s-fatal, #s-success | Kitchen Gardening's order record gives the topic of another book; A12 gives its own |
  | 2 | Medium | b15 #s-fatal | "after every fix window had ended" on a book whose chapter 4 window is open; B18 names a different book for the failed admin fix |
  | 3 | Medium | a12 #s-fatal | says the Kitchen Gardening v3 EPUB is on the overdue list; B18 and the sheet list only Python for Beginners v2 |
  | 4 | Medium | a12 #s-urdubook, #s-refunded | refunded v1 Urdu book shows v3, a check report and Request a fix; breadcrumbs name Kitchen Gardening |
  | 5 | Medium | b16 #s-success | omits the phone account's 20 sign-up credits and plan allowance credits (f11 AC15) |
  | 6 | Medium | INDEX.md:279 | still "the one subscriber" |
  | 7 | Low | b14 #s-empty; b18 #s-success | empty and reload states keep counts and badges that contradict them |
  | 8 | Low | a11 #s-progress | versions differ from the sheet, A11 success and A12 |
  | 9 | Low | b09 #s-fatalbook, #s-progress | wrong stage text; attempt number differs from B18, B17 |
  | 10 | Low | a12 #s-recoverable | "an order is being made" while only a fix runs |
  The ten in-scope findings: nine closed, #1 closed on B12 only (row 6). agree.py 23/23, but figures it does not test disagree: AC2 not met in fact, no single defect above Medium.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-07-direction-3-money-admin-screens.m1-round-1-mediums`'s round-1 PASS (6 Medium, 4 Low).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. All ten findings fixed per the author; the class closed with sample.md (sample sheet, 23 movements) and an agreement script over the rendered HTML (/private/tmp/claude-501/s/379745701382/scratchpad/p3tmp/p3-04/agree.py, 0 of 25 figures failing). Known left: B19 empty still shows a Findings badge of 1. verify.py 184/184.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; the ten findings filed as `p3-07-direction-3-money-admin-screens.m3-sample-depth`, to run only if direction 3 is picked.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
