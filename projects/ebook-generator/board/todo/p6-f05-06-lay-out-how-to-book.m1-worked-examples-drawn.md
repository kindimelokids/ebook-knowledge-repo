---
id: p6-f05-06-lay-out-how-to-book.m1-worked-examples-drawn
title: "Worked examples drawn, for every type that carries them (Course and how-to)"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render]
depends_on: [p6-f05-06-lay-out-how-to-book]
milestone: C
repo: ebook-app
severity: Medium
source: review of p6-f05-06-lay-out-how-to-book round 1, 2026-12-31 (finding 2)
claimed_by: 
claimed_at: 
branch: card/p6-f05-06-lay-out-how-to-book.m1-worked-examples-drawn
created: 2026-12-31
---

# p6-f05-06-lay-out-how-to-book.m1-worked-examples-drawn — Worked examples drawn, for every type that carries them (Course and how-to)

## INDEX
1. [Goal](#goal)
2. [The finding](#the-finding)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Gathered: Medium 2 of `p6-f05-06-lay-out-how-to-book` round 1. Schema 2.0 carries worked examples on a Course section and a how-to step, and the validator requires them where a formula is taught (feature-05-practice AC36), but no template lays them out and `render` draws none. This card draws them for every type that carries them.

## The finding

Verbatim, from `p6-f05-06-lay-out-how-to-book` round 1 (its §Review):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | ebook-app/src/modules/layout/templates/how-to.ts:82-91 | Schema 2.0 `HowToBody` steps carry `workedExamples`. The validator requires them on a step that teaches a formula (feature-05-practice AC36). The template drops them without a word: this is deviation 2. No card draws worked examples for any type; the Course book drops them too. AC36 is not in this card's criteria or Files to load. | A how-to with a formula step that passes validation prints without its "Worked example". |

## Acceptance criteria

- [ ] AC1 — Given a Course chapter and a how-to step whose content carries `workedExamples`, when the book is composed and rendered, then each worked example is drawn after the text it belongs to, in AC36's parts and order (feature-05-practice AC36), in the type's theme styles and the book's language, with a test of the `RenderInput` and a real-Typst test that fail on the code as it is.
- [ ] AC2 — Given content with no worked examples, then the pages are unchanged (`render.test.ts`'s recorded PDFs and the how-to sample's 25 pages still hold).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f05-06-lay-out-how-to-book.md` §Review | the round 1 verdict |
| `projects/ebook-generator/specs/features/feature-05-practice.md` §AC36 | what a worked example is and how it is set out |
| `ebook-app/src/modules/layout/templates/course.ts`, `ebook-app/src/modules/layout/templates/how-to.ts`, `ebook-app/src/modules/render/adapters/typst/book.typ` | where the examples are dropped today |
| `projects/ebook-generator/design/book-themes/course-workbook/style-spec.md`, `projects/ebook-generator/design/book-themes/how-to-guide/style-spec.md` | the themes' styles |

## Out of scope

- The case book and the picture book (no worked examples in their bodies).
- Writing worked examples (`writer`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f05-06-lay-out-how-to-book` round 1 finding 2 (coordinator's instruction).
