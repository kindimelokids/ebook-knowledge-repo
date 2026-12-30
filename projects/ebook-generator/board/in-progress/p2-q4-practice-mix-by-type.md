---
id: p2-q4-practice-mix-by-type
title: "A book's practice follows its type, curriculum and length: the right question formats, worked solutions, no empty forms"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: in-progress
modules: [projects/ebook-generator/specs/features/feature-05-book-types.md, projects/ebook-generator/specs/features/known-issues-f05.md, projects/ebook-generator/specs/features/feature-05-practice.md, projects/ebook-generator/specs/INDEX.md]
depends_on: [p2-q3-curriculum-and-region]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:32:36+0530
branch: 
created: 2026-12-30
---

# p2-q4-practice-mix-by-type — Practice that fits the book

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

feature-05 AC19 (D4) fixes every chapter's extras at 3 tips, 1 worksheet, 5 MCQs, 3 QnA and 4 checklist lines. A
physics book so made had no numericals, assertion-reason, case-based or long-answer items, worksheets with no answers,
and about a third of its pages in empty forms and a repeated tip box (`prototypes/book-quality-review/README.md` I7, I9).
After this card the spec sets the practice by type, curriculum and pages, and drops what does not serve the reader.
**D4 is an owner decision: changing it is the owner's call.**

## Owner questions

Ask with `AskUserQuestion`; never guess. Recommended options first.

1. **Counts:** (a) scale with pages, with a floor and ceiling per chapter (recommended); (b) keep D4's fixed counts.
2. **Formats for a Course book with a curriculum:** (a) the formats that curriculum's exam uses, with marks (for CBSE:
   MCQ, assertion-reason, short, long, case-based, numerical) (recommended); (b) MCQ and QnA only, as now.
3. **Worked examples:** (a) required in each section that teaches a formula, set out as given, formula, substitution,
   answer, check (recommended); (b) optional.
4. **Worksheet:** (a) only where the chapter has something to fill or draw, and with answers in the key; no name/date
   fields (recommended); (b) as now.

## Acceptance criteria

- [ ] AC1 — feature-05 AC19 is rewritten with the owner's answers 1 and 2, as testable counts and formats per type.
- [ ] AC2 — Worked examples per owner answer 3 are an AC, with their parts named so `p2-q2`'s solver can check them.
- [ ] AC3 — The worksheet per owner answer 4; every practice item has its answer in the key (feature-05 AC20 kept).
- [ ] AC4 — Layout text printed in every chapter regardless of content (the repeated tip box, the self-check prompt) is
  listed and each kept or dropped by the owner (I9).
- [ ] AC5 — feature-05's other book types are stated as unchanged, or changed with the owner's answer.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/standards/definition-of-done.md` §Which gate applies | the gate |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` | the evidence |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §Acceptance criteria (AC17-AC20) | what changes |
| `projects/ebook-generator/specs/features/known-issues-f05.md` | by the rule |
| `board/HANDOFF.md` §Decisions made since KICKOFF | D4's history; never re-ask a settled point |

## Out of scope

- Layout code and the course template → the planner, after review (`layout` module).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. Depends on
  `p2-q3` for the curriculum it names. Milestone `side` until the owner places it.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
