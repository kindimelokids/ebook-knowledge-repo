---
id: p3-05-direction-1-money-admin-screens.m1-round-1-mediums
title: "Direction 1 Part B: round-1 Medium and Low findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-1]
depends_on: [p3-05-direction-1-money-admin-screens]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:37:16+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-05-direction-1-money-admin-screens.m1-round-1-mediums — Direction 1 Part B: round-1 Medium and Low findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-05-direction-1-money-admin-screens` raised Medium and Low findings that are not fixed inside the review loop: disagreeing sample figures (B05, B06, B08, B09, B15); no control to choose the version to fix or the rewrite/check to pay back (B15, B08); B15's book status, open-version control and file downloads (f11 AC14); only one of 27 wordings editable (B20); B20's save enabled while saving; B09's SMS claim; B11 Empty tiles; INDEX's admin count. They are quoted verbatim on `board/done/p3-05-direction-1-money-admin-screens.md`.

## Acceptance criteria

- [x] AC1 — Each Medium and Low finding of the card's round-1 verdict is closed on the screen or page it names, checked against the cited criterion and on the render.
- [x] AC3 — Round 2's two findings are closed too (quoted on the done card, Round 2): B17's Empty and In progress agree on the free preview's cost; the chooser includes the admin's own books (f11 AC19).
- [x] AC4 — `p3-02-direction-1-user-screens.m1-round-1-mediums`'s Low is closed (quoted on its done card): A10's record and its progress steps agree on the kept preview (f03 AC5) in s2, s3, s4 and s6.
- [x] AC2 — Tokens clean; INDEX line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-05-direction-1-money-admin-screens.md` | the findings, verbatim |
| `projects/ebook-generator/design/app/direction-1/` | the output |

## Out of scope

- Anything the findings do not name.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 3 items fixed (B08 radios in labels, two empty inputs removed, B15 Open wrap).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 5 Medium, 5 Low), reviewer-design, 2026-12-23, pinned 22ece9c
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | b09 s2, s3 vs s5 | round-1 finding 2 (B09 part) still open: credits "returned", top bar stays at 24 in every frame |
  | 2 | Medium | b09 s7 + b06 s7 | the phone account's book paid 22 Nov has a fix running 23 Dec and a "₹249 refunded" SMS, a path f10/f11 AC26 and AC33 forbid |
  | 3 | Medium | b08 s3 "Rooftop Herbs" | version chooser lists an 11 Dec Chapter 2 rewrite whose window "ends 25 Dec"; the Chapter 4 window has no rewrite version listed |
  | 4 | Medium | b15 s4, s7 vs s6 | return chooser lists a rewrite and a check that disagree with the versions table; s4 "Delivered" beside "refunded on 23 Dec" |
  | 5 | Medium | b17 s1 | the Empty state (a book with no costs, total 0) is only described, not drawn |
  | 6 | Low | b17 s1, s6, s7 vs b14, b11 | the admin's own test book is counted differently on B17, B14 and B11 |
  | 7 | Low | INDEX.md:171 | "5 user accounts (one admin...)" reads as if B14 drew an admin row |
  | 8 | Low | a10 s2-s7 vs s5 | chapter counter "0 of 8" vs s5 "2 of 9": unclear whether it counts chapter 1 (f03 AC5) |
  | 9 | Low | b05 s8 | `.msg b` is display:block, so the balance sentence breaks into three lines |
  | 10 | Low | b09 s7, b06 s7 | the phone account's SMS are in English though its app language is Hindi (f10) |
  All other in-scope findings closed on the render; 184/184; tokens clean; line counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-05-direction-1-money-admin-screens` round 1 (its Medium and Low findings).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2's findings added as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the A10 Low from `p3-02...m1` added as AC4 (same direction, same designer).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. All findings fixed per the author: round-1 2-9 (sample figures agree; B15 and B08 version and rewrite/check choosers; B15 per f11 AC14; all 27 B20 wordings editable; B20 Saving off; B09 three SMS; B11 tiles; INDEX accounts), round-2 1-2 (B17 Empty a no-book state; chooser lists the admin's own book), AC4 A10 kept preview. acts.py 184/184; lint 0.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; the ten findings filed as `p3-05-direction-1-money-admin-screens.m2-sample-agreement`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
