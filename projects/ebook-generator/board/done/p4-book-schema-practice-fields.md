---
id: p4-book-schema-practice-fields
title: "Book schema: practice counts per book, exam formats with marks, worked examples, worksheet answers"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/book-schema.md, projects/ebook-generator/architecture/book-schema.json, projects/ebook-generator/architecture/book-schema-notes.md]
depends_on: [p2-q4-practice-mix-by-type.f1-book-schema-practice]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-31T01:13:01+0530
branch: 
created: 2026-12-31
review_round: 2
review_lines: 1
---

# p4-book-schema-practice-fields — Book schema: practice counts per book, exam formats with marks, worked examples, worksheet answers

## INDEX
1. [Goal](#goal) — what the bump must make storable
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Bump the book schema so that a version can hold the practice feature-05-practice.md (AC32 to AC41) asks for, as its
§Changes other files need's book-schema row names it. Today `Extras.mcqs` is fixed at 5 and `.qna` at 3
(book-schema.json:379-382), and there is no field for the exam formats or their marks, a case-based passage, a worked
example's five parts, AC37's matching and graph tasks, a worksheet task's answer, or a curriculum book's exam formats.
After this card the `book-model` planning card can copy one reviewed schema into the app.

## Acceptance criteria

- [x] AC1 — Given book-schema.json after the bump, when it is read, then `Extras.mcqs` and `.qna` carry no fixed
      `minItems`/`maxItems` of 5 and 3 (the per-book counts of AC32 to AC34 are the validator's, feature-04 AC8), while
      3 tips, 4 checklist statements and 1 worksheet a chapter stay fixed (AC32, AC37); book-schema.md's fixed-counts
      list and field trace say the same.
      *Met:* `Extras.mcqs` and `.qna` are `minItems: 1`, no maximum; tips 3, checklist 4 and the one worksheet stay
      fixed; book-schema.md §Editable fields' fixed-counts list ("Per book") and §Field trace say so, C6 revised.
- [x] AC2 — The schema has one item kind per exam format (MCQ, assertion-reason, short answer, numerical, case-based,
      long answer), each carrying its marks; a case-based item its passage and 2 to 4 questions, each with an answer; a
      numerical its model answer in AC36's five parts; and a sample book in `examples` that validates with one of each.
      *Met:* `Mcq` (+`marks`), `AssertionReason`, `MarkedQna` (in `shortAnswers`, `longAnswers`), `Numerical`
      (`modelAnswer` a `WorkedExample`), `CaseBased` (`passage`, 2 to 4 `questions` each with `answer`), each with
      `Marks`; `sample-course-curriculum-en` (2.0) holds one of each and validates (book-schema-notes.md, run 2026-12-31).
- [x] AC3 — A course section and a how-to step can hold a worked example with its five labelled parts (Given, Formula,
      Substitution, Answer, Check, AC36); a worksheet task can be each of AC37's five kinds and carries its answer (AC38);
      a version records whether it is a curriculum book and, if so, its exam formats and their marks (AC33, AC41).
      *Met:* sections' and steps' optional `workedExamples` (`WorkedExample`: `given`, `formula`, `substitution`,
      `answer`, `check`, all required); `Worksheet.tasks` of `WorksheetTask` (table, blanks, match, graph, draw), each
      with its answer; `Profile.curriculum.examFormats` of `ExamFormat` (format, marks), course books only.
      Must-pass "a step holds a worked example"; the sample covers the section and the five task kinds.
- [x] AC4 — book-schema.md §Versioning records the new version and decides minor or major with its reason (the fixed
      counts are among what a 1.x consumer may rely on today), and, if major, what `book-model`'s upgrade of older
      documents must do; every other sample still validates; book-schema.md stays at or under 300 lines with its INDEX.
      *Met:* §Versioning: **2.0, major** (C21; lifts the 1.x fixed counts, retypes `mcqs`' items, new task kinds), the
      upgrade's five rules, and the numbering with ADR 0014 (1.2 never issued; its `diagram` lands as 2.1, minor). The
      six 1.x samples validate unchanged. book-schema.md 291 lines, INDEX of 11 unchanged.
- [x] AC5 — *Error path:* book-schema-notes.md's broken books (not `examples`, whose samples must all be valid) include
      a document the new schema refuses (an exam-format item with no marks, or a worked example missing a part), and its
      validation run shows each refused; its must-fail case "chapter 1 has 4 MCQs", which passes once `minItems` 5 is
      gone, is replaced by a case the new schema refuses.
      *Met:* 18 new must-fail cases on the 2.0 sample and 4 on the others, each refused, among them "a short-answer
      item with no marks", "a numerical with no marks", "a section's worked example missing its Check", "a step's
      worked example missing its Given"; "chapter 1 has 4 MCQs" moved to must-pass, replaced by "chapter 1's MCQs an
      empty list". Each new refusal traced to its rule's schema path.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/specs/features/feature-05-practice.md` §Acceptance criteria (AC32 to AC38), §Changes other files need (the book-schema and `book-model` rows) | what must be storable |
| `projects/ebook-generator/architecture/book-schema.md` | fixed counts, field trace, §Versioning |
| `projects/ebook-generator/architecture/book-schema.json` (lines 1 to 936, the schema; samples after) | the defs to change |
| `projects/ebook-generator/architecture/book-schema-notes.md` | the validation run and its broken books (AC5) |
| `projects/ebook-generator/adr/0014-drawn-diagrams.md` (:53, :102) | proposed; also targets schema 1.2 |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p2-q4-practice-mix-by-type, bullets 10 and 11 | what follows in `book-model`, `writer`, `layout`, `render` |

## Out of scope

- Note: ADR 0014 (proposed) also targets schema 1.2 (it adds `diagram`); number the two bumps together, so they do
  not both claim 1.2 or decide minor or major apart (round 1 finding 6 of the spec card).
- The app's copy in `ebook-app/src/modules/book-model/` and any upgrade code → the `book-model` planning card
  (known-issues-f05 bullet 10).
- `writer`, `layout`, `render` changes → known-issues-f05 bullet 11's planning cards.
- The per-book counts' rule itself (feature-04 AC8, a `validator` card).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (Schema card; ADR, module-map, cost and
      prototype items n/a) on 2026-12-31, 0 items fixed: every new field typed (`$ref`, `type` or `const`), required
      lists explicit; the seven samples validate, run with jsonschema 4.26.0 (book-schema-notes.md, output reproduced
      by the documented command); §Versioning states 2.0's reliance, upgrade and ADR 0014 numbering. No accepted ADR
      contradicted; ADR 0014 (proposed) not edited.
- Residual risks for the reviewer: (1) ADR 0014's E14 prototype (`prototypes/drawn-diagrams/writer-strip.test.mjs`)
  reads this schema; on 2.0 its tests 3, 6, 7 of 8 fail on `workedExamples` in the writer's clones, none on `diagram`
  (recorded in §Versioning; its schema card re-bases them). (2) `board/todo/p6-f05-05-write-picture-book.md` loads
  "book-schema.json lines 1-936"; the schema is now lines 1 to 1395. (3) The 2.0 sample's physics and wording are
  this card's own, not checked by a teacher.
- Round 1 fixes (2026-12-31): **High 1**: book-schema.md §Versioning's leak note rewritten as "What reaches
  `writer`", checked against app `writer/schemas.ts` at `751642e` (read only): a section's `workedExamples`,
  `Mcq.marks`, the `AssertionReason` branch and `Worksheet.tasks` reach the chapter writers; the four exam-format arrays
  do not (`EXTRAS`, :5, :64-72), nor a step's `workedExamples` (`howToSchema`'s allow-list, :146-159); what the writer
  strips and later puts back, and why strict mode fails otherwise. **Mediums 2, 3** copied word for word to
  `architecture/known-issues-architecture-part3.md` (M2 also pointed to from `adr/known-issues-adr-part2.md` §ADR 0014).
  **Lows 4, 5** folded (coordinator exception to rule 6, 2026-12-31): typing_extensions 4.15.0 in the notes' route;
  `p6-f05-05-write-picture-book`'s schema range now lines 1-1395 with `WorksheetTasksFrom20`. book-schema.md 300 lines.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/architecture/book-schema.md:199-201 | The leak note sends the `book-model` and `writer` cards after the wrong fields. It says the writer's schemas take "`Extras.properties` whole, so `workedExamples` and the exam-format arrays reach them". That is wrong for the arrays: app `writer/schemas.ts` `orderedExtras` copies only the five 1.x names (`EXTRAS`, :5, :64-72), so `shortAnswers`, `numericals`, `caseBased` and `longAnswers` never reach the writer. The note also leaves out three 2.0 shapes that do reach it through `mcqs` and `worksheet`: `Mcq.marks`, the `AssertionReason` branch of `mcqs` items, and `Worksheet.tasks` beside `items`. | I checked this in a temp copy of app `origin/master` (751642e) with the 2.0 schema in place of `book-model/book-schema.json`, then ran `strictSchema(chapterSchema(profile of sample-course-en))`. MCQ items come back with `required: [question, options, answer, explanation, marks]`. The worksheet comes back with `required: [title, instructions, items, tasks]`. Section `required` includes `workedExamples`. Then the 2.0 schema itself, via jsonschema, refuses a plain MCQ with `marks` in a book with no curriculum (`ExamFormatsMatchOrder`, `not`). It also refuses a worksheet holding both `items` and `tasks` (`oneOf`). So with `AI_SCHEMA_MODE=strict`, every chapter of a course book with MCQs or a worksheet ordered is refused, regenerated and refused again: the attempt fails. In JSON mode (the default) the model is still offered these shapes, and any it uses is refused. A card that strips only what this note names ships that failure. |
| 2 | Medium | projects/ebook-generator/architecture/book-schema.md:205-207 | The note that ADR 0014's E14 prototype now fails 3 of 8 tests is written only here. It is not in `prototypes/drawn-diagrams/README.md:105`, which still says "8 pass", nor in `writer-strip.test.mjs:2`, which still says "byte-identical to the app's" schema. It is not under `adr/known-issues-adr.md` §ADR 0014 either, and no ADR 0014 schema or acceptance card exists on the board to "re-base them". | I re-ran the prototype in a temp copy: 8/8 pass on the parent commit's schema, and 3 fail on 2.0, all on `workedExamples`. Whoever next grades or accepts ADR 0014 re-runs the prototype as reviewer-architecture requires. They see its evidence broken, with nothing in the ADR's own files that explains why. |
| 3 | Medium | projects/ebook-generator/architecture/book-schema.md:180-182 vs :194-199 (rule 5); book-schema-notes.md must-pass "chapter 1 has 7 MCQs and 4 QnA" and "a 1.1 book's version 2 with 2.0 tasks" | The reliance list says a consumer may rely on the fixed counts "within one major version". But 2.0 accepts a document labelled 1.1 that has 7 MCQs, or a 2.0 worksheet with `tasks`, and rule 5 tells writers to produce exactly that. The schema also still lets a new version of a 1.x book hold 1.x `items`, `write` included, which is the shape of the name and date fields AC37 forbids. | A `book-model` upgrade that picks the 1.x path from `schemaVersion`, as the reliance list invites, gets a 2.0-shaped version under a "1.1" label and handles it wrongly. A rewrite of a 1.x book can store a `write` name field, and the schema accepts it. |
| 4 | Low | projects/ebook-generator/architecture/book-schema-notes.md:110 | The documented route leaves out `typing_extensions`. On CPython 3.12, referencing 0.37.0 needs it (`TypeVar(default=...)`). | With exactly the five listed packages on `PYTHONPATH`, the run stops at `TypeError: 'default' is an invalid keyword argument for typevar()`. It works once uv's cached typing_extensions 4.15.0 is added. |
| 5 | Low | board/todo/p6-f05-05-write-picture-book.md:74 | The stale "lines 1-936" range is noted only in this card's residual risks; nothing reaches that card. The cost is small: the defs it names are still inside 1-936, and the card also loads §How to read the schema, which now says 1 to 1395. | The picture-book writer does not see `WorksheetTasksFrom20` (:1371). In a 2.0 document it may write a Let's talk and play worksheet with `items`, which the schema refuses. |

Notes:
- Scope: commit 87838f6d; feature-05 AC32-AC41 and §Changes; ADR 0014 (proposed); known-issues-f05 §7.
- Versioning: major is right; 1.2 never issued and diagram as 2.1 consistent.
- Fields: every §Changes field present. Rules: 20 own probes against AC33/AC35/AC37/AC41 behave as the spec says.
- Validation re-run (typing_extensions added): 7 samples valid, 42 must-fail refused, 11 must-pass accepted; output matches committed output line for line.
- Routing: strict-mode leak routed but described wrongly (1); prototype breakage and stale range not routed (2, 5).
````


- Round 2:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/architecture/book-schema.md:211-212 | The put-back plan limits worked examples to "formula sections and steps", but it puts back "the four arrays in `orderedExtras` when recorded" with no per-chapter condition. `numericals` needs one: F05P AC34 says "none if none does" teach a formula, and the schema's own `numericals` description and `ExamFormatsMatchOrder` say the same. `strictSchema` makes every property required, and `Extras.numericals` has `minItems: 1`. So a book-wide put-back forces at least one numerical into every chapter. | Take a curriculum book whose list records the numerical format, such as F05P AC33's CBSE example, and give it a chapter that teaches no formula ("life processes"). Strict mode forces `numericals` into that chapter. If the model returns `[]`, the writer's schema check refuses it. If it writes numericals, the validator fails it under AC34/AC41. Either way the chapter is regenerated, fails again, and the attempt fails. This is Medium, not High: AC34's must-hold for a chapter without numericals would show up in the writer card's own tests. |
| 2 | Low | projects/ebook-generator/architecture/book-schema.md:209-210 | The strip removes `Worksheet.items` but does not say what happens to `Worksheet`'s `oneOf`. The `Worksheet` def has `required: []`. If a planner drops the `oneOf` along with `items`, `tasks` becomes optional in JSON mode. | In JSON mode (the default), a worksheet holding only `title` and `instructions` passes the writer's schema. It is then refused by `WorksheetTasksFrom20` when the full document is validated, which costs a regeneration. Strict mode is not affected, because every property is required there. |

Notes:
- High 1 closed and checked against app 751642e schemas.ts / schema-check.ts; the bullet names every 2.0 change that reaches the writer.
- Strict-mode behaviour reproduced before and after the strip in a temp copy (removed); after the strip, sections, MCQs and worksheet require only the 1.x-safe fields plus `tasks`.
- Plan sound against AC32-AC41 apart from finding 1.
- book-schema.md exactly 300 lines, INDEX exact; Mediums routed byte-identical; Lows folded.
- Not re-run: jsonschema sample validation (85a1fafb changed only prose).
````

- Closure: Passed (round 2 `VERDICT: PASS`), 2026-12-31. Medium 1 and Low 2 copied word for word to `architecture/known-issues-architecture-part3.md` §p4-book-schema-practice-fields round 2, findings 1-2 (product document, rule 6). No app merge: a knowledge-repo card.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: created by the spec-writer of
  `p2-q4-practice-mix-by-type.f1-book-schema-practice` (its §Changes other files need's book-schema row).
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). schema 2.0 written and validated; awaiting reviewer-architecture round 1
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: released to in-progress/. round 1 FAIL
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 2). round 1 fixes: High 1 rewritten against writer/schemas.ts; M2, M3 to known-issues; L4, L5 folded
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: released to done/. round 2 PASS
