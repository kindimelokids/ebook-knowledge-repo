---
id: p6-f03-01-write-course-book
title: "Write a Course book's outline and chapters as valid book content, in English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/book-model, ebook-app/src/modules/writer, ebook-app/src/modules/ai-text, ebook-app/test]
depends_on: [p6-f02-02-topic-check, p6-f02-02-topic-check.m1-gathered, p6-f02-02-topic-check.m2-gathered]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T16:15:12+0530
branch: card/p6-f03-01-write-course-book
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f03-01-write-course-book — Write a Course book's outline and chapters as valid content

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

From an order's profile (Course / workbook type, English or Hindi, N pages, tier, reader level, extras), `writer.outline(spec)` and `writer.writePart(spec, partRef, feedback?)` produce the book's content through `ai-text` (DeepSeek by setting, ADR 0004; a fake in tests), and the assembled content is valid against schema 1.1. It creates `book-model` (its types, `validate`, `sectionsOf`, `pageRange`, from `architecture/book-schema.json`) and `writer` (its prompt files), and adds the `outline` and `write` purposes to `ai-text`'s routing. Only the Course type: the other three come with feature 05's plan (`p5-04`), whose cards on these modules depend on this one. A surface split (`task-sizing.md` §Splitting, 3): verified at the modules' interfaces; generation calls them in `p6-f03-10`.

## Why these dependencies

`p6-f02-02-topic-check` creates `ai-text`, `metering`, `db` and the JSON Schema check this card uses, and is the only other card on `ai-text`; it follows `p6-f02-01`, which made the app and its test runner.

## Acceptance criteria

- [x] AC1 — Given a Course profile in English and one in Hindi and `ai-text`'s fake, when `outline` and then `writePart` for each chapter run and the parts are assembled, then `book-model.validate` accepts the content (schema 1.1, each chapter's `intro` present), it has as many chapters as the outline, the outline holds at most the spec's `chapterCap` K chapters (an outline over K is refused and asked again, at most 2 more calls as in AC4, then a typed failure; plan Risk 18), and the Hindi book's running text is in Devanagari.
- [x] AC2 — Given content that breaks a rule the schema cannot express (a table row whose cell count differs from its columns; `copyrightPage.year` not the year of `createdAt`), when `book-model.validate` runs, then it refuses, naming the part (`book-schema.md` §What the schema does not check); `sectionsOf('course')` returns feature-05 §B's order and `pageRange(n)` returns `[n, n+2]`; `book-model` exports the `Profile` type of schema 1.1's `profile` (`type`, `language`, `pagesOrdered`, `tier`, `readerLevel`, `extrasOrdered`, `caseHeadingSet` for a case book, `topic`, `orderedAt`, `sensitiveTick`, `confirmedNotSensitive`, `topicCheckKinds`), which `jobSpec.profile` and `library.createBook` use (known-issues-f03 §4 finding 7).
- [x] AC3 — Given DeepSeek's strict mode rejects keywords the book schema uses (`allOf`, `if`, `minItems`, ...), when `writer` asks for a part, then `ai-text` sends a schema strict mode accepts or uses JSON mode, and either way the answer is checked against the full `book-model` schema; `book-schema.json` is not loosened (`adr/known-issues-adr.md` §ADR 0004 round 1, finding 3).
- [x] AC4 — Given an answer that is not valid JSON or fails the check, when `writePart` retries (at most 2 more calls), then each retry carries the check's own message, the best valid answer seen is kept, and a typed failure comes back only if none is valid (ADR 0004 B2); given `feedback` with a target word count, the part returned carries its words counted in code (B3).
- [x] AC5 — Given the default settings, when `outline` and `write` run, then each goes to the routing row ADR 0004 §Settings names (DeepSeek `deepseek-flash`, any provider by setting), its usage is recorded by `metering` against the caller's `costRef` (plan §Generation interface), the key appears in no log, error or test output, and the tests run on the fake with no network.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface (`costRef`, `jobSpec.chapterCap`), §Risks row 18 | where this card sits; the cost reference; the chapter cap |
| `projects/ebook-generator/architecture/book-schema.md` §Editable fields and their limits, §How to read the schema, §What the schema does not check, §Versioning | the content written |
| `projects/ebook-generator/architecture/book-schema.json` | the schema `book-model` loads |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §B. Course / workbook, §F. Extras and the answer key | the Course parts and their order |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `book-model`, `writer`, `ai-text`), §Allowed calls | interfaces |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision, §The release bar, and what must change to clear it (rows B1-B4), §Settings | routing, the schema on the port, retries, length |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1, findings 2-11, and round 2, findings 2-6 | by the rule (`ai-text`, `writer`, `book-model`); AC3 is round 1, finding 3 |

Known-issues lists by the rule for `book-model`, `writer`, `ai-text` (re-run 2026-12-29): `known-issues-adr.md` §4 above; no other list or section names them.

## Out of scope

- The other three book types → `p5-04`'s cards (they depend on this one).
- Choosing word targets and fitting pages → `p6-f03-10`. The disclaimer page → `p5-03`.
- A paying tier's model: ADR 0004 Decision 5's release bar stays a gate before any paying tier (plan Risk 11); not carded.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-29 (round 1 fixes: see the last handoff line; the table below is the round 1 build, where the schema check was in `ai-text`: `book-model` now holds it, and the rank question in the last list is closed), 2 items fixed (a type error `tsc` found in `strictSchema`'s spread; `suggestedChapters` was exported and used only by its own file).

Branch `card/p6-f03-01-write-course-book`, head `7de23cc`, on master `884b48b`; pushed, not merged. Not a chain card. Commits: `61617ef` failing tests (AC1-AC5; run first: `book-model` and `writer` imports not found, 4 strict-schema assertions failing), `69a6ca1` code, `7de23cc` one export dropped. Full suite 189 pass, 0 fail, 0 skipped (before the last commit; `writer`, `book-model`, `ai-text` and `schema-check` tests re-run after it: 80 pass); `tsc --noEmit` clean; `npm run build` ok; `git status` clean. The diff touches `src/modules/book-model`, `src/modules/writer`, `src/modules/ai-text` (two files, below) and `test/` only; `package.json` is untouched, no dependency. No paid call (every test uses `fakeAdapter`, or a fake `fetch` for the two adapter-format tests); no key or `.env.local` read. `node_modules` is a real `npm ci`.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `src/modules/writer/index.ts` `outline`, `writePart`; `test/writer.test.ts` "AC1: a en / a hi Course book ..." (outline, each chapter, back cover, assembled by the test as `generation` will, then `book-model.validate` accepts; as many chapters as the outline; every chapter has its intro); "the Hindi book is asked for in Hindi ..." (prompts name Hindi and Devanagari, every paragraph mostly Devanagari); an English chapter for a Hindi book is refused by `checks.ts` `languageProblem` and asked again, 3 calls then `WriterError`; "an outline over the chapter cap K ..." (5 chapters, K 3: asked again with both numbers, 2 calls) and "stays over K ..." (exactly 3 calls, then `too-many-chapters`); K chapters accepted at once; a chapter holds exactly the extras ordered | Met |
| AC2 | `src/modules/book-model/index.ts` `validate(content, createdAt)`, `sectionsOf`, `pageRange`; `types.ts` `Profile` (all 12 fields of schema 1.1's `profile`); `test/book-model.test.ts`: a row with 3 cells under 2 columns is refused naming `body.chapters[0].extras.worksheet.items[3].rows[2]`; a year not the year of `createdAt` (UTC) is refused naming `copyrightPage.year`; a missing intro, a bad `createdAt`, a schema break (`cover.title`) and non-objects each name their part; the schema's two sample Course books pass; `sectionsOf('course')` is the opener, sections, summary, extras order; `pageRange(24)` is `[24, 26]` | Met |
| AC3 | `ai-text/schema-check.ts` `strictSchema` now reads a `$ref` as the shape it points to and a `const` as a one-value `enum`; before, it dropped both and sent strict mode empty shapes; `test/ai-text-strict-schema.test.ts` (4 tests; the 3 about `$ref` and `const` failed first). `test/writer.test.ts` "AC3: in strict mode ...": the tool schema holds only the 8 keywords strict mode accepts, every node has a `type`, `enum` or `anyOf`, no `null` type, every object lists all its keys as required, the beta address; a chapter with 2 tips passes strict mode but the full check refuses it and the writer asks again. "in JSON mode ...": `response_format` json and the chapter schema in the prompt, no `openerImage`, under 30 kB. "never changes the book schema": `bookSchema` is byte equal after a run and still holds `minItems`, `allOf`, `if` | Met |
| AC4 | `writer/index.ts` `ask`: at most 2 more calls; an invalid answer's own message goes in the next prompt ("was not valid JSON", "is missing summary"); a valid answer is kept, and with `feedback.targetWords` a valid answer off the target by more than 20% (`checks.ts` `LENGTH_TOLERANCE`) is asked for again with its words counted, the nearest to the target is returned; a failed or invalid later call returns the kept answer; `WriterError` only when none is valid (3 calls, never a 4th); `writePart` returns `{part, words}` with `words` from `checks.ts` `countWords`, equal to the test's own count. Tests: the 7 "AC4" tests | Met |
| AC5 | `test/writer.test.ts` "AC5": the calls go `outline`, `write`, `write`, `write` to the route `deepseek-flash` at the DeepSeek address (all five purposes and three tiers already route there: `ai-text/settings.ts` is unchanged); `AI_WRITE_STANDARD_MODEL` re-routes only the write calls; the profile's tier picks the row; every call, valid or not, is recorded with the caller's `costRef` (2 records for 2 calls); an error that holds the key comes back with no key in the message, stack or log lines; the topic and the titles reach the model as escaped JSON strings; the `fetch` of every `ai-text` in the file throws if called | Met |

**Choices this card made, for the reviewer** (the card and map left them open):
- The chapter and back-cover parts: `PartRef` for a Course book is `{kind: 'chapter', chapter}` and `{kind: 'back-cover'}`; `outline` returns `{title, chapters: [{title}]}` (the book's title is written with it). A chapter comes back without `openerImage` and without each section's `figure`: `images` makes the pictures and `generation` (`p6-f03-10`) adds them, the author's name (no module holds it yet) and `copyrightPage.year`, as `test/helpers/course-book.ts` `assemble` does. `writePart` reads the outline from `spec.outline`, and the spec carries `costRef`.
- `validate(content, createdAt)` takes the version's `createdAt` because the year rule compares it, and content alone does not hold it.
- `BookType` is `'course'` only; `Profile.type` is the schema's four-value enum.
- **A rank question for the coordinator.** `book-model` (rank 0, may call none) imports `schemaProblem` from `ai-text` (rank 2) through `ai-text/index.ts`, because the schema check lives in `ai-text` and the card names no other home. The map's rule 1 says a module imports only from a lower rank. The two clean ways out each touch more than this card may: move `schema-check.ts` into `book-model` (and `ai-text` imports it, rank-legal but the `ai-text` row lists only `metering`), or give `book-model` its own copy. Left as is, in one import line, and `schemaProblem` is the one new `ai-text` export. A follow-up card or a map edit should settle it.
- Hindi digits and the bracketed English terms (`p6-f12-03`) are not built; the Hindi check is that the running text is at least half Devanagari letters.
- `ai-text` gained two changes only: the `schemaProblem` export and the `strictSchema` change in AC3. `p6-f02-02-topic-check.m3-gathered` may meet them in `schema-check.ts`.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: FAIL, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/book-model/index.ts:1; src/modules/ai-text/index.ts:10 | `book-model` (rank 0, may call none) imports `schemaProblem` from `ai-text` (rank 2). That breaks module-map §Allowed calls. It also adds `schemaProblem` to `ai-text`'s public interface, which the map row does not list. The card records the import as an open question, but the import is still a broken map rule, not an allowed limitation. Fix (a) fits the map: the schema check moves to `book-model`, which owns the schema, and `ai-text` imports it from there. That import is legal by rank. The coordinator adds `book-model` to `ai-text`'s "May call" row. The code change stays inside this card's declared modules. Fix (b) does not fit. The map says `book-model` "validates content against them", and AC1-AC3 need `book-model.validate` to check schema 1.1. `library` and `validator` may call `book-model` but not `writer`, so under (b) they would get no schema check. | Importing `book-model` loads `ai-text`, then `metering`, then `db`, then `pg`: 13 `pg` modules were in the require cache after a bare import. So `layout` and `render` (may call `book-model` but not `db`) load the Postgres driver, and any client component that imports `book-model` would bundle it for the browser. Any edit to `ai-text/schema-check.ts`, which `p6-f02-02-topic-check.m3-gathered` will make, changes what `book-model.validate` accepts. Two modules change together for one behaviour, which the rubric names as a High boundary leak. |
| 2 | Medium | src/modules/book-model/index.ts:63; architecture/module-map.md:40 | The code has `validate(content, createdAt)` with `createdAt` required. The map row says `validate(content)`. The author's reason holds (book-schema.md places the year rule "in one version"), but the map was not changed. `validator.freeChecks`'s `schema` check has no `createdAt` to pass. | Called as the map says, `validate(sampleContent)` returns `createdAt "undefined" is not a date-time` for every valid book (I ran this). `tsc` would catch it at compile time, so Medium. The map row needs a coordinator edit. |
| 3 | Medium | src/modules/book-model/index.ts:69 | The year rule compares against the year of `createdAt` in UTC. This choice is not among the card's recorded choices or in book-schema.md, yet the schema's own examples write `createdAt` with a +05:30 offset. | A version made at `2027-01-01T02:00:00+05:30` must carry year 2026. If `p6-f03-10` sets the year the Indian user sees (2027, AC5 "the year the version was made"), `validate` refuses a correct book. The test "the year is the year of createdAt in UTC" fixes a rule across cards that no document states. |
| 4 | Medium | src/modules/writer/checks.ts:32-36; src/modules/writer/index.ts:92-98 | The Devanagari check reads only the intro, paragraphs, callouts and summary. Titles, section headings and all extras are skipped, and the outline has no language check. | With the fake: a Hindi chapter whose title, section headings and all five extras (tips, worksheet, MCQs, QnA, checklist) are English is accepted in 1 call. An English outline (book title and chapter titles) for a Hindi book is accepted in 1 call. The validator's `language` check (`p6-f12-02`) would catch this later, at the cost of a paid regeneration. |
| 5 | Medium | test/book-model.test.ts:17-26 | The table rule is tested only for a row with more cells than columns. | With `row.length !== columns` changed to `>`, all 80 targeted tests still pass. A regression that accepts a row with too few cells, the likely model error, would ship. The code itself is correct: a 1-cell row under 2 columns is refused. |
| 6 | Medium | test/helpers/course-book.ts (new) | The card adds a file under `test/helpers/` but its `modules:` and ACs do not name `ebook-app/test`. ADR 0010 Decision 9 and module-map §Files no module owns require that. The `m1` and `m2` cards did list it. | No failure scenario identified. The file is new, and the one other card holding `ebook-app/test` (`p6-f04-01-dated-disclaimer-wording.m1-gathered`, in review) does not touch it. |
| 7 | Low | src/modules/writer/checks.ts:8-13 | `countWords` counts enum values (`tip`, `key-point`, `write`, `table`) as words. | The sample chapter has 7 such values counted as words. That is negligible against the 20% tolerance. |
| 8 | Low | src/modules/ai-text/schema-check.ts:316 | `strictSchema` refuses a recursive `$ref` with a plain `Error` thrown inside the adapter. `complete()` reports it as `AiTextError('failed')`, a provider failure, not as a caller bug as `unsupportedKeyword` does. | Only for a recursive schema that reaches data, which the book schema does not have. No paid call is made. |
| 9 | Low | test/book-model.test.ts | No test name mentions AC2, though the tests themselves cover it. | Naming only. |

Notes: Full suite on the branch (7de23cc): 189 pass, 0 fail, 0 skipped. Merged without a commit onto master 8e07e63, no conflict: 207 pass, 0 fail (tests/f02-quote skipped by PENDING). tsc clean, build ok, git status clean, real npm ci. Tests first: 61617ef holds only tests. No .only, skip or TODO. No new dependency. Mutation testing: 16 mutants, 14 killed; every pageRange, validate and strictSchema mutant killed; survivors table `>` (row 5) and isObject accepting arrays (no practical difference). strictSchema recursion bounded per path; strict chapter schema 10,054 B vs 5,284 B; never conflicts with the full check. m1/m2 tests pass. Writer with the fake: invalid answers and empty outline retried with the check's message, typed failure after 3 calls, every call metered against costRef. Chapter hint round(N/7) clamped to [1, K]. pageRange [n, n+2]. AC1-AC5 otherwise met. Not verified: DeepSeek accepting the strict schema (needs a paid call). No key read; no paid call.
````

- Round 2: PASS, 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/checks.ts:33-36 (`languageProblem`) | The ratio is not the rule the card records ("at least half Devanagari letters"). The numerator counts every Devanagari code point, including vowel signs, virama, anusvara and digits. The denominator counts only `\p{L}`. So the Devanagari share comes out about 1.6x too high, and the real threshold is about 37% Devanagari letters. The doc comment also says "“quoted” English is allowed", but the code does not exempt quoted text. | With the fake, a Hindi chapter whose intro, summary and 1 of its 3 sections are the English sample has 428 Latin and 349 Devanagari letters (45% Devanagari). The check scores it 0.75, and it is accepted in 1 call. `Read the किताबें` passes, though only 30% of its letters are Devanagari. An outline with 3 of its 5 chapter titles in English is accepted. In the other direction, the heading `मेनू में “Format Cells and Number Formatting” चुनें` is refused, although the doc comment allows quoted English. The validator's `language` check (`p6-f12-02`) catches the lax cases later, at the cost of a paid regeneration, so Medium. |
| 2 | Medium | test/writer.test.ts:113-129; src/modules/writer/index.ts:120 | Three of the language checks have gaps in their tests. | Each of these mutants passes all 80 targeted tests: (a) the back-cover `languageProblem` call replaced by a no-op; (b) the outline's `title` group dropped from `outlineGroups`; (c) its `chapter titles` group dropped; (d) the 0.5 threshold changed to 0.3. The only outline test is an outline wholly in English, and no test sends an English back cover for a Hindi book. A regression that drops the back-cover check would ship, and an English back cover would be accepted for a Hindi book. |

Notes: Round 1 closed, checked against the file. High 1 fix (a) done: a bare import of book-model loads only index.ts, schema-check.ts and book-schema.json, no pg in the require cache; the child-process test is real (adding an ai-text or pg import fails it); ai-text has no schemaProblem export (re-export mutant caught); no file imports ai-text/schema-check; moved file differs only in one error-message prefix; m1/m2 schema-check tests pass unchanged. Mediums 3, 5, 6 and Lows 7, 8, 9 closed (table > and < mutants caught). Medium 4 closed per group, with finding 1 as the remainder; one English heading among Hindi is acceptable against AC1. Medium 2 and the High 1 map rows routed to p6-f02-map-sync-2. Year rule correct at the year boundary for +05:30, -05:30, -00:30, +14:00, -12:00, Z, lowercase z/t, a leap second, -00:00; malformed offsets refused as not a date-time; UTC mutant caught. Low 8: recursive schema in strict mode gives a plain Error before any adapter call or metering record; caught by test. Tests first: 49cc7e7 tests only, 15 fail. Branch 1dc2d36: 201 pass, tsc clean, build ok. Trial merge onto 721b23a: 223 pass, f02 suites skipped, tsc and build ok, aborted. Real npm ci; not a chain card; no .only, skip or TODO. DeepSeek strict-schema acceptance not verified (needs a paid call). No key read, no paid call, worktree removed.
````

- Closure: Passed. Findings 1-2 to `p6-f03-01-write-course-book.m1-gathered`; merged at 4a73c11.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f1-image-count-per-chapter` round 1 fix: AC1 caps the outline at `chapterCap` K (plan Risk 18 (e)); loads Risk 18.
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC2 gains `book-model`'s `Profile` type with `caseHeadingSet` (`plans/feature-05-book-types.md` Risk 9; known-issues-f03 §4 finding 7); the map's `book-model` row lists it. No other criterion changed.
- 2026-12-29 coordinator edit: depends also on `p6-f02-02-topic-check.m1-gathered`. Its AC1 (Medium 2: the ai-text schema check skips `$ref`/`oneOf`/`pattern`, which book-schema.json uses) "must land before any writing card relies on the ai-text schema check"; both cards also hold `ai-text`.
- 2026-12-29 coordinator edit: depends also on `p6-f02-02-topic-check.m2-gathered`, for the same reason as m1. Its AC1-AC3 (a pattern or `$ref` cycle that crashes after the paid call, an untested `$defs` walk) "must land before any writing card"; AC4 puts the app's copy of `book-schema.json` in `book-model`, a module this card builds on.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: built test-first on `card/p6-f03-01-write-course-book` (`61617ef` red, `69a6ca1`, `7de23cc`). Done: AC1-AC5; `book-model` (types, `validate`, `sectionsOf`, `pageRange`), `writer` (`outline`, `writePart`, its prompts), and in `ai-text` the `schemaProblem` export and `strictSchema` reading `$ref` and `const`. Next: review (`reviewer-code`), then merge. Open for the coordinator: the `book-model` to `ai-text` import (Pre-flight, last list), and `m3-gathered` touches `schema-check.ts` too. Paid calls: none. Keys: none read.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to in-progress/. 
- 2026-12-29 coordinator edit (round 1, Medium 6, run by the implementer on the coordinator's instruction): `modules:` gains `ebook-app/test` (ADR 0010 Decision 9: the card writes `test/*.test.ts` and `test/helpers/`). Module guard checked by hand against `in-progress/` and `review/`: `p6-f04-01-dated-disclaimer-wording.m1-gathered` (review) holds `ebook-app/test` whole, and `p6-f02-pending-test-suites.m1-gathered` (in progress) holds `ebook-app/test/package-scripts.test.ts`; this card edits `test/book-model.test.ts`, `test/writer.test.ts`, `test/schema-check.test.ts`, `test/ai-text-strict-schema.test.ts` and `test/helpers/course-book.ts`, `loaded-modules.ts`, none of which they touch, so the overlap is recorded, not a conflict.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: round 1 fixes, test-first on the same branch (`card/p6-f03-01-write-course-book`; tests red in the first commit after `7de23cc`, code in the next; head is the branch tip). Done: High 1 fix (a): `schema-check.ts` moved to `book-model` (`schemaProblem`, `unsupportedKeyword`, `strictSchema`, type `JsonSchema`), `ai-text` imports it and no longer exports `schemaProblem`; a test loads `book-model` in a child process and finds no module outside `src/modules/book-model/` (no `ai-text`, `metering`, `db`, `pg`). Medium 3: the year is the calendar year at the offset written in `createdAt` (`validate`'s doc comment, README, tests for +05:30 and -05:00). Medium 4: the Hindi check runs per group on the title, section headings, running text, each extra, and the outline's title and chapter titles. Medium 5: a too-few-cells row test. Medium 6: `ebook-app/test` added to `modules:` (line above). Low 7: `kind` names are not words (`countWords`, `prose`). Low 8: a recursive schema in strict mode is a plain `Error` from `complete` before any call. Low 9: the `book-model` tests carry `AC2:`. Medium 2 and the map edits from High 1 (`book-model` in `ai-text`'s "May call", `validate(content, createdAt)`, `schemaProblem` out of the `ai-text` row): not edited, routed to `p6-f02-map-sync-2`. Full suite 201 pass, 0 fail, 0 skipped; `tsc` and `build` ok; `git status` clean; a trial merge onto `ebe800b` is clean (aborted). `p6-f02-02-topic-check.m3-gathered` must now edit `book-model/schema-check.ts`. Paid calls: none. Keys: none read. Next: round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 2). 
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: closed. Round 2 PASS; findings 1-2 seeded as `p6-f03-01-write-course-book.m1-gathered`; `p6-f02-02-topic-check.m3-gathered` `modules:` gains `book-model`. Merged `--no-ff` in a throwaway worktree onto master `26c5311`: full suite 230 pass, 0 fail, 1 skipped (the knowledge-repo schema copy check, no knowledge repo beside the worktree), `tsc` and `build` ok; pushed as `4a73c11`; remote branch deleted.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to done/. Passed: round 2 VERDICT: PASS
