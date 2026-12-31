---
id: p6-f05-03-write-how-to-book.m2-suspended-hyphen
title: "How-to step titles: suspended-hyphen quantities are not step numbers, and a test pins the range lookahead"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/writer/checks.ts, ebook-app/test/writer-how-to.test.ts]
depends_on: [p6-f05-03-write-how-to-book.m1-step-guards]
repo: ebook-app
created: 2026-12-31
milestone: B
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T08:41:30+0530
branch: card/p6-f05-03-write-how-to-book.m2-suspended-hyphen
review_round: 1
review_lines: 1
---

# p6-f05-03-write-how-to-book.m2-suspended-hyphen — How-to step titles: suspended-hyphen quantities are not step numbers, and a test pins the range lookahead

Implementer effort: medium. Reviewer: reviewer-code.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f05-03-write-how-to-book.m1-step-guards` round 1, 2026-12-31 (PASS), Lows 1-2, verbatim from the reviewer:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/writer/checks.ts:200 | The new dash branch `\p{Nd}+\s*[-–]\s+(?![\s\p{Nd}])` now counts a suspended-hyphen quantity as a step number, which the old regex did not. This is a new false refusal of the same kind as the one this card fixed. | "2- to 3-hour cure", "1- or 2-coat finish" and "2- and 4-stroke engines" are refused with "has a number" (they were accepted at base 2282d2b). Each costs one paid re-ask. |
| 2 | Low | test/writer-how-to.test.ts:307-320 | No test covers the `\s` in the lookahead `(?![\s\p{Nd}])`. The only titles it affects are ranges with two or more spaces after the dash. | A mutant that changes the lookahead to `(?!\p{Nd})` passes all 40 tests. In that build "5 -  10 minute rest" (two spaces) would be refused again, costing one re-ask. |

## Acceptance criteria

- [x] AC1 — Suspended-hyphen quantities (`"2- to 3-hour cure"`, `"1- or 2-coat finish"`, `"2- and 4-stroke engines"`) are accepted as step
  titles with no re-ask, each tested on a step the chapter keeps; `"1- Turn the bike over"` is still refused as numbered.
- [x] AC2 — A test kills the mutant that changes `numberedStep`'s lookahead `(?![\s\p{Nd}])` to `(?!\p{Nd})` (for example
  `"5 -  10 minute rest"`, two spaces after the dash, accepted with no re-ask).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/checks.ts` (`numberedStep`) | the guard |
| `ebook-app/test/writer-how-to.test.ts` | the how-to writer's tests (the step-title quantity test) |
| `board/done/p6-f05-03-write-how-to-book.m1-step-guards.md` | §Review round 1, the findings |

## Out of scope

- Any file but the two declared: a change elsewhere is a re-cut.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-03-write-how-to-book.m2-suspended-hyphen at `556dd36` (base `612e258`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 5 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 20 file(s), 20 pass, 0 fail: `test/book-schema-2.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer-how-to.test.ts:311-312` (list; loop 313-321): the three suspended-hyphen titles are kept on step 1 with 1 call (no re-ask); `'1- Turn the bike over'` still refused with "has a number" in the same test (2nd loop). Failed first at 9ffc0f3 ("2- to 3-hour cure" refused), green at 556dd36 (`checks.ts:200`). CI run https://github.com/kindimelokids/ebook-app/actions/runs/52892376081 Success | yes |
  | AC2 | same test, `'5 -  10 minute rest'` (two spaces) kept with no re-ask. Mutant `(?![\p{Nd}]|...)` in place of `(?![\s\p{Nd}]|...)` run locally: 39 pass, 1 fail (this test); reverted | yes |

  ```
  pre-review p6-f05-03-write-how-to-book.m2-suspended-hyphen: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-36/p6-f05-03-write-how-to-book.m2-suspended-hyphen
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (9ffc0f3) precedes the first commit that touches src/ (556dd36)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 20 test file(s) are this card's: test/book-schema-2.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-picture.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/book-schema-2.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer-picture.test.ts
  PASS (t) test/writer.test.ts
  REVIEW light (effort medium): 5 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-03-write-how-to-book.m2-suspended-hyphen: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/checks.ts:200 | The new alternation lets some real numbered steps through. The lookahead excludes any dash-space title whose next word is `to`, `or` or `and`, with no check of what follows. | "1- To the left, turn the knob" and "2- And then wait" (the same with `or`) are now accepted. The numbering shows twice in the book. Before this card these were refused and re-asked. This is the cost the author noted, and the card accepts it. |
| 2 | Medium | src/modules/writer/checks.ts:200 | The Hindi words और, या and से were added without being asked for, and no test covers them or the `\p{M}` boundary. | Replacing `और\|या\|से` with nothing, or `(?![\p{L}\p{M}])` with `(?![\p{L}])`, leaves all 40 tests green. A real Hindi suspended hyphen is rare. "1- और भी…", "1- या तो…" and "1- से शुरू करें" are numbered Hindi steps that are now accepted. |
| 3 | Low | src/modules/writer/checks.ts:200 | A title like "1- To-do list" counts as a quantity, because only a letter or mark ends the word. | It is accepted although it is numbered. Rare. |

Notes:
- Light tier; 20 test files pass; CI 52892376081 passed.
- Regex probes: refused correctly "1- Turn the bike", "1- Tomato", "1- Android", "1- तो"; accepted correctly "2-to 3-hour", "1-  to the left", "1- To-do list"; accepted wrongly "1- To the left", "1 - Or use a cloth", "2- And then wait", "1- और भी", "1- या तो", "1- से शुरू करें".
- Mutants: killed dropping the alternation, dropping `and`, removing `\s` from the lookahead, removing the word boundary; survived removing the Hindi words and narrowing the boundary to `\p{L}`.
````

- Follow-up: the three findings share one root cause and are folded into this card (coordinator exception to rule 6, 2026-12-31), not filed as cards.
- Closure: Passed (round 1 `VERDICT: PASS`, two Mediums and a Low folded into the card), 2026-12-31. Fixed on `card/p6-f05-03-write-how-to-book.m2-suspended-hyphen` (head `f76dddd`, CI https://github.com/kindimelokids/ebook-app/actions/runs/52896563200 Success); merged by `merge-card.sh` as `426a91a` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, narrow `--suite` of `test/writer-how-to.test.ts`, three lost races re-merged).
- coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52902377481

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: filed from Lows 1-2 of `p6-f05-03-write-how-to-book.m1-step-guards` round 1 (coordinator instruction; rule 6 follow-up card).
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: pre-review at `556dd36`: OK, all checks passed; the card's tests 20 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 1 PASS; findings folded
