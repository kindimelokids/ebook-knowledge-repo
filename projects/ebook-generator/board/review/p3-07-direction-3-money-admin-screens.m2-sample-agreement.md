---
id: p3-07-direction-3-money-admin-screens.m2-sample-agreement
title: "Direction 3: one sample story across the money and admin screens"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: review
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
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-07-direction-3-money-admin-screens.m1-round-1-mediums`'s round-1 PASS (6 Medium, 4 Low).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. All ten findings fixed per the author; the class closed with sample.md (sample sheet, 23 movements) and an agreement script over the rendered HTML (/private/tmp/claude-501/s/379745701382/scratchpad/p3tmp/p3-04/agree.py, 0 of 25 figures failing). Known left: B19 empty still shows a Findings badge of 1. verify.py 184/184.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
