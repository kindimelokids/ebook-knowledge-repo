---
id: p4-book-schema-practice-fields
title: "Book schema: practice counts per book, exam formats with marks, worked examples, worksheet answers"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: todo
modules: [projects/ebook-generator/architecture/book-schema.md, projects/ebook-generator/architecture/book-schema.json]
depends_on: [p2-q4-practice-mix-by-type.f1-book-schema-practice]
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-31
---

# p4-book-schema-practice-fields — Book schema: practice counts per book, exam formats with marks, worked examples, worksheet answers

## INDEX
1. [Goal](#goal) — what the bump must make storable
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Bump the book schema so that a version can hold the practice feature-05-practice.md (AC32 to AC41) asks for, as its
§Changes other files need's book-schema row names it. Today `Extras.mcqs` is fixed at 5 and `.qna` at 3
(book-schema.json:379-382), and there is no field for the exam formats or their marks, a case-based passage, a worked
example's five parts, AC37's matching and graph tasks, a worksheet task's answer, or a curriculum book's exam formats.
After this card the `book-model` planning card can copy one reviewed schema into the app.

## Acceptance criteria

- [ ] AC1 — Given book-schema.json after the bump, when it is read, then `Extras.mcqs` and `.qna` carry no fixed
      `minItems`/`maxItems` of 5 and 3 (the per-book counts of AC32 to AC34 are the validator's, feature-04 AC8), while
      3 tips, 4 checklist statements and 1 worksheet a chapter stay fixed (AC32, AC37); book-schema.md's fixed-counts
      list and field trace say the same.
- [ ] AC2 — The schema has one item kind per exam format (MCQ, assertion-reason, short answer, numerical, case-based,
      long answer), each carrying its marks; a case-based item its passage and 2 to 4 questions, each with an answer; a
      numerical its model answer in AC36's five parts; and a sample book in `examples` that validates with one of each.
- [ ] AC3 — A course section and a how-to step can hold a worked example with its five labelled parts (Given, Formula,
      Substitution, Answer, Check, AC36); a worksheet task can be each of AC37's five kinds and carries its answer (AC38);
      a version records whether it is a curriculum book and, if so, its exam formats and their marks (AC33, AC41).
- [ ] AC4 — book-schema.md §Versioning records the new version and decides minor or major with its reason (the fixed
      counts are among what a 1.x consumer may rely on today), and, if major, what `book-model`'s upgrade of older
      documents must do; every other sample still validates; book-schema.md stays at or under 300 lines with its INDEX.
- [ ] AC5 — *Error path:* the samples include a document the new schema refuses (an exam-format item with no marks, or
      a worked example missing a part), checked with the validator the schema names.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/specs/features/feature-05-practice.md` §Acceptance criteria (AC32 to AC38), §Changes other files need (the book-schema and `book-model` rows) | what must be storable |
| `projects/ebook-generator/architecture/book-schema.md` | fixed counts, field trace, §Versioning |
| `projects/ebook-generator/architecture/book-schema.json` (lines 1 to 936, the schema; samples after) | the defs to change |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p2-q4-practice-mix-by-type, bullets 10 and 11 | what follows in `book-model`, `writer`, `layout`, `render` |

## Out of scope

- The app's copy in `ebook-app/src/modules/book-model/` and any upgrade code → the `book-model` planning card
  (known-issues-f05 bullet 10).
- `writer`, `layout`, `render` changes → known-issues-f05 bullet 11's planning cards.
- The per-book counts' rule itself (feature-04 AC8, a `validator` card).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: created by the spec-writer of
  `p2-q4-practice-mix-by-type.f1-book-schema-practice` (its §Changes other files need's book-schema row).
