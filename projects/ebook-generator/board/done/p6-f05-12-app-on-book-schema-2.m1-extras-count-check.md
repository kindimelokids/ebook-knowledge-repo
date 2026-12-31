---
id: p6-f05-12-app-on-book-schema-2.m1-extras-count-check
title: "Fail a chapter whose MCQs are not 5 or whose QnA are not 3, in the validator's counts check, now that schema 2.0 no longer refuses them"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/validator, ebook-app/test/validator.test.ts]
depends_on: [p6-f05-12-app-on-book-schema-2]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-31T07:01:58+0530
branch: card/p6-f05-12-app-on-book-schema-2.m1-extras-count-check
created: 2026-12-31
review_round: 1
review_lines: 1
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

- [x] AC1 — Given a course, case or how-to book whose chapter `i` has 4 (or 6) MCQs, or 2 (or 4) QnA, when `freeChecks`
      runs, then it returns one failure `check: 'counts'` for that chapter's extras (`partRef` naming chapter `i`,
      `detail` naming the extra, the number found and the number wanted), and the `schema` check passes.
- [x] AC2 — Given a picture book whose Let's talk and play holds 4 MCQs or 2 QnA, when `freeChecks` runs, then it
      returns a `counts` failure naming Let's talk and play.
- [x] AC3 — Given each schema sample with an extra ordered (`book-schema.json` examples), when `freeChecks` runs,
      then it returns no `counts` failure; an extra not ordered is not counted. The 2.0 sample's curriculum MCQs
      (assertion-reason items among them) are left to the practice validator card, and the test says so.
- [x] AC4 — `test/book-schema-2.test.ts:122`'s recorded behaviour (validate accepts 4 MCQs) still holds: the count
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (Implementation card) on 2026-12-31, 0 items fixed. Full suite: CI run https://github.com/kindimelokids/ebook-app/actions/runs/52879861058 Success on head `3e9b2d8` (tsc, npm test, build). Local: `test/validator.test.ts` 84 pass, 0 fail (red first at `08dcf05`: 15 of the new tests failed with `counts: []`); `npx tsc --noEmit` clean.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-12-app-on-book-schema-2.m1-extras-count-check at `3e9b2d8` (base `8b0abac`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 42 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 16 file(s), 16 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/validator.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/validator.test.ts:246-261` (12 tests: course-workbook, reference-case-book and how-to-guide samples, last chapter with 4 and 6 MCQs, 2 and 4 QnA: exactly one failure `{partRef: {kind: 'chapter', chapter: i}, check: 'counts', detail: {part, extra, found, wanted}}`, and no `schema` failure); `:263` two chapters, one failure per wrong extra, in book order, `passed: false`; code `src/modules/validator/index.ts:73` `countsFailures` | yes |
  | AC2 | `test/validator.test.ts:280-290` (picture-book sample, Let's talk and play with 4 MCQs or 2 QnA: one `counts` failure, `partRef: 'letsTalkAndPlay'`, `detail.part` `body.letsTalkAndPlay.<extra>`, no `schema` failure) | yes |
  | AC3 | `test/validator.test.ts:293` every version of every `book-schema.json` example has no `counts` failure; `:299` the 2.0 curriculum sample (2 MCQs, an assertion-reason item among them) is not counted, the test naming the practice validator card (known-issues-f05 §7 bullet 1); `:308` an extra not ordered is not counted (schema refuses it); `:317` an ordered extra missing or not a list is the `schema` check's | yes |
  | AC4 | `test/book-schema-2.test.ts:122` unchanged and green in CI; the diff touches only `src/modules/validator/{index.ts,README.md}` and `test/validator.test.ts` (pre-review (a)); the existing validator tests pass unedited (84 of 84 locally); CI https://github.com/kindimelokids/ebook-app/actions/runs/52879861058 Success on `3e9b2d8` | yes |

  ```
  pre-review p6-f05-12-app-on-book-schema-2.m1-extras-count-check: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-30/p6-f05-12-app-on-book-schema-2.m1-extras-count-check
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (08dcf05) precedes the first commit that touches src/ (3e9b2d8)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 16 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/validator.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/validator.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  REVIEW light (effort medium): 42 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-12-app-on-book-schema-2.m1-extras-count-check: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/orders/order-words.ts:20 (`CHECKS`) | `counts` is not in `CHECKS`, so when an attempt fails on it the user is told the check was "other" (`order.check.other`). The file is in `orders`, which this card did not declare, so the fix belongs in a follow-up card: add `counts` to `CHECKS` and add the f02/f03 catalogue words. | No user sees this today. `writer/schemas.ts:74-75` still requires exactly 5 MCQs and 3 QnA, so a generated book never fails `counts`. Once edits or the put-back loosen the writer, an order that fails every attempt on `counts` shows "a check failed: other" rather than the check's real name. The fallback is graceful: nothing crashes and nothing is lost. |
| 2 | Medium | src/modules/validator/index.ts:90 | The new failure names Let's talk and play as the string `'letsTalkAndPlay'`. That is a third name for the same part. `book-model` and `writer` use `StoryRef {kind: 'lets-talk-and-play'}` (types.ts:67, writer/index.ts:338). The `schema` check's `partOf` names a problem in the same place `'body'` (index.ts:38-43). AC2, which only asks for "naming Let's talk and play", is met. A string is also the safe choice for now: `generation/run.ts` `isPart` would send any object to `writer.writePart` as a `PartRef`. | No failure today, because `generation` does not make picture books yet. Once `p6-f05-09` routes picture books through `freeVerdict`, a `counts` failure on `'letsTalkAndPlay'` is not treated as a part. It becomes the attempt's final failure instead of rewriting Let's talk and play, and the `schema` check names the same place `'body'`. Whoever picks a single name for it in the picture-book card should change both checks. |

Notes:
- Light tier matches pre-review (42 source lines). validator + book-schema-2 tests 100 pass; pending-rule 0; chain.sh 3 (not a chain card).
- Counts right for now: 5/3 is AC32's floor and the writer still asks for exactly 5 and 3; picture book Let's talk and play keeps 5/3 permanently (feature-05 AC19).
- Curriculum skip right: per-book counts belong to the practice validator card; no curriculum books are written today.
- No wrongful failures: every book-schema.json sample passes; CI full suite green; a chapter counts failure is a PartRef, so freeVerdict rewrites the chapter.
- Mutants: 10 of 11 killed; `!== true` -> `=== false` survives but is equivalent on valid input.
````

  Follow-ups: finding 1 → `p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m1-counts-reason-words`; finding 2 →
  `p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name`.
- Closure: Passed (round 1 `VERDICT: PASS`, two Mediums), 2026-12-31. Medium 1 filed as `p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m1-counts-reason-words` (B), Medium 2 as `p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name` (C). Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `e26bd7b` on the app's master, branch head `e9ebc90` (attempt 2; attempt 1 refused: the branch lacked master's latest). coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52885084242 (`e9ebc90`, Success), and on the merge commit https://github.com/kindimelokids/ebook-app/actions/runs/52886528063 (`e26bd7b`, Success). Merge suite: `test/validator.test.ts`, 84 of 84.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: filed at the close of `p6-f05-12-app-on-book-schema-2` (round 1,
  finding 1, Medium), on the coordinator's brief. `p6-f04-06-named-content-checks`' handoff log points here.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `3e9b2d8`: OK, all checks passed; the card's tests 16 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: implemented at `3e9b2d8` (tests first at `08dcf05`), CI Success
  (https://github.com/kindimelokids/ebook-app/actions/runs/52879861058). Choices: the counts failure names the chapter as
  `{kind: 'chapter', chapter: i}` (as the `schema` check does) and Let's talk and play as the string `letsTalkAndPlay`
  (`FailurePart` holds no `StoryRef`); one failure for each wrong list; a book with `profile.curriculum` is not counted at
  all (its MCQs and QnA place are per book, the practice validator card's). For the reviewer: `orders/order-words.ts`
  `CHECKS` has no `counts`, so an attempt failing on it reads as "other" to the user; `orders` is not this card's module.
  Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). implemented at 3e9b2d8, CI Success run 52879861058, tier light
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: round 1 PASS; merged as `e26bd7b` (CI https://github.com/kindimelokids/ebook-app/actions/runs/52886528063 Success); two follow-ups filed; released to done.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 1 PASS; 2 follow-ups
