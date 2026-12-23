---
id: p3-04-direction-3-user-screens
title: "Direction 3 (Pro dashboard): tokens and the Part A screens"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-3]
depends_on: [p3-01-screen-inventory, p3-01-screen-inventory.m1-round-1-gaps]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:10:36+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p3-04-direction-3-user-screens — Direction 3 (Pro dashboard): tokens and the Part A screens

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Direction 3, "Pro dashboard", is one of three different ideas for the app's look, for the owner to pick from: dense and data-forward: a left sidebar, tables and status chips, compact spacing, a neutral grey palette with one signal colour, a dark variant defined in the tokens; built for people who make many books. This card defines its tokens and draws every Part A screen of `design/screens.md` (account, order, progress, library, editor, languages) in all its states, as static self-contained HTML. Its sibling directions are deliberately different ideas; follow this brief, not theirs.

## Acceptance criteria

- [x] AC1 — `design/app/direction-3/tokens.md` names every colour, type size, spacing step, radius and elevation; the mockups use them as CSS custom properties, and no raw colour or length appears outside the token definitions.
- [x] AC2 — There is one self-contained HTML file per Part A screen of `design/screens.md` in `design/app/direction-3/`, each showing every state that screen lists (a state switcher or stacked sections); no external font, script, image or CDN.
- [ ] AC3 — (broken by round 2's finding 1: F7.25; see `p3-04-direction-3-user-screens.f1-reopen-check-report`) Every Part A user action in `design/screens-actions.md` has a path on some screen; the direction's INDEX ticks the list, action by action.
- [x] AC4 — The order screen and the library screen are also shown in Urdu (right to left, mirrored, numbers and English left to right) and the order screen in Hindi, with system fonts only.
- [x] AC5 — `design/app/direction-3/INDEX.md` opens with a priority-sorted INDEX, states the direction's idea in two sentences, and lists every file with its line count (HTML files may exceed 300 lines; Markdown may not).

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

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 8 items fixed (F7.11 tag on A14, Save disabled in error, title-limit hint, unsourced spine width and bank times removed, phone-only top bar, Urdu crumbs, layout glitches).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (3 High, 3 Medium, 3 Low), reviewer-design, 2026-12-23, pinned 8d9e7ef
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | a07-order-form.html (#s-progress, #s-loading, #s-success) | F2.09, F2.27: no controls for the upload's rights tick, keep or restyle, the place picker or "words on where"; the preview-contents picker is not drawn (f06 AC10, AC15, AC16) |
  | 2 | High | a14-editor.html | F7.04 partly drawn: no way to reach worksheet, QnA, MCQs, checklist, back-cover description or other chapters |
  | 3 | High | a11-my-library.html (#s-success) | F8.03 / f08 AC4: no failed, refunded order with no file |
  | 4 | Medium | a07 | Uploads counter "0 / 5" beside 3 uploads (f06 AC9) |
  | 5 | Medium | a08 | non-sensitive topic shows the sensitive confirm box (f02 AC13) |
  | 6 | Medium | INDEX.md:22-39 | HTML line counts "n/a" |
  | 7 | Low | a07 #s-recoverable | two different refusal reasons; a surplus 6th upload not in the table |
  | 8 | Low | a12 #s-fatal | "other files stay downloadable" but all drawn unavailable |
  | 9 | Low | a09 #s-success | chapter 1 said to have extras and images; one paragraph drawn |
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | A07: each upload has the rights tick ("Not accepted until you tick this"), keep or restyle, and a chapter-or-cover select (f06 AC15) or a "few words on where" field (f06 AC16); an "Add an image" form whose button is disabled until ticked; a preview-contents picker drawn (F2.27); upload count matches. The Urdu and Hindi views keep their simple upload tables |
| 2 (High) | A14: a "Parts you can edit" navigator in every state (cover, chapters 1-12 with text, tips, worksheet, QnA, MCQs, checklist, back-cover description); new extra views for the MCQ and checklist editor and the back-cover description editor (F7.04) |
| 3 (High) | A11 success adds a failed order marked "refunded", no file, no Open, no Download (f08 AC4) |
| list addition | A10's record shows every f02 AC29 field in In progress and Fatal, beside "What was returned"; A12 Success shows the record (F2.29a) and a refunded delivered-book view; 133 Part A actions script-checked |

Medium and Low findings: card `p3-04-direction-3-user-screens.m1-round-1-mediums`.

- Round 2: FAIL (1 High, 2 Medium, 5 Low), reviewer-design, 2026-12-23, pinned 6407cc8
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | a12-book-page.html (#s-success); a17-check-with-ai.html (#s-success) | F7.25 half drawn: A12 has no control to reopen a version's kept report (f07 AC31); "Check with AI" leads to paying for a new check |
  | 2 | Medium | a10 #s-fatal | credits returned and card refund shown together as one outcome; no bank time |
  | 3 | Medium | a15 #s-progress, #s-loading | "Confirm and pay" active while a paid swap runs |
  | 4 | Low | a10 #s-loading | "Previewed and kept: Yes" but contents "to come" (f03 AC5) |
  | 5 | Low | a07 #s-progress | preview picker lists another order's chapters |
  | 6 | Low | a14 | title counter text inconsistent; breadcrumb mismatch |
  | 7 | Low | a12 #s-progress | "Delete book" enabled beside "Delete is unavailable" |
  | 8 | Low | a11 #s-success | Books tile 4 against 6 listed |
  Round-1 Highs fixed on the render; 133 Part A actions present; tokens clean; genuinely different idea.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: now also waits for `p3-01-screen-inventory.m1-round-1-gaps`, so the list it draws from is complete.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the action checklist moved to `design/screens-actions.md`; added to Files to load. Draw f02 AC29's order record wherever the user sees one book, being made, delivered or refunded (`p3-01-screen-inventory.m2-order-record-and-swap-notice` corrects the list itself).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. 18 screens, 132 Part A actions ticked and script-checked; light and dark variants; Urdu and Hindi A07, A08, Urdu A11. Dark contrast UNVERIFIED. Status colours only in chips and banners with a word and glyph (author's); 'Ebook maker' and prices are placeholders.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing the High findings
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; the author fixed the High findings; Medium and Low filed as `p3-04-direction-3-user-screens.m1-round-1-mediums`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| reopen-check-report | `p3-04-direction-3-user-screens.f1-reopen-check-report` |

See standards/review-loop.md#the-split.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 1 fix card(s)
