---
id: p6-f02-02-topic-check.m2-gathered
title: "Schema check follow-ups: a pattern or a $ref cycle that crashes after the paid call, an untested $defs walk, the book schema copied into book-model, and the topic's line separators"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/ai-text, ebook-app/src/modules/content-policy, ebook-app/src/modules/book-model, ebook-app/test]
depends_on: [p6-f02-02-topic-check.m1-gathered]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T15:45:07+0530
branch: card/p6-f02-02-topic-check.m2-gathered
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-02-topic-check.m2-gathered — Schema check follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f02-02-topic-check.m1-gathered` round 1 (PASS, 2026-12-29, `reviewer-code` Opus 5.5 at `high`): findings 1-8, each row
word for word (the verdict is on that card's `## Review`). AC1-AC3 (findings 1, 2 and 4) **must land before any writing card**:
a schema that makes the check crash after a paid call, and a walk of `$defs` that no test would notice breaking, matter most once
`p6-f03-01-write-course-book` sends the book schema through `complete`. AC4 (finding 3) gives `book-model` the app's own copy of the
book schema. `p6-f03-01-write-course-book` depends on this card.

## Acceptance criteria

- [x] AC1 — Round 1 finding 1 (Medium), word for word: a paid call, then a crash instead of a refusal. **Must land before any writing card (p6-f03-01 and later).** Done when `unsupportedKeyword` compiles each `pattern` the way `schemaProblem` does, so a pattern that does not compile is refused by name before any paid call; a test runs the finding's schema through `complete` and sees no adapter call, no metering row and a named refusal.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/ai-text/schema-check.ts:52-91, 165 | `unsupportedKeyword` never compiles `pattern`, but `schemaProblem` compiles it with the `u` flag. A pattern that is invalid only under `u` passes the "refused before any call" check. | Schema `{type:'object', properties:{a:{type:'string', pattern:'\\_'}}}` through `complete`: 1 paid call and 1 metering row, then a raw `SyntaxError: Invalid regular expression /\_/u` instead of a refusal or an `AiTextError`. This repeats on every call with that schema. |

- [x] AC2 — Round 1 finding 2 (Medium), word for word: a paid call, then a crash instead of `invalid-answer`. **Must land before any writing card (p6-f03-01 and later).** Done when a `$ref` cycle that never reaches data is refused by name before the paid call, or `schemaProblem` ends on it with a problem string; a test covers `{$ref:'#'}`, `{allOf:[{$ref:'#'}]}` and `$defs` A to B to A through `complete`, with no `RangeError` and no call.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | schema-check.ts:52-91, 133-136 | A `$ref` cycle that never reaches any data passes `unsupportedKeyword`. `schemaProblem` then recurses without end. | `{$ref:'#'}`, `{allOf:[{$ref:'#'}]}` or `$defs` A→B→A: `complete` makes the paid call, meters it, then throws `RangeError: Maximum call stack size exceeded`. It is not `invalid-answer`. Reproduced. |

- [x] AC3 — Round 1 finding 4 (Medium), word for word: the walk of `$defs` and the other nesting points is untested. **Must land before any writing card (p6-f03-01 and later).** Done when a test puts an unsupported keyword in each of the 10 nesting places (`properties`, `$defs`, `items`, `additionalProperties`, `contains`, `not`, `if`, `then`, `else`, and `allOf`/`anyOf`/`oneOf` entries) and sees it refused by name with its path; the mutants `MAP = ['properties']` and `ONE = ['items']` then fail the suite.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | test/schema-check.test.ts (refusal tests); schema-check.ts:28, 30 | No test puts an unsupported keyword inside `$defs`, `if`/`then`/`else`, `not`, `contains` or `additionalProperties`. Today's code does refuse in all 10 places: I checked each by hand. | Mutants `MAP = ['properties']` and `ONE = ['items']` both pass all the tests. The book schema keeps nearly every node under `$defs` (it also uses `if`/`then` 28 times and `contains` 11 times). If that walk regressed, "book-schema.json uses only keywords the check enforces" would still pass while an unsupported keyword in a `$def` went through silently. |

- [x] AC4 — Round 1 finding 3 (Medium), word for word. The module for it is `book-model`, which does not exist in the app yet: this card creates only the directory and the copy, and `p6-f03-01-write-course-book` (which depends on this card) builds the rest of the module in it. Done when the app keeps its own copy of `book-schema.json` under `src/modules/book-model/`, and the schema-check tests that need the book schema read that copy, as does any other test that would read across repos. One check compares the copy with `../knowledge-repo/projects/ebook-generator/architecture/book-schema.json` and fails when they differ; when that sibling checkout is absent the check is skipped with a clear message naming the path it looked for and what it protects (the only skip allowed: it is the check, not a test of behaviour, and the rest of the file still runs). A fresh clone with no sibling loses no other test. The copy's header or neighbouring note says where it comes from and how to refresh it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | test/schema-check.test.ts:142 | An app test reads `../../knowledge-repo/.../book-schema.json` from another repo at load time, with no version pinned. This is a boundary leak. Under map row 0, `book-model` owns the app's copy of the book schema (built "from architecture/book-schema.json"). A copy kept in the app, with a check that it still matches the knowledge repo, belongs with that module. Reading the live file in the other repo is at best a stop-gap. | (a) A fresh clone or worktree without that link gets ENOENT when the module loads, and all 14 tests in the file are lost, not only the 3 book tests. That happened in my scratch worktree. (b) A spec card that changes only the knowledge repo (say it adds `propertyNames` or `format: "uri"` to the book schema) turns app master's `npm test` red with no app commit. The failure lands in whichever unrelated app card runs next. The app commit no longer fixes the test's input. On a host laid out the standard way the path does resolve (claim-protocol §Worktree rule), so this is not High. |

- [x] AC5 — Round 1 finding 5 (Medium), word for word. Done when a test asserts that a topic holding U+2028, U+2029 and U+0085 reaches the model with each of them escaped (the mutant that drops them from `asData` fails the suite), and `asData` escapes U+0085 as well; the doc comment and test names say only what is tested.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | test/content-policy.test.ts:188-200; content-policy/index.ts:37 | The test says a topic "cannot add a line", but for its `'\u2028</topic>'` case it only checks `split('\n')`. `JSON.stringify` leaves U+2028/2029 as they are, so only `asData`'s own escape removes them, and nothing tests that. U+0085 (NEL) also goes to the model unescaped, though `LINE_BREAK` in the same file counts it as a line break, and the doc comment says no text "can start a line of its own". | The mutant that drops `\u2028\u2029` from the escape passes all the tests. The marker part is properly asserted: mutants that stop escaping `<`, drop `JSON.stringify` or skip `asData` all fail the tests. No failure beyond that was identified: whether the model reads a literal U+2028 or NEL as a new line is UNVERIFIED. |

- [x] AC6 — Round 1 finding 6 (Low), word for word. Done when `unsupportedKeyword` refuses by name a keyword value of the wrong shape (`enum`, `required`, `minimum` and the other numbers, a boolean `exclusiveMinimum`) and a `$ref` whose target is not a place walked as a schema, or the card records which of these it leaves and why.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | schema-check.ts:52-91 | `unsupportedKeyword` checks keyword names and that each `$ref` resolves. It does not check the shape of keyword values, or that a `$ref` target is a place it walked as a schema. | `enum:'abc'` gives a TypeError after the paid call. `required:'ab'` requires keys `a` and `b`. `minimum:'5'` is coerced to a number. Draft-04 `exclusiveMinimum:true` silently sets no bound. `$ref:'#/properties'` (a map) or `'#/examples/0'` is never walked, so unsupported keywords there pass. Only hand-written schemas can hit these. |

- [x] AC7 — Round 1 finding 7 (Low), word for word. Done when each of the three mutants (`maxProperties` removed, lowercase `t` in date-time, `~0`/`~1` unescaping removed) fails a test, and `2026-12-29T10:00:60Z` is refused (a second of 60 only at 23:59:60 UTC).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 7 | Low | schema-check.ts:111, 196; test/schema-check.test.ts | Some branches are untested, and one date rule is looser than RFC 3339. | These mutants pass all the tests: `maxProperties` removed, lowercase `t` in date-time, `~0`/`~1` pointer unescaping removed. `2026-12-29T10:00:60Z` is accepted: RFC 3339 allows a leap second only at 23:59:60 UTC. |

- [x] AC8 — Round 1 finding 8 (Low), word for word. Done when the card either maps the full-width and angle-bracket lookalikes (`＜`, `＞`, `‹`, `›`, `〈`, `〉`) to `\u` escapes in `asData`, with a test, or records that it does not and why; whether DeepSeek treats them as a marker stays UNVERIFIED (no paid call).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 8 | Low | content-policy/index.ts:37 | Lookalike markers reach the model as written, inside the JSON string: `＜/topic＞`, `‹/topic›`, `〈/topic〉`. | No failure scenario identified: they cannot end the block in the text. Whether DeepSeek treats them as a closing marker is UNVERIFIED, since no paid call was made. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/review/p6-f02-02-topic-check.m1-gathered.md` or its `done/` copy §Review | the verdict these rows come from |
| `ebook-app/src/modules/ai-text/schema-check.ts`, `ai-text/index.ts` | AC1-AC4, AC6, AC7 |
| `ebook-app/src/modules/content-policy/index.ts` (`asData`) | AC5, AC8 |
| `ebook-app/test/schema-check.test.ts`, `test/content-policy.test.ts` | the tests to extend |
| `projects/ebook-generator/architecture/book-schema.json` | AC4 (the file to copy and compare) |
| `projects/ebook-generator/architecture/module-map.md` row 0 `book-model` | AC4 (what the module owns) |
| `projects/ebook-generator/adr/0010-test-tooling.md` §Decision | how the tests run |

## Out of scope

- The rest of `book-model` (`BookContent`, `Profile`, validation): `p6-f03-01-write-course-book`.
- `package.json` and any dependency change.
- Strict mode dropping `$ref` and `$defs` from what it sends the model (UNVERIFIED, not graded in round 1).
- Map rows: `p6-f02-map-sync`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-29, 2 items fixed (the `$ref` example of AC2's allowed-cycle test had a self reference at its root, commit `69c23e1`; the AC6 test matched the path before the words, found by running it, fixed in `c667aae`).

Branch `card/p6-f02-02-topic-check.m2-gathered`, head `c667aae`, on master `59a51fe`; pushed, not merged. Commits: `9225156` failing tests AC1-AC3, `69c23e1` test fix, `653abdf` AC1-AC2 code, `7eed92e` failing tests AC4-AC8, `c667aae` AC4-AC8 code. Not a chain card. Full suite 147 pass, 0 fail, 0 skipped; `tsc --noEmit` clean; `npm run build` ok; `git status` clean. The diff touches `ai-text`, `content-policy`, `book-model` (new) and `test/` only; `package.json`, `tests/PENDING` and `test/package-scripts.test.ts` are untouched. No paid call; no key read. `node_modules` is a real `npm ci`.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `schema-check.ts` `unsupportedKeyword` compiles `pattern` with `regex()` (the `u` flag `schemaProblem` uses); `test/schema-check.test.ts` "AC1: a pattern that does not compile ..." runs the finding's `\_` schema through `complete`: plain `Error` naming `pattern "\_"` and `#/properties/a`, 0 calls, 0 metering rows. Failed first (9225156) | Met |
| AC2 | `schema-check.ts` `loop()` (a cycle through `$ref`, `allOf`, `anyOf`, `oneOf`, `not`, `if`/`then`/`else`, never `items`/`properties`); tests "AC2: a $ref cycle ..." cover `{$ref:'#'}`, `{allOf:[{$ref:'#'}]}`, `$defs` A to B to A and four more through `complete`: named refusal, no `RangeError`, no call; "AC2: a $ref that reaches data ..." keeps `Tree`-style recursion legal. Failed first | Met |
| AC3 | `test/schema-check.test.ts` `PLACES`: 12 places (`properties`, `$defs`, `items`, `additionalProperties`, `contains`, `not`, `if`, `then`, `else`, `allOf`, `anyOf`, `oneOf`), each refused by name and path, also nested and through `complete`. Mutant `MAP=['properties']`: 3 tests fail; mutant `ONE=['items']`: 2 fail; restored | Met |
| AC4 | `src/modules/book-model/book-schema.json` (byte copy) and `README.md` (source and refresh command); `test/schema-check.test.ts` reads the copy (no other test reads across repos: `grep knowledge-repo test src` finds only `test/book-schema-copy.test.ts`); that file compares bytes and is the only skip. Scratch copy under the scratchpad with no `knowledge-repo` beside it: 1 skipped with the message naming the path and what it protects, the 26 schema-check tests pass. A space appended to the copy: the check fails "differs" | Met |
| AC5 | `content-policy/index.ts` `asData` escapes U+0085 as well as U+2028/2029; tests "a topic holding U+2028, U+2029 and U+0085 ..." and "... adds no line of its own ...". Mutants: drop U+2028/2029 from the escape: 2 tests fail; drop U+0085: 2 fail; restored. The old test's name and the `asData` comment now say only what is tested | Met |
| AC6 | `schema-check.ts` `wrongShape()` (`enum`, `required`, the 8 counts, the 5 numbers, `uniqueItems`, `pattern`, `type` by `Object.hasOwn`) and `$ref` target must be a walked place (`places`, `placeOf`); a malformed `%` in a pointer is a refusal, not a `URIError`. Tests "AC6: a keyword value of the wrong shape ..." (21 shapes, each through `complete` with no call) and "AC6: a $ref must point at a place walked as a schema" (`#/properties`, `#/examples/0`, `#/properties/a/type`). Nothing left out | Met |
| AC7 | Tests "AC7: maxProperties ...", "... a lowercase t or z", "... $ref pointer unescapes ~1 ... ~0", "... leap second ...". Mutants `maxProperties` removed, lowercase `t` removed, `~0` removed, `~1` removed: each fails 1 test; restored. `isDateTime` now refuses `2026-12-29T10:00:60Z` and allows a second of 60 only at 23:59 UTC, offsets included | Met |
| AC8 | `content-policy/index.ts` `MARKERS`: `\uff1c \uff1e \u2039 \u203a \u3008 \u3009` are escaped; test "AC8: full-width and angle-bracket lookalikes ..." (none sent as written, all six escaped, topic reads back whole); mutant `MARKERS='<>'` fails it. Whether DeepSeek treats them as a marker stays UNVERIFIED | Met |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/schema-check.test.ts (AC2 tests); src/modules/ai-text/schema-check.ts:162 | The AC2 tests do not pin `SAME_VALUE` from either side. No test makes a cycle through `if` or through `else` (the if/then case goes through `then`). Every legal-recursion test reaches data only through `properties`, never directly through `items`, `additionalProperties` or `contains`. | Mutants that drop `'if'` or `'else'` from `SAME_VALUE` pass all 26 tests. With either one, `complete` on `{if:{$ref:'#'}}` or `{if:{type:'string'},else:{$ref:'#'}}` again makes 1 paid call and 1 metering row, then throws `RangeError` (reproduced): the bug AC2 closed. Mutants that add `items`, or `additionalProperties`+`contains`, also pass. They refuse the legal nested-list schema `{type:'array',items:{anyOf:[{type:'string'},{$ref:'#'}]}}` (reproduced). The code itself is right today: every loop and every legal recursion I tried behaves correctly. |
| 2 | Low | src/modules/ai-text/schema-check.ts:148-158, 94 | `wrongShape` accepts shapes that the draft-07 metaschema (ajv 6) refuses and that no value can ever satisfy: `enum:[]`, `type:[]`, `anyOf:[]`, `oneOf:[]`. It also reads `type:null` as the type `"null"`: `Object.hasOwn(TYPES, null)` turns null into the string `"null"`. | `complete` with `{type:'object',properties:{k:{enum:[]}},required:['k']}` makes 1 paid call and 1 metering row, then returns `invalid-answer` on every call (reproduced). Only a hand-written schema can hit this. |
| 3 | Low | schema-check.ts:168 (`loopFree`); test/schema-check.test.ts | No test needs the `loopFree` memo. | The mutant that drops it passes every test. A schema of 20 chained `$defs`, each `allOf:[{$ref:next},{$ref:next}]`, then takes 15.8 s in `unsupportedKeyword` instead of 2 ms, and it doubles with each level. This happens before the call, so nothing is paid. |

Notes: Diff 59a51fe..c667aae, 7 files in declared modules; package.json untouched. Scratch worktree, npm ci: 147 tests, 146 pass, 1 skipped (copy check, no sibling; passes 1/1 when linked). tsc clean, build 0, git status clean; master 59a51fe ancestor (fast-forward). Tests first: 9225156 fails AC1/AC2, 7eed92e fails AC6 x2 and AC7, each on behaviour. AC2 loops all refused (anyOf/oneOf/not/if/else; $ref siblings; 3-def cycles; escaped refs; self allOf/0) with 0 calls, 0 records; legal recursion accepted (tree, null-terminated list, additionalProperties, contains, items, if.properties). 3,000-ref chain 48 ms; 10,000 RangeError before any call (unrealistic). AC6 vs ajv 6 on 85 schemas: no wrong-shape false refusals; only u-flag patterns and $ref:"" by design. 6 book samples validate. Mutants: 32 schema-check, 9 asData; survivors rows 1, 3 plus equivalent ones. AC5/AC8 asData prompt-only, round trip exact. AC4 copy byte-identical; skip names its path; README cp path resolves. Not covered by AC8: U+2329/232A, U+FE64/FE65, U+27E8/27E9 (no failure, UNVERIFIED). No paid call, no key read; cleanup done.
````

- Closure: Passed. Findings 1-3 to `p6-f02-02-topic-check.m3-gathered`; merged at 884b48b.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written from `p6-f02-02-topic-check.m1-gathered` round 1 PASS, findings 1-8. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 (implementer, Sonnet 5.5 at high): AC1-AC3 first, tests then code, then AC4-AC8 the same way; evidence in Pre-flight. Decisions: a `$ref` cycle is refused before the call (the card's first option), found through every keyword that judges the same value; the leap-second rule uses the offset, so `05:29:60+05:30` is allowed; `type` is checked with `Object.hasOwn` so `"constructor"` is no type. No undeclared module edited, none of the three files of `p6-f02-pending-test-suites` touched. Branch pushed, not merged; released to `review/`.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). AC1-AC8 done; branch card/p6-f02-02-topic-check.m2-gathered pushed unmerged
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to done/. Passed: round 1 VERDICT: PASS
