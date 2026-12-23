---
id: p3-06-direction-2-money-admin-screens
title: "Direction 2 (Friendly workshop): the Part B screens"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-2]
depends_on: [p3-03-direction-2-user-screens]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:42:36+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p3-06-direction-2-money-admin-screens — Direction 2 (Friendly workshop): the Part B screens

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Direction 2, "Friendly workshop", gets its Part B screens of `design/screens.md`: paying (per book, packs, the plan, billing country), fixes and refunds, and the admin view, in all their states, with the tokens its first card defined. Then the direction covers every user action of the spec.

## Acceptance criteria

- [x] AC1 — There is one self-contained HTML file per Part B screen of `design/screens.md`, each showing every state that screen lists, using only `tokens.md`; any new token is added there first.
- [ ] AC2 — (broken by round 2: see `.f1-rewrite-window-failure`, `.f2-save-packs`) Every Part B user action in `design/screens-actions.md` has a path, ticked in the direction's INDEX; with Part A, the direction now covers every action in the list.
- [ ] AC3 — (broken by round 2: see `.f1-rewrite-window-failure`, `.f2-save-packs`) The admin screens cover what F11 and feature-11 require: prices above zero in rupees and dollars, packs, the plan, preset image styles, a user's billing country, free sign-up credits, every user, book, payment and cost, orders and fixes past 30 minutes, fixes and refunds, and the 27 disclaimer wordings with the translations to approve.
- [x] AC4 — `design/app/direction-{n}/INDEX.md` lists every file with its line count and states the direction is complete.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `factory/standards/definition-of-done.md` | §Per-card-kind gates: "Design — an app screen card" |
| `factory/agents/reviewer-design.md` | the checklist this card is graded against |
| `projects/ebook-generator/design/screens.md` | the screens, actions and states every direction must cover (from `p3-01`) |
| `projects/ebook-generator/design/screens-actions.md` | the action checklist, F1.01 to F12.08, each with its screen (split out of `screens.md`) |
| `projects/ebook-generator/specs/SPEC.md` | flows F1–F12, roles |
| `projects/ebook-generator/specs/GLOSSARY.md` | exact meaning of terms |
| `projects/ebook-generator/specs/features/` | the Part B feature files (09, 10, 11) for the detail behind each action |
| `projects/ebook-generator/design/app/direction-2/` | this direction's tokens and Part A screens |

## Out of scope

- Part A screens, except a fix needed to keep one link or token working.
- Any other direction's files.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 7 items fixed (B14 Urdu row title, B20 phone table, B15 price, B09 alternatives, B07 plan notice, B13 credits figure, B04 balance story).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (2 High, 7 Medium, 2 Low), reviewer-design, 2026-12-23, pinned 8c3db75
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | b09-fix-progress-and-result.html #s-fatal | a failed book-window fix says a covered rewrite's credits are returned too, against f10 AC23/O8 (book's price only), A4/AC8 and f11 AC33; the panel also contradicts itself |
  | 2 | High | b15-admin-book.html #s-success, #s-progress, #s-o4 | F11.12 half drawn: return a rewrite's credits only, no check listed or returnable (f11 AC22, AC25, AC34), though B17 shows a paid check on the same book |
  | 3 | Medium | b05; b08; b15 | one book with three incompatible histories (payment method, delivery and 7-day dates, rewrite before delivery) |
  | 4 | Medium | b06; b07; b16 | receipt dates carry the viewing date; allowance added a week after payment (f09 AC6, AC10) |
  | 5 | Medium | b04 #s-success | subscribed before the price change in a frame that reads as after it (f09 AC19, f11 AC9) |
  | 6 | Medium | b15 #s-progress | "Start the fix" disabled while a rewrite runs; f11 AC34 refuses only refunds and returns, AC26 allows a fix at any time |
  | 7 | Medium | b17; b20 | no way to choose the book whose costs to see, or the wording to edit (f11 AC16, AC28) |
  | 8 | Medium | b07 #s-urdu | mirrored balance card pairs the wrong numbers with their labels |
  | 9 | Medium | b20 #s-urdu | admin chrome in English in an Urdu app view (f12 AC5) |
  | 10 | Low | b17; b11; b12 | small sample contradictions |
  | 11 | Low | b14 | Hindi and Tamil titles in Latin script (f12 AC7) |
  184 actions present; tokens clean; digits 0-9; line counts exact; a different idea from directions 1 and 3.
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | B09 #s-fatal: a failed whole-book fix returns the book's price only, as paid (credits or money), and no rewrite's credits (f10 AC23, O8; f11 AC33); the panel agrees with its alternative A and B notices |
| 2 (High) | B15: a "Paid actions on this book" table lists the chapter 2 rewrite (8 credits) and the Check with AI (5 credits, matching B17), each with its own return control, active in #s-success and disabled with the AC34 reason in #s-progress; new outcome #s-o5 "Return check credits"; the recoverable refusal names "rewrite or check" (F11.12). check2.py 184/184; tokens clean |

Medium and Low findings: card `p3-06-direction-2-money-admin-screens.m1-round-1-mediums`.

- Round 2: FAIL (2 High, 2 Medium, 1 Low), reviewer-design, 2026-12-23, pinned 09c211c
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | b09 #s-fatal, #s-fatalm | the fix removed the only rewrite-window wording: no failed rewrite-window fix is drawn (F10.07; f10 AC25-AC27; B09 Fatal "a rewrite's credits only for its own window"), and the only panels say the book's price is back |
  | 2 | High | b12 #s-success, #s-phone | F11.04 "change packs" has no path: no control saves a changed pack, and #s-success has no "Save prices" (f11 AC8) |
  | 3 | Medium | b15 #s-progress | every return and the refund disabled while an unrelated rewrite runs; f11 AC34 refuses only that rewrite's own credits |
  | 4 | Medium | b12 #s-phone | pack and dollar fields overflow and clip on a phone |
  | 5 | Low | b15 | the 5 Dec rewrite's 7-day window said open on 23 Dec |
  Both round-1 Highs fixed on the render. 184 actions; tokens clean; digits 0-9; line counts exact.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the action checklist moved to `design/screens-actions.md`; added to Files to load. Draw f02 AC29's order record wherever the user sees one book, being made, delivered or refunded (`p3-01-screen-inventory.m2-order-record-and-swap-notice` corrects the list itself).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. 20 Part B files; check2.py finds all 184 actions; 161 drawn and 67 n/a states across 38 screens; admin AC3 clause by clause per the author. Author's choices: prices, packs (20/60/150), plan (40 credits, ₹399 / $4.99), bank times, product name, admin strip nav; Urdu drawn for B01, B07, B20; Hindi for B08.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; the author fixed the High findings; Medium and Low filed as `p3-06-direction-2-money-admin-screens.m1-round-1-mediums`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| rewrite-window-failure | `p3-06-direction-2-money-admin-screens.f1-rewrite-window-failure` |
| save-packs | `p3-06-direction-2-money-admin-screens.f2-save-packs` |

See standards/review-loop.md#the-split.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 2 fix card(s). Remaining scope closed, not parked.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 2 fix card(s)
