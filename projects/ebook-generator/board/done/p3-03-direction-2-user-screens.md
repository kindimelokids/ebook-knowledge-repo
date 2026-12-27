---
id: p3-03-direction-2-user-screens
title: "Direction 2 (Friendly workshop): tokens and the Part A screens"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-2]
depends_on: [p3-01-screen-inventory, p3-01-screen-inventory.m1-round-1-gaps]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:10:29+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p3-03-direction-2-user-screens — Direction 2 (Friendly workshop): tokens and the Part A screens

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Direction 2, "Friendly workshop", is one of three different ideas for the app's look, for the owner to pick from: warm and guided: rounded cards, a bright two-colour palette, simple drawn icons, every task as a step-by-step wizard with a visible progress rail; bottom navigation on small screens. This card defines its tokens and draws every Part A screen of `design/screens.md` (account, order, progress, library, editor, languages) in all its states, as static self-contained HTML. Its sibling directions are deliberately different ideas; follow this brief, not theirs.

## Acceptance criteria

- [x] AC1 — `design/app/direction-2/tokens.md` names every colour, type size, spacing step, radius and elevation; the mockups use them as CSS custom properties, and no raw colour or length appears outside the token definitions.
- [x] AC2 — There is one self-contained HTML file per Part A screen of `design/screens.md` in `design/app/direction-2/`, each showing every state that screen lists (a state switcher or stacked sections); no external font, script, image or CDN.
- [x] AC3 — Every Part A user action in `design/screens-actions.md` has a path on some screen; the direction's INDEX ticks the list, action by action.
- [x] AC4 — The order screen and the library screen are also shown in Urdu (right to left, mirrored, numbers and English left to right) and the order screen in Hindi, with system fonts only.
- [x] AC5 — `design/app/direction-2/INDEX.md` opens with a priority-sorted INDEX, states the direction's idea in two sentences, and lists every file with its line count (HTML files may exceed 300 lines; Markdown may not).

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

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 9 items fixed (topbar overflow twice, inline bold in notices, mirrored title direction, RTL arrows, a raw letter-spacing, script and build errors).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (5 High, 3 Medium, 3 Low), reviewer-design, 2026-12-23, pinned 2a3feca
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | a07, a09, a12, a14 Urdu views | Urdu digits (۱ ۲ ۳) in the wizard bar, contents, page and chapter labels; f12 AC9 and screens.md require 0-9 everywhere; A09 contents numbered twice |
  | 2 | High | a10-order-progress.html; INDEX.md:135 | the F2.29 record lacks the sensitive tick or confirmation, preview kept, and price paid in credits or money (f02 AC29) |
  | 3 | High | a17, a12; INDEX.md:179 | F7.25 "reopen it later": A12 has no way to open a past report (f07 AC31) |
  | 4 | High | a11-my-library.html; INDEX.md:186 | no failed, refunded order with no file (F8.03, f08 AC4); only a refunded book with Download |
  | 5 | High | a18-notices.html; INDEX.md:199 | F10.09: no "your book is fixed" notice; the delay notice wording differs from f10 AC14/AC19 |
  | 6 | Medium | a14 Urdu editor | `<bdi>` tags render as literal text in the textarea |
  | 7 | Medium | a11 Urdu view | English and Hindi cards' labels in the book's language, not the app's |
  | 8 | Medium | INDEX.md:19-41 | HTML line counts given as "n/a" |
  | 9 | Low | a07 pictures step | heading on the wizard bar's line; no gap under tile labels |
  | 10 | Low | a09 Urdu preview | body in a Naskh fallback, not Nastaliq |
  | 11 | Low | a18 failed-fix notice | "₹ 0 was taken, and your credits were returned" contradicts itself |
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | every Arabic-Indic and Devanagari digit replaced by 0-9 (A07 wizard, A09 contents, A12, A14, Urdu strings); double numbering removed; sweep for U+0660-0669, U+06F0-06F9, U+0966-096F finds 0 |
| 2 (High) | A10's record adds the sensitive tick or confirmation, preview made and kept, and price paid with credits or money, in every state that shows it, including Fatal beside what was returned |
| 3 (High) | A12 version card has "Open check report", linking to A17's report (f07 AC31) |
| 4 (High) | A11 success adds a failed order marked Refunded, "no file", no Download, with a link to A10's fatal state |
| 5 (High) | A18 adds "Your book is fixed" (success list, catalogue); the delay notice reads "Your fix is delayed. It will end fixed or refunded within 24 hours of your request." (f10 AC14, AC19) |
| list addition | A12 Success shows the f02 AC29 record (F2.29a), and a refunded-book section; 133 Part A actions script-checked |

Medium and Low findings: card `p3-03-direction-2-user-screens.m1-round-1-mediums`.

- Round 2: PASS (0 Critical, 0 High, 1 Medium, 1 Low), reviewer-design, 2026-12-23, pinned b6b6122
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | a12-book-page.html (Success, Phone) | the record says "Not sensitive (you confirmed...)" while a notice above says a disclaimer page was added; f04 AC25 gives no disclaimer for a confirmed non-sensitive book |
  | 2 | Low | a11-my-library.html (Empty) | "balance 20" in the body, 42 in the top bar |
  All five round-1 Highs fixed on the render; 133 Part A actions present; tokens clean; a different idea from directions 1 and 3.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: now also waits for `p3-01-screen-inventory.m1-round-1-gaps`, so the list it draws from is complete.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the action checklist moved to `design/screens-actions.md`; added to Files to load. Draw f02 AC29's order record wherever the user sees one book, being made, delivered or refunded (`p3-01-screen-inventory.m2-order-record-and-swap-notice` corrects the list itself).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. 18 screens, 132 Part A actions ticked and script-checked; wide and phone layouts on every screen; Urdu and Hindi A07, Urdu A11 and more. Contrast not measured (UNVERIFIED). Product name 'Book Workshop', prices, the Standard page limit are sample data (author's).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing the High findings
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; the author fixed the High findings; Medium and Low filed as `p3-03-direction-2-user-screens.m1-round-1-mediums`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; its findings added to `.m1-round-1-mediums` as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
