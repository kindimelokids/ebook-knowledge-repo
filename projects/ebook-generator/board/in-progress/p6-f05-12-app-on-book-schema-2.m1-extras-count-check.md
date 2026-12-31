---
id: p6-f05-12-app-on-book-schema-2.m1-extras-count-check
title: "Fail a chapter whose MCQs are not 5 or whose QnA are not 3, in the validator's counts check, now that schema 2.0 no longer refuses them"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/validator, ebook-app/test/validator.test.ts]
depends_on: [p6-f05-12-app-on-book-schema-2]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-31T07:01:58+0530
branch: card/p6-f05-12-app-on-book-schema-2.m1-extras-count-check
created: 2026-12-31
---

# p6-f05-12-app-on-book-schema-2.m1-extras-count-check — The validator counts MCQs and QnA

Implementer effort: Opus medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Up to schema 1.1, `book-model.validate` (and so `validator.freeChecks`' `schema` check) refused a chapter's extras
holding other than 5 MCQs or 3 QnA. Schema 2.0 (`p6-f05-12`) counts those per book (`Extras.mcqs`/`qna` are
`minItems: 1`, the count is "the validator's", feature-04 AC8), so today nothing but the writer's own schema holds
them. Until the practice cards set per-book counts, this card makes `freeChecks` fail, as a `counts` failure naming
its part, every chapter's extras (and a picture book's Let's talk and play) whose ordered `mcqs` are not exactly 5 or
whose ordered `qna` are not exactly 3 (feature-04 AC8; feature-05 AC18, AC19).

Round 1 of `p6-f05-12`, finding 1 (Medium), verbatim:

````
| 1 | Medium | src/modules/book-model/book-schema.json (Extras.mcqs/qna); test/book-schema-2.test.ts:122 | On 2.0, `validate` (and so `validator.freeChecks`' `schema` check) no longer refuses a chapter's MCQ or QnA count. Only the writer's own schema now enforces 5 and 3. No "practice validator card" exists on the board. The work is recorded only as known-issues-f05 §7 bullet 1, and the card itself says "No card yet". Todo card `p6-f04-06-named-content-checks` still says "Book schema 1.1 already refuses wrong extras", and its AC1 counts failures are built on validate refusing "an extra's number". | Nothing fails today. `ai-text` checks every answer against the full writer schema in both modes, so generated chapters always have 5 MCQs and 3 QnA. But p6-f04-06's implementer will find that a 4-MCQ chapter raises no `counts` failure. And once edits or the put-back loosen the writer, nothing owns feature-04 AC8 for MCQs and QnA. Needs a follow-up card: update p6-f04-06's premise, or file the count-check card. |
````

## Acceptance criteria

- [ ] AC1 — Given a course, case or how-to book whose chapter `i` has 4 (or 6) MCQs, or 2 (or 4) QnA, when `freeChecks`
      runs, then it returns one failure `check: 'counts'` for that chapter's extras (`partRef` naming chapter `i`,
      `detail` naming the extra, the number found and the number wanted), and the `schema` check passes.
- [ ] AC2 — Given a picture book whose Let's talk and play holds 4 MCQs or 2 QnA, when `freeChecks` runs, then it
      returns a `counts` failure naming Let's talk and play.
- [ ] AC3 — Given each schema sample with an extra ordered (`book-schema.json` examples), when `freeChecks` runs,
      then it returns no `counts` failure; an extra not ordered is not counted. The 2.0 sample's curriculum MCQs
      (assertion-reason items among them) are left to the practice validator card, and the test says so.
- [ ] AC4 — `test/book-schema-2.test.ts:122`'s recorded behaviour (validate accepts 4 MCQs) still holds: the count
      lives in `validator`, not in `book-model`. The existing validator suite passes unchanged; CI is green on the head.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `specs/features/feature-04-validator.md` AC8 (lines 73-76) | the counts rule |
| `ebook-app/src/modules/validator/index.ts` | `Failure`, `freeChecks` |
| `ebook-app/test/validator.test.ts` | where the tests go |
| `board/todo/p6-f04-06-named-content-checks.md` §Goal | the named-checks card that builds on this `counts` row |

## Out of scope

- Per-book counts (feature-05-practice AC32 to AC34), exam-format items and assertion-reason counting: the practice
  validator card (known-issues-f05 §7 bullet 1).
- `book-model` and the schema.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: filed at the close of `p6-f05-12-app-on-book-schema-2` (round 1,
  finding 1, Medium), on the coordinator's brief. `p6-f04-06-named-content-checks`' handoff log points here.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
