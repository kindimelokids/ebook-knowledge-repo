---
id: p6-f05-12-app-on-book-schema-2
title: "Read book schema 2.0 in the app, while every writer schema still asks for 1.x shapes only, so strict mode never refuses a chapter over a 2.0-only field"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/book-model, ebook-app/src/modules/writer/schemas.ts, ebook-app/test/book-schema-2.test.ts, ebook-app/test/fixtures/writer-schemas-1.1.json, ebook-app/test/schema-check.test.ts, ebook-app/test/book-model.test.ts]
depends_on: [p6-f05-05-write-picture-book, p6-f05-01-write-case-book.m1-key-pages-by-kind, p6-f05-01-write-case-book.m3-per-part-language]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-31T05:30:50+0530
branch: card/p6-f05-12-app-on-book-schema-2
created: 2026-12-31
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 planner: filed on the coordinator's brief (the app's copy is still 1.1 while the knowledge repo is 2.0;
  no open card brought it over). App read at `origin/master` `165471b` (read only): `writer/schemas.ts`,
  `book-model/*`, `test/book-schema-copy.test.ts`, `layout/templates/course.ts` `worksheetItem`,
  `library/migrations/001-library.sql`. Later-milestone cards holding `writer`/`book-model` were given this id in
  their `depends_on` (§Why these dependencies).
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
