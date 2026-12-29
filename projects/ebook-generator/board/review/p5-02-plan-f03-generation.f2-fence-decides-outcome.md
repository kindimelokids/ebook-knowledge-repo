---
id: p5-02-plan-f03-generation.f2-fence-decides-outcome
title: "One module alone decides delivered or refunded at the 24-hour mark and at stop"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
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
review_round: 1
review_lines: 1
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

- [x] AC1 — Given a version that commits at 23:59:59.5 with success not yet recorded when the `endAt` timer fires,
      a save step resumed after a crash past the mark, and `stop(jobId)` called while a save is under way, when the
      plan's cards are followed, then exactly one module decides delivered or refunded for each (the plan names
      it, e.g. `generation` taking the job's end and the save's outcome under one lock, or `library`'s fence read by
      the end handler). The criteria of 02 (what a repeat with the same `originRef` answers after `notAfter`, and
      how `stop` fences), 11 AC3, 12 AC3, 08 AC2/AC3 (fixtures for both sides of the mark and for `stop`), 15 AC3 and
      f02-15 AC2 (`dropUnmade` never meets a book with a version inside the refund `db.tx`), and f02-13's fixtures
      all state the same rule. Every one of the three cases ends delivered or refunded within 24 hours, never both,
      never neither (feature-03 AC15, AC17, D6; N4). Plan §Generation interface (`stop`, `JobEnded`, `addVersion`,
      `dropUnmade`) and Risk 3 match, and each card still has ≤5 ACs.
- [x] AC2 — The **class** is addressed, not only this instance: every other place where two modules can each end
      one job or book (the `lateAt` timer against `JobSucceeded`, a monitor retry against the end handler, ADR 0002
      round 1 finding 3) is checked for one decider; what was found is written in this card's Pre-flight.
- [x] AC3 — A regression check fails without the fix: a walk of the three cases in AC1 through the cards' criteria,
      written in the Pre-flight, ends in exactly one outcome each; walked on the parent's tree (`99c6e56`), case (a)
      ends in an aborted refund transaction and case `stop` in a commit after `stop`.
- [x] AC4 — Given `p6-f03-02`'s `addVersion` fence decides a refund, then card 02 is reviewed at Opus 5.5 `xhigh` and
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

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist (one kind: a planning card's plan and the cards it wrote) on 2026-12-29, 1 item fixed (f02-13, f02-15, 08, 11, 15 now load plan Risk 3, the rule they state).

**The decider** (plan Risk 3 (b), feature-03 D6 (d), owner-delegated 2026-12-28: recommended option): `generation`
alone, by one transition on its job row under a row lock, each taken only while the job is running. The save
(11 AC3): `library.putFiles` outside any `db.tx`, then one `db.tx` takes the lock, reads `clock_timestamp()` after it
(never the transaction's start `now()`), and only before `endAt` calls `library.addVersion` inside that transaction,
marks the job succeeded and publishes `JobSucceeded`. The `endAt` timer, `stop` and the last failed attempt (12 AC3)
take the same lock and end a running job with `JobEnded`; `JobLate` likewise. `library` keeps no clock (02 AC3).
Weighed: (a) `library`'s fence read by the end handler, (c) a hook inside `library`'s transaction, (d) `orders`.

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| Round 2, High 2: the fence decides in `library`, the end in `generation`; no card connects them; `stop` cannot fence; a repeat after `notAfter` unstated; `dropUnmade` aborts the refund | Yes, on `99c6e56`: 02 AC3 fences by `notAfter` fixed at the save's start; 11 AC3 ends `deadline` on `too-late`; 12 AC3 publishes `JobEnded` at `endAt` "whenever not succeeded" and on `stop`; 15 AC3 "`dropUnmade` refuses a book that has a version" (`git show 99c6e56:…`, 1-2 lines each); walk below | Plan Risk 3 rewritten ((a)-(d), walk, pick (b)); §Generation interface rows `stop`, `JobLate`, `JobSucceeded`, `JobEnded`, `putFiles`/`addVersion`, `dropUnmade`; Risk 9, Risk 12 (map rows); feature-03 D6 (d) and AC17's last sentence ("records it as delivered before the mark"); 02 Goal, AC2, AC3; 11 AC3, AC4; 12 AC3; 08 AC2, AC3; 15 AC3; f02-13 AC3; f02-15 AC2 | The walk below; `grep -c 'notAfter\|too-late\|refuses a book that has a version'` over 11, 12, 15: 1 each on `99c6e56`, 0 now (02: only its handoff log); every card 5 ACs |
| Round 2, Medium 4 (folded as AC4): 02 at `high` while its save decides a refund | Yes: 02 §Review read Opus `high` / Sonnet `medium` | 02 and 11 (the decider's card) at Opus 5.5 `xhigh`, Sonnet 5.5 `high`, in §Review and the plan's phase table; 12 was already | `grep -n 'Reviewer agent'` on 02, 11, 12 |

**AC3 walk.** On `99c6e56`: (1) a version commits at 23:59:59.5 by 02's own transaction; success is not yet recorded when
the `endAt` timer fires, so 12 AC3 publishes `JobEnded(deadline)`; f02-15's `db.tx` calls `dropUnmade` (15 AC3), which
refuses a book with a version: the refund transaction aborts on every redelivery, the book stays in My Library. (2) A
resumed save past the mark: 02 AC3 gives both "returns the version kept" and `too-late` with no order between them.
(3) `stop` during a save: `notAfter` = `endAt` is still ahead, so the version commits after `JobEnded(stopped)`. Now:
(1) the save's transaction holds the job's lock and commits version and success together; the timer's transaction
waits, finds the job succeeded, does nothing: delivered, one event. (2) The resumed step's transaction finds the job
succeeded with its `originRef` (returns the version, publishes nothing) or ended, or running past `endAt` (keeps
nothing; the timer ends it): one outcome. (3) `stop` and the save serialise: the save first, `stop` answers
`succeeded`; `stop` first, the save finds the job ended and keeps nothing. In every case a job that ended has no version,
so `dropUnmade` never meets one, and its `has-version` answer cannot roll a refund back (15 AC3, f02-15 AC2). Each
ends within 24 hours, never both, never neither (AC15, AC17, D6; N4; owner-kept Q9: the attempt stops at the mark).

**AC2, the class.** Places where two paths can each end one job: `lateAt` vs `JobSucceeded` — `JobLate` only under the
lock while running (12 AC3); a monitor retry running an attempt twice (`known-issues-adr.md` §ADR 0002 round 1,
finding 3) — both runs' saves serialise on the lock, the second finds the job succeeded (11 AC4, 12 AC4, 08 AC4); the
attempts queue's `giveUp` and the last failed attempt vs the `endAt` timer — the same lock, first wins (12 AC3); `orders`'
`JobSucceeded` vs `JobEnded` handlers — only one event exists per job, and `orders` runs no 24-hour timer of its own
(f02-13 AC2-AC3, f02-14 AC2); f02-15's refund vs `dropUnmade` — answered above; the job row's success delete in
`jobs` (`known-issues-adr.md` §ADR 0002 fix card .f1-retention-sweep, finding 1) — already in 08 AC4, 12 AC4.
Outside the slice: account closure calling `stop` (feature-03 AC19, `p5-07`) and later `edits`/`fixes` jobs use the
same lock, since `generation` is owner-blind. No second decider found.

Checks, 2026-12-29: exclusivity over all 79 open cards (parent and child paths shared; a scratch script, not committed):
0 missing deps, 0 cycles, 0 app-card collisions; 13 pairs, each with a `p0f-53`..`-57` card. `any-tool.sh` exit 0;
`known-issues-rule.sh` exit 0, 18 lists. Plan 226 lines, feature-03 225.

Known-issues lists (§Finding every list; step 1 found 18): whole: `known-issues-f03.md` (names feature 03),
`known-issues-f02.md` (names feature 02, whose cards f02-13 and f02-15 are edited), `specs/known-issues-spec.md` (read at
every planning card), `prototypes/ai-cost/known-issues-ai-cost.md` (names the generation module); sections:
`adr/known-issues-adr.md` §ADR 0002 round 1 findings 3-9, §ADR 0002 fix card .f1-retention-sweep (`jobs`, `generation`);
every other list's INDEX and tags read, skipped: names only features and modules this card does not touch. Entries
that bear on this finding: adr §3 finding 3 — answered by the lock (AC2 above); adr §5 finding 1 — unchanged, carried by
08 AC4, 12 AC4; f03 §p5-02 round 2 finding 3 (a refused save's orphan file) — not settled: `putFiles` still runs
before the transaction, so a refused save leaves its file; finding 4 — done here (AC4); finding 5 (fixtures and the
database clock) — settled for 08 (its save cases set `endAt` from the database's clock), open for 16; finding 6 —
unchanged; f03 §f1 rounds 1-2 and the spec, f02 and ai-cost lists — no entry on the job's end, each still accounted in
its plan.

**For the coordinator** (outside this card's modules): module-map rows (in plan Risk 12): `library.putFiles`, and
`addVersion` inside the caller's `db.tx` (rule 9's exception list) with `originRef` and no `notAfter`; `dropUnmade`'s
answers; `generation`'s job lock. `p6-f03-16` AC1: "a passing save under way at the 24-hour mark" should read "a save not
decided by the mark", with `endAt` set by the database's clock (round 2 finding 5). SIGN-OFF's delegated list: f03 D6
now answer (d).

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p5-02-plan-f03-generation`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: created by split.sh from p5-02-plan-f03-generation round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: filled in (severity, modules, finding verbatim, reproduction, ACs, reviewer) from the parent's round-2 verdict, finding 2; round 2 Medium 4 folded into AC4.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: one decider, `generation` under the job's row lock (plan Risk 3 (b), D6 (d)); 02, 08, 11, 12, 15, f02-13, f02-15 state it; 02 and 11 at `xhigh`; pre-flight done. Ready for review.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). one decider: generation under the job row lock; Risk 3 (b), D6 (d)
