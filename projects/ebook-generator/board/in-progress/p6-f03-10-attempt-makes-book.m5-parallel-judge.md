---
id: p6-f03-10-attempt-makes-book.m5-parallel-judge
title: "Judge a book's chapters several at a time, still one judge call a check round"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 planner: filed by the re-cut of `p6-f03-10-attempt-makes-book.m3-parallel-writes` (owner-delegated 2026-12-31: recommended option). Not claimed. `modules:` names the files, not `src/modules/validator`, so the f04 validator cards (all waiting on earlier cards) clash with it only if in flight together, which `claim.sh` refuses (exit 3).
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
