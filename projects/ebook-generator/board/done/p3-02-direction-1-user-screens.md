---
id: p3-02-direction-1-user-screens
title: "Direction 1 (Calm studio): tokens and the Part A screens"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-1]
depends_on: [p3-01-screen-inventory, p3-01-screen-inventory.m1-round-1-gaps]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:10:22+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p3-02-direction-1-user-screens — Direction 1 (Calm studio): tokens and the Part A screens

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Direction 1, "Calm studio", is one of three different ideas for the app's look, for the owner to pick from: editorial and book-first: generous white space, a serif display face for headings over a plain sans for UI, one quiet accent colour, the book's own pages shown large; a top bar, no sidebar. This card defines its tokens and draws every Part A screen of `design/screens.md` (account, order, progress, library, editor, languages) in all its states, as static self-contained HTML. Its sibling directions are deliberately different ideas; follow this brief, not theirs.

## Acceptance criteria

- [x] AC1 — `design/app/direction-1/tokens.md` names every colour, type size, spacing step, radius and elevation; the mockups use them as CSS custom properties, and no raw colour or length appears outside the token definitions.
- [x] AC2 — There is one self-contained HTML file per Part A screen of `design/screens.md` in `design/app/direction-1/`, each showing every state that screen lists (a state switcher or stacked sections); no external font, script, image or CDN.
- [ ] AC3 — (broken by round 2's finding 1: F2.29a; see `p3-02-direction-1-user-screens.f1-a12-order-record`) Every Part A user action in `design/screens-actions.md` has a path on some screen; the direction's INDEX ticks the list, action by action.
- [x] AC4 — The order screen and the library screen are also shown in Urdu (right to left, mirrored, numbers and English left to right) and the order screen in Hindi, with system fonts only.
- [x] AC5 — `design/app/direction-1/INDEX.md` opens with a priority-sorted INDEX, states the direction's idea in two sentences, and lists every file with its line count (HTML files may exceed 300 lines; Markdown may not).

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
| `projects/ebook-generator/specs/features/` | the Part A feature files (01–08, 12) for the detail behind each action |

## Out of scope

- Part B screens (payments, fixes and refunds, admin) → the direction's second card.
- Any other direction's files.
- A working app or framework code: static mockups only.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 7 items fixed (raw percentages and an angle to tokens, Urdu library localised with lang attributes, Hindi/Urdu chip labels, side-card columns, editor preview overflow, Urdu title spacing, code-entry layout).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (1 High, 3 Medium, 2 Low), reviewer-design, 2026-12-23, pinned dd44f3e
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | a06-delete-account.html s7, s8 | F1.25's deletion screen contradicts f01 AC19/AC22/AC22a: "0 credits" while the top bar shows 24; running work omits that returned credits are given up, the per-book refund, no refund of delivered books, kept legal records; the announced debit is misstated and no bank time is given |
  | 2 | Medium | a11-my-library.html s6, s7 | book cards show no control or link to A12; "Still yours to download" has no control |
  | 3 | Medium | a16, a17 s1 | the admin's own rewrite or check shows a credit cost, not the no-cost path (f11 AC19) |
  | 4 | Medium | a18-notices.html s8 | F9.18 notice has no bank time; F1.29 "Account deleted" omits f01 AC28's statements |
  | 5 | Low | a15-image-swap.html s6 | restyled-upload confirm step drawn as a new AI image's, with a rights tick |
  | 6 | Low | a03-sign-in.html s6 | Success says Hindi but the frame is English |
  132 Part A ids ticked and present; tokens clean; Urdu and Hindi render correctly; genuinely different from directions 2 and 3.
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | a06 s7 rows now follow f01 AC19/AC22/AC22a: "24 credits, including 8 left of this month's plan allowance", matching the top bar; plan and mandates cancelled, fee not refunded; running work: deletion waits, returned credits given up, a per-book refund still made; no delivered book refunded, only legally required payment records kept; the announced debit is not taken, and if taken is refunded in full at once; both debit and pending payment give the bank time (f03 AC15's provider and bank times, written as "the payment provider": author's reading of AC22's "as in F3"); s8 SMS repeats it; s1's n/a reason corrected; rows stack label over value |

Medium and Low findings: card `p3-02-direction-1-user-screens.m1-round-1-mediums`.

- Round 2: FAIL (1 High, 1 Medium), reviewer-design, 2026-12-23, pinned 4e9396c
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | a12-book-page.html (every state); INDEX.md:79, 141 | F2.29a has no path: A12 shows no f02 AC29 record (topic, extras, reader level, sensitive answer, preview status, price paid); the id is in no file; INDEX ticks 132 of 133 Part A actions |
  | 2 | Medium | a10-order-progress.html s7 "Paid by card" | the banner says paid by card, the record says "Paid 14 credits" |
  Round-1 High fixed in a06 s7 and s1; no new Critical/High from the fix. Not re-raised: a06 s8's SMS lacks the AC22/AC28 statements (same as round-1 finding 4).
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: now also waits for `p3-01-screen-inventory.m1-round-1-gaps`, so the list it draws from is complete.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the action checklist moved to `design/screens-actions.md`; added to Files to load. Draw f02 AC29's order record wherever the user sees one book, being made, delivered or refunded (`p3-01-screen-inventory.m2-order-record-and-swap-notice` corrects the list itself).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. 18 screens, 132 Part A actions ticked and script-checked; Hindi and Urdu A07, Urdu A11, A09, A12. Desktop width only. Wordmark 'Folio', prices and credit costs are sample data (author's).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing finding 1
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; the author fixed finding 1; findings 2-6 filed as `.m1-round-1-mediums`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fix made; round 2 next

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| a12-order-record | `p3-02-direction-1-user-screens.f1-a12-order-record` |

See standards/review-loop.md#the-split.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 1 fix card(s)
