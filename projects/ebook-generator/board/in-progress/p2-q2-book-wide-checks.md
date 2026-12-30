---
id: p2-q2-book-wide-checks
title: "A book is checked as a whole: one set of conventions, no contradictions, no topic taught twice, every promise kept, every answer key solved independently"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: in-progress
modules: [projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/specs/features/feature-03-generation.md, projects/ebook-generator/specs/features/known-issues-f04.md, projects/ebook-generator/specs/features/known-issues-f03.md]
depends_on: [p2-q1-judge-lists-every-error]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-30T22:50:30+0530
branch: 
created: 2026-12-30
---

# p2-q2-book-wide-checks — A book is checked as a whole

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

Every check today sees one chapter. A demo book said "negative" on p54 where its own p9 rightly said "positive"
(`prototypes/book-quality-review/README.md` I1), taught two topics twice (I8), promised worked problems it never gave
(I6), and had answer keys nobody solved (I10). After this card the spec has the book's conventions fixed once and given to
every chapter, and four checks over the whole book, each failing a named part that AC18 rewrites.

## Owner questions

Ask with `AskUserQuestion`; never guess. Recommended options first.

1. **Solver:** (a) a separate AI call answers every MCQ and numerical without the key; a mismatch fails the item; numbers
   are also recomputed in code where the item gives a formula (recommended); (b) AI call only; (c) none.
2. **When does the outline check run?** (a) before any chapter is written, so an overlap costs one outline rewrite
   (recommended); (b) after the book is written.

## Acceptance criteria

- [ ] AC1 — feature-03: given a book's outline, the writer records its conventions (sign rules, symbols, units, constants,
  formulas) once, and every chapter's writing and judging is given them.
- [ ] AC2 — feature-04: given a written book, a contradiction check compares every chapter with the conventions and with
  each other; a contradiction fails the later part, naming both places (I1).
- [ ] AC3 — feature-04: given an outline, two sections that teach the same thing fail the outline (I8), at the time owner
  question 2 settles.
- [ ] AC4 — feature-04: a heading or sentence that promises content (an example, practice, a table) the part does not
  hold fails that part (I6).
- [ ] AC5 — feature-04: the solver as owner question 1 settles; a key that does not match fails its item (I10).
- [ ] AC6 — feature-04: repetition across chapters (the same sentence or box in several chapters) is reported, and which of
  it is the layout's own text (not the writer's) is stated, so `p2-q4` can remove it.
- [ ] AC7 — Each new check names what it costs in AI calls per book, for `p4-measure-quality-check-cost` to measure.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/standards/definition-of-done.md` §Which gate applies | the gate |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` | the evidence |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B, §C, §D | what changes |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (outline and chapter writing) | AC1 |
| `projects/ebook-generator/specs/features/known-issues-f04.md`, `known-issues-f03.md` | by the rule |

## Out of scope

- The curriculum and the coverage check → `p2-q3-curriculum-and-region`.
- Code → the planner, after review.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. Depends on
  `p2-q1` because both edit feature-04. Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
