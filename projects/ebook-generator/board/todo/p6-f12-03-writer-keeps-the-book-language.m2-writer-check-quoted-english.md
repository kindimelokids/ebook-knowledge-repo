---
id: p6-f12-03-writer-keeps-the-book-language.m2-writer-check-quoted-english
title: "The writer's own language check lets English inside “ ” through in MCQs and worksheets, as AC22a asks"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-language.test.ts]
depends_on: [p6-f12-03-writer-keeps-the-book-language]
milestone: D
repo: ebook-app
severity: Medium
source: review of p6-f12-03-writer-keeps-the-book-language round 1, 2027-01-02 (finding 2)
created: 2027-01-02
---

# p6-f12-03-writer-keeps-the-book-language.m2-writer-check-quoted-english — The writer's own language check lets English inside “ ” through in MCQs and worksheets, as AC22a asks

## INDEX
1. [Goal](#goal)
2. [Findings, verbatim](#findings-verbatim)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`p6-f12-03-writer-keeps-the-book-language` asks a Hindi book to put taught English inside “ ”. The writer's own `languageProblem` (`writer/checks.ts`) refuses
exactly that in MCQs and worksheets, where it masks only ⟦ ⟧, and counts a text wholly inside “ ” whole. This card makes the
writer's check mask “ ” pairs there the way `p6-f12-02`'s `language` check does, so feature-12 AC22a can be met.
Test-first: commit the failing tests before the code.

## Findings, verbatim

Round 1 verdict of `p6-f12-03-writer-keeps-the-book-language` (PASS, in its §Review), row copied word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | src/modules/writer/checks.ts:122-132, 85-93 (placedLetters, counted; existing code, not in this diff) | The new line tells a Hindi book to put taught English inside “ ”. The writer's own `languageProblem` refuses exactly that in MCQs and worksheets: it masks only ⟦ ⟧ there. It also counts a text that is entirely inside “ ” as a whole. The f12 plan never mentions the writer's own check, only p6-f12-02's. | I checked this on the fake. A Hindi spoken-English chapter with MCQ options `“How are you?”`, `“Good morning”` and so on is refused 3 times, then throws `invalid-answer` ("the extras.mcqs is not in Hindi"). Code written only in “ ” in MCQ options, with no ⟦ ⟧, fails the same way. Master already behaved like this before the card, so it is not a regression. But it means AC22a cannot be met for MCQs and worksheets. |

## Acceptance criteria

- [ ] AC1 — Given a Hindi spoken-English chapter whose MCQ options are `“How are you?”`, `“Good morning”`, `“Thank you”`,
  `“Good night”` under a Hindi question and explanation, then the chapter is kept in 1 call.
- [ ] AC2 — Given code written only inside “ ” (no ⟦ ⟧) as MCQ options or worksheet items of a Hindi chapter, then it is kept in
  1 call; an English question or explanation that is not inside “ ” is still refused naming `extras.mcqs`.
- [ ] AC3 — The masking follows `plans/feature-12-languages.md` §Languages interface row `language` step (1) for “ ” pairs (a
  closer closes the nearest matching opener; an opener left open masks nothing), stated in the code's comment; every other
  group's counting is unchanged, and the tests of `test/writer.test.ts`, `-case`, `-how-to`, `-picture` and
  `test/writer-language.test.ts` pass with no edit.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f12-03-writer-keeps-the-book-language.md` §Review, §Pre-flight | the verdict, and how the digit step and the prompt lines were built |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (row writer rules), §Risks (rows 2, 3, 21) | the rules this card narrows |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC22, AC22a) | the behaviour |

## Out of scope

- `validator`'s `language` check → `p6-f12-02`. Straight quotes (known-issues-f12 round 2, finding 1) → not masked here either.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: filed from `p6-f12-03-writer-keeps-the-book-language` round 1 (PASS) under `review-loop.md` §Follow-up cards, as the coordinator directed. Not claimed.
