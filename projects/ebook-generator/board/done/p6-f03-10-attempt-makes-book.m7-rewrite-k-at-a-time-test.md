---
id: p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test
title: "Test that a fit change's and a check round's rewrites run exactly k at a time"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/generation, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.m3-parallel-writes]
milestone: A
repo: ebook-app
severity: Medium
source: p6-f03-10-attempt-makes-book.m3-parallel-writes round 2, finding 1, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-31T07:48:04+0530
branch: card/p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test
review_round: 1
review_lines: 1
---

# p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test — Test that rewrites run exactly k at a time

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f03-10-attempt-makes-book.m3-parallel-writes` round 2, finding 1 (Medium, a follow-up card by `review-loop.md` §Follow-up cards),
verbatim:

> | 1 | Medium | test/generation.test.ts:1143-1146 (`inWaves`, upper bound (waves + 4) x DELAY) with test/generation.test.ts:1189 (`atOnce <= 4 && > 1`) | For a fit change and a check round, the rewrite tests prove the rewrites run more than 1 at a time, at most 4 at a time, and not one after another. They do not prove the rewrites run k at a time. With 8 calls in 3 expected waves, the widened margin accepts up to 7 waves. Nothing gates the rewrites at exactly k, as the AC4 tests do for the first writes and the pictures. | I ran a mutant that writes rewrites 2 at a time instead of k (`runsOf(2, parts` in `writeAgain`). generation.test.ts, generation-rewrite.test.ts and generation-one-attempt.test.ts all still pass: 135 pass, 0 fail. The rewrites take about 5 waves (about 750 ms), under the 1050 ms bound. At k=6 and r=45 that is 23 waves instead of 9, about 3.5 min more per fit change, and nothing catches it. No real code path produces this today, so it is a Medium and goes to a follow-up card. |

Test-only: no change under `src/`.

## Acceptance criteria

- [x] AC1 — A test gates the rewrites (a fit change's or a check round's, after the first written alone) at exactly k under way at once, as
  the m3 AC4 tests do for the first writes and the pictures (the `held(..., gate)` hook), and asserts k at once; it fails under the mutant
  `runsOf(2, parts` in `writeAgain` (`src/modules/generation/attempt.ts`), run by hand with src restored after.
- [x] AC2 — Test-only: the diff changes no file under `ebook-app/src/`, and `test/generation.test.ts`, `test/generation-rewrite.test.ts` and
  `test/generation-one-attempt.test.ts` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/test/generation.test.ts` (the m3 section: `held`, `inWaves`, the m3 AC1 and AC4 tests) | the hook with a gate, the rewrite tests |
| `ebook-app/src/modules/generation/attempt.ts` (`writeAgain`) | the mutant's site |

## Out of scope

- Any change to how rewrites run (`src/`).
- The judge's own chapters → `p6-f03-10-attempt-makes-book.m5-parallel-judge`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card, test-only) on 2026-12-31, 0 items fixed.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test at `72f5119` (base `e26bd7b`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 15 file(s), 15 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | Mutant `runsOf(2, parts` in `writeAgain` (`sed 's/runsOf(k, parts/runsOf(2, parts/g'`, both sites), run by hand, src restored after (`git checkout`): both m7 AC1 tests fail, `2 rewrites under way at once`, actual 2, expected 3 and 4. Unmutated:  m7 AC1: a fit change's rewrites after the first run exactly k at once: 6 chapters at concurrency 3, in 2 runs of 3 (pass, 72f5119); `test/generation.test.ts:1440` m7 AC1: a check round's rewrites after the first run exactly k at once: 8 chapters at concurrency 4, in 2 runs of 4 (pass, 72f5119) | yes |
  | AC2 | `git diff --stat origin/master...72f5119`: only `test/generation.test.ts` (+48), no file under `src/`; locally (AI keys empty, the scratch Typst 0.15.1 and fonts for the real-engine tests): `test/generation.test.ts` 173 pass 0 fail, `test/generation-rewrite.test.ts` 23 pass 0 fail, `test/generation-one-attempt.test.ts` 36 pass 0 fail; `npx tsc --noEmit` clean; full suite in CI on `72f5119`: Success, https://github.com/kindimelokids/ebook-app/actions/runs/52885589394 | yes |

  ```
  pre-review p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-39/p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 15 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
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
  REVIEW light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/generation.test.ts:1431 and :1445 (m7 AC1 tests) | The tests do not tell `runsOf(k+1, …)` or `atMost(k+1, …)` from `runsOf(k, …)`. | Both mutants still pass, 2/2. They are equivalent mutants. `atMost(k, run)` still caps the writes at k at once, and the run size only changes which chapters are asked for words together. The tests check "k at once", not run membership, so this is not a defect in them. |

Notes:
- Light tier fits: test-only, 48 added lines.
- Unmutated: both m7 AC1 tests pass, 6 runs, no flake (k=3 ~2.7 s, k=4 ~0.18 s).
- Mutants: runsOf(2) both fail; atMost(1) both fail; runsOf(k+1) and atMost(k+1) pass (finding 1, equivalent).
- "First rewrite is unheld" matches attempt.ts writeAgain; spans counts 6 and 8 confirm.
- Flake risk low: a 2 s event-loop stall would fail loudly, not pass silently.
````

Low 1: no action. The reviewer judged both mutants equivalent, not a test defect (coordinator 2026-12-31).

- Closure: Passed (round 1 `VERDICT: PASS`, Low 1 no action), 2026-12-31. Merged by `merge-card.sh` as `2984c20` on the app's master
  (coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52893897487
  on the merge commit, and run https://github.com/kindimelokids/ebook-app/actions/runs/52892620849 on the branch head `71a4b1d`; the narrow
  suite was `test/generation-rewrite.test.ts`, 23 pass, 0 fail).

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: filed from `p6-f03-10-attempt-makes-book.m3-parallel-writes` round 2 (PASS with 1 Medium) on the coordinator's instruction. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: pre-review at `72f5119`: OK, all checks passed; the card's tests 15 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: two tests in a new m7 section of `test/generation.test.ts` (`rewritesHeld(k)`: `held(() => 30, k)` on the rewrites after the first, the first let through as it is written alone). A fit change at k = 3 (7 chapters: 1 + 2 runs of 3) and a check round at k = 4 (9 chapters: 1 + 2 runs of 4), so every held run is a full k and the gate never waits out its 2 s on the real code; each asserts `most.part` and the spans' `atOnce` equal k. Failing-first is shown by the mutant (the card is test-only, the code is already right): under `runsOf(2, parts` both fail, 2 at once, each about 8 s as the gate waits out its 2 s per run. Full suite: CI run https://github.com/kindimelokids/ebook-app/actions/runs/52885589394, Success on `72f5119`. Released to review/.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: merged as `2984c20` (merge commit CI run 52893897487 Success; a first merge-card.sh attempt refused, master had moved, so origin/master was merged into the branch again and its head `71a4b1d` passed CI run 52892620849); closed done.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to done/. round 1 PASS
