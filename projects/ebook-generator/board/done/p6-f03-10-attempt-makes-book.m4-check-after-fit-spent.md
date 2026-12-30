---
id: p6-f03-10-attempt-makes-book.m4-check-after-fit-spent
title: "A judge failure on a part the fit already regenerated twice is decided by the spec"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/generation, ebook-app/test/generation-rewrite.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.m1-gathered]
milestone: A
repo: ebook-app
severity: Medium
source: p4-premium-attempt-time-measured round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-31T03:14:14+0530
branch: card/p6-f03-10-attempt-makes-book.m4-check-after-fit-spent
review_round: 1
review_lines: 1
---

# p6-f03-10-attempt-makes-book.m4-check-after-fit-spent — A judge failure on a part the fit already regenerated twice is decided by the spec

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p4-premium-attempt-time-measured` (`bias1-check` in `prototypes/render-time/attempt-runs.csv`), verbatim: a judge failure on a part the
fit already regenerated twice ends the attempt. `bias1-check` fails the judge on chapter 0, which the fit had already written twice: the attempt
ends (`chapter 1 has no regeneration left`, `rewrite()` in `attempt.ts`). A check cannot repair a part the fit used up.

## Acceptance criteria

- [ ] AC1 — Decide by the spec (feature-03/04 AC18) whether a check failure on a part whose regenerations the fit spent ends the attempt, or
  whether the part may be written again (and how many times), and record the decision on this card.
- [ ] AC2 — A test reaches that case on fakes (the fit rewrites a chapter twice, then the judge fails it) and shows the decided behaviour.

### Decision (AC1)

**The attempt ends; the part is written again 0 more times in that attempt.** The spec decides it, so the owner is not asked:

- feature-04 AC19: a fit change (lengthen or shorten) "is one of that part's 2 regenerations (F5)". The fit and the checks draw on one budget.
- feature-04 AC18: a part that fails a free check or the AI judge is regenerated "up to 2 times within the attempt". This counts every
  regeneration, the fit's included, not only the checks'.
- feature-04 AC20: "a part that still fails after its 2 regenerations": the attempt fails, and the next of the 3 more attempts starts
  (4 in all; feature-04 A1, "each with up to 2 regenerations per part"). feature-03 AC11 says the same: a new attempt starts by
  itself, up to attempt 4.

So a judge failure on a chapter the fit wrote twice ends the attempt. Its failure is the judge's own (stage `checking`, kind `check`,
check `judge`, the chapter's `partRef`, the report's reason), with "`<part>` has no regeneration left" added. No other part is written
again, and nothing is kept. The next attempt gives the chapter 2 regenerations again. `rewrite()` in `attempt.ts` already does this, so
the card changes no code. AC2's test pins the behaviour.

The cost (`bias1-check`: a whole attempt lost to a check the fit left no room for) comes from AC19's wording. Changing it would mean the
fit keeps a regeneration back for the checks, or the checks get a budget of their own. That is a spec change for whoever owns
feature-04, not this card's to make.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/generation/attempt.ts` | `rewrite()`, `REGENERATIONS`, `left` |
| `projects/ebook-generator/specs/features/feature-04-validator.md` (and feature-03-generation.md) | AC18 and the regeneration rules |
| `projects/ebook-generator/prototypes/render-time/README.md` §A whole Premium attempt | the `bias1-check` finding |

## Out of scope

The concurrency of writes (`m3-parallel-writes`); the fit's first plan.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-31, 0 items fixed. The card changes no
  code: AC1's decision keeps `rewrite()` as it is, and the diff is one test file (declared in `modules:`). Failing-first: the test was
  run against a mutated `rewrite()` (`leftOf(partRef) <= 0` made `< 0`, so a check may write a part past its 2): `m4 AC1 AC2` failed
  (1 pass, 1 fail), then passed with the mutation reverted (never committed). `tests/PENDING` names no m4; `pending-rule.sh` exits 0;
  `npx tsc --noEmit` exits 0. Full suite: CI, see the handoff log.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-10-attempt-makes-book.m4-check-after-fit-spent at `6dbe588` (base `2c81cf0`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 5 file(s), 5 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/worker-entry.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | the card's §Decision (AC1) (feature-04 AC18 to AC20, A1; feature-03 AC11), pinned by `test/generation-rewrite.test.ts:355` m4 AC1 AC2: a chapter the fit wrote twice that the judge then fails ends the attempt: it is not written a 4th time (pass, e0dc5c6) | yes |
  | AC2 | `test/generation-rewrite.test.ts:355` m4 AC1 AC2: a chapter the fit wrote twice that the judge then fails ends the attempt: it is not written a 4th time (pass, e0dc5c6); `test/generation-rewrite.test.ts:369` m4 AC2: on the same fit, a judge failure on the chapter the fit wrote once spends its last regeneration, and the book is kept (pass, e0dc5c6) | yes |

  ```
  pre-review p6-f03-10-attempt-makes-book.m4-check-after-fit-spent: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-39/p6-f03-10-attempt-makes-book.m4-check-after-fit-spent
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 5 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/orders-local-make.test.ts test/worker-entry.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/worker-entry.test.ts
  REVIEW light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f03-10-attempt-makes-book.m4-check-after-fit-spent: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | ebook-app/test/generation-rewrite.test.ts:353 (`fitSpendsCh1`) | Both m4 tests depend on which chapter the fit picks, through `wordTargets`. They do not say this. | Suppose a later fit card changes how chapters are picked. Both tests then fail on fixture assertions such as "the fit renders 4 times" or "chapter 2 is not written again", not on the budget rule. A false pass is not possible. I checked this with a mutant. Brittleness only, so it does not block. If you want it fixed, raise a follow-up card. |

Notes:
- Light tier matches; pre-review.sh OK at 6dbe588; generation-rewrite.test.ts 23/23; diff only the declared test file; CI 52849855272 for the full suite.
- AC1 decision follows the specs (feature-04 AC18, AC19, AC20; feature-03 AC11; A1); nothing needs to go to the owner.
- Mutants all caught: `<= 0` -> `< 0`; checks given their own budget; `<= 1`; dropping the "has no regeneration left" suffix; reporting kind `page-fit`.
- Fit-order risk real but small: swapping the chapter `wordTargets` picks turns both tests red, never a false pass.
````

- Low 1 folded by the implementer, as a coordinator exception to rule 6 (2026-12-31): a comment at `fitSpendsCh1` says both m4
  tests hang on the fit's chapter choice through `wordTargets` in fit.ts (comment only, `65b680b`).
- Closure: Passed (round 1 `VERDICT: PASS`, one Low folded by the implementer), 2026-12-31. Merged by `merge-card.sh` as `0ec8de6` on the
  app's master (coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run
  https://github.com/kindimelokids/ebook-app/actions/runs/52853857187 at `edc2a17`; the narrow suite was `test/generation-rewrite.test.ts`,
  `test/generation-one-attempt.test.ts` and `test/generation.test.ts`, 220 tests, 137 pass, 0 fail, 83 skipped).

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: filed from `p4-premium-attempt-time-measured` round 1 on the coordinator's instruction (owner-delegated 2026-12-30: recommended option). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: widened `modules:` before work (claim-protocol.md exit 0 row) with `ebook-app/test/generation-rewrite.test.ts`, the file whose fakes reach a check after the fit (AC2); no card in flight declares it.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: pre-review at `6dbe588`: OK, all checks passed; the card's tests 5 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: full suite in CI. Run 52848434583 on `e0dc5c6` failed 1 of 1251 tests:
  `test/order-form-app.test.ts` hit ENOTEMPTY on a `/tmp/ebook-chrome-*` profile. That is `bug-chrome-profile-rm-enotempty`'s flake and not
  in this diff. Merged origin/master (`2c81cf0`, which holds that fix) as `6dbe588`. Run
  https://github.com/kindimelokids/ebook-app/actions/runs/52849855272 on `6dbe588`: **Success** (tests 1254, pass 1134, fail 0, skipped 120).
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to review. Head `6dbe588`, tier light (effort medium). For the reviewer: AC1 is a
  decision, not code (§Decision (AC1)). It keeps `rewrite()`, so the diff is one test file. Failing-first is the mutation run in Pre-flight.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to done/. round 1 PASS; Low folded
