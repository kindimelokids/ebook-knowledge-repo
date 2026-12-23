---
id: p3-07-direction-3-money-admin-screens.m1-round-1-mediums
title: "Direction 3 Part B: round-1 Medium and Low findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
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
- Round 1: PASS (0 Critical, 0 High, 6 Medium, 4 Low), reviewer-design, 2026-12-23, pinned 7d8bd45
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | b12 #s-recoverable; INDEX.md:276 | still "1 existing subscriber" while #s-progress and B14 have 2 |
  | 2 | Medium | b04 #s-paused, #s-recoverable | plan says allowance removed; sidebar shows Allowance 12 |
  | 3 | Medium | b06 #s-plan | plan month receipt dated 18 Dec; B07 lists the payment on 28 Nov |
  | 4 | Medium | b06 #s-pack | phone account +91 98765 43210 is not in B14; balance 40 right after a 60-credit pack |
  | 5 | Medium | b11 #s-success; b16 | B11 says 10 payment movements, B16 lists 11 |
  | 6 | Medium | b16 #s-progress | per-book refund of Garden Birds Guide has no matching payment; B14 shows it delivered |
  | 7 | Low | b09 #s-fatalbook | refunds Python for Beginners in its window, but it was paid 2 Dec (B07, B15); B18 says nothing returned |
  | 8 | Low | b20 #s-progress | Kannada sample still has U+0D24 MALAYALAM LETTER TA |
  | 9 | Low | b15 #s-recoverable | "Status: delivered" above "already refunded" |
  | 10 | Low | b17 #s-empty | Kitchen Gardening shows ₹0.00 / nothing paid; other states show ₹33.90 and credits paid |
  Other in-scope findings, round 2 and AC4 closed on the render; 184/184; tokens clean; line counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-07-direction-3-money-admin-screens` round 1 (its Medium and Low findings).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2's findings added as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: Part A leftovers from `p3-04...m1` added as AC4 (same direction, same designer).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. All findings fixed per the author: round-1 2-10 (B15 returns per f11 AC34; B06 SMS receipt; B20 Urdu chrome; B09 per-book alternative; B05 two cases; B17 chooser and Costs links; sample figures found; B16 rows; B15 status and window note), round-2 (line counts exact; B20 in progress), AC4 Part A leftovers (A07 counters, A14 Save anyway off, A12 actions off). verify.py 184/184.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; the ten findings filed as `p3-07-direction-3-money-admin-screens.m2-sample-agreement`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
