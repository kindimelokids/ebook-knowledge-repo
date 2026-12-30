---
id: p6-f05-01-write-case-book.m4-length-check-title-test
title: "A test holds the case length check to the outline's title, not the answer's"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/writer-case.test.ts]
depends_on: [p6-f05-01-write-case-book.m2-case-titles-held]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f4b27b02
claimed_at: 2026-12-31T01:38:53+0530
branch: card/p6-f05-01-write-case-book.m4-length-check-title-test
created: 2026-12-31
milestone: B
review_round: 1
review_lines: 1
---

# p6-f05-01-write-case-book.m4-length-check-title-test — A test holds the case length check to the outline's title, not the answer's

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus high.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f05-01-write-case-book.m2-case-titles-held` round 1, 2026-12-31, Low 2, verbatim from the reviewer:

| 2 | Low | ebook-app src/modules/writer/index.ts:192 | No test checks that the length check (`lengthVerdict`) uses the outline's title rather than the title in the model's answer. A mutant that passes the answer's title to the length check survives all 38 writer-case tests. | An existing case comes back right at the edge of its word target. With the mutant, the length check counts the answer's title while the returned `words` count the outline's title, so the verdict and the returned count disagree by the difference in title length. Small and only at the boundary. |

## Acceptance criteria

- [ ] AC1 — A test in `test/writer-case.test.ts` kills mutant M8 (the length check of an existing case given the answer's title instead of the outline's): an existing case whose answer title differs in length from its outline title, with a target where the two counts fall on opposite sides of the tolerance, is accepted or asked again by the outline title's count, and fails with the mutant applied (shown in the handoff log).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/index.ts` `writeCase`, `lengthVerdict` | the check the test holds |
| `ebook-app/test/writer-case.test.ts` | the case writer's tests, where this card's go |
| `board/done/p6-f05-01-write-case-book.m2-case-titles-held.md` | §Review round 1, the finding |

## Out of scope

- Any change to `src/`: the code is right; this card adds a test only. A failing test that needs a code change is a re-cut.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-01-write-case-book.m4-length-check-title-test at `ce501aa` (base `2ff128b`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 1 file(s), 1 pass, 0 fail: `test/writer-case.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer-case.test.ts:444` m4 AC1: an existing case's length is checked with its outline title's words, not the title the answer gave (pass, ce501aa) | yes |

  ```
  pre-review p6-f05-01-write-case-book.m4-length-check-title-test: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-27/p6-f05-01-write-case-book.m4-length-check-title-test
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 1 test file(s) are this card's: test/writer-case.test.ts
  PASS (t) test/writer-case.test.ts
  REVIEW light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-01-write-case-book.m4-length-check-title-test: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| - | - | - | No Critical or High findings. | - |

Notes:
- Light tier; diff at ce501aa adds only `test/writer-case.test.ts:444` (25 lines); `src/` untouched.
- Unmutated: 39 pass, 0 fail. Mutant at `src/modules/writer/index.ts:194` (answer's title to the length check): 38 pass, 1 fail, the new m4 test.
- The test asserts AC1: 60-word answer title vs 2-word outline title; accepted in one call at the outline-title target; asked again at the answer-title target with both counts in the retry prompt.
- Not verified: CI run 52830869594.
````

- Closure: Passed (round 1 `VERDICT: PASS`, no findings), 2026-12-31. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--tested c10b968`) as `211e6bd` on the app's master, branch head `c10b968` (`ce501aa` merged with origin/master). coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52833143212 (`c10b968`, Success).

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: filed from Low 2 of `p6-f05-01-write-case-book.m2-case-titles-held` round 1 (coordinator instruction; rule 6 follow-up card).
- 2026-12-31 s-Prashants-MacBook-Pro-f4b27b02: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f4b27b02: pre-review at `ce501aa`: OK, all checks passed; the card's tests 1 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-f4b27b02: AC1 mutant M8 shown killed. With `writeCase`'s judge changed to `lengthVerdict({ title: answer.title, parts: part.parts }, targetWords)` (src/modules/writer/index.ts:194, reverted, not committed), `node --test test/writer-case.test.ts` gave 38 pass, 1 fail: `m4 AC1: an existing case's length is checked with its outline title's words...`; unmutated: 39 pass, 0 fail. The test answers with a 60-word title against a 2-word outline title, once with the target at the outline-title count (one call expected) and once at the answer-title count (asked again, prompt names both counts). GitHub CI for head `ce501aa`: Success, https://github.com/kindimelokids/ebook-app/actions/runs/52830869594
- 2026-12-31 s-Prashants-MacBook-Pro-f4b27b02: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-f4b27b02: released to done/. round 1 PASS
