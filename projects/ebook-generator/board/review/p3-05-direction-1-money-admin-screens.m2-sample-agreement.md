---
id: p3-05-direction-1-money-admin-screens.m2-sample-agreement
title: "Direction 1: money and admin sample figures agree, and the last small slips"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: review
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
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-05-direction-1-money-admin-screens.m1-round-1-mediums`'s round-1 PASS (5 Medium, 5 Low).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. All ten findings fixed per the author, from one story per figure: fix windows (Kitchen Garden Basics, Tax Basics for Freelancers, the phone book paid 19 Dec), balances move on returns, 12 books (11 users' + admin test book) counted alike on B11, B14, B17, INDEX; A10 counter one rule; B05 strong; Hindi SMS. acts.py 184/184; lint 0.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
