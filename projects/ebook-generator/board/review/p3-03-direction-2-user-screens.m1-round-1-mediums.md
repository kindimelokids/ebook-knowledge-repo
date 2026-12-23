---
id: p3-03-direction-2-user-screens.m1-round-1-mediums
title: "Direction 2: round-1 Medium and Low findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: review
modules: [projects/ebook-generator/design/app/direction-2]
depends_on: [p3-03-direction-2-user-screens]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:48:45+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-03-direction-2-user-screens.m1-round-1-mediums — Direction 2: round-1 Medium and Low findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-03-direction-2-user-screens` raised Medium and Low findings that are not fixed inside the review loop: literal <bdi> tags in the A14 Urdu editor; the A11 Urdu cards' labels in the book's language; HTML line counts as n/a; A07 pictures-step layout; A09 Urdu preview in a Naskh fallback; A18's self-contradicting failed-fix notice. They are quoted verbatim on `board/done/p3-03-direction-2-user-screens.md`.

## Acceptance criteria

- [x] AC1 — Each Medium and Low finding of the card's round-1 verdict is closed on the screen or page it names, checked against the cited criterion and on the render.
- [x] AC3 — Round 2's two findings are closed too: A12's record and disclaimer notice agree with f04 AC25; A11 Empty's balance matches the top bar.
- [x] AC2 — Tokens clean; INDEX line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-03-direction-2-user-screens.md` | the findings, verbatim |
| `projects/ebook-generator/design/app/direction-2/` | the output |

## Out of scope

- Anything the findings do not name.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 1 items fixed (A18 sample notice row named a confirmed book (reworded)).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-03-direction-2-user-screens` round 1 (its Medium and Low findings).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2's findings added as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. All eight findings fixed per the author: R1 6 A14 Urdu isolates; 7 A11 Urdu meta; 8 INDEX counts alone in Lines; 9 A07 headings; 10 A09 Nastaliq; 11 A18 failed-fix alternatives; R2 1 A12 disclaimer notice per f04 AC25 (and A18 catalogue made conditional); 2 A11 Empty balance. check2.py 184/184.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
