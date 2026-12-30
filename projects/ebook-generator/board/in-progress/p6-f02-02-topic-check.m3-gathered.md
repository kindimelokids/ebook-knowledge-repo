---
id: p6-f02-02-topic-check.m3-gathered
title: "Schema check test pins: the same-value keywords of the $ref cycle check, empty enum/type/anyOf/oneOf, and the loop memo"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/ai-text, ebook-app/src/modules/book-model, ebook-app/test/schema-check.test.ts]
depends_on: [p6-f02-02-topic-check.m2-gathered]
milestone: side
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T22:06:13+0530
branch: card/p6-f02-02-topic-check.m3-gathered
---

# p6-f02-02-topic-check.m3-gathered — Schema check test pins

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f02-02-topic-check.m2-gathered` round 1 (PASS, 2026-12-29, `reviewer-code` Opus 5.5 at `high`): findings 1-3, each row
word for word (the verdict is on that card's `## Review`). The shipped code is correct for the schemas anyone has tried; these are test
pins and two cases for a hand-written schema. This card does not block `p6-f03-01-write-course-book`. Models: implementer Sonnet 5.5
at `medium`, reviewer `reviewer-code` Opus 5.5 at `high`.

## Acceptance criteria

- [ ] AC1 — Round 1 finding 1 (Medium), word for word. Done when tests make a cycle through `if` and through `else` and see each refused by name before any call, and legal recursion that reaches data directly through `items`, `additionalProperties` and `contains` is accepted; the mutants that drop `'if'` or `'else'` from `SAME_VALUE`, and those that add `items`, or `additionalProperties` and `contains`, then fail the suite.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/schema-check.test.ts (AC2 tests); src/modules/ai-text/schema-check.ts:162 | The AC2 tests do not pin `SAME_VALUE` from either side. No test makes a cycle through `if` or through `else` (the if/then case goes through `then`). Every legal-recursion test reaches data only through `properties`, never directly through `items`, `additionalProperties` or `contains`. | Mutants that drop `'if'` or `'else'` from `SAME_VALUE` pass all 26 tests. With either one, `complete` on `{if:{$ref:'#'}}` or `{if:{type:'string'},else:{$ref:'#'}}` again makes 1 paid call and 1 metering row, then throws `RangeError` (reproduced): the bug AC2 closed. Mutants that add `items`, or `additionalProperties`+`contains`, also pass. They refuse the legal nested-list schema `{type:'array',items:{anyOf:[{type:'string'},{$ref:'#'}]}}` (reproduced). The code itself is right today: every loop and every legal recursion I tried behaves correctly. |

- [ ] AC2 — Round 1 finding 2 (Low), word for word. Done when `wrongShape` refuses `enum:[]`, `type:[]`, `anyOf:[]` and `oneOf:[]` by name, and `type:null` is refused instead of read as `"null"`, with a test for each through `complete` (no call, no metering row); or the card records which it leaves and why.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Low | src/modules/ai-text/schema-check.ts:148-158, 94 | `wrongShape` accepts shapes that the draft-07 metaschema (ajv 6) refuses and that no value can ever satisfy: `enum:[]`, `type:[]`, `anyOf:[]`, `oneOf:[]`. It also reads `type:null` as the type `"null"`: `Object.hasOwn(TYPES, null)` turns null into the string `"null"`. | `complete` with `{type:'object',properties:{k:{enum:[]}},required:['k']}` makes 1 paid call and 1 metering row, then returns `invalid-answer` on every call (reproduced). Only a hand-written schema can hit this. |

- [ ] AC3 — Round 1 finding 3 (Low), word for word. Done when a test needs the `loopFree` memo: the 20-level chained `$defs` schema of the finding finishes `unsupportedKeyword` in well under a second (with a bound that fails the mutant without it, and does not flake on a slow host), so the mutant that drops the memo fails the suite.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Low | schema-check.ts:168 (`loopFree`); test/schema-check.test.ts | No test needs the `loopFree` memo. | The mutant that drops it passes every test. A schema of 20 chained `$defs`, each `allOf:[{$ref:next},{$ref:next}]`, then takes 15.8 s in `unsupportedKeyword` instead of 2 ms, and it doubles with each level. This happens before the call, so nothing is paid. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-02-topic-check.m2-gathered.md` §Review | the verdict these rows come from |
| `ebook-app/src/modules/ai-text/schema-check.ts` | `SAME_VALUE`, `wrongShape`, `loopFree` |
| `ebook-app/test/schema-check.test.ts` | the tests to extend |

## Out of scope

- `package.json`, any dependency, the other modules.
- Escaping U+2329/232A, U+FE64/FE65, U+27E8/27E9 in `asData` (no failure identified, UNVERIFIED).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: pending

## Handoff log

- 2026-12-29: written from `p6-f02-02-topic-check.m2-gathered` round 1 PASS, findings 1-3. Not claimed.
- 2026-12-29 coordinator edit (run by the implementer of `p6-f03-01-write-course-book` on the coordinator's instruction): `modules:` gains `ebook-app/src/modules/book-model`. That card's round 1 High 1 moved `schema-check.ts` from `ai-text` into `book-model`, so this card's code edits are in `book-model/schema-check.ts`; `ai-text` stays because its tests run through the module entries (`ai-text/index.ts`). Depends on `p6-f03-01-write-course-book`'s merge only for the file's new place.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
