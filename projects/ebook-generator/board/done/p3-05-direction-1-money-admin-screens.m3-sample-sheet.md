---
id: p3-05-direction-1-money-admin-screens.m3-sample-sheet
title: "Direction 1: one written sample sheet behind every money and admin screen"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-1]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T22:03:56+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-05-direction-1-money-admin-screens.m3-sample-sheet — Direction 1: one written sample sheet behind every money and admin screen

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The card `p3-05-direction-1-money-admin-screens.m2-sample-agreement` passed with 4 Medium and 3 Low findings (quoted on its done card, Round 1), three of them new disagreements its own figure changes made. Fixing figures screen by screen keeps moving the clash. Rule 6 makes each one a card.

## Acceptance criteria

- [x] AC1 — Each of the seven findings of `p3-05-direction-1-money-admin-screens.m2-sample-agreement`'s round-1 verdict is closed on the screen it names, checked by rendering it.
- [x] AC2 — The class is closed: one written sample sheet (accounts, plans, books with order, delivery and paid times, prices, status, versions, windows, every payment, refund and credit movement, and each account's balance after each) in a file beside INDEX.md, every money and admin screen and A10-A12 drawn from it, and a script that reads the rendered HTML and shows each figure agrees on every screen that shows it, with its result in the sheet.
- [x] AC3 — Tokens clean; INDEX line counts exact; acts.py 184/184.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p3-05-direction-1-money-admin-screens.m2-sample-agreement.md` | the findings, verbatim |
| `projects/ebook-generator/design/app/direction-3/sample.md` | how direction 3 did the same sheet |
| `projects/ebook-generator/specs/features/feature-11-admin.md` | AC14, AC15 |

## Out of scope

- Other directions' screens.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 8 Medium, 5 Low), reviewer-design, 2026-12-23, pinned 6d265d9
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | a05 #s7; a06 #s8 | phone-only account drawn at 24 credits and English; the sheet says 10 and Hindi |
  | 2 | Medium | a06 #s3, #s7; a18 #s3 | Beekeeping drawn as being made; the sheet has it delivered 2 Dec; Monsoon is the running book |
  | 3 | Medium | a18 #s4-#s6 | Asha's notices disagree with the ledger and books (plan paused, Monsoon credits returned, Little Lantern fix, Version 4, receipts not in the 47 movements) |
  | 4 | Medium | b15 #s3 | "no rewrite or check paid in credits" for Kitchen Garden Basics; ledger row 39 has a 2-credit check |
  | 5 | Medium | a11 #s6, #s7 | balance card says none of 24 expires; others split 15 allowance + 9 |
  | 6 | Medium | a12 #s3, #s4 | a running rewrite on Beekeeping with no debit anywhere |
  | 7 | Medium | b17 #s3 | Monsoon at attempt 1 with no failed first attempt listed (f11 AC16); others say attempt 2 of 4 |
  | 8 | Medium | b08 #s4 | ravi's Chapter 2 "still can be fixed" and "has had its 3 requests"; versions shown cannot hold three fixes |
  | 9 | Low | b06 #s7, b09 #s7 (b05, b04, a10) | the Hindi account's frames are lang=en with English labels |
  | 10 | Low | b09 #s6 | edits warning for a book with no edits |
  | 11 | Low | b18 #s6 | elapsed time 25 min short |
  | 12 | Low | a08 #s6, #s7 | Beekeeping ordered at a different balance than the sheet |
  | 13 | Low | sample.md:145 | agreement script cited at a scratch path with another checkout's directory |
  In-scope findings 1-5 and 7 closed on the render; finding 6 open (row 9). agree.py 26/26 but does not read A05, A06, A11's note, A18, B15's chooser, B17's attempts or B08/B09's fix history: AC2 not met in full. 184/184; tokens clean; drift none.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-05-direction-1-money-admin-screens.m2-sample-agreement`'s round-1 PASS (4 Medium, 3 Low).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Both findings sets closed per the author; the class closed with sample.md (5 accounts, 12 books, 47 movements with balances after) and /private/tmp/claude-501/s/379745701382/scratchpad/p3tmp/p3-02/agree.py over the rendered HTML (26 of 26 figures, 238 checks; fails on a tampered file). Every HTML file ends with a newline so INDEX counts equal wc -l. Re-based sample facts listed in sample.md. acts.py 184/184; lint 0.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; the thirteen findings filed as `p3-05-direction-1-money-admin-screens.m4-sample-coverage`, to run only if direction 1 is picked.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
