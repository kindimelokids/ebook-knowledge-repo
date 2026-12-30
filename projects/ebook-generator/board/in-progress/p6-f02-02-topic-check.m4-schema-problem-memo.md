---
id: p6-f02-02-topic-check.m4-schema-problem-memo
title: "schemaProblem has no memo on allOf and $ref chains: 20 chained $defs take 1.7 s and double with each level"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/book-model, ebook-app/test/schema-check.test.ts]
depends_on: [p6-f02-02-topic-check.m3-gathered]
milestone: side
repo: ebook-app
severity: Low
source: p6-f02-02-topic-check.m3-gathered round 1 finding 3 (pre-existing), 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:32:24+0530
branch: card/p6-f02-02-topic-check.m4-schema-problem-memo
---

# p6-f02-02-topic-check.m4-schema-problem-memo — schemaProblem memo

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Filed from `p6-f02-02-topic-check.m3-gathered` round 1 (PASS, 2026-12-30, `reviewer-code` Opus 5.5 at `high`), finding 3, word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Low (pre-existing, not this card's) | src/modules/book-model/schema-check.ts, `problemsOf`/`check`, the `allOf` walk | `schemaProblem` has no memo on `allOf` and `$ref` chains. Same AC3 schema (20 chained `$defs`, `allOf` of two refs) with `unsupportedKeyword` = 3 ms, but `schemaProblem('x', schema)` = 1729 ms at 6b032e7 and 1777 ms at head. It doubles with each level. | A hand-written schema of 25 chained levels would block the event loop for about a minute, after the paid call. The base and head timings match and the card's diff does not touch this code, so this card did not introduce it. File it as a Low follow-up card if wanted. No app schema chains. |

Models: implementer Sonnet 5.5 at `medium`, reviewer `reviewer-code` Opus 5.5 at `high`.

## Acceptance criteria

- [ ] AC1 — `schemaProblem` on the 20-level chained schema of `p6-f02-02-topic-check.m3-gathered` AC3 (20 `$defs`, each `allOf:[{$ref:next},{$ref:next}]`, the last `{type:'string'}`) finishes in under 100 ms, with a test that holds the bound and fails on the code without the fix; every existing test in `test/schema-check.test.ts` passes unchanged, and `schemaProblems` gives the same answers as before.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/book-model/schema-check.ts` | `problemsOf`, `check` |
| `ebook-app/test/schema-check.test.ts` | the AC3 test of m3 to copy the schema from |

## Out of scope

- `unsupportedKeyword`, `strictSchema`, any dependency, the other modules.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: pending

## Handoff log

- 2026-12-30: filed from `p6-f02-02-topic-check.m3-gathered` round 1 finding 3. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
