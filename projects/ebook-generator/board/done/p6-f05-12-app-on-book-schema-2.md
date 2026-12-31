---
id: p6-f05-12-app-on-book-schema-2
title: "Read book schema 2.0 in the app, while every writer schema still asks for 1.x shapes only, so strict mode never refuses a chapter over a 2.0-only field"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/book-model, ebook-app/src/modules/writer/schemas.ts, ebook-app/test/book-schema-2.test.ts, ebook-app/test/fixtures/writer-schemas-1.1.json, ebook-app/test/schema-check.test.ts, ebook-app/test/book-model.test.ts]
depends_on: [p6-f05-05-write-picture-book, p6-f05-01-write-case-book.m1-key-pages-by-kind, p6-f05-01-write-case-book.m3-per-part-language]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-31T05:30:50+0530
branch: card/p6-f05-12-app-on-book-schema-2
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p6-f05-12-app-on-book-schema-2 — Read book schema 2.0 in the app; writer schemas stay 1.x

Implementer effort: Opus high (the strip must match 1.1 exactly, in plain and strict form). Reviewer: reviewer-code, Opus high.

## INDEX
1. [Goal](#goal) — what changes, and the one decision this card makes
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Why these dependencies, and the milestone](#why-these-dependencies-and-the-milestone)
5. [Known issues carried](#known-issues-carried) — every entry loaded, and where it went
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## Goal

The knowledge repo's `architecture/book-schema.json` is 2.0 (`$id` `urn:ebook-generator:schema:book:2`, done card
`p4-book-schema-practice-fields`), but the app's copy `src/modules/book-model/book-schema.json` is still 1.1. So
`test/book-schema-copy.test.ts` fails on every local run with the knowledge repo beside the app (CI skips it). This
card is the "`book-model` planning card" that done card names (its §Out of scope; known-issues-f05 §7 bullet 10).

After this card the app holds the 2.0 copy, `book-model.validate` reads every 1.x and 2.0 document as stored, and
**every writer schema asks for exactly what it asked for on 1.1**. `writer/schemas.ts` clones the course section and
copies the ordered extras with the `$defs` they reach (book-schema.md §Versioning, "What reaches `writer`"). On the 2.0
copy that would bring in `Mcq.marks`, the `AssertionReason` branch of `mcqs`' items, `Worksheet.tasks` beside
`items` (with `oneOf`), a section's `workedExamples`, open-ended MCQ and QnA counts, and descriptions that name them.
`strictSchema` makes every property required. So in `AI_SCHEMA_MODE=strict` every chapter with MCQs or a worksheet
would be refused, asked again and refused, and the attempt would fail. The four exam-format arrays (`shortAnswers`,
`numericals`, `caseBased`, `longAnswers`) do not reach the writer (`EXTRAS`), and must still not reach it.
The strip lives in `schemas.ts` (`answeredDefs` and what clones from it), so every writer schema gets it, the
picture book's "Let's talk and play" included.

**The decision this card makes: the worksheet keeps `items` and loses `tasks`, not the reverse.** §Versioning's
"What reaches `writer`" strips `Worksheet.items`, because a 2.0 book's worksheet is `tasks`. But `layout`
(`templates/course.ts` `worksheetItem`, which throws on any other kind) and `render` (`book.typ`) read only 1.x
`items`, and §Versioning rule 5 says "every reader takes the new fields in the same rollout". Writing `tasks` now
would break the layout of every book with a worksheet. So until feature-05-practice's writer, layout and render cards
put the 2.0 shapes back together (known-issues-f05 §7 bullet 11), the writer keeps writing 1.1-shaped content. 2.0's
`BookContent` accepts that content (`Worksheet`'s `oneOf`, `items` branch). The library stores no `schemaVersion`
(`library/migrations/001-library.sql`), so no stored label contradicts it. This is the planner's call, under rule 5.
It is recorded here for review, and the owner may reverse it.

## Acceptance criteria

- [ ] AC1 — *The copy.* Given the knowledge repo beside the app, when `test/book-schema-copy.test.ts` runs, then it
      passes: `src/modules/book-model/book-schema.json` is byte for byte `architecture/book-schema.json` at 2.0
      (`$id` ends `:2`), refreshed by the README's `cp` line. `unsupportedKeyword(bookSchema)` is still `null`.
      `test/schema-check.test.ts`'s sample test checks **seven** samples valid, not six. Its refused case
      `schemaVersion = '2.0'` (valid on 2.0) becomes `'3.0'`, still refused by the pattern. `book-model`'s README,
      `index.ts`'s `bookSchema` comment and `types.ts`'s `BookContent` comment say schema 2.0. A test fails if the
      app copy's `$id` is not `:2`, so a stale copy is caught where CI runs (CI skips the copy test).
- [ ] AC2 — *`book-model` reads every older document as stored (§Versioning, the upgrade).* Given each of the seven
      samples, when `validate(content, createdAt)` runs on every version's content with that version's `createdAt`,
      then it is valid, and the content is unchanged (`deepEqual` with a clone taken before). That covers 1.0 and
      1.1 course, case, how-to and picture books, and the 2.0 curriculum course book with marks, assertion-reason,
      the four exam-format arrays, worked examples and worksheet `tasks`. `Profile` admits the 2.0 sample's profile
      (optional `curriculum: {examFormats: {format, marks}[]}`) and still fits the 1.x ones. No `.ts` or `.tsx` file under
      `src/` reads `schemaVersion` to choose a path (a test searches them; the JSON copy is not code): readers judge a document by its shapes,
      never by its label (known-issues-architecture-part3 §4, finding 3). A test **records** that `validate` now
      accepts a course chapter of 4 MCQs, since 2.0's per-book counts are the validator's (feature-04 AC8), and names
      that as the practice validator card's work. The writer still refuses 4 MCQs (AC3, AC4).
- [ ] AC3 — *Every writer schema is 1.1's.* In the **first** (test-first) commit, from the card's base (still 1.1),
      record `test/fixtures/writer-schemas-1.1.json`: every function `writer/schemas.ts` exports, called for a course
      profile, a medical case book's heading set and profile, a how-to profile and a picture-book profile, each with
      every extra its type may order (and `storyPartSchema` with 4 pages). Record each one plain and through
      `strictSchema`, with every `description` removed. Then, on the 2.0 copy, `test/book-schema-2.test.ts` imports
      `* as schemas`, fails **by name** on an export it does not know how to call (ADR 0014 lines 95-100;
      known-issues-adr §14), and finds each one equal to the fixture once its descriptions are removed. Read
      concretely: MCQs are exactly 5 and QnA exactly 3, and each MCQ is `{question, options, answer}` (plus
      `explanation` where 1.1 required it). It has no `marks`, and `mcqs`' items are one `Mcq` with no
      assertion-reason branch. The worksheet requires `items` and has neither `tasks` nor `oneOf`. No section or
      step has `workedExamples`. There is no `shortAnswers`, `numericals`, `caseBased` or `longAnswers`. Also, no
      `description` left in any of them, plain or strict, matches
      `/schema 2|2\.0|assertion|\bmarks\b|\btasks?\b|WorksheetTask|worked example|curriculum|exam format|short-answer|numerical|case-based|long-answer/i`.
      (On 1.1 none matches. On 2.0, twelve do in what the writer reaches, among them `Extras.mcqs`, `Extras.qna`,
      `Worksheet`, `WorksheetItem` and `Mcq.marks`.)
- [ ] AC4 — *Strict mode is never refused over a 2.0-only field.* Given `AI_SCHEMA_MODE=strict`, `ai-text`'s fake (no
      network, as `test/writer.test.ts:465` sets it up) and every extra ordered: for a course chapter, a case book's
      extras, a how-to chapter and a picture book's "Let's talk and play", when the fake answers in the 1.x shape
      the samples hold (5 MCQs without marks, 3 QnA, a worksheet of `items`, sections and steps with no worked
      example), then each is accepted on the **first** call (one paid call, no re-ask). The schema each call sent has
      Mcq, Worksheet, section and step `required` lists equal to 1.1's. A course book assembled from these
      answers passes `book-model.validate`. The same answers are accepted on the first call in JSON mode. In JSON
      mode, an answer with an MCQ carrying `marks`, a worksheet with `tasks` beside `items`, or a section with
      `workedExamples` is refused by the writer's own schema check and asked again. So no 2.0-only field reaches
      stored content before the put-back.
- [ ] AC5 — *Nothing else moves.* The existing writer suites (`writer`, `writer-case`, `writer-how-to`,
      `writer-picture`) pass unchanged, among them the re-asks on 4 MCQs (`writer-how-to.test.ts:658-661`,
      `writer-case.test.ts:672`). So do `book-model`, `validator`, `layout`, `render` and `schema-check` (except
      AC1's two named edits). `schemas.ts`' comment on "schema 1.2's optional `diagram`" says 2.1 (§Versioning, the
      numbering with ADR 0014). The README says the app writes 1.1-shaped content on the 2.0 schema until the
      practice put-back card. Test-first: the tests and the fixture are committed before the copy and the strip
      (`pre-review.sh` check c). CI's full suite is green on the head sent to review.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/architecture/book-schema.md` §Versioning (lines 176-220) | what 2.0 changes, the upgrade's five rules, "What reaches `writer`" |
| `projects/ebook-generator/architecture/book-schema.json` lines 112-259 (`Profile`), 401-690 (`Extras` to `ExamFormat`), 698-863 (`CourseBody`, `HowToBody`), 1353-1395 (`CourseIntrosFrom11`, `WorksheetTasksFrom20`); the seventh sample after 1396 | the 2.0 shapes to strip, and what `validate` must accept |
| `projects/ebook-generator/architecture/known-issues-architecture-part3.md` §4 (round 1, findings 2-3), §5 (round 2, findings 1-2) | the strip's pitfalls; see §Known issues carried |
| `ebook-app/src/modules/book-model/README.md`, `index.ts`, `types.ts` | the copy, `validate`, `Profile` |
| `ebook-app/src/modules/writer/schemas.ts` | `answeredDefs`, `explainedDefs`, `orderedExtras`, every exported schema |
| `ebook-app/test/book-schema-copy.test.ts`; `test/schema-check.test.ts:142-170`; `test/book-model.test.ts:15-19, 135-141` | the tests AC1 and AC2 touch |
| `ebook-app/test/writer-how-to.test.ts:640-690`, `test/writer.test.ts:460-470` | the strict-mode fake and the re-ask pattern AC4 follows |

## Why these dependencies, and the milestone

**Milestone B.** Milestone A has no open card left (`plans/milestones.md` §Milestones at a glance), and A's course
book is made on 1.1 today, so no card is needed for A. B's type cards (`p6-f05-05`, `p6-f05-01`'s m1 and m3) are the
open `writer` and `book-model` work this card follows.

`depends_on` holds every open card of milestone B or earlier whose `modules` overlap this card's by prefix
(`claim-protocol.md` §Module exclusivity):

| Card | Status, milestone | Shared module |
|---|---|---|
| `p6-f05-05-write-picture-book` | review, B | `book-model`, `writer` (adds `letsTalkAndPlaySchema`, which AC3's fixture must hold) |
| `p6-f05-01-write-case-book.m1-key-pages-by-kind` | todo, B | `writer` |
| `p6-f05-01-write-case-book.m3-per-part-language` | todo, B | `writer` |

The open cards of later milestones that hold `writer` or `book-model` **depend on this card instead**: this card's
id is added to their `depends_on`. Waiting on them would give a B card an edge to a later milestone, which
`milestones.md` §Dependency conflicts keeps at 0. It would also leave the copy test failing behind a chain of C and D
cards. Each pair is still ordered, so no two of them run at once.
They are: C `p6-f03-11-save-only-a-passing-book`, `p6-f08-08-rules-across-versions`; D
`p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.m1-gathered`, `…m1-gathered.f2-code-in-extras.m1-gathered`,
`p6-f03-01-write-course-book.m2-gathered`, `p6-f12-03-writer-keeps-the-book-language`,
`risk-006-operator-pseudocode-heads.f1-marked-code.m1-prose-places`, `…f1-marked-code.m2-mark-edges`,
`risk-006-operator-pseudocode-heads.m1-js-and-plain-lines`. None of them is upstream of this card's three
dependencies, so no cycle. `p6-f05-03-write-how-to-book.m2-suspended-hyphen` holds only `writer/checks.ts`, which
does not overlap `writer/schemas.ts`.

## Known issues carried

Lists loaded: `architecture/known-issues-architecture-part3.md` §4, §5 (whole sections). `specs/features/known-issues-f05.md`
§7 bullets 10, 11. `adr/known-issues-adr.md` §13, §14 and `adr/known-issues-adr-part2.md` §2 (ADR 0014, tagged
`book-model`/`writer`). Other sections tagged `writer` or `book-model` (known-issues-adr §4; known-issues-f03 §4, §7;
-f04-part2 §1-3; -f12 §4, §5; -plans §17; -architecture §9, §10; -architecture-part2 §1, §2; -f05 §4) were skipped
by their INDEX lines. They concern prompts, checks, attempts, prices and languages, not the schema copy or the shape
of the writer's schemas.

| Entry | Where it goes |
|---|---|
| part3 §4 finding 2 (Medium): ADR 0014's E14 prototype fails 3 of 8 on 2.0 | Dropped here: it is in `prototypes/drawn-diagrams`, for ADR 0014's 2.1 schema card, and this card edits neither. |
| part3 §4 finding 3 (Medium): a "1.1" document may hold 2.0 shapes; a 1.x book's new version may hold a `write` field | First half → AC2 (no path chosen by `schemaVersion`). Second half dropped here: a schema or validator rule (AC37), for the next schema version. This card's writer keeps 1.x `write` items, as 1.1 did (see Goal). |
| part3 §5 finding 1 (Medium): putting `numericals` back needs a per-chapter condition | Dropped here: this card puts nothing back, and AC3 asserts that no exam-format array reaches any writer schema. It stays listed for the practice writer card. |
| part3 §5 finding 2 (Low): a strip must keep the worksheet's remaining branch required | → AC3: the worksheet *requires* `items`, with no `oneOf` (the same rule, mirrored, since this card strips `tasks`). |
| known-issues-f05 §7 bullet 10 (`book-model`'s copy and upgrade) | → this card: AC1, AC2. |
| known-issues-f05 §7 bullet 11 (the writer, layout, render and orders put-back) | Not this card: feature-05-practice's planning. Until then, AC3 keeps "exactly 5"/"exactly 3" in the prompts true. |
| known-issues-adr §14 (Low): only an app test over every exported writer schema can catch a new one | → AC3 (`import * as schemas`, fails by name on an unknown export). |
| known-issues-adr §13 (Medium): `dependentSchemas` unsupported | No action: 2.0 uses none, and AC1's `unsupportedKeyword` check would catch one. |

## Out of scope

- Putting 2.0 shapes back into the writer (per-book counts, marks, assertion-reason, worksheet `tasks`, worked
  examples, the four exam-format arrays), `layout` and `render` for them, `orders`' `profileOf` filling
  `curriculum`, and the validator's per-book counts and new answer checks → feature-05-practice's planning
  (known-issues-f05 §7 bullets 1-3, 6, 11). No card yet.
- `library` recording a `schemaVersion`. Books made before the put-back are 1.1-shaped (Goal).
- The schema itself, book-schema.md and ADR 0014's `diagram` (2.1) → architecture cards.
- Any module beyond `book-model` and `writer/schemas.ts`: a change there is a re-cut.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 1 item fixed (`withoutSchema2`'s WorksheetItem description lost an untested fallback branch, `e2aa7f4`).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-12-app-on-book-schema-2 at `e2aa7f4` (base `05f550d`), 2026-12-31: OK, all checks passed. Review tier: full (effort high): 804 changed source lines, over 200.
  The card's tests (`pre-review.sh --tests`): 33 file(s), 33 pass, 0 fail: `test/ai-text-metering.test.ts` pass, `test/ai-text-strict-schema.test.ts` pass, `test/ai-text.test.ts` pass, `test/book-model.test.ts` pass, `test/book-schema-2.test.ts` pass, `test/book-schema-copy.test.ts` pass, `test/content-policy-disclaimer.test.ts` pass, `test/content-policy-refused-topics.test.ts` pass, `test/content-policy.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/languages.test.ts` pass, `test/layout.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/render.test.ts` pass, `test/schema-check.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/validator.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/book-schema-2.test.ts:78` AC1: the app copy of the book schema is schema 2.0 (pass, 604f91e) | yes |
  | AC2 | `test/book-schema-2.test.ts:85` AC2: validate accepts every version of each of the seven samples, 1.0, 1.1 and 2.0, with its own createdAt, and changes none (pass, 604f91e); `test/book-schema-2.test.ts:97` AC2: the 2.0 sample holds every 2.0 shape validate must take: marks, assertion-reason, the four exam formats, worked examples, worksheet tasks (pass, 604f91e); `test/book-schema-2.test.ts:105` AC2: Profile admits the 2.0 sample's profile, with its curriculum, and still fits the 1.x ones (pass, 604f91e); `test/book-schema-2.test.ts:114` AC2: no code under src/ reads schemaVersion: a reader judges a document by its shapes, never by its label (pass, 604f91e); `test/book-schema-2.test.ts:122` AC2 records: validate now accepts a course chapter of 4 MCQs; 2.0 counts MCQs per book, which is the practice validator card's check (feature-04 AC8) (pass, 604f91e) | yes |
  | AC3 | `test/book-schema-2.test.ts:131` AC3: the fixture names every schema this test calls, and nothing else (pass, 604f91e); `test/book-schema-2.test.ts:136` AC3: every export of writer/schemas.ts is called here; an unknown one fails by name (pass, 604f91e); `test/book-schema-2.test.ts:146` AC3: every writer schema, plain and strict, is exactly schema 1.1's once its descriptions are removed (pass, 604f91e); `test/book-schema-2.test.ts:154` AC3: read concretely: 5 MCQs and 3 QnA, an MCQ with no marks and no assertion-reason, a worksheet of items alone, no worked example, no exam format (pass, 604f91e); `test/book-schema-2.test.ts:171` AC3: no description left in any writer schema, plain or strict, speaks of schema 2.0's shapes (pass, 604f91e) | yes |
  | AC4 | `test/book-schema-2.test.ts:252` AC4: in strict mode each writer part with every extra is accepted on the first call when answered in the 1.x shape, and is sent 1.1's schema (pass, 604f91e); `test/book-schema-2.test.ts:270` AC4: a course book assembled from the 1.x answers passes book-model.validate (pass, 604f91e); `test/book-schema-2.test.ts:278` AC4: in JSON mode the same 1.x answers are accepted on the first call (pass, 604f91e); `test/book-schema-2.test.ts:286` AC4: in JSON mode an MCQ with marks, a worksheet with tasks beside items, a section or step with worked examples is refused by the writer's schema and asked again (pass, 604f91e) | yes |
  | AC5 | The existing suites pass unedited (`git diff 5349072..e2aa7f4 --stat -- test/`: only `book-schema-2.test.ts`, the fixture and `schema-check.test.ts`'s two named edits, seven samples and `'3.0'`): `writer`, `writer-case`, `writer-how-to`, `writer-picture`, `book-model`, `validator`, `layout`, `render`, `schema-check` pass in the 33-file run above. `schemas.ts:176` says "schema 2.1's optional `diagram`"; `book-model/README.md` says the app writes 1.1-shaped content on 2.0 until the practice put-back card. Test-first: check (c), `604f91e` before `8498214`. CI full suite (tsc, `npm test`, build) Success on head `e2aa7f4`: https://github.com/kindimelokids/ebook-app/actions/runs/52869230934 | yes |

  ```
  pre-review p6-f05-12-app-on-book-schema-2: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-30/p6-f05-12-app-on-book-schema-2
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (604f91e) precedes the first commit that touches src/ (8498214)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 33 test file(s) are this card's: test/ai-text-metering.test.ts test/ai-text-strict-schema.test.ts test/ai-text.test.ts test/book-model.test.ts test/book-schema-2.test.ts test/book-schema-copy.test.ts test/content-policy-disclaimer.test.ts test/content-policy-refused-topics.test.ts test/content-policy.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/languages.test.ts test/layout.test.ts test/library-download-local.test.ts test/library.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/render.test.ts test/schema-check.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/validator.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-picture.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f02-pay/billing-events.test.ts tests/f02-pay/billing-invariants.test.ts tests/f02-pay/billing-pay.test.ts tests/f02-pay/jobs.test.ts tests/f02-pay/orders-pay.test.ts tests/f02-pay/worker-kill.test.ts tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/ai-text-metering.test.ts
  PASS (t) test/ai-text-strict-schema.test.ts
  PASS (t) test/ai-text.test.ts
  PASS (t) test/book-model.test.ts
  PASS (t) test/book-schema-2.test.ts
  PASS (t) test/book-schema-copy.test.ts
  PASS (t) test/content-policy-disclaimer.test.ts
  PASS (t) test/content-policy-refused-topics.test.ts
  PASS (t) test/content-policy.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/languages.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/schema-check.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/validator.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer-picture.test.ts
  PASS (t) test/writer.test.ts
  REVIEW full (effort high): 804 changed source lines, over 200
  OK pre-review p6-f05-12-app-on-book-schema-2: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/book-model/book-schema.json (Extras.mcqs/qna); test/book-schema-2.test.ts:122 | On 2.0, `validate` (and so `validator.freeChecks`' `schema` check) no longer refuses a chapter's MCQ or QnA count. Only the writer's own schema now enforces 5 and 3. No "practice validator card" exists on the board. The work is recorded only as known-issues-f05 §7 bullet 1, and the card itself says "No card yet". Todo card `p6-f04-06-named-content-checks` still says "Book schema 1.1 already refuses wrong extras", and its AC1 counts failures are built on validate refusing "an extra's number". | Nothing fails today. `ai-text` checks every answer against the full writer schema in both modes, so generated chapters always have 5 MCQs and 3 QnA. But p6-f04-06's implementer will find that a 4-MCQ chapter raises no `counts` failure. And once edits or the put-back loosen the writer, nothing owns feature-04 AC8 for MCQs and QnA. Needs a follow-up card: update p6-f04-06's premise, or file the count-check card. |
| 2 | Low | src/modules/writer/schemas.ts:85 | `delete defs.HowToBody...steps.items.properties.workedExamples` is an equivalent mutant. `howToSchema` rebuilds a step from `title` and `text` only (:177-181), so this line changes no output. | With the line removed, every writer schema and variant I dumped stays byte-equal to 1.1. The line is dead today, kept only as a defensive step. |
| 3 | Low | src/modules/writer/schemas.ts:83 | The `WorksheetItem` description cut depends on the text "write:". Only AC3's word regex guards it, because the fixture drops every description. | A future 2.0.x wording of that sentence that uses none of the regex words would reach the prompt unnoticed. If "write:" vanished, the 2.0 sentence would survive and AC3 catches it (mutant 8 shows this). If the description were removed, `.replace` would throw and every writer suite would fail. So it is safe under the README's cp-and-npm-test refresh. |
| 4 | Low | knowledge-repo architecture/module-map.md:39 | The `book-model` row still says `Profile` is "schema 1.1's profile". It does not list `curriculum` or the new exported type `ExamFormat`. | A planner of the put-back card (`orders`' `profileOf` filling `curriculum`) who reads the map gets a stale interface. |

Notes:
- pre-review.sh --tests at e2aa7f4: OK, tier full, 33 files pass; app copy byte-equal to the knowledge repo's 2.0 schema; tsc clean; pending-rule clean; CI 52869230934 success.
- Test-first: 5 failing tests at 604f91e on behaviour; AC3/AC4 pass there by design.
- Q1: the strip is complete for every 2.0 addition that reaches the writer.
- Q2: fixture faithful; writer dumps from 5349072 and e2aa7f4 byte-equal.
- Q3: validate also accepts tasks, workedExamples, marks/assertion-reason with a curriculum; none can reach validate today.
- Q5: 9 of 10 strip-line mutants killed; the step workedExamples line is equivalent (finding 2).
- Not a chain card.
````
- Closure: Passed (round 1 `VERDICT: PASS`, one Medium, three Lows), 2026-12-31. Medium 1 filed as follow-up card
  `p6-f05-12-app-on-book-schema-2.m1-extras-count-check` (milestone B), with a correcting line in `p6-f04-06-named-content-checks`'
  handoff log. Lows folded (coordinator exception to rule 6, 2026-12-31): L2 a comment on the defensive step strip and L3 a test
  holding `WorksheetItem`'s description to 1.1's exact text (app `ae17f58`), L4 `architecture/module-map.md`'s `book-model` row
  (`curriculum`, `ExamFormat`). Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, AI keys emptied) as `8b0abac`
  on the app's master, branch head `d366540`; the merge commit's CI run:
  https://github.com/kindimelokids/ebook-app/actions/runs/52877663405 (Success). coordinator 2026-12-31: narrow merge suite
  (`test/book-schema-2.test.ts`, `test/book-schema-copy.test.ts`: 16 pass, the copy test skipped in the merge worktree, which has no
  knowledge repo beside it); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52876164984
  (`d366540`, Success).

## Handoff log

- 2026-12-31 planner: filed on the coordinator's brief (the app's copy is still 1.1 while the knowledge repo is 2.0;
  no open card brought it over). App read at `origin/master` `165471b` (read only): `writer/schemas.ts`,
  `book-model/*`, `test/book-schema-copy.test.ts`, `layout/templates/course.ts` `worksheetItem`,
  `library/migrations/001-library.sql`. Later-milestone cards holding `writer`/`book-model` were given this id in
  their `depends_on` (§Why these dependencies).
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `e2aa7f4`: FAIL, 1 problem(s); the card's tests 32 pass, 1 fail; review tier full (effort high). The one fail was `orders-form-complete.test.ts:189`'s 100 ms timing bound ("a long count of zeros then digits") at a 1-minute load of about 25; the file passes alone (23/23) and in CI, and this card touches no `orders` code. Re-run below.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `e2aa7f4`: OK, all checks passed; the card's tests 33 pass, 0 fail; review tier full (effort high).
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: implemented on `card/p6-f05-12-app-on-book-schema-2` from app master `5349072`; head
  `e2aa7f4`. Failing first: at `604f91e` (tests and fixture only, schema 1.1) 7 tests failed (AC1, AC2's five but the `schemaVersion`
  search, the copy test, schema-check's seven samples). With the 2.0 copy and no strip, AC3's three exact-shape tests and AC4's strict
  and JSON-refusal tests failed (5); with `withoutSchema2` all 16 pass. The fixture was recorded by a scratch script calling every
  export as the test's `SCHEMA_CALLS` does, at `5349072`; the test checks its keys against `SCHEMA_CALLS`. Decision 1 is as the card
  says: the worksheet keeps `items`. CI full suite Success on `8498214` (run 52868092941) and on `e2aa7f4`:
  https://github.com/kindimelokids/ebook-app/actions/runs/52869230934. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). head e2aa7f4, CI https://github.com/kindimelokids/ebook-app/actions/runs/52869230934 Success, tier full (high)
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: round 1 PASS; Lows folded (`ae17f58`), origin/master merged into the branch
  (`d366540`, CI https://github.com/kindimelokids/ebook-app/actions/runs/52876164984 Success); merged as `8b0abac` (merge CI
  https://github.com/kindimelokids/ebook-app/actions/runs/52877663405 Success). Follow-up: `p6-f05-12-app-on-book-schema-2.m1-extras-count-check`.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 1 PASS; Lows folded; 1 follow-up
