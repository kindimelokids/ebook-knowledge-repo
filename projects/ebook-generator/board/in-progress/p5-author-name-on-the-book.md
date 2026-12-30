---
id: p5-author-name-on-the-book
title: "Plan whose name is on the book: an author name from the order to cover.author"
phase: 5
agent: planner
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/plans/milestones.md]
depends_on: []
milestone: A
repo: knowledge-repo
severity: Medium
source: review of p6-f03-10-attempt-makes-book round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-30T07:10:11+0530
branch: 
---

# p5-author-name-on-the-book — Whose name is on the book

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: finding 6 (Medium) of `p6-f03-10-attempt-makes-book` round 1 (FAIL, 2026-12-30, a fresh `reviewer-code`, Opus 5.5
at `high`), verbatim below; the verdict is on that card's `## Review`. Milestone A, beside the path: A's book is made with an
empty `cover.author` until this lands. **Recommended option, recorded as owner-delegated (coordinator, 2026-12-30):** the order
form gets an "Author name" field, defaulting to the account's name; `orders` passes it in `jobSpec` (`author`), and
`generation` puts it in `cover.author`. This card decides which existing A cards carry it, and writes their criteria.

## Acceptance criteria

- [ ] AC1 — Finding 6 (Medium), verbatim, below. Done when the plan states whose name is on the book (the recommended option
  above, or the owner's answer if one is given), and the spec edit it needs is made or routed (feature-05 AC5, AC6, D8; the
  order form's fields in feature-02).
- [ ] AC2 — Done when each existing milestone-A card that carries it (the order form, `orders`' `jobSpec`, `generation`'s
  `cover.author`, the account's name if `accounts` holds none) has a criterion for it, or a new card is seeded, with
  `depends_on` that keeps A's path free of cycles, and the map's `generation` `jobSpec` shape is routed to the map-sync owner.
- [ ] AC3 — Done when the choice is in `board/HANDOFF.md` §Decisions as owner-delegated, for the owner's bulk review.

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

## Out of scope

- App code. The cards this plan cuts or edits do it.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: seeded by the implementer of `p6-f03-10-attempt-makes-book` after its round 1
  (FAIL), finding 6 verbatim, by coordinator decision of 2026-12-30. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: claimed.
