---
id: p2-q3-curriculum-and-region
title: "An order can name a curriculum and a region; the book covers that syllabus, nothing outside it, in that region's conventions"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: in-progress
modules: [projects/ebook-generator/specs/features/feature-02-order.md, projects/ebook-generator/specs/features/feature-03-generation.md, projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/specs/features/known-issues-f02.md, projects/ebook-generator/specs/features/known-issues-f03.md, projects/ebook-generator/specs/features/known-issues-f04.md, projects/ebook-generator/specs/SPEC.md]
depends_on: [p2-q2-book-wide-checks]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-30T23:44:32+0530
branch: 
created: 2026-12-30
---

# p2-q3-curriculum-and-region — Curriculum and region on the order

## INDEX
1. [Goal](#goal)
2. [Owner questions](#owner-questions)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

The order carries a topic and a reader level, so a "Class 10 physics" book guessed its topics: it missed Snell's law,
atmospheric refraction and earthing, spent a chapter on topics the CBSE board exam excludes, and used UK mains values
(`prototypes/book-quality-review/README.md` I3-I5). After this card the spec lets an order name a curriculum and a region,
the outline is built from that syllabus's topic list, and a coverage check fails a book that leaves a topic out or teaches
one outside it. **This is new scope (SPEC change): every choice is the owner's.**

## Owner questions

Ask with `AskUserQuestion`; never guess. Recommended options first.

1. **Is a curriculum on the order?** (a) optional, offered for Course books (recommended); (b) required for Course
   books; (c) not in v1 (the card then records that and ends).
2. **Which curricula at first?** (a) CBSE classes 9-12 by subject (recommended: matches the first market); (b) CBSE and
   state boards; (c) any, typed by the user.
3. **Where do syllabus topic lists come from?** (a) kept by the admin, one list per curriculum, with the official source
   URL and its year (recommended: no guessing at generation); (b) extracted by AI from an official URL at order time.
4. **Region:** (a) from the account's country, India by default, used for units, mains values, currency and examples
   (recommended); (b) chosen on the order; (c) none.
5. **A topic in the list the book's pages cannot hold:** (a) the form says before paying how many pages the syllabus needs
   (recommended); (b) cover it more thinly.

## Acceptance criteria

- [ ] AC1 — SPEC.md and feature-02 carry the owner's answers 1, 2 and 4 as order fields, defaults and refusals, with
  testable ACs.
- [ ] AC2 — feature-03: given an order with a curriculum, the outline maps every syllabus topic to a section, and lists
  none outside it except what the list marks optional.
- [ ] AC3 — feature-04: a coverage check fails the outline (before writing) and the book (after) for a missing topic or
  one outside the list, naming it (I3, I4).
- [ ] AC4 — Owner answer 3 is specified: who keeps the lists, the source URL and year each carries, and what happens when
  the list is older than the curriculum's current year.
- [ ] AC5 — The region reaches the writer and the judge; a value from another region (e.g. 230 V for India) is a judge
  entry under `p2-q1`'s list (I5).
- [ ] AC6 — Owner answer 5 is an AC in feature-02.
- [ ] AC7 — The decisions go to HANDOFF §Decisions as one dated line each.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/standards/definition-of-done.md` §Which gate applies | the gate |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` | the evidence |
| `projects/ebook-generator/specs/SPEC.md` §INDEX, then the order and scope sections it points to | scope change |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria | order fields |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (outline) | AC2 |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B, §C | AC3, AC5 |
| `projects/ebook-generator/specs/features/known-issues-f02.md`, `-f03.md`, `-f04.md` | by the rule |
| `KICKOFF.md` §3 and `board/HANDOFF.md` §Decisions made since KICKOFF | never re-ask |

## Out of scope

- Question formats per curriculum → `p2-q4-practice-mix-by-type`. Admin screens for the lists → the planner, after review.
- Hindi and other languages: feature-12's rules apply unchanged.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. Depends on
  `p2-q2` because both edit feature-03 and -04. Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
