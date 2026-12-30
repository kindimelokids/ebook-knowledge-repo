---
id: p6-f02-02-topic-check.m4-schema-problem-memo
title: "schemaProblem has no memo on allOf and $ref chains: 20 chained $defs take 1.7 s and double with each level"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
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
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed.
- Fail-first: at `0daa299` (tests only, old code) `node --test test/schema-check.test.ts` gave 31 pass, 1 fail: the m4 timing test, `schemaProblem took 2811 ms` (3998 ms on another run). With the fix: 32 pass, the chain in about 1 ms.
- Mutant: the memo key without the mode (`const key = path`) fails the second m4 test (an alternative's first answer reused where every problem is collected); restored.
- The second m4 test pins `schemaProblems`/`schemaProblem` answers that the old code gives (it passed at `0daa299`); every pre-existing test in `test/schema-check.test.ts` passes unedited.
- Full suite (tsc, npm test, build): GitHub Actions https://github.com/kindimelokids/ebook-app/actions/runs/52820388837 , Success on head `9d4fb1b`.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f02-02-topic-check.m4-schema-problem-memo at `9d4fb1b` (base `f9a2b3e`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 18 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 20 file(s), 20 pass, 0 fail: `test/ai-text-strict-schema.test.ts` pass, `test/ai-text.test.ts` pass, `test/book-model.test.ts` pass, `test/book-schema-copy.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/languages.test.ts` pass, `test/layout.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/render.test.ts` pass, `test/schema-check.test.ts` pass, `test/validator.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/schema-check.test.ts:408` m4 AC1: schemaProblem on 20 chained $defs that each point twice at the next finishes in under 100 ms (pass, 0daa299); `test/schema-check.test.ts:421` m4 AC1: schemaProblems gives the same answers when one shape judges one value twice, once as an alternative and once in full (pass, 0daa299) | yes |

  ```
  pre-review p6-f02-02-topic-check.m4-schema-problem-memo: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-37/p6-f02-02-topic-check.m4-schema-problem-memo
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (0daa299) precedes the first commit that touches src/ (9d4fb1b)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 20 test file(s) are this card's: test/ai-text-strict-schema.test.ts test/ai-text.test.ts test/book-model.test.ts test/book-schema-copy.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/languages.test.ts test/layout.test.ts test/library-download-local.test.ts test/library.test.ts test/orders-local-make.test.ts test/render.test.ts test/schema-check.test.ts test/validator.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/ai-text-strict-schema.test.ts
  PASS (t) test/ai-text.test.ts
  PASS (t) test/book-model.test.ts
  PASS (t) test/book-schema-copy.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/languages.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/schema-check.test.ts
  PASS (t) test/validator.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer.test.ts
  REVIEW light (effort medium): 18 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f02-02-topic-check.m4-schema-problem-memo: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| — | — | — | No findings. | — |

Notes:
- Light-tier review of merge-base dc41b31 to 9d4fb1b; pre-review says light (18 source lines), both files in the card's modules; tests-only commit 0daa299 precedes 9d4fb1b. `tsc --noEmit` exit 0; `pre-review.sh --tests` 20/20 files; `test/schema-check.test.ts` 32/32.
- The memo is correct: a pure function of (node, value, path, mode); entries stored only after their walk returns. NaN and -0 handled consistently with `same()`. Same object reached by two paths kept apart by the path key. Skipped re-adds in "all" mode keep output order (final `Set` keeps first-seen order). First-problem-only mode stored under its own key.
- 120,000 random schema/value pairs compared old vs new code (3 seeds × 20k × both functions): 0 differences.
- Mutants caught: key without path; key without mode; memo not keyed by value; no memo lookup (19,155 ms against 100 ms).
- Timing margin about 40× (2.3 ms against 100 ms).
- Not verified: values mutated during the walk (getter/Proxy); Map allocation cost on a large book.
````

- Closure: Passed (round 1 `VERDICT: PASS`, no findings), 2026-12-31. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--tested 3fcf6c6`) as `4b2f181` on the app's master, branch head `3fcf6c6`. coordinator 2026-12-31: narrow merge suite (`npx tsc --noEmit` and `test/schema-check.test.ts`, `test/book-model.test.ts`, 59 of 59); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52827747511 (`3fcf6c6`, after origin/master was merged into the branch twice; the first merge `cd08ab4` was green on run https://github.com/kindimelokids/ebook-app/actions/runs/52825217097 but master moved again).

## Handoff log

- 2026-12-30: filed from `p6-f02-02-topic-check.m3-gathered` round 1 finding 3. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: pre-review at `9d4fb1b`: OK, all checks passed; the card's tests 20 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: memo in `problemsOf` keyed by shape, value, place and whether problems are collected; CI run 52820388837 Success on `9d4fb1b`; released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: round 1 PASS pasted; origin/master merged into the branch (`cd08ab4`, then `3fcf6c6`), CI Success on run 52827747511; merged as `4b2f181`; closed to done.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS
