---
id: p3-05-direction-1-money-admin-screens
title: "Direction 1 (Calm studio): the Part B screens"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-1]
depends_on: [p3-02-direction-1-user-screens]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:44:09+0530
branch: 
created: 2026-12-23
review_round: 2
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
- Round 1: FAIL (1 High, 5 Medium, 3 Low), reviewer-design, 2026-12-23, pinned a4535e6
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | b17-admin-costs.html; b15-admin-book.html | no way to reach a chosen book's costs: B17 shows one fixed book with no list, picker or search; B15 has no link to the book's costs (AC3 "every ... cost", f11 AC16) |
  | 2 | Medium | b06, b08, b15, b09, b05 | sample figures disagree: B06 phone receipt vs B14 owner and dates; B08 chapter window open vs "cannot be fixed"; B15 return and refund dates vs B16 and Version 3; B09 credits returned but balance unchanged; B05 pack and plan success in one frame |
  | 3 | Medium | b15; b08 | no control to choose the version to fix or the rewrite/check to pay back (f11 Data in, AC26; f10 Data in) |
  | 4 | Medium | b15 | f11 AC14: no book status, no control to open a version, file chips do not read as downloads |
  | 5 | Medium | b20 | only one of the 27 wordings can be opened for editing (f11 AC28) |
  | 6 | Medium | b20 state 2 | "Save the wording" enabled while saving |
  | 7 | Low | b09 view 7 | claims delayed and refund SMS, draws only "fixed" |
  | 8 | Low | b11 Empty | Prices and Wording tiles "None" beside text saying they exist |
  | 9 | Low | INDEX.md:171 | "5 admin accounts" where B14 draws 5 users and f11 A1 allows one admin |
  184 actions present; tokens clean; digits 0-9; line counts exact; a different idea from directions 2 and 3.
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | B17: every state has a book chooser; Success lists all 11 books (as B14) with owner, title, type, tier, total cost and "Open costs", the open book marked "Showing"; Empty and In progress use the same book at two moments. B15: every book view links "See this book's costs" to B17. F11.16 tagged on both. acts.py 184/184; tokens clean |

Medium and Low findings: card `p3-05-direction-1-money-admin-screens.m1-round-1-mediums`.

- Round 2: PASS (0 Critical, 0 High, 2 Medium), reviewer-design, 2026-12-23, pinned 50483a8
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | b17-admin-costs.html state 1 vs 3 | the same book's Empty frame says nothing spent, In progress lists a free-preview cost that precedes acceptance (f11 AC16) |
  | 2 | Medium | b17 state 6 vs 7 | the chooser's "every book of every user" omits the admin's own book (f11 AC19) |
  Round-1 High fixed on the render: B17 chooser in every drawn state, Success lists all 11 books; B15 links each book's costs. 184 actions; AC3 met clause by clause; tokens clean; line counts exact.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the action checklist moved to `design/screens-actions.md`; added to Files to load. Draw f02 AC29's order record wherever the user sees one book, being made, delivered or refunded (`p3-01-screen-inventory.m2-order-record-and-swap-notice` corrects the list itself).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. 20 Part B files; acts.py finds all 184 actions (exit 0, re-run by the orchestrator). Author's choices: prices by page range, packs 20/60/150, plan 40 credits for ₹799 / $10, bank time from f03 AC15 without the provider's name, B11 counts, B17 running-cost view; admin drawn in English except B20 Urdu.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; the author fixed the High findings; Medium and Low filed as `p3-05-direction-1-money-admin-screens.m1-round-1-mediums`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings added to `.m1-round-1-mediums` as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
