---
id: p3-05-direction-1-money-admin-screens
title: "Direction 1 (Calm studio): the Part B screens"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: review
modules: [projects/ebook-generator/design/app/direction-1]
depends_on: [p3-02-direction-1-user-screens]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:44:09+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-05-direction-1-money-admin-screens — Direction 1 (Calm studio): the Part B screens

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Direction 1, "Calm studio", gets its Part B screens of `design/screens.md`: paying (per book, packs, the plan, billing country), fixes and refunds, and the admin view, in all their states, with the tokens its first card defined. Then the direction covers every user action of the spec.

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
| `projects/ebook-generator/design/app/direction-1/` | this direction's tokens and Part A screens |

## Out of scope

- Part A screens, except a fix needed to keep one link or token working.
- Any other direction's files.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 8 items fixed (B04 contradictory stacked states split, B04 cancelled/subscribed, B04 chip, B04 date, B08 delivery dates, B12 stopped plan, B15 refund dialog, B20 matrix overflow).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the action checklist moved to `design/screens-actions.md`; added to Files to load. Draw f02 AC29's order record wherever the user sees one book, being made, delivered or refunded (`p3-01-screen-inventory.m2-order-record-and-swap-notice` corrects the list itself).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. 20 Part B files; acts.py finds all 184 actions (exit 0, re-run by the orchestrator). Author's choices: prices by page range, packs 20/60/150, plan 40 credits for ₹799 / $10, bank time from f03 AC15 without the provider's name, B11 counts, B17 running-cost view; admin drawn in English except B20 Urdu.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
