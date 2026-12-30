---
id: p5-author-name-on-the-book
title: "Plan whose name is on the book: an author name from the order to cover.author"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/specs/features/feature-02-order.md, projects/ebook-generator/specs/features/feature-05-book-types.md, projects/ebook-generator/specs/INDEX.md, projects/ebook-generator/board/HANDOFF.md, projects/ebook-generator/board/todo/p6-f02-18-author-name-on-the-form.md, projects/ebook-generator/board/todo/p6-f02-17-local-order-makes-the-book.md, projects/ebook-generator/board/todo/p6-f03-17-one-attempt-in-the-worker.md, projects/ebook-generator/board/todo/p6-f03-08-attempt-policy-tests.m1-gathered.md, projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md, projects/ebook-generator/board/todo/p6-f02-12-order-record.md, projects/ebook-generator/board/todo/p6-f01-02-google-sign-in.md, projects/ebook-generator/board/todo/p6-f01-06-sign-in-screens.md, projects/ebook-generator/board/todo/p6-f08-12-download-the-pdf-locally.m1-gathered.md, projects/ebook-generator/board/todo/p6-f02-16-form-refuses-what-a-cannot-make.m1-gathered.md]
depends_on: []
milestone: A
repo: knowledge-repo
severity: Medium
source: review of p6-f03-10-attempt-makes-book round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-30T07:10:11+0530
branch: 
review_round: 1
review_lines: 1
---

# p5-author-name-on-the-book — Whose name is on the book

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Plan](#plan) — where each piece goes
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Gathered: finding 6 (Medium) of `p6-f03-10-attempt-makes-book` round 1 (FAIL, 2026-12-30, a fresh `reviewer-code`, Opus 5.5
at `high`), verbatim below; the verdict is on that card's `## Review`. Milestone A, beside the path: A's book is made with an
empty `cover.author` until this lands. **Recommended option, recorded as owner-delegated (coordinator, 2026-12-30):** the order
form gets an "Author name" field, defaulting to the account's name; `orders` passes it in `jobSpec` (`author`), and
`generation` puts it in `cover.author`. This card decides which existing A cards carry it, and writes their criteria.

## Acceptance criteria

- [x] AC1 — Finding 6 (Medium), verbatim, below. Done when the plan states whose name is on the book (the recommended option
  above, or the owner's answer if one is given), and the spec edit it needs is made or routed (feature-05 AC5, AC6, D8; the
  order form's fields in feature-02).
- [x] AC2 — Done when each existing milestone-A card that carries it (the order form, `orders`' `jobSpec`, `generation`'s
  `cover.author`, the account's name if `accounts` holds none) has a criterion for it, or a new card is seeded, with
  `depends_on` that keeps A's path free of cycles, and the map's `generation` `jobSpec` shape is routed to the map-sync owner.
- [x] AC3 — Done when the choice is in `board/HANDOFF.md` §Decisions as owner-delegated, for the owner's bulk review.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Medium | src/modules/generation/attempt.ts:38 (deviation 4) | `cover.author` is `''`. No module holds the author's name and `jobSpec` has none, so this card cannot fix it. Feature-05 AC5, AC6 and D8 require the name on the cover, title page, copyright page (as holder) and back cover. I found no card that brings it back. | The owner's milestone-A PDF has blank author lines and a copyright line reading "© 2027" with no holder. Needs a planner card: whose name it is, and `orders` passing it in `jobSpec`. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `projects/ebook-generator/plans/milestones.md` §A | which cards are on A and A's path |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` AC5, AC6, D8 | where the name appears |
| `projects/ebook-generator/specs/features/feature-02-order.md` §the order form | where it is asked for |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface (`jobSpec`) | the shape that carries it |
| `projects/ebook-generator/architecture/module-map.md` rows `orders`, `accounts`, `generation` | who may hold and pass it |

## Plan

Whose name: the recommended option, owner-delegated 2026-12-30 (feature-02 D4; HANDOFF §Decisions). Where each piece goes:

| Piece | Card (milestone) | Criterion | Module |
|---|---|---|---|
| the form's "Author name": kept with the draft, refused blank, starts empty in A | `p6-f02-18-author-name-on-the-form` (A, new, beside step 4) | AC1-AC4 | `orders`, `src/app/new`, `languages` |
| `orders` passes it as `jobSpec.author` (local accept) | `p6-f02-17` (A, step 5) | AC1 | `orders` |
| `start` requires it; the attempt sets `cover.author` | `p6-f03-17` (A, step 4) | AC1 | `generation` |
| the paid accept passes it; the record shows it | `p6-f02-11`, `p6-f02-12` (C) | AC2, AC1 | `orders` |
| the account's name (`profile.name`, Google's) and the form's default | `p6-f01-02`, `p6-f01-06` (C) | AC5, AC3 | `accounts`, `orders` |
| the C suite's `jobSpec` | `p6-f03-08…m1-gathered` (C) | AC3 | `tests/f03-generation` |

Why not `p6-f03-10` (review) or `-17b`: 10 is in review and could not carry it (finding 6); `f02-17` depends on 17, not
17b, so the `jobSpec` type must change on 17. Why a new card for the form: `f02-17` already has 5 ACs and is A's last
step; `f02-18` runs beside step 4, so A stays 5 steps. Edges: `f02-17` → `f02-18`; `f02-16…m1`, `f08-12…m1` →
`f02-17`. Spec edits made: feature-02 AC1, AC3, Data in, AC29, D4; feature-05 AC4; the f03 plan's `jobSpec`. Map rows
routed to `known-issues-plans.md` §9 rows 7-9 (the map-sync owner). Left open: the cover-fit cap (feature-07 Q7, not carded).

## Out of scope

- App code. The cards this plan cuts or edits do it.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-30, 2 items fixed (a test file named that
  does not exist in `p6-f03-08…m1` AC3; two side cards on `f02-18`'s modules not behind A, found by the collision script).

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: seeded by the implementer of `p6-f03-10-attempt-makes-book` after its round 1
  (FAIL), finding 6 verbatim, by coordinator decision of 2026-12-30. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, Opus 5.5 at `high`): claimed and done. Seeded `p6-f02-18`;
  criteria on `p6-f02-17`, `p6-f03-17` (A) and five C cards; spec edits feature-02 (D4), feature-05 AC4, f03 plan `jobSpec`;
  map rows routed (`known-issues-plans.md` §9 rows 7-9); `milestones.md`, INDEX counts and HANDOFF §Decisions updated.
  `known-issues-rule.sh` and the cleanup INDEX drift check pass. Seen, not fixed (outside this card): side cards
  `p6-f03-17a…m1` and `p6-f03-17c…m1` hold `src/worker` and do not wait behind `p6-f03-17`, A's step 4.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). planning done; pre-flight and plan on the card
