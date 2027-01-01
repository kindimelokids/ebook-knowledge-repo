---
id: bug-orders-form-complete-wall-clock
title: "orders-form-complete test fails on a wall-clock limit of 100 ms on a loaded Mac"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/orders-form-complete.test.ts]
depends_on: []
milestone: side
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2027-01-01T23:47:17+0530
branch: 
created: 2027-01-01
review_round: 1
review_lines: 1
---

# bug-orders-form-complete-wall-clock — orders-form-complete test fails on a wall-clock limit of 100 ms on a loaded Mac

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Pre-flight](#pre-flight)
5. [Review](#review)
6. [Handoff log](#handoff-log)

## Goal

`test/orders-form-complete.test.ts:189` asserts that a check finishes within 100 ms of wall-clock time. On this Mac it
takes 127 to 168 ms, even with a load under 10. It passes in CI. This makes pre-review FAIL locally on unrelated cards
(reported by p6-f05-07-lay-out-picture-book, 2027-01-01). What the test means to catch is growth that is not linear.
It should measure that growth rather than an absolute time.

## Acceptance criteria

- [ ] AC1 — The test asserts the growth rate. For example: the time at 10× the input is at most about 20× the time at
  1× the input, over the median of several runs. It no longer asserts an absolute limit in milliseconds.
- [ ] AC2 — A mutant that makes the check quadratic fails the new test. A machine 3× slower does not make it fail:
  show this by scaling the measured times.
- [ ] AC3 — The test file passes locally at a load under 30, and in CI.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/test/orders-form-complete.test.ts` | the test |

## Pre-flight

- [x] Checked against the acceptance criteria.

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [ ] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants))
- [ ] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome
- [ ] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend
- [ ] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card
- [ ] 5. Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently
- [ ] 6. Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample
- [ ] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one
- [ ] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope
- [ ] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break
- [ ] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves
- [ ] 11. A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED`
- [ ] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a)
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review bug-orders-form-complete-wall-clock at `c54c916` (base `6053688`), 2027-01-02: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 1 file(s), 1 pass, 0 fail: `test/orders-form-complete.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/orders-form-complete.test.ts:235-247`: each of 5 input shapes asserts `measuredGrowth` (median of 7 runs at n and 10n) <= `GROWTH_LIMIT` 20; no `< 100` ms left (grep) | yes |
  | AC2 | `:221-233`: synthetic linear <= 20, quadratic > 20, times x3 give the same ratio and stay <= 20. Mutants: (1) the zero-strip loop in `wholeDigits` made quadratic (inner work grows with position): killed by `zeros then 30: 10x the zeros took 24.0x the time`; (2) a fully quadratic strip (string rebuilt each step): killed (test did not finish, run stopped by SIGTERM). src restored, diff is test-only | yes |
  | AC3 | local, load 12-20: 3 runs of the file, 24 pass 0 fail (`node --import ./test/helpers/tsx-register.ts --test`); CI https://github.com/kindimelokids/ebook-app/actions/runs/53181253946 success at c54c916 | yes |

  ```
  pre-review bug-orders-form-complete-wall-clock: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-34/bug-orders-form-complete-wall-clock
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 1 test file(s) are this card's: test/orders-form-complete.test.ts
  PASS (t) test/orders-form-complete.test.ts
  REVIEW light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review bug-orders-form-complete-wall-clock: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/orders-form-complete.test.ts:243 (`measuredGrowth` loop) | Nothing caps the run time, so a badly quadratic check hangs the test instead of failing it. Each shape runs 7 × (5 calls at n plus 5 calls at 10n), and the largest n is 200,000. | My mutant changed the `/^-?\d+$/` guard in `wholeDigits` to `/^-?0*\d+$/` (regex backtracking). The test never finished, and my 150 s alarm killed it (exit 142). CI would sit until its job timeout, with no "grew 100x" message. The old test would have hung on this too, so it is not a regression. |

Lessons: none (no High).

Notes:
- 5 runs in a row at load 14–16: 24 pass, 0 fail each; growth test 550–625 ms; real asKept ratio 10.6–14.7 against a limit of 20.
- Mutants: quadratic strip loop killed (40.2x, 27.8x); constant linear slowdown survives, correctly; regex 0* hangs (finding 1).
- Diff test-only, within the declared module.
````

- M1 folded (coordinator exception to rule 6, 2027-01-02), test only: `measuredGrowth` has a 10 s budget per shape; one timed call at n that would pass the budget when multiplied by 100 (quadratic at 10n) fails at once, and the loop checks the budget after each sample; the message is "took longer than 10000 ms to sample".
- Mutant: reviewer's `/^-?0*\d+$/` in `wholeDigits`: now fails cleanly (`took longer than 10000 ms to sample, so it does not grow linearly`) instead of hanging; src restored.
- Mutant: quadratic zero-strip loop: killed (`10x the zeros took 24.0x the time`), as before.
- Mutant: unused inner loop (removed by the JIT): survives, as expected.

## Handoff log

- 2027-01-01 coordinator: filed from the f05-07 author's pre-review note.
- 2027-01-01 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-ab3cb2d4: pre-review at `c54c916`: OK, all checks passed; the card's tests 1 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). 
- coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53186708059
- 2027-01-02 s-Prashants-MacBook-Pro-ab3cb2d4: released to done/. round 1 PASS; M1 folded
