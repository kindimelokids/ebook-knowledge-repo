---
id: p6-f03-06-free-checks-decide.m1-gathered
title: "Free checks follow-ups: report every schema defect, and the untested and unshared corners of freeChecks"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/validator, ebook-app/src/modules/book-model, ebook-app/test/validator.test.ts, ebook-app/test/book-model.test.ts]
depends_on: [p6-f03-06-free-checks-decide]
milestone: side
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-30T20:14:21+0530
branch: card/p6-f03-06-free-checks-decide.m1-gathered
---

# p6-f03-06-free-checks-decide.m1-gathered — Free checks follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f03-06-free-checks-decide` round 1 (FAIL on High 1, fixed on that card; the verdict is on its `## Review`): Medium 2 and Lows 4-7, each row word for word. Medium 3 was settled by the coordinator on `p6-f03-12` and is not here.

## Acceptance criteria

- [ ] AC1 — Round 1 finding 2 (Medium), word for word, below. Done when `book-model.validate` reports every schema problem in the content, each naming its part (not only the first), `freeChecks` names each defective part once, and a test breaks three chapters with three different defects (a missing `summary`, `extras.mcqs: 'x'`, `title: 7`) and sees all three in one `freeChecks` call; `test/book-model.test.ts` shows the same for `validate`. A caller of `validate` outside `validator` keeps working (`ai-text` uses `schemaProblem`, which this card leaves as it is).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | src/modules/validator/index.ts:50-55 (cause: book-model/index.ts:68-69, `schemaProblem` returns only the first problem) | AC1 says the report names each part. For schema defects it names only the first defective part in the whole book. The intro and table-row rules are the exceptions: they report every part. The test for AC1 originally broke two chapters with different defects; that version was replaced by two missing intros, which avoids the gap. Pre-flight describes the limit as "two defects of one kind in one part show once", which understates it. | Measured: chapter 1 has no `summary`, chapter 2 has `extras.mcqs: 'x'`, chapter 3 has `title: 7`. `freeChecks` returns one failure, chapter 1 only. `p6-f03-11` regenerates chapter 1, checks again, and only then learns of chapter 2, then chapter 3. That costs one extra regenerate-and-check round per defective part, against the job's deadline. Nothing defective is delivered. The fix lies in book-model (`validate` reporting every schema problem), so a follow-up card goes there. |

- [ ] AC2 — Round 1 finding 4 (Low), word for word, below. Done when a test shows an `image-missing` failure alone making `passed` false (the schema check stubbed out or fed a content the schema accepts but the check refuses), and the mutant the finding names is killed.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | test/validator.test.ts:129-147 | No test shows an `image-missing` failure alone making `passed` false. Every input that check catches today is also refused by `book-model` (probe: opener null, asset '' or spaces, cover image deleted, figure with no asset or null image all fail `schema` too). My mutant `passed: failures.filter(f => f.check !== 'image-missing').length === 0` survives. | No failure scenario identified today. If the schema ever relaxes an image place, nothing guards that a missing picture still fails the book. |

- [ ] AC3 — Round 1 finding 5 (Low), word for word, below. Done when a test shows the `partRef` of a cover defect is `'cover'` and of a copyright-page defect `'copyrightPage'`, and the mutant the finding names is killed.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | src/modules/validator/index.ts:40; test/validator.test.ts:51-61 | Nothing tests the `partRef` given to a top-level part (`'cover'`, `'copyrightPage'`). My mutant that returns `'content'` for every non-chapter part survives. | No failure scenario identified: `p6-f03-11` could be handed `'content'` for a cover defect and not know which part to regenerate. |

- [ ] AC4 — Round 1 finding 6 (Low), word for word, below. Done when `validator` imports `type { CostRef }` from `../metering/index.ts` and holds no copy of it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | src/modules/validator/index.ts:21 | `CostRef` is copied instead of `import type { CostRef } from '../metering/index.ts'`, which map §Allowed calls permits. | No failure scenario identified; the two copies can drift if metering's `CostRef` changes. |

- [ ] AC5 — Round 1 finding 7 (Low), word for word, below. Done when the check's doc comment and `src/modules/validator/README.md` say that only the Course places are read, and the handoff log of this card lists the places each other type must add, for the planner of feature 05.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 7 | Low | src/modules/validator/index.ts:76-95 | `image-missing` reads only Course places (cover, chapter opener, section figure). Case photos, how-to step figures and picture-book pictures are not read. The f04 plan maps AC9a only to f03-06 AC4 and f03-10 AC3, both Course; the f05 plan does not take it up. | No failure scenario identified: the other types are not on sale, and `schema` refuses a missing image. Recorded so the f05 planner carries the check for other types. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/review/p6-f03-06-free-checks-decide.md` or its `done/` copy §Review | the verdict these rows come from |
| `ebook-app/src/modules/validator/index.ts`, `ebook-app/src/modules/book-model/index.ts` | AC1-AC5 |
| `ebook-app/test/validator.test.ts`, `ebook-app/test/book-model.test.ts` | the tests to extend |

## Out of scope

- The other book types' places (feature 05's plan).
- `schemaProblem` and `ai-text`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written from `p6-f03-06-free-checks-decide` round 1, finding 2 and findings 4-7. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: claimed.
