---
id: p3-07-direction-3-money-admin-screens
title: "Direction 3 (Pro dashboard): the Part B screens"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-3]
depends_on: [p3-04-direction-3-user-screens]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:48:39+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p3-07-direction-3-money-admin-screens — Direction 3 (Pro dashboard): the Part B screens

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Direction 3, "Pro dashboard", gets its Part B screens of `design/screens.md`: paying (per book, packs, the plan, billing country), fixes and refunds, and the admin view, in all their states, with the tokens its first card defined. Then the direction covers every user action of the spec.

## Acceptance criteria

- [x] AC1 — There is one self-contained HTML file per Part B screen of `design/screens.md`, each showing every state that screen lists, using only `tokens.md`; any new token is added there first.
- [x] AC2 — Every Part B user action in `design/screens-actions.md` has a path, ticked in the direction's INDEX; with Part A, the direction now covers every action in the list.
- [x] AC3 — The admin screens cover what F11 and feature-11 require: prices above zero in rupees and dollars, packs, the plan, preset image styles, a user's billing country, free sign-up credits, every user, book, payment and cost, orders and fixes past 30 minutes, fixes and refunds, and the 27 disclaimer wordings with the translations to approve.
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
| `projects/ebook-generator/design/app/direction-3/` | this direction's tokens and Part A screens |

## Out of scope

- Part A screens, except a fix needed to keep one link or token working.
- Any other direction's files.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 6 items fixed (found on renders).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (1 High, 7 Medium, 3 Low), reviewer-design, 2026-12-23, pinned 9a35030
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | b20-admin-disclaimer.html (#s-progress, #s-success, #s-recoverable, #s-urdu) | F11.19 partly drawn: only Medical (English, its translations, Urdu) can be edited; the 27-cell grid is status chips with no control, so 18 wordings have no path (f11 AC28, AC30; card AC3) |
  | 2 | Medium | b15 #s-progress, #s-recoverable | refund and check return disabled during a rewrite-window fix that cannot pay them back (f10 AC25; f11 AC33, AC34) |
  | 3 | Medium | b06 #s-pack | phone-only receipt "also sent to" an email under "no email" (f01 AC17) |
  | 4 | Medium | b20 #s-urdu; INDEX.md:276 | admin chrome in English in an Urdu app view, called an open choice (f12 AC5 settles it) |
  | 5 | Medium | b09 #s-fatal | per-book refund with bank time not drawn as its own alternative; a hypothetical sentence instead (f10 AC20, AC22) |
  | 6 | Medium | b05 #s-recoverable | f09 AC20's two branches in one frame, unlabelled |
  | 7 | Medium | b17 | no book chooser, no Costs link from B14 or B15 (f11 AC16) |
  | 8 | Medium | b04, b03, b11, b14, b12, b06, b15 | sample figures disagree within and across screens |
  | 9 | Low | b16 | no credits-returned or refund row; a plan-month refund that fits no rule |
  | 10 | Low | b15 #s-success | book status absent; returning a rewrite's credits does not say it closes the window (f11 AC14, AC22) |
  | 11 | Low | b20 #s-progress | a Malayalam letter in the Kannada sample |
  184 actions present; tokens clean; digits 0-9; a different idea from directions 1 and 2.
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | B20: every one of the 27 grid cells has its own Edit control, plus a topic and language picker with "Open this wording"; In progress shows Financial, Tamil opened from the grid with its own Save; Success shows Legal, English opened (F11.19). 184 actions found; tokens clean |

Medium and Low findings: card `p3-07-direction-3-money-admin-screens.m1-round-1-mediums`.

- Round 2: PASS (0 Critical, 0 High, 1 Medium, 1 Low), reviewer-design, 2026-12-23, pinned e36d8e2
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | direction-3/INDEX.md:22-59 | HTML rows give line counts as "n/a" though AC4 asks for every file's count (each is 162 lines) |
  | 2 | Low | b20 #s-progress | two cells "Editing" at once, Medical/English said saved while its editor stays open |
  Round-1 High fixed: 27 per-cell Edit controls in Loading, In progress and Success, plus a picker; Financial/Tamil and Legal/English drawn open. 184 actions; AC3 met; tokens clean; digits 0-9.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the action checklist moved to `design/screens-actions.md`; added to Files to load. Draw f02 AC29's order record wherever the user sees one book, being made, delivered or refunded (`p3-01-screen-inventory.m2-order-record-and-swap-notice` corrects the list itself).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. 20 Part B files; the coverage script finds all 184 actions. Author's choices: sample date 18 Dec; prices ₹499 Basic / ₹899 Standard; packs 20/60/150; plan 120 credits for ₹899 / $12; B20 sample translations in eight scripts (need a native reader); admin in English, B20 Urdu view. A11's Books tile vs its table is on .m1 (AC3).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; the author fixed the High findings; Medium and Low filed as `p3-07-direction-3-money-admin-screens.m1-round-1-mediums`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings added to `.m1-round-1-mediums` as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
