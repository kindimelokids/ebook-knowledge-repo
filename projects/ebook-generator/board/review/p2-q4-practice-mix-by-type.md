---
id: p2-q4-practice-mix-by-type
title: "A book's practice follows its type, curriculum and length: the right question formats, worked solutions, no empty forms"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: review
modules: [projects/ebook-generator/specs/features/feature-05-book-types.md, projects/ebook-generator/specs/features/known-issues-f05.md, projects/ebook-generator/specs/features/feature-05-practice.md, projects/ebook-generator/specs/INDEX.md]
depends_on: [p2-q3-curriculum-and-region]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:32:36+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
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

- [x] AC1 — feature-05 AC19 is rewritten with the owner's answers 1 and 2, as testable counts and formats per type.
- [x] AC2 — Worked examples per owner answer 3 are an AC, with their parts named so `p2-q2`'s solver can check them.
- [x] AC3 — The worksheet per owner answer 4; every practice item has its answer in the key (feature-05 AC20 kept).
- [x] AC4 — Layout text printed in every chapter regardless of content (the repeated tip box, the self-check prompt) is
  listed and each kept or dropped by the owner (I9).
- [x] AC5 — feature-05's other book types are stated as unchanged, or changed with the owner's answer.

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

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-31, 6 items fixed (AC34 pointed at the
  wrong AC; A8's 2-mark items re-read in the paper; AC36's "AC34's rule" ambiguous; AC37's worksheet place; unitless
  answers; a list with no QnA format; SPEC F2, feature-02 AC6, feature-07 and GLOSSARY added to the changes table).

| AC | Evidence | Met |
|---|---|---|
| AC1 | feature-05 AC19 rewritten → feature-05-practice AC32 (counts, s = floor(N / c), floors and ceilings), AC33 to AC35 (CBSE formats with marks, numericals); D13, D14 | yes |
| AC2 | feature-05-practice AC36: Given, Formula, Substitution, Answer, Check, named for feature-04-book-wide AC34's solver; D15 | yes |
| AC3 | AC37 (worksheet only where something to fill in or draw, no name/date fields), AC38 and feature-05 AC20 (every item's answer in the key); D16 | yes |
| AC4 | AC39, AC40: L1 to L8 from `ebook-app/demo/src/html.js` (app `dc41b31`), each kept or dropped; D17 | yes |
| AC5 | D18: case and how-to take D13, D15, D16; picture book keeps D4's numbers once per book, D16 applies; feature-05 D4 row marked superseded | yes |

What changed: `specs/features/feature-05-book-types.md` 298 → 299 lines (INDEX, AC1, AC18, AC19, AC20, D4, traces);
`specs/features/feature-05-practice.md` new, 217 lines (AC32 to AC41, D13 to D18, A8 to A10); `known-issues-f05.md`
174 → 191 (changes other files need: feature-04 AC8, AC9, book-wide AC34, feature-02 AC6, AC41, feature-03, feature-07,
SPEC F2, GLOSSARY); `specs/INDEX.md` (row 05b). Owner questions 1 to 4 not asked: the owner delegated every open question
to the recommended option (coordinator, 2026-12-31), recorded "owner-delegated 2026-12-31: recommended option".

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. Depends on
  `p2-q3` for the curriculum it names. Milestone `side` until the owner places it.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926 (spec-writer, Opus 5.5 high): spec written; Q1-Q4 and AC4-AC5 taken as
  recommended options, owner-delegated 2026-12-31 (D13-D18). Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). spec written: feature-05-practice.md AC32-AC41, D13-D18 owner-delegated 2026-12-31; feature-05 AC19/AC20 rewritten
