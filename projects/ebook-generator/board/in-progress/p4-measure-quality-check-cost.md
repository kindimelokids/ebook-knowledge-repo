---
id: p4-measure-quality-check-cost
title: "Measure what the stricter judge, book-wide checks and coverage check add to a book's cost and time, per tier"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/prototypes/quality-check-cost, projects/ebook-generator/architecture/cost-model.md]
depends_on: [p2-q1-judge-lists-every-error, p2-q2-book-wide-checks, p2-q3-curriculum-and-region]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:32:48+0530
branch: 
created: 2026-12-30
---

# p4-measure-quality-check-cost — What the new checks cost

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p2-q1` to `p2-q3` add AI calls to every book: an error-listing judge (maybe on a second provider), a contradiction check,
an outline check, a solver and a coverage check. Planning prices are Basic ₹23 and Premium ₹122 (HANDOFF, G5). After this
card the cost model says, measured on real books, what those checks add in tokens, ₹ and minutes per tier, how many
rewrites they cause, and how many of the review's issues they catch.

## Acceptance criteria

- [ ] AC1 — On at least 3 Course books (24, 60, 120 pages; one is the Class 10 physics topic of
  `prototypes/book-quality-review/README.md`), each check as specified is run; the README gives tokens in and out, ₹ at the
  provider's listed price (source URL and date), seconds, and rewrites caused, per check and per book.
- [ ] AC2 — On the physics book, it states which of I1-I12 each check caught and which none caught.
- [ ] AC3 — `architecture/cost-model.md` gains the measured rows; whether Basic and Premium still meet their price is stated
  with the numbers; a check that breaks a tier's price is flagged for the owner, not dropped.
- [ ] AC4 — Total spend for the card is stated before it starts and is within the provider balance (DeepSeek $0.43 on
  2026-12-29: ask the owner if more is needed).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` | the issues to score against |
| `projects/ebook-generator/prototypes/ai-cost/README.md` §INDEX, then its method section | how book cost was measured |
| `projects/ebook-generator/architecture/cost-model.md` | what changes |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §C, and the sections `p2-q2`, `p2-q3` added | what to run |

## Out of scope

- Building the checks in the app → planner cards after `p2-q1` to `p2-q3`. A throwaway prototype is enough here.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. Milestone
  `side` until the owner places it.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
