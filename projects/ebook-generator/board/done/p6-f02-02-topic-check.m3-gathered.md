---
id: p6-f02-02-topic-check.m3-gathered
title: "Schema check test pins: the same-value keywords of the $ref cycle check, empty enum/type/anyOf/oneOf, and the loop memo"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/ai-text, ebook-app/src/modules/book-model, ebook-app/test/schema-check.test.ts]
depends_on: [p6-f02-02-topic-check.m2-gathered]
milestone: side
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T22:06:13+0530
branch: card/p6-f02-02-topic-check.m3-gathered
review_round: 1
review_lines: 1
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

- [x] AC1 — Round 1 finding 1 (Medium), word for word. Done when tests make a cycle through `if` and through `else` and see each refused by name before any call, and legal recursion that reaches data directly through `items`, `additionalProperties` and `contains` is accepted; the mutants that drop `'if'` or `'else'` from `SAME_VALUE`, and those that add `items`, or `additionalProperties` and `contains`, then fail the suite.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/schema-check.test.ts (AC2 tests); src/modules/ai-text/schema-check.ts:162 | The AC2 tests do not pin `SAME_VALUE` from either side. No test makes a cycle through `if` or through `else` (the if/then case goes through `then`). Every legal-recursion test reaches data only through `properties`, never directly through `items`, `additionalProperties` or `contains`. | Mutants that drop `'if'` or `'else'` from `SAME_VALUE` pass all 26 tests. With either one, `complete` on `{if:{$ref:'#'}}` or `{if:{type:'string'},else:{$ref:'#'}}` again makes 1 paid call and 1 metering row, then throws `RangeError` (reproduced): the bug AC2 closed. Mutants that add `items`, or `additionalProperties`+`contains`, also pass. They refuse the legal nested-list schema `{type:'array',items:{anyOf:[{type:'string'},{$ref:'#'}]}}` (reproduced). The code itself is right today: every loop and every legal recursion I tried behaves correctly. |

- [x] AC2 — Round 1 finding 2 (Low), word for word. Done when `wrongShape` refuses `enum:[]`, `type:[]`, `anyOf:[]` and `oneOf:[]` by name, and `type:null` is refused instead of read as `"null"`, with a test for each through `complete` (no call, no metering row); or the card records which it leaves and why.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Low | src/modules/ai-text/schema-check.ts:148-158, 94 | `wrongShape` accepts shapes that the draft-07 metaschema (ajv 6) refuses and that no value can ever satisfy: `enum:[]`, `type:[]`, `anyOf:[]`, `oneOf:[]`. It also reads `type:null` as the type `"null"`: `Object.hasOwn(TYPES, null)` turns null into the string `"null"`. | `complete` with `{type:'object',properties:{k:{enum:[]}},required:['k']}` makes 1 paid call and 1 metering row, then returns `invalid-answer` on every call (reproduced). Only a hand-written schema can hit this. |

- [x] AC3 — Round 1 finding 3 (Low), word for word. Done when a test needs the `loopFree` memo: the 20-level chained `$defs` schema of the finding finishes `unsupportedKeyword` in well under a second (with a bound that fails the mutant without it, and does not flake on a slow host), so the mutant that drops the memo fails the suite.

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed (no finding on self-review).
- Branch `card/p6-f02-02-topic-check.m3-gathered`, head `676b47d5e0cc4e1ccd425a2594efd1898d3f71d8`. Tests committed first (`6b032e7`), code second (`676b47d`). Choices: owner-delegated 2026-12-30: recommended option (all three rows fixed rather than left; `unsupportedKeyword` now runs `wrongShape` before the type-name loop, so `type:null` is refused by shape instead of read as `"null"`).
- Full suite: GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52793853931 = Success (tests 1034, pass 923, fail 0, skipped 111; tsc and build in the same run). Locally: `test/schema-check.test.ts` 30/30 pass with AI keys emptied, `npx tsc --noEmit` clean.
- `pre-review.sh`: PASS (a) modules, (b) no relative new URL, (c) test-only commit first, (d) no .only/.skip/TODO, (e) clean tree; "OK ... all checks passed". Not named on `tests/PENDING`.

| AC | Evidence | Met |
|---|---|---|
| AC1 | Test "m3 AC1: a cycle through if or through else ..." refuses `{if:{$ref:'#'}}`, `{if:{type:'string'},else:{$ref:'#'}}` and an `if` cycle through `$defs` by name, 0 calls and 0 metering rows through `complete`. Test "m3 AC1: legal recursion ..." accepts the recursion through `items`, `additionalProperties` and `contains` (and validates data against it). Mutants run by hand, each fails the suite: drop `'if'` (3 fail), drop `'else'` (3 fail), add `items` (1 fail), add `additionalProperties` (1 fail), add `contains` (1 fail). | yes |
| AC2 | Test "m3 AC2: enum, type, anyOf and oneOf ..." refuses `enum:[]`, `type:[]`, `anyOf:[]`, `oneOf:[]`, `type:null`, `type:[null]`, `type:[3]` by keyword name and path through `unsupportedKeyword` and `complete` (0 calls, 0 metering rows), and still accepts `enum:[null]`, `type:'null'`, `required:[]`, `anyOf:[true]`. The AC6 positive assertion had `enum: []`; it now has `enum: [null]` (the only edit to an old test). Code: `wrongShape` in `src/modules/book-model/schema-check.ts`. | yes |
| AC3 | Test "m3 AC3: 20 chained $defs ..." times `unsupportedKeyword` on the finding's schema: null in about 2 ms, bound 3000 ms. The mutant without `loopFree.add` fails it after 14.4 s. | yes |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/schema-check.test.ts (m3 AC2 test); src/modules/book-model/schema-check.ts:152 | The `type` list check is not pinned from the mixed side. The tests only use all-bad lists (`[]`, `[null]`, `[3]`). The mutant `s.type.every(` -> `s.type.some(` passes all 30 tests (I ran it). | With that mutant, `unsupportedKeyword({type:['string',null]})` is accepted again. `Object.hasOwn(TYPES, null)` is true, so null is read as `"null"`. That is the regression AC2 closed, and it is reachable by a typo in a hand-written schema. Today's code refuses it correctly (checked). |
| 2 | Low | src/modules/book-model/schema-check.ts:153 | The empty-list check loops over `LIST`, which includes `allOf`. The card names only `anyOf` and `oneOf`. `allOf:[]` is now refused, and no test pins it. The mutant that drops `allOf` from that loop passes all 30 tests (I ran it). | No app schema has `allOf:[]`, so nothing breaks. The refusal is correct (draft-07 `minItems:1`), but it is an unpinned behaviour change. If someone narrows the loop to `['anyOf','oneOf']`, `allOf:[]` is accepted again and no test fails. |
| 3 | Low (pre-existing, not this card's) | src/modules/book-model/schema-check.ts, `problemsOf`/`check`, the `allOf` walk | `schemaProblem` has no memo on `allOf` and `$ref` chains. Same AC3 schema (20 chained `$defs`, `allOf` of two refs) with `unsupportedKeyword` = 3 ms, but `schemaProblem('x', schema)` = 1729 ms at 6b032e7 and 1777 ms at head. It doubles with each level. | A hand-written schema of 25 chained levels would block the event loop for about a minute, after the paid call. The base and head timings match and the card's diff does not touch this code, so this card did not introduce it. File it as a Low follow-up card if wanted. No app schema chains. |

Notes:
- Diff 6b032e7^..676b47d: `book-model/schema-check.ts` and `test/schema-check.test.ts`, both declared. CI run 52793853931: Success on 676b47d.
- `tsc` clean at both; `ai-text-strict-schema` 5/5 at both; `schema-check` 29/30 at 6b032e7 (m3 AC2 fails on behaviour), 30/30 at head.
- The reorder gives byte-identical results for every app schema (book, judge, topic-check, outline, back-cover, 32 chapter variants).
- The edited old test (`enum:[]` -> `enum:[null]`) is legitimate.
- AC3 bound has a ~1700x margin. Mutants: 9 killed; 2 survive (findings 1 and 2).
````
- Closure: Passed. Lows 1-2 folded (coordinator exception to rule 6, 2026-12-30: the m3 AC2 test gains `type:['string',null]` and `allOf:[]`; the mutants `every`->`some` and dropping `allOf` from the empty-list loop now each fail 1 test); Low 3 to `p6-f02-02-topic-check.m4-schema-problem-memo`; merged at 36dbfc2.
- coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52796275167 (head `3b642f8`, tests 1094, pass 983, fail 0). Merge suite: `npx tsc --noEmit` and `test/schema-check.test.ts` + `test/ai-text-strict-schema.test.ts`, 35 of 35, AI keys emptied.

## Handoff log

- 2026-12-29: written from `p6-f02-02-topic-check.m2-gathered` round 1 PASS, findings 1-3. Not claimed.
- 2026-12-29 coordinator edit (run by the implementer of `p6-f03-01-write-course-book` on the coordinator's instruction): `modules:` gains `ebook-app/src/modules/book-model`. That card's round 1 High 1 moved `schema-check.ts` from `ai-text` into `book-model`, so this card's code edits are in `book-model/schema-check.ts`; `ai-text` stays because its tests run through the module entries (`ai-text/index.ts`). Depends on `p6-f03-01-write-course-book`'s merge only for the file's new place.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: implemented test-first on `card/p6-f02-02-topic-check.m3-gathered`, CI Success, pre-review.sh passed; released to review. Not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: round 1 PASS recorded, Lows 1-2 folded, Low 3 filed as `p6-f02-02-topic-check.m4-schema-problem-memo`, merged at 36dbfc2, closed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to done/. round 1 PASS; Lows 1-2 folded
