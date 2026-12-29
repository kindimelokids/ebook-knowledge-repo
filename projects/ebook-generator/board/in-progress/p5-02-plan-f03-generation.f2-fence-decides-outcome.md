---
id: p5-02-plan-f03-generation.f2-fence-decides-outcome
title: "One module alone decides delivered or refunded at the 24-hour mark and at stop"
phase: 5
agent: planner
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/specs/features/feature-03-generation.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/board/todo/p6-f02-13-deadline-tests.md, projects/ebook-generator/board/todo/p6-f02-15-failed-order-refund.md, projects/ebook-generator/board/todo/p6-f03-02-first-version-in-library.md, projects/ebook-generator/board/todo/p6-f03-08-attempt-policy-tests.md, projects/ebook-generator/board/todo/p6-f03-11-save-only-a-passing-book.md, projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md, projects/ebook-generator/board/todo/p6-f03-15-library-being-made.md]
depends_on: [p5-02-plan-f03-generation.f1-image-count-per-chapter]
repo: knowledge-repo
severity: High
parent: p5-02-plan-f03-generation
depth: 1
source: review of p5-02-plan-f03-generation round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-29T07:06:12+0530
branch: 
---

# p5-02-plan-f03-generation.f2-fence-decides-outcome — fix surviving finding: fence-decides-outcome

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p5-02-plan-f03-generation`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

````
| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | High | board/todo/p6-f03-12-attempts-to-the-callers-policy.md:41 (AC3); board/todo/p6-f03-11-save-only-a-passing-book.md:41 (AC3); board/todo/p6-f03-02-first-version-in-library.md:41 (AC3); board/todo/p6-f03-08-attempt-policy-tests.md:40-41; plans/feature-03-generation.md:56, :62, :211 (Risk 3) | The fence moves the delivered-or-refunded decision into `library`'s commit, against a `notAfter` fixed when the call starts (11 AC3: `endAt`). The job's end is still decided by `generation` (the `endAt` timer, or `stop`). No card connects the two. Risk 3 says "the end handler records the outcome the fence decided (02 AC3, 12 AC3)", but neither criterion says this. 12 AC3 says `JobEnded` follows at `endAt` whenever the job has not succeeded. 08 tests only the too-late side. `stop` cannot fence at all. 02 AC3 does not say whether a repeated call with the same `originRef` after `notAfter` returns the kept version or answers `too-late`. | (a) A version commits at 23:59:59.5 and the attempt has not yet recorded success (a ms gap, or a crash, resumed about 55 s later per ADR 0002 P3). The `endAt` timer fires (2 s poll), and 12 AC3 publishes `JobEnded(deadline)`. Or the resumed save step gets `too-late` from 02, and 11 AC3 ends the job `deadline`. f02-15's `db.tx` then calls `dropUnmade` (p6-f03-15 AC3), which refuses a book that has a version. The refund transaction aborts on every redelivery and the order never ends (N4, AC15), while the book sits in My Library. (b) `stop` called during a save: `notAfter` = `endAt` is still in the future, so the version commits after `stop`. 08 AC2's invariant ("no save commits at or after … `stop`") and the interface row for `stop` cannot be met through 02's interface. |
````

## Reproduction

```sh
cd knowledge-repo   # any checkout of master after the split commit
grep -n 'notAfter\|too-late' projects/ebook-generator/board/todo/p6-f03-02-first-version-in-library.md projects/ebook-generator/board/todo/p6-f03-11-save-only-a-passing-book.md
grep -n 'AC3 —' projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md
grep -n 'AC2 —\|AC3 —' projects/ebook-generator/board/todo/p6-f03-08-attempt-policy-tests.md
grep -n 'generation.stop\|addVersion\|dropUnmade\|^| 3 | ' projects/ebook-generator/plans/feature-03-generation.md
grep -n 'dropUnmade' projects/ebook-generator/board/todo/p6-f03-15-library-being-made.md
```

Observed 2026-12-29: 02 AC3 fences `addVersion` against `notAfter` = `endAt` (11 AC3), fixed when the save starts; 12 AC3 publishes `JobEnded(deadline)` at `endAt` whenever the job has not succeeded, and on `stop`; plan Risk 3 says "the end handler records the outcome the fence decided (02 AC3, 12 AC3)", but neither criterion says so. No criterion says what a repeated `addVersion` with the same `originRef` answers after `notAfter`, `stop` passes no fence, and 15 AC3's `dropUnmade` in f02-15's refund `db.tx` refuses a book that has a version. A version committed at 23:59:59.5, with success not yet recorded when the timer fires, gets `JobEnded(deadline)`, and the refund transaction aborts on every redelivery while the book sits in My Library.

## Acceptance criteria

- [ ] AC1 — Given a version that commits at 23:59:59.5 with success not yet recorded when the `endAt` timer fires,
      a save step resumed after a crash past the mark, and `stop(jobId)` called while a save is under way, when the
      plan's cards are followed, then exactly one module decides delivered or refunded for each (the plan names
      it, e.g. `generation` taking the job's end and the save's outcome under one lock, or `library`'s fence read by
      the end handler). The criteria of 02 (what a repeat with the same `originRef` answers after `notAfter`, and
      how `stop` fences), 11 AC3, 12 AC3, 08 AC2/AC3 (fixtures for both sides of the mark and for `stop`), 15 AC3 and
      f02-15 AC2 (`dropUnmade` never meets a book with a version inside the refund `db.tx`), and f02-13's fixtures
      all state the same rule. Every one of the three cases ends delivered or refunded within 24 hours, never both,
      never neither (feature-03 AC15, AC17, D6; N4). Plan §Generation interface (`stop`, `JobEnded`, `addVersion`,
      `dropUnmade`) and Risk 3 match, and each card still has ≤5 ACs.
- [ ] AC2 — The **class** is addressed, not only this instance: every other place where two modules can each end
      one job or book (the `lateAt` timer against `JobSucceeded`, a monitor retry against the end handler, ADR 0002
      round 1 finding 3) is checked for one decider; what was found is written in this card's Pre-flight.
- [ ] AC3 — A regression check fails without the fix: a walk of the three cases in AC1 through the cards' criteria,
      written in the Pre-flight, ends in exactly one outcome each; walked on the parent's tree (`99c6e56`), case (a)
      ends in an aborted refund transaction and case `stop` in a commit after `stop`.
- [ ] AC4 — Given `p6-f03-02`'s `addVersion` fence decides a refund, then card 02 is reviewed at Opus 5.5 `xhigh` and
      authored at Sonnet 5.5 `high` (review-depth rule, HANDOFF 2026-12-28), and whichever card holds the decider
      named in AC1 is too (round 2 finding 4, folded here).

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p5-02-plan-f03-generation.md` §Review (round 2) | the parent's round-2 verdict |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface, §Risks rows 3, 8, 9 | the fence, `originRef`, `dropUnmade` |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC15, AC17, AC18), §Open questions (Q9, D6) | the rule at the mark |
| `projects/ebook-generator/specs/SPEC.md` §Non-functional requirements (N4) | every order ends within 24 hours |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Queues, capacity and the scheduler, §The core-first slice, traced | timers, retries, P3 |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9 (finding 3) | a second run of one attempt |
| `projects/ebook-generator/board/todo/p6-f03-02-first-version-in-library.md` §Acceptance criteria, §Review | the fence; its review depth |
| `projects/ebook-generator/board/todo/p6-f03-08-attempt-policy-tests.md` §Acceptance criteria | invariants and fixtures |
| `projects/ebook-generator/board/todo/p6-f03-11-save-only-a-passing-book.md` §Acceptance criteria (AC3, AC4) | the save |
| `projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md` §Acceptance criteria (AC3, AC4) | the end handler, `stop` |
| `projects/ebook-generator/board/todo/p6-f03-15-library-being-made.md` §Acceptance criteria (AC3) | `dropUnmade` |
| `projects/ebook-generator/board/todo/p6-f02-13-deadline-tests.md` §Acceptance criteria (AC3) | "not made at 24 hours: refunded" |
| `projects/ebook-generator/board/todo/p6-f02-15-failed-order-refund.md` §Acceptance criteria (AC2) | the refund `db.tx` |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 2, findings 3-7 | Mediums 3 and 5 sit next to this finding (the orphan file, the clock fixtures) |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Finding 1 (the image count): `p5-02-plan-f03-generation.f1-image-count-per-chapter`, done first.
- Round 2 Mediums 3 and 5 and the Lows (`known-issues-f03.md`), unless the decider chosen in AC1 settles one; say so if it does.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist (one kind: a planning card's plan and the cards it wrote) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p5-02-plan-f03-generation`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: created by split.sh from p5-02-plan-f03-generation round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: filled in (severity, modules, finding verbatim, reproduction, ACs, reviewer) from the parent's round-2 verdict, finding 2; round 2 Medium 4 folded into AC4.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
