---
id: p3-05-direction-1-money-admin-screens.m2-sample-agreement
title: "Direction 1: money and admin sample figures agree, and the last small slips"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-1]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:48:07+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-05-direction-1-money-admin-screens.m2-sample-agreement — Direction 1: money and admin sample figures agree, and the last small slips

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The follow-up card `p3-05-direction-1-money-admin-screens.m1-round-1-mediums` passed with 5 Medium and 5 Low findings (quoted on its done card, Round 1). Rule 6 makes each one a card.

## Acceptance criteria

- [x] AC1 — Each of the ten findings of `p3-05-direction-1-money-admin-screens.m1-round-1-mediums`'s round-1 verdict is closed on the screen it names, checked by rendering it: B09 balances move with the returns; no refund path the spec forbids (the phone book's fix and SMS); B08 and B15 choosers agree with the versions and windows shown; B17 draws a zero-cost Empty; the admin's own book counted one way on B11, B14, B17 and in INDEX; A10's chapter counter one rule; B05's sentence on one line; the Hindi account's SMS in Hindi.
- [x] AC2 — Tokens clean; INDEX line counts exact; acts.py 184/184.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p3-05-direction-1-money-admin-screens.m1-round-1-mediums.md` | the findings, verbatim |
| `projects/ebook-generator/design/screens-part-b.md` | B05-B17 states |
| `projects/ebook-generator/specs/features/feature-10-fixes-refunds.md` | windows and returns |
| `projects/ebook-generator/specs/features/feature-11-admin.md` | AC14, AC26, AC33 |

## Out of scope

- Other directions' screens.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 4 Medium, 3 Low), reviewer-design, 2026-12-23, pinned d3389ad
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | b16 s6; b11 s6 | B16, the full list (f11 AC15), leaves out movements other screens record (Kitchen 14 credits, Beekeeping rewrite and check, Tax Basics order, Neighbourhood Safety ₹249, Little Lantern payment and refund) |
  | 2 | Medium | b14 s7 | Quarterly Tax Basics "Delivered"; B15 and B16 show it refunded before that moment |
  | 3 | Medium | b14 s6 | ravi's balance 16; B16, B09, B08 put it at 21 by then |
  | 4 | Medium | a10 s7 | 14 credits "returned", top bar stays at 24 |
  | 5 | Low | b05 s8 | the balance-24 account starts a plan while it already has one renewing 5 Jan |
  | 6 | Low | b06 s7, b09 s7 | caption says the app is in Hindi; frame labels and top bar in English |
  | 7 | Low | b08 s1, s4 vs b16 s6, a10 s8 | Beekeeping's delivery and order times cannot both be right |
  All ten in-scope findings closed on the render; 183 actions (+F2.29a) on their screens; tokens clean; line counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-05-direction-1-money-admin-screens.m1-round-1-mediums`'s round-1 PASS (5 Medium, 5 Low).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. All ten findings fixed per the author, from one story per figure: fix windows (Kitchen Garden Basics, Tax Basics for Freelancers, the phone book paid 19 Dec), balances move on returns, 12 books (11 users' + admin test book) counted alike on B11, B14, B17, INDEX; A10 counter one rule; B05 strong; Hindi SMS. acts.py 184/184; lint 0.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; the seven findings filed as `p3-05-direction-1-money-admin-screens.m3-sample-sheet`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
