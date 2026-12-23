---
id: p3-07-direction-3-money-admin-screens.m1-round-1-mediums
title: "Direction 3 Part B: round-1 Medium and Low findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: review
modules: [projects/ebook-generator/design/app/direction-3]
depends_on: [p3-07-direction-3-money-admin-screens]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:40:09+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-07-direction-3-money-admin-screens.m1-round-1-mediums — Direction 3 Part B: round-1 Medium and Low findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-07-direction-3-money-admin-screens` raised Medium and Low findings that are not fixed inside the review loop: B15 refund and check return disabled during a rewrite-window fix; B06 phone-only receipt sent to an email; B20 Urdu admin chrome in English; B09 per-book refund not drawn as its own alternative; B05 two branches in one frame; no B17 book chooser; disagreeing sample figures; B16 rows; B15 status and window closing; a Malayalam letter in the Kannada sample. They are quoted verbatim on `board/done/p3-07-direction-3-money-admin-screens.md`.

## Acceptance criteria

- [x] AC1 — Each Medium and Low finding of the card's round-1 verdict is closed on the screen or page it names, checked against the cited criterion and on the render.
- [x] AC3 — Round 2's two findings are closed too: direction-3/INDEX.md gives every HTML file's real line count; B20 In progress shows one wording open for editing at a time, with a saved one closed.
- [x] AC4 — `p3-04-direction-3-user-screens.m1-round-1-mediums`'s Medium and the three ungraded problems its reviewer noted are closed (quoted on its done card): A07 Urdu and Hindi uploads counter matches the uploads drawn (f06 AC9); A07 #s-empty uploads panel reads 0 / 5; A14 #s-recoverable "Save anyway" disabled while the page count blocks saving; A12 #s-progress disables the actions the running job blocks.
- [x] AC2 — Tokens clean; INDEX line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-07-direction-3-money-admin-screens.md` | the findings, verbatim |
| `projects/ebook-generator/design/app/direction-3/` | the output |

## Out of scope

- Anything the findings do not name.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-07-direction-3-money-admin-screens` round 1 (its Medium and Low findings).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2's findings added as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: Part A leftovers from `p3-04...m1` added as AC4 (same direction, same designer).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. All findings fixed per the author: round-1 2-10 (B15 returns per f11 AC34; B06 SMS receipt; B20 Urdu chrome; B09 per-book alternative; B05 two cases; B17 chooser and Costs links; sample figures found; B16 rows; B15 status and window note), round-2 (line counts exact; B20 in progress), AC4 Part A leftovers (A07 counters, A14 Save anyway off, A12 actions off). verify.py 184/184.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
