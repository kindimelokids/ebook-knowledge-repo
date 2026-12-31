---
id: p6-f04-06-named-content-checks
title: "Report each free check by name, and fail an MCQ with no correct option and an empty model answer"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/validator]
depends_on: [p6-f04-04-disclaimer-check]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-06-named-content-checks — Named content checks: counts, sections, answers

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

The content checks feature-04 names (AC8 counts, AC9 sections, AC10 answers) each get their own row in `freeChecks`' `results`, so the record can show each check's result (AC28). Book schema 1.1 already refuses wrong extras and section shapes (`book-model.validate`, `p6-f03-06` AC1), but admits what a user may save past a warning (`book-schema.md` C5): for a generated version this card fails an MCQ with no option marked correct and a QnA with an empty model answer.

## Why these dependencies

`p6-f04-04` is the card before this one on `validator`, and adds `results`.

## Acceptance criteria

- [ ] AC1 — Given content `book-model.validate` refuses for an extra's number or presence, a chapter missing from the order's extras, or a section out of its type's order, when `freeChecks` runs, then the failure is reported under `counts` or `sections` with the part named, and each of `counts`, `sections` and `answers` has its own `results` row (feature-04 AC8, AC9).
- [ ] AC2 — Given an MCQ with `answer: null`, or whose answer is not one of its options, then it fails `answers` naming the chapter and question; exactly one option is correct (feature-04 AC10, D6).
- [ ] AC3 — Given a QnA whose model answer is empty or only spaces, then it fails `answers` (AC10).
- [ ] AC4 — Given a check that throws, then the call answers `{passed: false, unavailable: true, reason}`, never a pass (feature-04 AC21).
- [ ] AC5 — Given English and Hindi Course content from `p6-f03-01`'s fixtures, then every check passes, and the contents page, composed from the chapters (`book-schema.md` §Parts of a book), is not checked against them again.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Phase table, §Validator interface (row `freeChecks`) | check names and `results` |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B. Free checks (AC8-AC10), §Open questions (D6) | the behaviour |
| `projects/ebook-generator/architecture/book-schema.md` §What the schema does not check, §Choices this card made (C5) | what validate refuses and admits |
| `projects/ebook-generator/architecture/book-schema.json` `$defs` `Extras`, `Mcq`, `Qna`, `ExtrasMatchOrder` (read with a line limit) | the fields |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `validator`) | interface |
| `projects/ebook-generator/specs/features/known-issues-f04.md` whole | by the rule (its header names `validator`; §p5-03-plan-f04-validator rounds 1 and 2 included); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §2, §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §6 | by the rule (tagged `validator`); accounted in the plan |

Known-issues lists by the rule for `validator` (re-run 2026-12-29): the three above.

## Out of scope

- The picture-book exception of AC8 (extras once, no checklist) → `p5-04`'s types.
- Warnings after a user's own edit → feature 07 (later).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`) (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (close of `p6-f05-12-app-on-book-schema-2`, round 1 finding 1): §Goal's premise "Book schema 1.1
  already refuses wrong extras" no longer holds. The app's schema is 2.0, whose `Extras.mcqs`/`qna` are `minItems: 1` with the count left
  to the validator, so `validate` accepts 4 MCQs or 2 QnA. `p6-f05-12-app-on-book-schema-2.m1-extras-count-check` (milestone B) adds the
  `counts` failure for 5 MCQs and 3 QnA; this card's AC1 counts row builds on that, not on `validate`.
