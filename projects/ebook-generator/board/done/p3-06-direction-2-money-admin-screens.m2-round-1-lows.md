---
id: p3-06-direction-2-money-admin-screens.m2-round-1-lows
title: "Direction 2: the four round-1 Lows of the m1 card"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-2]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:22:13+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-06-direction-2-money-admin-screens.m2-round-1-lows — Direction 2: the four round-1 Lows of the m1 card

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p3-06-direction-2-money-admin-screens.m1-round-1-mediums` round 1 had 4 Low findings (quoted on its card, Round 1). Rule 6 makes each a card. Run it only if direction 2 is the owner's pick at the Phase 3 gate (owner's decision, HANDOFF 2026-12-23).

## Acceptance criteria

- [x] AC1 — Each of findings 2-5 of `p3-06-direction-2-money-admin-screens.m1-round-1-mediums`'s round-1 verdict is closed on the screen it names, checked by rendering it.
- [x] AC2 — Tokens clean; INDEX line counts exact; the action check still finds 184/184.
- [x] AC3 — Round 2 Medium of `p3-06-direction-2-money-admin-screens.m1-round-1-mediums` (quoted on its done card): B17 #s-empty and the sheet have Chess for beginners refunded before any attempt and never made, while A11 #s-success shows it downloadable; make the two agree with the spec's path for an order refunded before any attempt starts.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p3-06-direction-2-money-admin-screens.m1-round-1-mediums.md` | the findings, verbatim |

## Out of scope

- Other directions' screens.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 4 Medium, 2 Low), reviewer-design, 2026-12-24, pinned 142680c
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | b14 #s-granted | maya still shows 5 books; #s-success, #s-phone and the sheet say 4 |
  | 2 | Medium | sample-sheet.md:53 vs b16 #s-success, b11 | Chess's spend and return (18-19 Dec) fall inside B16's window but are not among its 14 entries |
  | 3 | Medium | a11 #s-success link to a10 #s-fatal | Chess's "See what happened" opens Growing vegetables' "all 4 attempts failed" frame; no frame shows the 24-hour no-attempt ending (f03 AC14, AC16) |
  | 4 | Medium | a11 #s-progress, #s-success, #s-phone vs b08, b09 | A11 lists the Hindi book with 1 version; B08/B09 have v1 and v2 (20 Dec) |
  | 5 | Low | b13 #s-success | "Retired: books keep it" wraps in a tight pill at 1440 |
  | 6 | Low | b17 #s-empty; a11 #s-success | Chess called an order but shown under "Book"; "Refunded in full" for credits; spec ids in admin text |
  All five ACs closed on the render; CSS pruner verified pixel-identical (38 pages, 1440 and 390); check_sample 75/75; check2 184/184; INDEX exact; drift none.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-06-direction-2-money-admin-screens.m1-round-1-mediums`'s round-1 FAIL (its Lows).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. check2 184/184; check_sample 75/75; check_rw, check_savepacks, check_recov pass; INDEX exact. Chess for beginners is now an order refunded with no book (f03 AC14, AC16).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p3-06-direction-2-money-admin-screens.m3-sample-ripple`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
