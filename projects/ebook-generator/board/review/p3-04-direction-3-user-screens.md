---
id: p3-04-direction-3-user-screens
title: "Direction 3 (Pro dashboard): tokens and the Part A screens"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: review
modules: [projects/ebook-generator/design/app/direction-3]
depends_on: [p3-01-screen-inventory, p3-01-screen-inventory.m1-round-1-gaps]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:10:36+0530
branch: 
created: 2026-12-23
review_round: 1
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
- [x] AC3 — Every Part A user action in `design/screens-actions.md` has a path on some screen; the direction's INDEX ticks the list, action by action.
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
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: now also waits for `p3-01-screen-inventory.m1-round-1-gaps`, so the list it draws from is complete.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the action checklist moved to `design/screens-actions.md`; added to Files to load. Draw f02 AC29's order record wherever the user sees one book, being made, delivered or refunded (`p3-01-screen-inventory.m2-order-record-and-swap-notice` corrects the list itself).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. 18 screens, 132 Part A actions ticked and script-checked; light and dark variants; Urdu and Hindi A07, A08, Urdu A11. Dark contrast UNVERIFIED. Status colours only in chips and banners with a word and glyph (author's); 'Ebook maker' and prices are placeholders.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
