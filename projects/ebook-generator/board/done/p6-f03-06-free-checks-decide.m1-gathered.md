---
id: p6-f03-06-free-checks-decide.m1-gathered
title: "Free checks follow-ups: report every schema defect, and the untested and unshared corners of freeChecks"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/validator, ebook-app/src/modules/book-model, ebook-app/test/validator.test.ts, ebook-app/test/book-model.test.ts]
depends_on: [p6-f03-06-free-checks-decide]
milestone: side
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-30T20:14:21+0530
branch: card/p6-f03-06-free-checks-decide.m1-gathered
review_round: 1
review_lines: 1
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

- [x] AC1 — Round 1 finding 2 (Medium), word for word, below. Done when `book-model.validate` reports every schema problem in the content, each naming its part (not only the first), `freeChecks` names each defective part once, and a test breaks three chapters with three different defects (a missing `summary`, `extras.mcqs: 'x'`, `title: 7`) and sees all three in one `freeChecks` call; `test/book-model.test.ts` shows the same for `validate`. A caller of `validate` outside `validator` keeps working (`ai-text` uses `schemaProblem`, which this card leaves as it is).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | src/modules/validator/index.ts:50-55 (cause: book-model/index.ts:68-69, `schemaProblem` returns only the first problem) | AC1 says the report names each part. For schema defects it names only the first defective part in the whole book. The intro and table-row rules are the exceptions: they report every part. The test for AC1 originally broke two chapters with different defects; that version was replaced by two missing intros, which avoids the gap. Pre-flight describes the limit as "two defects of one kind in one part show once", which understates it. | Measured: chapter 1 has no `summary`, chapter 2 has `extras.mcqs: 'x'`, chapter 3 has `title: 7`. `freeChecks` returns one failure, chapter 1 only. `p6-f03-11` regenerates chapter 1, checks again, and only then learns of chapter 2, then chapter 3. That costs one extra regenerate-and-check round per defective part, against the job's deadline. Nothing defective is delivered. The fix lies in book-model (`validate` reporting every schema problem), so a follow-up card goes there. |

- [x] AC2 — Round 1 finding 4 (Low), word for word, below. Done when a test shows an `image-missing` failure alone making `passed` false (the schema check stubbed out or fed a content the schema accepts but the check refuses), and the mutant the finding names is killed.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | test/validator.test.ts:129-147 | No test shows an `image-missing` failure alone making `passed` false. Every input that check catches today is also refused by `book-model` (probe: opener null, asset '' or spaces, cover image deleted, figure with no asset or null image all fail `schema` too). My mutant `passed: failures.filter(f => f.check !== 'image-missing').length === 0` survives. | No failure scenario identified today. If the schema ever relaxes an image place, nothing guards that a missing picture still fails the book. |

- [x] AC3 — Round 1 finding 5 (Low), word for word, below. Done when a test shows the `partRef` of a cover defect is `'cover'` and of a copyright-page defect `'copyrightPage'`, and the mutant the finding names is killed.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | src/modules/validator/index.ts:40; test/validator.test.ts:51-61 | Nothing tests the `partRef` given to a top-level part (`'cover'`, `'copyrightPage'`). My mutant that returns `'content'` for every non-chapter part survives. | No failure scenario identified: `p6-f03-11` could be handed `'content'` for a cover defect and not know which part to regenerate. |

- [x] AC4 — Round 1 finding 6 (Low), word for word, below. Done when `validator` imports `type { CostRef }` from `../metering/index.ts` and holds no copy of it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | src/modules/validator/index.ts:21 | `CostRef` is copied instead of `import type { CostRef } from '../metering/index.ts'`, which map §Allowed calls permits. | No failure scenario identified; the two copies can drift if metering's `CostRef` changes. |

- [x] AC5 — Round 1 finding 7 (Low), word for word, below. Done when the check's doc comment and `src/modules/validator/README.md` say that only the Course places are read, and the handoff log of this card lists the places each other type must add, for the planner of feature 05.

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

Branch `card/p6-f03-06-free-checks-decide.m1-gathered`, head `a6fea4d` (tests first in `4711502`, code in `a6fea4d`). Each choice below: owner-delegated 2026-12-30: recommended option.

| AC | Evidence | Met |
|---|---|---|
| AC1 | `book-model` gains `schemaProblems` (every problem, in the order met; a node still gives one problem, and an `anyOf`/`oneOf`/`not`/`if`/`contains` alternative is judged whole); `schemaProblem` is now its first answer and unchanged (`test/schema-check.test.ts` unedited, green). `validate` uses it, so it reports every schema problem with its part. `freeChecks` gives one failure per part path (problems of one part joined with `; `). Tests: `test/validator.test.ts` "three chapters with three different schema defects..." (missing `summary`, `extras.mcqs: 'x'`, `title: 7` -> chapters 0, 1, 2, each once) and "a defect in the back cover and one in a chapter..."; `test/book-model.test.ts` three `m1 AC1` tests. `ai-text` untouched. | yes |
| AC2 | `validator.test.ts` "an empty picture place the schema accepts fails the book by itself, on the image-missing check alone": it relaxes the `Id` pattern (restored in `finally`), asserts `schemaProblem` is null for the content, then `passed` false with only `image-missing` failures. Mutant `passed: failures.filter(f => f.check !== 'image-missing').length === 0` run by hand: this test fails (killed). | yes |
| AC3 | `validator.test.ts` "a defect in the cover is named cover, one in the copyright page copyrightPage...". Mutant `partOf` returning `'content'` for non-chapter parts run by hand: that test fails (killed). | yes |
| AC4 | `index.ts` has `import type { CostRef } from '../metering/index.ts'` and no `type CostRef =`; `judge.ts` took its import from metering too (it imported the copy from `./index.ts`). Test "validator takes CostRef from metering and holds no copy of it". | yes |
| AC5 | The `imageFailures` doc comment and `validator/README.md` say "Only the Course places are read"; test "the image-missing check and the README say that only the Course places are read". The places other types must add are in the Handoff log. | yes |

- Tests written first (`4711502`) and failed on the old code: 5 of the new validator tests and the 3 `book-model` `m1 AC1` tests (the AC2 test passes on old code by design: it kills a mutant, shown above).
- `npx tsc --noEmit`: clean. Own files `test/schema-check.test.ts test/book-model.test.ts test/validator.test.ts test/ai-text-strict-schema.test.ts`: 113 pass, 0 fail. Full suite (tsc, npm test, build) on head `a6fea4d`: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52774018708, Success.
- Choice: one failure per part path, joining two rules' messages (e.g. `copyrightPage.year` is both below the schema minimum and not the year made) rather than dropping one: owner-delegated 2026-12-30: recommended option.
- Choice: a node still reports one problem (a chapter missing `summary` and with a bad `title` shows once), as the finding's "one part once" allows: owner-delegated 2026-12-30: recommended option.
- `pre-review.sh` final output: `PASS (a)` files under declared modules, `PASS (b)` no relative `new URL`, `PASS (c)` test-only commit first, `PASS (d)` no `.only/.skip/TODO/FIXME`, `PASS (e)` tree clean, `OK pre-review ...: all checks passed`.
- No `tests/PENDING` line names this card.
- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/book-model/schema-check.ts:~262-270 (the `allOf` `if/then` for `profile.type` and `properties.body`, both walked in all-problems mode); consumer src/modules/validator/index.ts:55 | `schemaProblems` reports a non-object `body` twice: once through the `then` branch and once through `properties.body`. Before the card, `validate` gave it once. The new test "no problem is repeated" covers a different input. | `content.body = null` (also `'x'`, `[]`, `7`). `validate` returns two identical problems for part `body`. `freeChecks` gives `detail.problem: "the answer.body is not of type object; the answer.body is not of type object"`. At 4711502 it gave the sentence once. Only the wording is affected: the failure count and `partRef` are right. The sentence is later passed on as the regeneration reason. |

Notes:
- `tsc` clean at 4711502 and a6fea4d. At 4711502, the card's 8 new tests fail on behaviour; at a6fea4d, 113/113 (validator 56, book-model 26, schema-check 26, ai-text-strict-schema 5). CI run 52774018708: Success on a6fea4d.
- Callers: `validate` only by `validator/index.ts:52`; `schemaProblem` by validator, `library/library.ts:81`, `ai-text/index.ts:86` and book-model. None break.
- `ai-text` unchanged: on 4000 randomly corrupted contents, old and new `schemaProblem` differ 0 times, and `schemaProblems[0]` equals `schemaProblem`.
- AC1-AC5 verified with mutants C, D, the AC2 and AC3 mutants killed. AC2's schema mutation is restored in `finally` and cannot leak (one child process per file).
- AC4: `import type { CostRef }` from metering allowed by module-map line 92. Both delegated choices sound.
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written from `p6-f03-06-free-checks-decide` round 1, finding 2 and findings 4-7. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: AC5, for the planner of feature 05. `image-missing` reads only the Course places (`cover.image`, `body.chapters[i].openerImage`, `body.chapters[i].sections[j].figure`). Each other type must add its own to `imageFailures` in `validator/index.ts` (a required place with no `asset` fails; an optional place left `null` does not):
  - Case (`CaseBody`): `body.chapters[i].cases[j].photo`, a required place (an `Image`, no caption), and the cover.
  - How-to (`HowToBody`): `body.chapters[i].steps[j].figure`, an optional place (null is not a failure, as for the Course figure), and the cover.
  - Picture book (`PictureBody`): `body.parts[i].pages[j].picture`, a required place on every page, and the cover.
  Each also needs its own `validator.test.ts` case like the Course one.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). pre-flight filled, CI Success on a6fea4d
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: round 1 PASS with 1 Low. Low folded (coordinator exception to rule 6, 2026-12-30): `schemaProblems` drops an identical problem (same path, same message), so a non-object `body` is reported once; test first (`content.body = null`), then the fix. Merged origin/master into the branch, head `b49bfc6`, GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52787944043 Success. Merged by `merge-card.sh` at `19b5093`; coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52787944043.
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Low 1 folded now (coordinator exception to rule 6). App merge `19b5093`.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: released to done/. round 1 PASS; Low folded
