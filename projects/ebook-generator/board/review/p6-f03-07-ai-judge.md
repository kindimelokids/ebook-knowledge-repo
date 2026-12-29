---
id: p6-f03-07-ai-judge
title: "Judge a book's chapters with the AI judge: each passes only with 4 or more on every criterion"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/validator, ebook-app/src/modules/ai-text]
depends_on: [p6-f03-06-free-checks-decide]
milestone: M2
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-29T22:51:55+0530
branch: card/p6-f03-07-ai-judge
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f03-07-ai-judge — Judge a book's chapters with the AI judge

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

`validator.judge(content, parts?, costRef)` scores each chapter on feature-04's four criteria through `ai-text`'s `judge` purpose (DeepSeek locally, ADR 0004) and passes a chapter only with 4 or more on each. Pictures marked as stand-ins are not judged (ADR 0005 Decision 7). It extends `validator` and adds the `judge` purpose to `ai-text`.

## Why these dependencies

`p6-f03-06` creates `validator` and its reports table; it follows `p6-f03-01`, the card before it on `ai-text`.

## Acceptance criteria

- [ ] AC1 — Given content and the judge's fake, when `judge` runs, then each chapter gets a score from 1 to 5 for simplicity at the reader level, accuracy, repetition and fit to the topic, and the medical, legal or financial kinds found; a chapter passes only with 4 or more on each (feature-04 AC16, AC17; SPEC N6; `known-issues-adr.md` §ADR 0004 round 2, finding 3).
- [ ] AC2 — Given `judge` as its own routing purpose (ADR 0004 Decision 6), when it runs on default settings, then it goes to DeepSeek, its usage is metered against `costRef`, and its answer is checked against the judge's schema; an invalid answer is retried once, then the report says `unavailable`, which never passes (feature-04 AC21).
- [ ] AC3 — Given pictures marked `standIn`, then none is sent to the model and each image check is recorded `skipped: stand-in`, neither passed nor failed (ADR 0005 Decision 7); no picture goes to `ai-text` in this card (`known-issues-adr.md` §ADR 0004 round 1, finding 4).
- [ ] AC4 — Given an English and a Hindi book, then simplicity is judged for that language and reader level, and the report, stored beside the free checks' in `validator_reports`, names each failing chapter with the judge's reason, for use as regeneration feedback.
- [ ] AC5 — Given the test fake told to fail a chosen chapter on a chosen call, when `judge` runs there, then that chapter fails, so generation's tests can force a regeneration (plan §Generation interface).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface (`judge`) | the report shape |
| `projects/ebook-generator/specs/SPEC.md` §F4, §Non-functional requirements (N6, N7) | the judge's job |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §C. AI judge, §D. Regeneration and attempts (AC21) | criteria, the mark, a judge that cannot run |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision (4, 6), §Settings | the judge purpose |
| `projects/ebook-generator/adr/0005-image-ai.md` §Decision (7) | the stand-in rule |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `validator`, `ai-text`) | interfaces |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface | `freeChecks`' 4th argument and `results`; `judge`'s `marks` (map A15) |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §2, §4, §6 | by the rule (`validator`, `ai-text`); AC1 cites §4 r2 finding 3, AC3 §4 r1 finding 4 |
| `projects/ebook-generator/specs/features/known-issues-f04.md` whole | by the rule (its header names `validator`); accounted in the plan |

Known-issues lists by the rule for `validator`, `ai-text` (re-run 2026-12-29): the two above.

## Out of scope

- The disclaimer page from the judge's kinds (feature-04 AC24-AC26) → `p5-03`. Readability limits per language → `p5-03`.
- Judging real pictures (image input on `ai-text`) → after `p4-09`. An independent judge model for a paying tier → ADR 0004's bar (plan Risk 11).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-29, 1 item fixed (a mutant on "only an invalid answer is retried" survived; the provider-failure test now asserts 1 call).

Branch `card/p6-f03-07-ai-judge` at ebook-app `995b06b` (tests first at `2681a75`, failing on the missing exports; implementation after). Full `npm test` 333/333, `tsc --noEmit` and `npm run build` clean, `git status` clean. Fake adapters only; no network, no key read.

| AC | Evidence (test/validator.test.ts unless named) |
|---|---|
| AC1 | "each chapter gets four scores ... passes with 4 or more"; four "a 3 on <criterion> fails the chapter, a 4 passes it"; "the kinds a chapter holds are recorded for each chapter" |
| AC2 | "on default settings the judge goes to DeepSeek as its own purpose, metered against the costRef" (route deepseek / deepseek-flash, purpose judge, 4 metering rows with the costRef); "an invalid answer is asked for once more"; "two invalid answers ... unavailable ... no third call"; "answers that are not JSON"; "a provider that fails or times out ... unavailable" (1 call, no key in the report); no-chapter and bad-part cases are unavailable or not passed. test/ai-text.test.ts: the judge schema's 1-5 bounds, kinds enum, no extra key |
| AC3 | "pictures marked as stand-ins are not judged": rows `skipped: stand-in`, a real picture `not-checked`, report passes, no prompt holds `asset`, `openerImage`, `figure` or an image id; "with no marks given there is no image row". No picture reaches `ai-text`: the judge sends chapter text only |
| AC4 | "simplicity is judged for the book's language and reader level" en and hi (prompt names the language and its code, and the level), child level; "the topic and the chapter are sent as data"; "the report is stored beside the free checks'": rows `free-checks` then `judge`, failures name each failing chapter with the judge's reason, `report` holds the whole answer; "a passing ... and an unavailable one are stored too, and a costRef with no book stores nothing" |
| AC5 | test/ai-text.test.ts "fails a chosen chapter on a chosen call, and only then" and "can fail another criterion"; validator "the test fake, told to fail a chapter on a chosen call, fails that chapter there and only there"; "judging chosen parts judges only those chapters" |

Mutants run against `src/modules/validator/judge.ts` (each killed by the suite unless noted): pass mark 4 to 3, `>=` to `>`, retry once to never, `judge` purpose to `write`, a chapter-less book passes, stand-in and real result swapped, pictures left in the prompt, store disabled, provider failure retried, topic not escaped as data, language code and name dropped from the prompt. Survivor: the reader level dropped from the book-facts line only (equivalent: the simplicity line carries it too, and the test asserts the level there).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: Files to load gains `plans/feature-04-validator.md` §Validator interface (f04 plan Risk 8). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`) (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915 (implementer): built. Decisions for the reviewer. (1) `judge` needs an `ai-text` instance and the map's signature has none, so it is `createValidator({ai}).judge(content, parts?, costRef, marks?)` (as `createWriter({ai})`, `createContentPolicy({ai, now})`); `freeChecks` stays a plain function. Map row `validator` wants a note for the coordinator. (2) `ai-text` gains `judgeSchema`, `judgeChapterLine`, `JUDGE_CRITERIA` and `fakeJudge({fail: [{chapter, call, criterion?}], kinds?})` (the AC5 fake, found by the line `Chapter to judge: <n>`); the `judge` purpose itself and its DeepSeek route already existed in `settings.ts`. (3) Migration 002 adds `kind` (default `free-checks`) and `report jsonb` to `validator_reports`; the map-surface table shape for `validator_reports` needs the two columns (coordinator). (4) A real, non-stand-in picture is `not-checked`: no image input exists yet (`p4-09`). (5) Unavailable report has `chapters: []`; the first chapter the judge cannot answer ends it. (6) Test files: the card names none, so tests went into the existing `test/validator.test.ts` and `test/ai-text.test.ts` (no new file); the old migration-count assertion there now counts the `.sql` files. (7) `validator` imports `CostRef` from its own index, not `metering`, as the map's dependency row has no `metering` edge. Verified: full `npm test` 333 pass, tsc and build clean.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). built; awaiting review
