---
id: p3-01-screen-inventory
title: "List every screen, user action and state the app needs"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: review
modules: [projects/ebook-generator/design/INDEX.md, projects/ebook-generator/design/screens.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T15:43:00+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-01-screen-inventory — List every screen, user action and state the app needs

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Before any direction is drawn, one list says which screens the app has, which user action of the signed-off spec each screen carries, and which states each screen shows. Every direction card then covers the same list, and the reviewer walks it. This is a documentation card: it draws nothing.

## Acceptance criteria

- [x] AC1 — `design/screens.md` lists every user action SPEC.md F1–F12 and the twelve feature files require, each with its source (flow and criterion id) and the one screen that carries it; no action is left without a screen.
- [x] AC2 — Each screen names its six states (empty, loading, in-progress, recoverable error, fatal error, success) and what the spec says each shows or what triggers it; a state that cannot occur on a screen says "not applicable" with the reason.
- [x] AC3 — The screens are split into Part A (F1–F8 and F12: account, order, progress, library, editor, languages) and Part B (F9–F11: payments, fixes and refunds, admin), the split the direction cards use. Each screen notes what changes in Urdu (right to left, mirrored) and with a phone-only account.
- [x] AC4 — `design/INDEX.md` opens with a priority-sorted INDEX and names `screens.md`, `app/` and `book-themes/`; every document is within 300 lines (split `screens.md` into Part A and Part B files if needed, and list both).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role (Method step 1: the action checklist) |
| `factory/agents/reviewer-design.md` | the checklist this card is graded against |
| `projects/ebook-generator/specs/SPEC.md` | flows F1–F12, roles |
| `projects/ebook-generator/specs/GLOSSARY.md` | exact meaning of terms |
| `projects/ebook-generator/specs/features/` | every feature file's acceptance criteria: the actions and their error paths |

## Out of scope

- Drawing any screen → `p3-02` to `p3-07`.
- Book page design → `p3-08` to `p3-12`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 8 items fixed (action and screen lists
      out of step; an action on two screens; billing country on two screens; two false absence claims; a wrong count;
      admin variants of A16/A17; a missing source; a missing action id).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review.
  - `design/INDEX.md` (60 lines), `screens.md` (298), `screens-part-a.md` (205) and `screens-part-b.md` (216).
  - 38 screens: A01–A18 cover F1–F8 and F12; B01–B20 cover F9–F11.
  - 175 actions, each with its source and one screen.
  - 228 states: 159 specified, 69 "not applicable" with reasons.
  - The author's choices, not the owner's:
    - The screen boundaries: the order form is A07–A09, the editor is A14–A17, and the admin side is 11 screens.
    - Sign out is added as F1.23. The spec implies it (f01 AC23, f07 AC5) but has no criterion for it.
    - Phone-only receipts go by SMS, under SPEC's rule that a phone-only account gets by SMS what others get by email.
    - Email and SMS wording is a message catalogue inside A18.
  - `tokens.md` joins INDEX when a direction card writes it.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). inventory written; round 1 next
