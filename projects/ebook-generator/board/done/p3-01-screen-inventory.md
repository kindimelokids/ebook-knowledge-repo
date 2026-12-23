---
id: p3-01-screen-inventory
title: "List every screen, user action and state the app needs"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/INDEX.md, projects/ebook-generator/design/screens.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T15:43:00+0530
branch: 
created: 2026-12-23
review_round: 2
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
- Round 1: FAIL (2 High, 10 Medium, 2 Low), reviewer-design, 2026-12-23, pinned 354033d
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | screens.md:282; screens-part-b.md:119, :149, :159 | no admin list of every book (SPEC F11 step 2, f11 AC4, f11 Data out); only B15 (one book) and F11.11 "Open a book", so refund, credit return and admin fix cannot be reached |
  | 2 | High | screens.md:217; screens-part-b.md:189 | f08 AC23's admin list of versions and formats whose remade file is not ready at 30 minutes has no screen or action |
  | 3 | Medium | screens-part-a.md:47 | A03 lacks f01 AC6 (sign-in before the verification link is opened) |
  | 4 | Medium | screens.md:89, :99 | no language picker on the sign-in screen (f01 AC2) |
  | 5 | Medium | screens.md:136 | F2.16 (f02 AC29, an accepted order's record) placed on A08, before acceptance; no screen shows it |
  | 6 | Medium | screens-part-a.md:137-138 | A12's "not available yet" filed as recoverable, f08's table says fatal |
  | 7 | Medium | screens-part-a.md:188 | A17 calls a report with problems a fatal error; f07 AC32 says it has not failed |
  | 8 | Medium | screens-part-a.md:202-205; screens.md:203 | A18 lacks the paid-swap done/credits notice (f07 AC37) and the all-images-remade notice (f06 AC36, f10 AC13a) |
  | 9 | Medium | screens-part-a.md:167, :169 | A15 lacks the upload rights tick (f06 AC30, AC10) |
  | 10 | Medium | screens-part-b.md:52-55 | B04 "undo cancel" lacks re-registration with extra authentication (f09 AC18) |
  | 11 | Medium | screens-part-b.md:105 | B09 lacks a fix's warnings for parts it may not change (f10 AC13, AC33) |
  | 12 | Medium | screens-part-b.md:122, :182 | B11 counts and B17 live costs are not in the spec but cited to it |
  | 13 | Low | screens-part-a.md:197 | "too few credits" cited to f09 AC23 (a paused plan) |
  | 14 | Low | design/INDEX.md:44 | who ticks actions whose flow is in one part and screen in the other is unclear |
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | F11.21 "List every book of every user, search it, and open one (B15)" on B14 (SPEC F11 step 2; f11 AC4, Data out); B14's empty and success states show the book list |
| 2 (High) | F8.13 "Admin: see each version and format whose remade file was not ready at 30 minutes" on B18 (f08 AC23); B18's empty and in-progress states carry the file list |

Counts are now 177 actions; screens.md is 300 lines and screens-part-b.md 220. Findings 3 to 14 are card
`p3-01-screen-inventory.m1-round-1-gaps`, which the three Part A direction cards now wait for.

- Round 2: PASS (0 Critical, 0 High, 1 Medium, 1 Low), reviewer-design, 2026-12-23, pinned 8b6b12e
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | screens.md:293; screens-part-b.md:150 | F11.21 says "search" the book list; no source requires a book search (f11 AC13 searches accounts only) |
  | 2 | Low | screens.md:71; screens-part-b.md:9 | B14 now holds the book list but is still registered as "Admin users"; B11's "books" link names no screen |
  Round-1 findings 1 and 2 fixed; no other required action without a screen; 177 actions, 228 states, line counts exact.
  ```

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
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing findings 1 and 2
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; fixed findings 1 and 2; filed `.m1-round-1-gaps` for findings 3 to 14.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; its two findings go to `.m1-round-1-gaps` (AC5).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
