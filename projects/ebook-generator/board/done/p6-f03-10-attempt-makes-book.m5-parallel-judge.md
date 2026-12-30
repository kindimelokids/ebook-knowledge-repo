---
id: p6-f03-10-attempt-makes-book.m5-parallel-judge
title: "Judge a book's chapters several at a time, still one judge call a check round"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/validator/judge.ts, ebook-app/src/modules/validator/index.ts, ebook-app/test/validator.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.m3-parallel-writes]
milestone: A
repo: ebook-app
severity: Medium
source: re-cut of p6-f03-10-attempt-makes-book.m3-parallel-writes (AC1's judge), 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-31T03:14:41+0530
branch: card/p6-f03-10-attempt-makes-book.m5-parallel-judge
review_round: 1
review_lines: 1
---

# p6-f03-10-attempt-makes-book.m5-parallel-judge — Judge a book's chapters several at a time

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: the re-cut of `p6-f03-10-attempt-makes-book.m3-parallel-writes` (its handoff log, 2026-12-31 discovery; owner-delegated 2026-12-31:
recommended option). `validator`'s `judge` (`src/modules/validator/judge.ts`) asks a book's chapters one after another, 45 x 1.18 s = 53 s a
check round at the real per-call time, while `generation` now writes and draws 6 at a time. After this card `judge` asks the chapters a bounded
number at a time (a `createValidator` setting, default 6), and `generation` still makes one `validator.judge` call a check round, so its tests
that count one judge call a round stand.

## Acceptance criteria

- [ ] AC1 — Given a fake `ai-text` whose `judge` call waits a fixed delay, when `judge` scores n chapters with concurrency k, then its wall time is
  at most about ceil(n/k) x the call time, and at no moment are more than k judge calls under way (a test with delays, with a stated margin).
- [ ] AC2 — Then the report's `chapters` are in the order asked (`parts`, or book order), whatever order the calls finish in; each chapter's
  invalid-answer retry is its own (at most 2 calls a chapter); `ai-text` is called once per try, so metering records each call once; one
  `validator_reports` row is stored per `judge` call, as today.
- [ ] AC3 — Given a chapter the judge cannot answer, then no new chapter is started, the calls under way finish, and the report is
  `unavailable` with the reason of the first such chapter in the order asked; a missing chapter or a non-chapter part is still refused before
  any call, as today.
- [ ] AC4 — `createValidator({ai, concurrency?})`: `concurrency` defaults to 6 and is checked when the validator is made (a whole number, 1 or
  more, else it throws); 1 gives today's order of calls, one after another.
- [ ] AC5 — `test/generation-rewrite.test.ts` and `test/generation-one-attempt.test.ts` pass unchanged (one judge call a check round).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/validator/judge.ts` | `judge`, `ask`, `store`: the sequential loop |
| `ebook-app/src/modules/validator/index.ts` (`createValidator`, near the end) | where the setting enters |
| `ebook-app/test/validator.test.ts` (the `judge` tests; `grep -n judge`) | the tests this must keep passing |
| `ebook-app/src/modules/generation/parallel.ts` (on m3's merge) | `atMost`, the bounded runner m3 built; reuse its shape, not its import (`validator` does not depend on `generation`) |

## Out of scope

- The worker passing a judge concurrency from the environment → none yet: the default, 6, is `generation`'s default; file one if the two must be set apart.
- `generation`'s writes, pictures and rewrites → `p6-f03-10-attempt-makes-book.m3-parallel-writes`.
- The judge's prompt, scores or pass mark; the free checks.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed. Implementation card; tests first (`140c8a8` before `dd1ae86`); only the three declared files changed; no import of `generation` (`atMost` is a local copy of its shape, as the card's Files to load says); no `tests/PENDING` line names this card. Full suite: CI run https://github.com/kindimelokids/ebook-app/actions/runs/52848193554, Success on `dd1ae86`.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-10-attempt-makes-book.m5-parallel-judge at `dd1ae86` (base `2c81cf0`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 71 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 4 file(s), 4 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/validator.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/validator.test.ts:721` (n=12, k=4, call 100 ms: peak in flight = k, wall time between ceil(n/k) x 100 ms and that + 400 ms stated margin; ran 310 ms locally); `src/modules/validator/judge.ts:104` `atMost` | yes |
  | AC2 | `test/validator.test.ts:740` (calls finish in reverse; report in book order and in `parts`' own order, begun in order); `test/validator.test.ts:755` (per-chapter retry: 1/2/1/2/1 calls, refusal only in its own chapter's prompt; `records.length === calls.length`; one `validator_reports` row) | yes |
  | AC3 | `test/validator.test.ts:778` (k=3, chapters 2 and 1 fail before 0 answers: calls = [0,1,2], all three finished before the report, reason names chapter 2, the first in order); `test/validator.test.ts:797` (missing chapter / non-chapter refused with 0 calls at k=4); the existing `test/validator.test.ts:456`, `:472`, `:488` keep the sequential stop at concurrency 1 | yes |
  | AC4 | `src/modules/validator/index.ts:145`; `test/validator.test.ts:808` (default: peak 6 of 10); `test/validator.test.ts:817` (concurrency 1: peak 1, started = finished = order asked); `test/validator.test.ts:828` (0, -1, 1.5, NaN, Infinity, 2^53, '2' throw RangeError at creation; 1, 6, 50, undefined do not) | yes |
  | AC5 | `git diff a4733c3 -- test/generation-rewrite.test.ts test/generation-one-attempt.test.ts` empty; both run locally 57/57 pass; pre-review (t) pass; full suite CI Success on `dd1ae86`: https://github.com/kindimelokids/ebook-app/actions/runs/52848193554 | yes |

  ```
  pre-review p6-f03-10-attempt-makes-book.m5-parallel-judge: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-40/p6-f03-10-attempt-makes-book.m5-parallel-judge
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (140c8a8) precedes the first commit that touches src/ (dd1ae86)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 4 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/orders-local-make.test.ts test/validator.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/validator.test.ts
  REVIEW light (effort medium): 71 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f03-10-attempt-makes-book.m5-parallel-judge: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | ebook-app/test/validator.test.ts:456, :472, :488 | These test names still say "no third call is made", "asked once" and "no second ask". Now they only hold at concurrency 1. None of the three says so, and no test pins the call count at the default of 6. | Someone reading the suite would think the worker's validator stops after one call (it passes no concurrency, so it runs at 6). In fact a provider failure now spends up to 6 calls before the report. Invalid answers on all 6 chapters in flight spend up to 12 billed calls, where before it was 2. The behaviour itself is what AC3 asks for ("the calls under way finish"). Only the names are misleading. |
| 2 | Low | ebook-app/src/modules/validator/README.md:19 | The README still shows `createValidator({ai})` with no `concurrency`. The README is outside the card's declared files, and the author logged it. | The next card that sets a judge concurrency for the worker learns about the setting from the code, not the module's README. This needs a follow-up card. |

Notes:
- Light tier; only the 3 declared files changed against merge-base a4733c3.
- validator, generation-rewrite and generation-one-attempt: 121/121 pass; AC5 holds (generation files unchanged). CI 52848193554 success on dd1ae86.
- The three tests at concurrency 1 are not a hidden change: AC4 defines concurrency 1 as today's order; at 6 the extra calls are what AC3 asks for.
- `atMost` is a local copy; validator does not import generation. Outcome loop checked.
- Mutants all killed: unbounded Promise.all; first failure in time order; new chapters after a failure; validation dropped; returning before calls under way finish.
- 400 ms margin robust: 312-316 ms at load 30-53, 14/14 runs; `peak === k` catches k=2.
- ai-text keeps no state between calls.
````

- Lows 1 and 2 folded by the implementer, as a coordinator exception to rule 6 (2026-12-31): the three sequential-stop tests are renamed "at concurrency 1, ...", and a new test pins the default of 6 (a provider that fails on every call spends exactly the 6 calls begun, chapters 0 to 5, each finished before the report); `src/modules/validator/README.md` documents `concurrency` (default 6, a whole number 1 or more), a doc line outside the card's modules allowed for this closure.
- Closure: Passed (round 1 `VERDICT: PASS`, two Lows folded by the implementer), 2026-12-31. Merged by `merge-card.sh` as `b6b72db` on the app's master (coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52851541851 at `beb7809`; the narrow suite was `test/validator.test.ts`, `test/generation-rewrite.test.ts` and `test/generation-one-attempt.test.ts`, 122 of 122).

## Handoff log

- 2026-12-31 planner: filed by the re-cut of `p6-f03-10-attempt-makes-book.m3-parallel-writes` (owner-delegated 2026-12-31: recommended option). Not claimed. `modules:` names the files, not `src/modules/validator`, so the f04 validator cards (all waiting on earlier cards) clash with it only if in flight together, which `claim.sh` refuses (exit 3).
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: pre-review at `dd1ae86`: OK, all checks passed; the card's tests 4 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0 (implementer): branch `card/p6-f03-10-attempt-makes-book.m5-parallel-judge` at `dd1ae86`. Red first: `test/validator.test.ts` 64 tests, 58 pass, 6 fail (`140c8a8`); green 64/64, `tsc --noEmit` clean. Three existing tests that assert a sequential stop (`:456`, `:472`, `:488`: one or two calls in all) now pass `concurrency` 1, which AC4 makes today's order; their assertions are unchanged. CI full suite Success: https://github.com/kindimelokids/ebook-app/actions/runs/52848193554. Not done here, outside the card's modules: `src/modules/validator/README.md:19` still writes `createValidator({ai})` (no `concurrency`), and the worker passes none (Out of scope). Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: released to done/. round 1 PASS; Lows folded
