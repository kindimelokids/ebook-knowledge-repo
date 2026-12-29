---
id: p6-f03-01-write-course-book
title: "Write a Course book's outline and chapters as valid book content, in English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/book-model, ebook-app/src/modules/writer, ebook-app/src/modules/ai-text]
depends_on: [p6-f02-02-topic-check, p6-f02-02-topic-check.m1-gathered, p6-f02-02-topic-check.m2-gathered]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T16:15:12+0530
branch: card/p6-f03-01-write-course-book
created: 2026-12-29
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

- [ ] AC1 — Given a Course profile in English and one in Hindi and `ai-text`'s fake, when `outline` and then `writePart` for each chapter run and the parts are assembled, then `book-model.validate` accepts the content (schema 1.1, each chapter's `intro` present), it has as many chapters as the outline, the outline holds at most the spec's `chapterCap` K chapters (an outline over K is refused and asked again, at most 2 more calls as in AC4, then a typed failure; plan Risk 18), and the Hindi book's running text is in Devanagari.
- [ ] AC2 — Given content that breaks a rule the schema cannot express (a table row whose cell count differs from its columns; `copyrightPage.year` not the year of `createdAt`), when `book-model.validate` runs, then it refuses, naming the part (`book-schema.md` §What the schema does not check); `sectionsOf('course')` returns feature-05 §B's order and `pageRange(n)` returns `[n, n+2]`; `book-model` exports the `Profile` type of schema 1.1's `profile` (`type`, `language`, `pagesOrdered`, `tier`, `readerLevel`, `extrasOrdered`, `caseHeadingSet` for a case book, `topic`, `orderedAt`, `sensitiveTick`, `confirmedNotSensitive`, `topicCheckKinds`), which `jobSpec.profile` and `library.createBook` use (known-issues-f03 §4 finding 7).
- [ ] AC3 — Given DeepSeek's strict mode rejects keywords the book schema uses (`allOf`, `if`, `minItems`, ...), when `writer` asks for a part, then `ai-text` sends a schema strict mode accepts or uses JSON mode, and either way the answer is checked against the full `book-model` schema; `book-schema.json` is not loosened (`adr/known-issues-adr.md` §ADR 0004 round 1, finding 3).
- [ ] AC4 — Given an answer that is not valid JSON or fails the check, when `writePart` retries (at most 2 more calls), then each retry carries the check's own message, the best valid answer seen is kept, and a typed failure comes back only if none is valid (ADR 0004 B2); given `feedback` with a target word count, the part returned carries its words counted in code (B3).
- [ ] AC5 — Given the default settings, when `outline` and `write` run, then each goes to the routing row ADR 0004 §Settings names (DeepSeek `deepseek-flash`, any provider by setting), its usage is recorded by `metering` against the caller's `costRef` (plan §Generation interface), the key appears in no log, error or test output, and the tests run on the fake with no network.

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f1-image-count-per-chapter` round 1 fix: AC1 caps the outline at `chapterCap` K (plan Risk 18 (e)); loads Risk 18.
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC2 gains `book-model`'s `Profile` type with `caseHeadingSet` (`plans/feature-05-book-types.md` Risk 9; known-issues-f03 §4 finding 7); the map's `book-model` row lists it. No other criterion changed.
- 2026-12-29 coordinator edit: depends also on `p6-f02-02-topic-check.m1-gathered`. Its AC1 (Medium 2: the ai-text schema check skips `$ref`/`oneOf`/`pattern`, which book-schema.json uses) "must land before any writing card relies on the ai-text schema check"; both cards also hold `ai-text`.
- 2026-12-29 coordinator edit: depends also on `p6-f02-02-topic-check.m2-gathered`, for the same reason as m1. Its AC1-AC3 (a pattern or `$ref` cycle that crashes after the paid call, an untested `$defs` walk) "must land before any writing card"; AC4 puts the app's copy of `book-schema.json` in `book-model`, a module this card builds on.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
