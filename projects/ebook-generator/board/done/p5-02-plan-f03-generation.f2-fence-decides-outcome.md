---
id: p5-02-plan-f03-generation.f2-fence-decides-outcome
title: "One module alone decides delivered or refunded at the 24-hour mark and at stop"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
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
review_round: 2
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
- [x] Round 1 fix, 2026-12-29: checked again against the same checklist; 1 more item fixed (02's AC2 cited rule 9 while asking its opposite; it is the map's own-transaction `addVersion` again). The table below covers High 1, Medium 3 (on the coordinator's word) and Lows 5-6.

**The decider** (plan Risk 3 option (g), which is feature-03 D6's answer (d); owner-delegated 2026-12-28: recommended
option): `generation` alone records the outcome, by one transition on its job row under a row lock, taken only while
the job runs. The save (11 AC3) calls `library.addVersion` in `library`'s own short transaction (map rules 6, 9, A11
unchanged) and, on a version, marks the job succeeded under the job's lock. An end (the `endAt` timer, `stop`, the last
failed attempt; 12 AC3) takes the job's lock and calls `library.seal(bookId, jobId)` in that transaction; `seal` takes
the book's row lock, the one `addVersion`'s locked step takes, so the version and the end are ordered: `kept` → the end
records success; `sealed` → `JobEnded`, and every later `addVersion` of the job answers `sealed`. `library` reads no clock;
the only clock is the timer's. Weighed in Risk 3: (a) fence by clock, (b) save inside the job's transaction (this
card's round-0 pick), (c) hook in `library`'s transaction, (d) `orders`, (e) decide-then-save, (f) a rule 9 exception.

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| p5-02 round 2, High 2 (the card's finding): fence in `library`, end in `generation`, unconnected; `stop` cannot fence; repeat after `notAfter` unstated; `dropUnmade` aborts the refund | Yes, on `99c6e56`: 02 AC3 `notAfter`; 11 AC3 `too-late` → `deadline`; 12 AC3 `JobEnded` at `endAt` "whenever not succeeded" and on `stop`; 15 AC3 "refuses a book that has a version" (`git show 99c6e56:…`); walk below | Risk 3 (g); §Generation interface rows `stop`, `JobLate`, `JobSucceeded`, `JobEnded`, `addVersion`, `seal`, `dropUnmade`; Risk 9; Risk 12 map text; D6 (d), AC17; 02 AC2-AC3; 11 AC3-AC4; 12 AC3; 08 AC2-AC3; 15 AC3; f02-13 AC3; f02-15 AC2 | Walk below; `grep -c 'notAfter\|too-late\|putFiles\|clock_timestamp'` over the plan and the edited cards' criteria: 0 |
| p5-02 round 2, Medium 4 (folded, AC4): 02 at `high` | Yes: 02 §Review read Opus `high` / Sonnet `medium` | 02 and 11 at Opus 5.5 `xhigh`, Sonnet 5.5 `high` (12 already) | `grep -n 'Reviewer agent'` on 02, 11, 12; plan phase table |
| This card's round 1, High 1: `addVersion` inside `generation`'s `db.tx` reverses map rule 9 and the `library` row; A11's re-render cannot run under the lock; "rule 9's exception list" does not exist | Yes, on `1267b49`: plan :62 "`addVersion` only inside the caller's `db.tx`"; 02 AC2 "`addVersion` outside one, refuses (rule 9…)" against map :235-236 "refuses to run inside a caller's" | `addVersion` back to the map's own transaction (02 AC2, plan row); the decision moved to `seal` under `library`'s book lock, called in the end's transaction (database work only, allowed by rule 9); Risk 3 weighs (e)-(f) and names rule 6/A11; Risk 12 gives the exact `library` row and rule 6 text, rule 9 unchanged, before 02 is reviewed | `grep -n 'inside the caller' plans/feature-03-generation.md`: `addVersion` no longer; 02 AC2 matches map rule 9 word for word in effect; 02 and 11 cite plan §Generation interface for `seal` |
| Round 1, Medium 3: AC17 and 16 AC1 expect a save at the mark refunded, 08 AC3 delivers it | Yes: AC17 "one not recorded by then is rolled back", 16 AC1 "under way at the 24-hour mark … refunded", 08 AC3 "holding the lock … delivered" | AC17: kept before the end is recorded → delivered, after → refused and refunded; 16 AC1 (coordinator's word) and 08 AC3 say the same | AC17, 08 AC3, 16 AC1 read side by side |
| Round 1, Lows 5-6 | Yes: 12 AC3 only `succeeded`; Risk 12 stray backtick; (b) vs (d) letters | 12 AC3 lists `succeeded`, `stopped`, `ended`; Risk 12 rewritten; Risk 3's decision column says "(g), which is feature-03 D6's answer (d)" | read |

**AC3 walk.** On `99c6e56`: (1) a version commits at 23:59:59.5 in 02's own transaction; success not yet recorded when the
`endAt` timer fires, so 12 AC3 publishes `JobEnded(deadline)`; f02-15's `db.tx` calls `dropUnmade`, which refuses a book
with a version: the refund aborts on every redelivery, the book stays in My Library. (2) A resumed save past the mark:
02 AC3 gives "returns the version kept" and `too-late` with no order between them. (3) `stop` during a save: `notAfter`
= `endAt` is ahead, so the version commits after `JobEnded(stopped)`. Now: (1) the timer's transaction takes the job's
lock and calls `seal`; the version is already kept, so `seal` answers `kept` and the timer records success with
`JobSucceeded`; the save's own success step finds the job no longer running: delivered, one event. Had the seal
reached the book first, `addVersion`'s locked step answers `sealed`: refunded, no version. (2) The resumed step's
`addVersion` returns the version kept (no second file) or `sealed`, matching what the end recorded. (3) `stop` is an end:
`kept` → `succeeded`, `sealed` → `stopped`. A job that ended has no version, so `dropUnmade` never meets one, and
`has-version` cannot roll a refund back (15 AC3, f02-15 AC2). Each ends within 24 hours (the timer's poll), never both,
never neither (AC15, AC17, D6; N4; owner-kept Q9: the attempt stops at the mark).

**AC2, the class.** `lateAt` vs `JobSucceeded`: `JobLate` only under the job's lock while it runs (12 AC3). A monitor
retry running an attempt twice (`known-issues-adr.md` §ADR 0002 round 1, finding 3): both runs' `addVersion` share an
`originRef`, one version; both success steps take the job's lock, one acts (11 AC4, 12 AC4, 08 AC4). `giveUp` or the
last failed attempt vs the `endAt` timer: both ends, same lock, first wins, each seals first. `orders`' two handlers:
one event per job, and `orders` runs no 24-hour timer (f02-13 AC2-AC3, f02-14 AC2). f02-15's refund vs `dropUnmade`:
above. `jobs`' success delete (§ADR 0002 fix card .f1-retention-sweep, finding 1): 08 AC4, 12 AC4. Outside the slice,
account closure's `stop` (feature-03 AC19, `p5-07`) and `edits`/`fixes` jobs end through the same seal. No second decider.

Checks, 2026-12-29 (after the round 1 fix): exclusivity over all open cards (parent and child paths shared; a scratch
script, not committed): result in the handoff log line below; `any-tool.sh` exit 0; `known-issues-rule.sh` exit 0, 18
lists. Plan 227 lines, feature-03 226, known-issues-f03 257.

Known-issues lists (§Finding every list; step 1 found 18): whole: `known-issues-f03.md` (names feature 03),
`known-issues-f02.md` (feature 02; f02-13, f02-15 edited), `known-issues-f08.md` (its header names `library`; 02, 15
edited), `specs/known-issues-spec.md` (read at every planning card), `prototypes/ai-cost/known-issues-ai-cost.md`
(names the generation module); sections: `adr/known-issues-adr.md` §ADR 0005 round 1 (tagged `generation`), §ADR 0002
round 1 findings 3-9, §ADR 0002 fix card .f1-retention-sweep (`jobs`, `generation`); every other list's INDEX and tags
read, skipped: names only features and modules this card does not touch. Entries that bear on the job's end: adr §3
finding 3 — answered (AC2); adr §5 finding 1 — carried by 08 AC4, 12 AC4; f03 §p5-02 round 2 finding 3 (orphan file) —
not settled, but no longer worsened (a repeat puts no second file); finding 4 — done (AC4); finding 5 (fixtures and the
database clock) — settled: the only clock is the timer's, and 08 and 16 set `endAt` by the database; finding 6 —
unchanged. f08's entries (print files, a download link), adr §1 (frame sizes), the spec, f02 and ai-cost lists: none on
the job's end, each still accounted in its plan.

**For the coordinator** (outside this card's modules; plan Risk 12): the `library` row and rule 6 text for `seal`, word
for word in Risk 12, landing before 02 is reviewed; rule 9 unchanged. `specs/INDEX.md` row 03: 226 lines; the
`known-issues-f03.md` row: 257. SIGN-OFF's delegated list: f03 D6 answer (d). `p6-f03-16` AC1 was edited here on your word.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | plans/feature-03-generation.md:62 (addVersion row), :211 (Risk 3 (b)), :220 (Risk 12); board/todo/p6-f03-02-first-version-in-library.md:40 (AC2 "`addVersion` outside one refuses (rule 9…)"), its Files to load (map rules 2, 6, 9); board/todo/p6-f03-11-save-only-a-passing-book.md:41 (AC3); architecture/module-map.md:235-236 (rule 9), :50 (library row), :221-226 (rule 6 lock and re-render), :258 (A11) | The decider moves `addVersion` into `generation`'s `db.tx`, under the job's row lock. That reverses map rule 9 ("`library.addVersion` opens its own short `db.tx` and refuses to run inside a caller's, so no caller stretches its lock") and the map's `library` row ("never inside a caller's `db.tx`"). Rule 6 and A11 say why that rule exists: when another job added a disclaimer kind meanwhile, `addVersion` re-renders outside its lock, runs `freeChecks` and retries, up to three times. Rule 9 forbids a render inside a `db.tx`. Risk 3 weighs (a)-(d) but never names this cost. Risk 12 tells the coordinator only to add `addVersion` to "rule 9's exception list". Rule 9 has no such list, and the note says nothing about rule 6 or A11. No dependency makes the map change land before card 02 is built. | (i) In this slice: card 02 loads rule 9 as written, and its code reviewer checks it against the map (rule 1). AC2 asks for the opposite behaviour while citing rule 9, so either 02 fails review on its own AC2, or it is built to the map and 11 AC3's single transaction cannot be built. (ii) Downstream: generation runs rewrite and fix jobs too, and the pre-flight says later `edits`/`fixes` jobs use the same lock. When `p5-03` adds the disclaimer race to `addVersion`, there are two outcomes. One: it re-renders inside `generation`'s transaction, breaking rule 9. The `endAt` timer and `stop` then wait behind a Typst render, and a save whose clock was read before the render commits "delivered" one render-length after the mark. Two: it cannot finish the page and refuses, so a passing attempt fails. That is the option A11 rejected ("the user pays for a race"). Either way the map and a later plan get reworked. |
| 2 | Medium | board/todo/p6-f03-02-first-version-in-library.md:40-41 (AC2 `putFiles` before the transaction; AC3 "returns the version already kept and adds none", where the old text said "makes no second version or file"); plan:62 | This makes known-issues-f03 §p5-02 round 2, finding 3 (orphan file) worse. Before, only a refused save left a blob, and a repeat with the same `originRef` explicitly made no second file. Now `putFiles` runs before the lock on every run. So a step resumed after its transaction committed, and every duplicate run from a monitor retry (11 AC4, 08 AC4), each puts a fresh full set of files under new keys, and nothing refers to them. | A Mac sleep during the save step: the step reruns, puts a second screen PDF, then `addVersion` returns the kept version. The first PDF set stays in `library/` with no version pointing at it. Per finding 3, account deletion (map rule 8) never finds it. This now happens on ordinary resumes, not only at the 24-hour mark. |
| 3 | Medium | specs/features/feature-03-generation.md:115-116 (AC17 "one not recorded by then is rolled back"); board/todo/p6-f03-16-every-order-ends-e2e.md:39 (AC1 "passing save under way at the 24-hour mark … refunded with no version kept"); vs board/todo/p6-f03-08-attempt-policy-tests.md:41 (AC3 "a save holding the lock as `endAt` passes: delivered") and plan:211 walk case 1 | Under (b), a save that takes the lock and reads the clock just before `endAt` commits just after the mark and is delivered. AC17's new sentence, read literally, says a save not recorded by the mark is rolled back. Card 16 still expects such a save to be refunded. 16 is routed to the coordinator (Risk 12), but AC17 is in this card's own scope and was reworded here. | The e2e tester takes "under way" as "holding the lock" (AC17 and 16 AC1) and asserts refunded. The implementation that is correct per 11 AC3 delivers it, so 16 fails against correct code, or the e2e tester bends 11. There is still only one outcome per order, so no money is lost, but two test suites contradict each other. |
| 4 | Medium | board/review/p5-02-plan-f03-generation.f2-fence-decides-outcome.md:153-157 (known-issues accounting) | The accounting says every other list was skipped because it "names only features and modules this card does not touch". But `specs/features/known-issues-f08.md` has a header that names `library` (02 and 15 are edited here), and `adr/known-issues-adr.md` §ADR 0005 round 1 is tagged `generation`. Both were skipped and neither is named. | No failure scenario identified. Their entries cover print files and image frame sizes, which the parent plan already accounted for, and none bears on the job's end. |
| 5 | Low | plans/feature-03-generation.md:56 vs board/todo/p6-f03-12-attempts-to-the-callers-policy.md:41 | The plan says `stop` answers `succeeded` or `ended`. 12 AC3 states only `succeeded`. | The account-closure caller (p5-07) builds against 12 and has no case for `ended`. |
| 6 | Low | plans/feature-03-generation.md:220, :211 | Line 220 has a stray backtick (``` ``library.putFiles` ```) that breaks the code spans in the Risk 12 cell. Risk 3 calls the pick (b), feature-03 D6 calls it (d), and Risk 3's decision column says "(b), in feature-03 D6". | The coordinator copying the map rows gets broken markdown, and the SIGN-OFF entry may record the wrong letter. |

Notes: Scoped review of 1267b49 plus map rules 6, 9, library row, A11, ADR 0002 Decision 3. The concurrency design holds: commit at 23:59:59.5, crash/resume past the mark, stop during save, JobLate vs JobSucceeded (f02-14 AC3 drops a late JobLate), duplicate monitor-retry run, redelivered events to orders — each ends exactly one way. Publish is transactional (pg-boss send with db option, ADR 0002 Decision 3 and E1, keyed). Save tx is DB-only, so the 2 s timer barely waits. has-version unreachable in this slice; alerting safer than aborting the refund. Review depth: 02, 08, 11, 12, 15, f02-13, f02-15 xhigh; 16 high. Every edited card 5 ACs. Exclusivity over 79 open cards: 0 missing deps, 0 cycles, no app collisions, 13 p0f pairs. known-issues-rule.sh exits 0. Plan 226 lines, feature-03 225, both INDEX-first. Not verified: whether clock_timestamp() in the same statement as FOR UPDATE runs before the lock wait (would only move a delivery slightly past the mark); whether any lock_timeout/statement_timeout could fail the timer's handler.
````
- Round 2: PASS, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | plans/feature-03-generation.md:212 (Risk 3 (g): "The only clock is the timer's (a pg-boss delayed entry, ≤ one 2 s poll after `endAt`)"); board/todo/p6-f03-12-attempts-to-the-callers-policy.md:40, :43 (AC2 timers "delayed entries, ADR 0002 §Queues"; AC5 defines only `generation.attempts` and `generation.events`); board/todo/p6-f03-08-attempt-policy-tests.md:41 ("a save step resumed past the mark: the kept version or `sealed`, as the end recorded"); specs/features/feature-03-generation.md:115-117 (AC17), :200 (D6 (a) rejected) | The fix removed every clock from the save path, so the mark is now the moment the `endAt` handler runs, not `endAt` itself. Nothing makes the "≤ one 2 s poll" bound true. No card names the timer's queue. 12 AC5 allows only two queues, and `generation.attempts` has 2 workers held by attempts for up to 3,600 s. After a restart, the resumed save step and the timer race. A save kept after `endAt` but before the handler runs is delivered. That is D6's rejected option (a) again, whose own reason was that it breaks AC15 ("at that moment"), Q9 (owner-kept) and N4. 08 AC3's "resumed past the mark … as the end recorded" gives no expected outcome when the save runs first. | Two orders hold both `generation.attempts` workers at hour 24. Order J's `endAt` entry sits on that queue. J's attempt 4 passes and is kept at 24h+20min, then the timer's `seal` answers `kept`: delivered 20 minutes after AC15 required a refund. Or the owner's Mac wakes after the mark (ADR 0002 P3) and the resumed `addVersion` beats the timer: delivered, where the round-0 design refused it. Each order still ends one way, so no money is lost. |
| 2 | Medium | board/todo/p6-f03-08-attempt-policy-tests.md:41 (AC3 fixtures "kept just before the `endAt` timer's seal" / "the seal first"); board/todo/p6-f03-02-first-version-in-library.md:41 (AC3 "under the book's row lock it answers `kept` … or records the seal") | The design is only correct if `seal` and `addVersion`'s locked step read the versions or seals in a statement **after** the lock is granted (READ COMMITTED, fresh snapshot). No criterion says so. 08's fixtures put the save and the seal one after the other and never overlap them, so the one interleaving that decides the outcome is untested: `seal` blocked on the book lock while `addVersion`'s locked step commits. | An implementer writes `seal` as one `SELECT … FROM library_books b LEFT JOIN library_versions v … FOR UPDATE OF b`. After the lock wait, Postgres re-checks only the locked book row, and the join still reads the old snapshot. `seal` misses the version that just committed, records `sealed` and publishes `JobEnded`. The refund runs, `dropUnmade` answers `has-version` (15 AC3 alerts), and the book stays in My Library: both outcomes. Every 08 test passes. |
| 3 | Medium | board/todo/p6-f03-11-save-only-a-passing-book.md:41 (AC3: success under the job's lock, no seal); board/todo/p6-f03-12-attempts-to-the-callers-policy.md:40-41 (AC2 next attempt "while the job runs"; AC3 `kept` records success, no seal); plans/feature-03-generation.md:63 (`seal` "answers `kept` … or records the seal") | Introduced by the fix. A version and the job's success are now two transactions, and success, on either path, records no seal. So a version can sit kept while the job still runs and the attempt is recorded failed, and a later attempt's `addVersion` (new `originRef`) is never refused. Under round 0, save and success were one transaction. | Attempt 2's `addVersion` keeps v1, then its success step fails on every crash retry (a DB blip), and `giveUp` records attempt 2 failed. Attempt 3 starts, makes a whole second book (AI spend against N1's ₹10 again) and keeps v2. Either 3's success or the end's `seal` (`kept`, which version?) announces one of them. The user's book shows a version 2 no one ordered. |
| 4 | Low | plans/feature-03-generation.md:221 (Risk 12: "`seal(bookId, originKey)`", "`\| {refused: 'sealed'}`") vs :63, :62 and 02 AC3 (`seal(bookId, jobId)`, "answers `sealed`") | The map text the coordinator is told to copy word for word does not match the plan row or card 02 (argument name and return shape). | Card 02's code reviewer checks against a map row whose signature and refusal shape differ from the card's AC3, and one of the two gets reworked. |
| 5 | Low | architecture/module-map.md:51 (`generation` row: "`stop(JobId)` (… `JobEnded` follows)") vs plans/feature-03-generation.md:56; Risk 12 (:221) lists `status` and event payloads but not `stop` | Under (g), `stop` can now answer `succeeded` and publish `JobSucceeded`, but Risk 12 does not ask for the map's `stop` text to change. 12 loads that row. | p5-07's account-closure planner builds from the map and waits for a `JobEnded` after `stop` that never comes for a job whose version was kept. |

Notes: Scope 4c1f5f0 vs map rules 6 and 9, library/generation rows, A11, ranks, ADR 0002 queues and P3; HEAD c257ff2. High 1 fixed: addVersion back in its own tx (rule 9, A11 hold); seal is DB-only in the caller's tx (rule 9 allows); 02 AC2 matches rule 9; seal and save ordered by one book row lock (granted #2's post-lock read). Locks: ends job→book; addVersion book only; success step job only; f02-15 order→book; no book→job path. JobSucceeded once (job lock + running check, keyed); crash/redelivery/duplicate each end one way; A11 retries meet sealed at every locked try. seal additive, not yet in the map, gated only by the coordinator (as Risks 7-9). AC17, 08 AC3, 16 AC1 agree. Each edited card 5 ACs; plan 227, spec 226. Exclusivity over 81 open cards: 0 missing deps, 0 cycles, 0 app collisions; 18 factory/spec pairs. known-issues-rule.sh exits 0. Not verified: which queue the endAt timer runs on. For the orchestrator: if the owner reads Q9 strictly, #1 is a High.
````

Closure: Passed. Findings 1-5 to `specs/features/known-issues-f03.md`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: created by split.sh from p5-02-plan-f03-generation round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: filled in (severity, modules, finding verbatim, reproduction, ACs, reviewer) from the parent's round-2 verdict, finding 2; round 2 Medium 4 folded into AC4.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: one decider, `generation` under the job's row lock (plan Risk 3 (b), D6 (d)); 02, 08, 11, 12, 15, f02-13, f02-15 state it; 02 and 11 at `xhigh`; pre-flight done. Ready for review.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). one decider: generation under the job row lock; Risk 3 (b), D6 (d)
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: round 1 fix: High 1, pick Risk 3 (g) / D6 (d): `addVersion` back in its own transaction, ends call `library.seal` under the book's lock; Medium 3 (AC17, 08, 16 on the coordinator's word), Lows 5-6 fixed; Mediums 2, 4 and Lows 5-6 filed in known-issues-f03. Exclusivity over 79 open cards: 0 missing deps, 0 cycles, 0 app collisions, 13 pairs each with a p0f-53..57 card. Ready for review.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 2). round 1 fix: seal under the book lock; addVersion in its own tx
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: round 2 PASS recorded; findings 1-5 filed in `known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5; that section added to the Files to load of 02, 08, 11, 12, 16 (coordinator's delegated edit). Closed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to done/. Passed: round 2 VERDICT: PASS
