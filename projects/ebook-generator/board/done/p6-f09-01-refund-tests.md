---
id: p6-f09-01-refund-tests
title: "Failing tests: a refund decided in the caller's transaction is issued once, outside it, and ends refunded or with the owner"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: done
modules: [ebook-app/tests/f09-refund, ebook-app/tests/PENDING]
depends_on: [p6-f02-07-per-book-payment]
milestone: C
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-30T14:30:38+0530
branch: card/p6-f09-01-refund-tests
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f09-01-refund-tests — Failing tests: a refund decided in the caller's transaction is issued once, outside it, and ends refunded or with the owner

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

A test-first card: a failing suite in `ebook-app/tests/f09-refund/` for `billing`'s refunds, before `p6-f09-03`, `-04`
and `-05` exist. Its invariants are not obvious: the provider call never runs inside a `db.tx`, a decision lost before
its commit makes no refund, a call made and not recorded is found by the next read, two entries for one row send one
refund, and a refund that will not clear stops once and goes to the owner (`architecture/provider-calls.md`).

## Why these dependencies

`p6-f02-07-per-book-payment`: `billing`, its fake provider adapter and `jobs` exist, so the suite extends their test
set-up instead of inventing one. The suite is written against this plan's §Billing interface and provider-calls.md.

## Acceptance criteria

- [x] AC1 — Given the criteria of `p6-f09-03`, `-04` and `-05`, when the suite runs, then each has a test named after it,
  and each fails with a message naming the missing behaviour, not an import error.
- [x] AC2 — Given the invariants, then the suite asserts them: the fake provider records whether a `db.tx` was open at
  each call, and none was; `refund` in a transaction that rolls back leaves no row, no entry and no call; the provider
  key on both header and `receipt` is `rf-<paymentId>-<attempt>`, the attempt raised past every `failed` receipt; a
  payment is refunded at most once across two entries for one row at once, a redelivered `refund.processed`, and a
  crash after the call before its record (`adr/known-issues-adr.md` §ADR 0002 round 1, finding 3).
- [x] AC3 — Given the fake provider scripted with every row of provider-calls.md §What each provider answer does (the
  6-month 400 included, `architecture/known-issues-architecture.md` §risk-001…m1 round 1, finding 2), when each runs,
  then the test expects that row's refund-row state, payment state, next attempt and alert, and the stop rows `stopped`.
- [x] AC4 — Given the timed duties (the 10-minute sweep, the daily retry and read, the 24-hour and 7-day bounds, the age
  mark), when tested, then each is driven by calling its handler with an injected clock and the fake's `created_at`,
  never by waiting on pg-boss's cron, and each bound is asserted one minute before and after its edge
  (`specs/features/known-issues-f03.md` §p5-02 round 2, finding 5, the lesson).
- [x] AC5 — Given the finished suite, then the exact command to run it (with the local Postgres it needs) and the
  expected failures are in this card's handoff log; provider-calls.md §The stop's regression steps 1-6 and 8 are tests.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `projects/ebook-generator/plans/feature-09-payments.md` §Phase table, §Billing interface, §Risks rows 6-8 | the cards these tests are for, the shapes |
| `projects/ebook-generator/board/todo/p6-f09-03-refund-decided-and-issued.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/board/todo/p6-f09-04-refund-sweep-and-stop.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/board/todo/p6-f09-05-owner-resolves-refund.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/architecture/provider-calls.md` §The rule, §Refunds: the billing.refunds queue, §Keys, attempts and job keys, §What each provider answer does | the behaviour under test |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `jobs`, `billing`), §Rules every module keeps (4, 9) | interfaces, injected clock, no call in a tx |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Queues, capacity and the scheduler | the `billing.refunds` settings and schedules |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5; §risk-001…f1-close-note-intent round 1; §risk-001…m1 round 1, findings 2-5 | loaded by the rule (`billing`); cards 04, 05 carry them |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9 | finding 3 (AC2) |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 2, findings 3-7 (finding 5) | the clock lesson (AC4) |
| `projects/ebook-generator/specs/features/known-issues-f09.md` INDEX only | every entry is accounted in the plan |

## Out of scope

- Making them pass → `p6-f09-03`, `-04`, `-05`. Duplicates and pending payments → `p6-f09-02`. A restore's replay → later (account deletion).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (§Code — a test-first card, and the shared items) on 2026-12-30, 1 item fixed (a start-up check that already passed on master, built by `p6-f02-07`, was folded into the AC5 queue test so no test passes before `p6-f09-03`). `pre-review.sh` passes (a)-(e).
- [x] Round 2: re-checked against `factory/agents/reviewer-code.md` on 2026-12-30 after fixing round 1's Highs 1 and 2 only (rule 6); `tsc --noEmit` clean, `pre-review.sh` passes (a)-(e).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | Every test's name starts with the card that makes it pass (`p6-f09-03 …`, `p6-f09-04 …`, `p6-f09-05 …`), and `tests/f09-refund/VERIFY.md` §Which test is whose maps each file and test to its card; no test named for 03 needs the sweep, the daily job or `resolveRefund` (round 1 High 2). Per criterion: 03 AC2 `decide.test.ts`; 03 AC3, AC4 `issue.test.ts`; 03 AC5 `alerts.test.ts` first test and `startup.test.ts` first test; 04 AC2-AC5 `sweep-and-stop.test.ts` and `startup.test.ts` second test; 05 AC2-AC5 `owner.test.ts`, `close-race.test.ts` (refusal shape `{refused: 'not-found' \| 'state' \| 'in-flight'}` asserted, round 1 High 1). AC1 of each card is "these pass unchanged": no test of its own. The run (round 2): 57 tests, 0 pass, 57 fail, every failure an assertion naming the missing call and its card | yes |
| AC2 | `invariants.test.ts:48` (onCall records `db.inTx()` at every call, plus a second connection's open-transaction count), `:72` (rollback: no row, entry, key or call; seeds 1, 7, 42), `issue.test.ts:49` and `invariants.test.ts` `assertInvariants` (key `rf-<id>-<n>` on header and receipt, raised past every failed receipt, numeric), `invariants.test.ts:105` (two entries at once), `:124` (redelivered `refund.processed`), `:137` (crash after the call, before its record), `:163` (seeded sequences, seeds 1, 7, 42, 2026) | yes |
| AC3 | `answers.test.ts:69`: 38 rows of §What each provider answer does (each named text, the 6-month 400, own-request and owner faults, unnamed answers incl. empty, Devanagari, 5,000 chars, 422; USD PayPal balance; a fault on step 1's read), each asserting row state, payment state, attempt, alert count and alert row state; stop rows `stopped`; `:110` a stopped row is never sent again | yes |
| AC4 | `support.ts` `sweep`/`daily`/`scheduleOf`: handlers billing gave `jobs.schedule` are called with a slot and the injected clock; pg-boss's cron is never awaited (schedules are not forwarded except in `startup.test.ts`, which only reads them back). Edges at ±1 minute: age mark `sweep-and-stop.test.ts:98`, 7 days owner-fix `:186`, 24 hours owed `:213`, 24 hours closing `owner.test.ts:163`; the 10-minute and daily duties `sweep-and-stop.test.ts:32,57` | yes |
| AC5 | Handoff log below: the command and the expected failures. Regression steps 1-2 `sweep-and-stop.test.ts:270`, 3 `:287`, 4 `:115`, 5 `:305`, 6 `:322`, 8 `owner.test.ts:204` (and step 7's not-erased variant `owner.test.ts:228`) | yes |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code's tests). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: FAIL, 2026-12-30 (fresh `reviewer-code`). Highs 1, 2 fixed for round 2; Mediums 3-8 and Lows 9-12 to `p6-f09-01-refund-tests.m1-gathered`.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | tests/f09-refund/VERIFY.md:72-73; close-race.test.ts:37-44; owner.test.ts:82-100, :192-200 | The shape of a refusal from `resolveRefund` is never settled. VERIFY says it "may be an answer or a throw: the suite asserts only that nothing changed". So every test of a refusal checks only that the row did not move. The close-race branch for "refused with the reason" accepts any non-empty object, so an answer that looks like a success also counts as a refusal. 05 AC2 ("refused") and AC4 ("or the close is refused with the reason") are never actually asserted. | The admin screen shows R as `owner-fix`. Meanwhile the sweep resends R, the provider accepts it, and R becomes `pending`. The owner clicks Close. 05's CAS moves no row and enqueues nothing, but it returns `{state:'closing', closedAt}`. The same happens with a correct `{refused:…}` answer if p5-09's screen treats any resolved answer as success, which nothing settled rules out. The owner is told to pay outside and pays by NEFT, then the Razorpay refund is processed: the user is refunded twice. All 56 tests pass on such a build. |
| 2 | High | VERIFY.md:100, :103-104; alerts.test.ts:29, :33; invariants.test.ts:105-119 | Two tests assigned to p6-f09-03 AC5 cannot pass when 03 ends, because they need 04's sweep and 05's `resolveRefund`. These are the seven-alert test (the pre-flight's AC1 row) and the "two entries for one row" test (finding 3). VERIFY's line "once 03 lands, it fails on its own card's" is false for both. | When 03 closes, `alerts.test` fails with "billing has no billing.resolveRefund … (p6-f09-05 makes this pass)" and the two-entries test fails with "billing registered no jobs.schedule with cron */10". 03 then cannot meet its AC1 ("each passes, unchanged") or the DoD's "shows its own criteria's tests pass" unless the suite is edited. The words 03 adds for 04/05's reasons are first checked at 05. 05 declares only `billing` ("edits no languages"), so a reason 03 left without words cannot be fixed there. |
| 3 | Medium | issue.test.ts:138-147; invariants.test.ts:16-46; VERIFY.md:42, :56-57 | The test is titled "alerted at the first refusal only", but it never checks anything after a second refusal. VERIFY's invariant 7 (one alert per situation) says it is "asserted by invariants.test.ts", but `assertInvariants` checks no alert at all. | Billing alerts on every refusal. Each refusal moves to a new attempt, which gives a new key and so a new email. With 04's capture nudges and daily retries, the owner gets one email per refused row on every capture by any user, and the suite stays green. |
| 4 | Medium | sweep-and-stop.test.ts:81-94, :270-285 (rows left at :36, :59) | The capture-nudge tests share one world with refused rows that earlier tests left behind (low balance kept in force). So the row they expect to be nudged is the 3rd, then the 4th, oldest refused row. provider-calls says only "the oldest refused rows", with no count, and VERIFY settles none. | 04 nudges only the oldest refused row per capture. Then :92 fails with "the capture did not nudge the oldest refused row" and :281 times out, even though the oldest row was nudged. To pass with the tests unchanged, 04 must nudge every refused row. |
| 5 | Medium | owner.test.ts:39-40, :76-77 | A reissued row must reach `pending`/`processed` within 20 s without any sweep. To do that, 05 must enqueue under a trigger key that provider-calls §Keys does not list (decided/cap/day/sweep/close/restored), or call the provider during the owner's request. VERIFY §Settled interfaces does not record this choice. | 05 follows §Keys and leaves the `owed` row for the next 10-minute sweep. Both AC2 tests then fail, with the tests unchanged. |
| 6 | Medium | close-race.test.ts:22-30 | The owner closes during the entry's read, its first provider call. A build that checks the row again after its read and before its POST passes. A close that commits between that check and the POST still has a refund sent after it, which is the window in known-issues-architecture §risk-001…m1 round 2, finding 2. A POST in flight when the close commits stays open in the design as well. | 05 adds only a re-check. The owner closes inside the gap and is told to pay outside, then the refund lands: the user is refunded twice. The suite passes. |
| 7 | Medium | invariants.test.ts:137-150 | The write fault is armed at the entry's first provider call (its read). So any `billing_refunds` update between the read and the POST blocks the POST while the fault is armed. That would be the case for persisting a raised attempt, or for the claim that would close #6's window. The test then fails with "the entry made no refund call". This limit on the design is not stated anywhere. | A correct build that writes a claim after its read fails this invariant permanently, with the test unchanged. |
| 8 | Medium | invariants.test.ts:64; support.ts:263-264 | The invariant "no provider call inside a `db.tx`" relies on the fake that 03 builds calling `onCall` in its refund, read and notes ops (map A20). Nothing checks that it does. The guard `w.calls.length > 0` is already met by `createOrder`. | 03's fake `refund()` omits `onCall`, and the entry wraps `select … for update`, the refund POST and the record in one `db.tx`. Every inTx check passes. Only a call inside the caller's own deciding transaction is still caught, through the fake's own log in the rollback tests. |
| 9 | Low | invariants.test.ts:32-35 | "A failed receipt is never sent again" is checked only against live refunds. The fake answers a reused receipt with "Duplicate receipt found", which leaves no live refund to check. | A build that resends a failed key passes the invariant. Only the per-case attempt asserts in issue/answers catch it. |
| 10 | Low | decide.test.ts:78, :93; sweep-and-stop.test.ts:134 | Some titles promise more than the bodies run: decide.test promises an "empty" id but the list has none, and sweep-and-stop.test promises "and timeouts" but only runs a refusal. | `refund('')` and a timeout counted toward the failure bound are never run. |
| 11 | Low | sweep-and-stop.test.ts:264; owner.test.ts:240; VERIFY.md:74-75 | The close-note alert must carry the close time, a fifth param. The output contract lists only four params. | An implementer who keeps to the four params fails two tests. |
| 12 | Low | answers.test.ts:59; support.ts:168-178 | The own-fault row's two idempotency-key format 400s are missing, since provider-calls gives no text for them. The pre-flight says 38 rows, but ROWS has 43. 05 AC2/AC3 "with the owner's id" has no readable interface and no test. | Those 400s fall to `owner-fix` instead of the stop. Losing the owner's id goes unnoticed. |

Notes: Trial merge onto origin/master 8be3cac (clean merge, `--no-commit`, then aborted). `tsc --noEmit` exit 0. Suite run by hand with the handoff's command: 56 tests, 0 pass, 56 fail, 81 s. First failure lines: 38 "fake has no script", 8 + 1 (inside the ten-callers answers) "billing.refund", 3 setPayment, 3 `billing_refunds`, 1 queue, 1 schedule, 1 `payments`. No import, TypeError or setup crash. This matches the handoff exactly. The 38 stop at a fixture step (the fake's `script`), but that is 03's deliverable and the message names it and its card.
`npm test` file selection (the script run with its spawn replaced by a print): `tests/PENDING` parses, prints "skipping … tests/f09-refund/", and keeps 53 files, none under tests/f09-refund. The diff touches only `tests/f09-refund` and `tests/PENDING`, both declared. Not a chain card (`chain.sh` exit 3). Full `npm test` not run because of machine load, as instructed.
````


- Round 2: PASS, 2026-12-30 (fresh `reviewer-code`). Mediums 1, 2 and Lows 3, 4 folded as board-only coordinator exceptions to rule 6 (handoff log).
- Closure: Passed round 2; round 1 Mediums 3-8 and Lows 9-12 to `p6-f09-01-refund-tests.m1-gathered` (with round 2 Low 3 as its AC11); round 2 Mediums 1, 2 and Lows 3, 4 folded on the board; merged at e9d6ecf (app master).

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/todo/p6-f09-03-refund-decided-and-issued.md:68 (AC5); tests/f09-refund/invariants.test.ts:105; VERIFY.md:111-112 | To fix H2, the "two entries for one row at once send one refund" test was renamed to `p6-f09-04`. Card 03's AC5 still lists that clause, and card 04's criteria do not. VERIFY's row for 03 and the pre-flight AC1 row drop the clause without saying so, and no note asks the coordinator to move it. | 03's reviewer checks "each acceptance criterion has a test named after it" against AC5. They find only a 04-named test, and it cannot pass at 03's end. So 03 either fails a round on a clause it cannot meet without editing the suite, or closes with that clause unproven. |
| 2 | Medium | tests/f09-refund/VERIFY.md:97-98; architecture/module-map.md:52 (`billing` row, `resolveRefund`); plans/feature-09-payments.md:58; board/todo/p6-f09-01-refund-tests.m1-gathered.md:62 | The settled answer of `resolveRefund` (`{state}` or `{refused: not-found \| state \| in-flight}`) and the seven reason ids are recorded only in the app's VERIFY.md. VERIFY calls the answer shape a "coordinator decision, owner-delegated 2026-12-30", but HANDOFF §Decisions, the map row and the plan row do not record it. The fix log has no "for the coordinator" note asking for it either. The m1-gathered card still says that finding 6's in-flight rule needs the coordinator: "do not invent it". | The m1-gathered author, following that card, asks again or defines the window differently from VERIFY's `in-flight`. Separately, p5-09's admin-screen planner reads the map and the plan, which give no answer shape. The planner may then treat any answer as a completed close, the risk the round 1 High named. The owner's bulk review never sees the decision. |
| 3 | Low | tests/f09-refund/owner.test.ts:154, :220; VERIFY.md:98 | VERIFY does not say which reason comes first when both `state` and `in-flight` apply. Both tests allow only `state` on a `closing` row right after `drainFor(...).catch(() => {})`, while a close step may still be retrying. | Suppose 05 marks any `billing.refunds` step as in flight and checks that before the row state. Both tests then fail with "refused for in-flight, expected state" even though the refusal is correct. 05 would have to reorder its checks to pass the tests unchanged. |
| 4 | Low | board/review/p6-f09-01-refund-tests.md §Handoff log (:139) | There is no per-finding fix table (Finding / Reproduced? / Change / Verified by), as review-loop.md §What the author may fix asks. The handoff log has the change and the run after it, but no reproduction before. | A later reader cannot see how H1 and H2 were reproduced before they were fixed. No effect on the code. |

Notes:
- H1 (refusal shape): fixed. VERIFY.md:69-75 and :98 settle both shapes; every `resolveRefund` call goes through `expectRefused` or `expectResolved`.
- Close race: fixed. Any answer without `refused` counts as a committed close and must say `state: 'closing'` with no refund call after it.
- H2 (test ownership): fixed. All 57 test names start with 03, 04 or 05, and no 03-named test calls `resolveRefund` or `payments`.
- Interface consistency: the seven reason ids, `state`, `not-found` and `in-flight` match cards 03-05, the plan and provider-calls.
- Suite run: 57 tests, 0 pass, 57 fail, all on named assertions matching the handoff. `tsc --noEmit` exits 0. `pending-rule.sh --card` exits 0. Not a chain card. The diff touches only `tests/f09-refund` and `tests/PENDING`.
````


## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: suite written on `card/p6-f09-01-refund-tests` (app `3d444f8`): `ebook-app/tests/f09-refund/`, 9 test files, `support.ts`, `VERIFY.md` (fixtures, invariants, output contract, settled interfaces: the fake provider's refund surface, the schedule slot, the `owner-alert.<reason>` words key). Run, from `ebook-app` (local Postgres 17 started by `test/helpers/pg.ts`, embedded-postgres; no key, no network): `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f09-refund/*.test.ts'`. Expected now: 56 tests, 0 pass, 56 fail, about 2 minutes; failures by message: 38 "the fake provider has no script(op, paymentId, answers)… refunds on the fake are p6-f09-03's", 9 "billing has no billing.refund(paymentId)… (p6-f09-03 makes this pass)" (one of them inside the ten-callers answer list), 3 "the fake provider has no setPayment(…)", 3 "table billing_refunds does not exist… (p6-f09-03…)", 1 "the queue billing.refunds was not created… (p6-f09-03)", 1 "billing registered no schedule with cron */10 * * * * (p6-f09-04)", 1 "billing has no billing.payments({refundRows: 'owner'})… (p6-f09-04…)". Tests of 04 and 05 fail first on 03's absence; after 03 they fail on their own card's call. `tsc --noEmit` clean; `npm run build` n/a (no app code).
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: **outside this card's modules, for the coordinator**: `tests/PENDING` needs the line `tests/f09-refund  p6-f09-03-refund-decided-and-issued p6-f09-04-refund-sweep-and-stop p6-f09-05-owner-resolves-refund` before this branch merges, or `npm test` on master fails on this suite. The card's `modules:` holds only `ebook-app/tests/f09-refund` (unlike `p6-f03-08`, which also declared `ebook-app/tests/PENDING`), so it was not added here.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: full `npm test` on the branch (no `tests/PENDING` line for this suite): 943 tests, 781 pass, 57 fail, 2 cancelled, 103 skipped; 56 of the failures are this suite's, as expected; the other failure (`test/worker-entry.test.ts` AC4 SIGTERM) and the 2 cancelled (`test/render.test.ts`, 60 s timeouts) are outside this card: re-run alone, worker-entry passed and render's two were cancelled at 60 s again (67 tests, 0 fail, 2 cancelled; render.test.ts asks for RENDER_TYPST_PATH and RENDER_FONT_DIR). `pre-review.sh`: all checks pass. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). 
- 2026-12-30 coordinator: added `ebook-app/tests/PENDING` to modules; a test-first card writes its own PENDING line. `p6-f08-01` (also in review) adds a different line to the same file: whichever merges second rebases and keeps both lines.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: `tests/PENDING` now lists `tests/f09-refund  p6-f09-03-refund-decided-and-issued p6-f09-04-refund-sweep-and-stop p6-f09-05-owner-resolves-refund` (its own commit; module added to the card by the coordinator). New head `6179c8d` (pushed). Checked without a full run: the `npm test` script's file selection prints "tests/PENDING: skipping … tests/f09-refund/" and keeps 53 files, 0 under tests/f09-refund. `pre-review.sh` passes (a)-(e). The branch is 4 commits behind origin/master, none touching `tests/PENDING`.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: released to in-progress/. 
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: round 1 FAIL (verdict on §Review). Fixed Highs 1 and 2 only: `resolveRefund`'s answer settled in VERIFY.md (success `{state, ...}`, refusal `{refused: 'not-found' | 'state' | 'in-flight'}`, never a throw) and asserted by every refusal test and both close-race branches; the seven-alert test is now `p6-f09-05`'s, the two-entries and seeded-sequence invariants `p6-f09-04`'s, and 03 keeps a test of the seven reasons' words (ids settled: `refund-failed`, `refund-refused`, `owner-fix`, `stopped`, `owed-24h`, `closing-24h`, `close-note-found`) and of the three alerts it raises. New head `b759bd2` (pushed). Run by hand, same command: 57 tests, 0 pass, 57 fail, about 3.5 minutes under load; by message: 39 "the fake provider has no script(…)… p6-f09-03's", 9 "billing has no billing.refund… (p6-f09-03…)" (one inside the ten-callers answers), 3 "no setPayment… p6-f09-03's", 3 "table billing_refunds does not exist… (p6-f09-03…)", 1 "the queue billing.refunds was not created… (p6-f09-03)", 1 "no schedule with cron */10… (p6-f09-04)", 1 "billing has no billing.payments… (p6-f09-04…)". `tsc --noEmit` clean; `pre-review.sh` passes. Mediums 3-8 and Lows 9-12 seeded as `todo/p6-f09-01-refund-tests.m1-gathered.md`, which `p6-f09-05` now depends on (findings 6, 7: the double-refund window). Back to review for round 2 with a fresh reviewer.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 2). 
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: round 1 fix table (round 2 Low 4):

  | Finding | Reproduced? | Change | Verified by |
  |---|---|---|---|
  | H1 — `resolveRefund`'s refusal shape unsettled; refusal tests asserted only "nothing changed"; the close-race refusal branch took any object | Yes, by reading: VERIFY.md said "may be an answer or a throw", `owner.test.ts`'s `attempt()` turned throws into values, and `close-race.test.ts` passed its refusal branch on any non-empty object, so a success-shaped answer `{state: 'closing'}` with no row moved counted as a refusal | VERIFY.md §Settled interfaces and §Output contract: success `{state, ...}`, refusal `{refused: 'not-found' \| 'state' \| 'in-flight'}`, never a throw; `support.ts` `REFUSALS`, `expectRefused`, `expectResolved`; every `resolveRefund` call in `owner.test.ts` and `alerts.test.ts` goes through them; `close-race.test.ts` counts any answer without `refused` as a committed close (`state: 'closing'`, no refund call after) | app `b759bd2`; suite run by hand: 57 tests, 0 pass, 57 fail on named assertions; round 2 reviewer's note "H1: fixed" |
  | H2 — the seven-alert test and the two-entries test were 03's but need 04's sweep and 05's `resolveRefund` | Yes, by reading: `alerts.test.ts` called `resolveRefund` and `sweep`, `invariants.test.ts` two-entries test called `sweep` inside the read hook, both named `p6-f09-03` | Seven-alert test renamed `p6-f09-05`, two-entries and seeded-sequence invariants `p6-f09-04`, the answer table `p6-f09-04`; 03 keeps a test of the seven reasons' words and its three alerts (reason ids settled in VERIFY.md); every test name starts with its card; VERIFY.md §Which test is whose rewritten | a script over the test bodies: no test named for 03 calls the sweep, the daily job, `resolveRefund` or `payments` (one `sweep(w).catch` in the crash test, recovered by the runner's retry); round 2 reviewer's note "H2: fixed" |
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: round 2 findings folded as board-only coordinator exceptions to rule 6: M1 — "two entries for one row at once send one refund" moved from `p6-f09-03` AC5 to `p6-f09-04` AC6 (log lines on both); M2 — HANDOFF §Decisions row (`resolveRefund`'s answer, the seven reasons; owner-delegated, for bulk review), `known-issues-architecture-part3.md` §p6-f09-01-refund-tests round 2, finding 2 (the map and plan rows that lack it), log line on `p6-f09-01-refund-tests.m1-gathered` (`in-flight` settled); L3 — AC11 of `p6-f09-01-refund-tests.m1-gathered`; L4 — the table above.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: coordinator 2026-12-30: narrow merge suite (suite is skipped by PENDING; host load). `merge-card.sh p6-f09-01-refund-tests` with `FACTORY_MERGE_INSTALL='npm ci --offline'`, the AI keys emptied, and `--suite 'npx tsc --noEmit && bash /Users/prashantkumar/projects/ebook/knowledge-repo-p4-05/factory/scripts/tests/pending-rule.sh'`: exit 0, merged and pushed as app master `e9d6ecfd5f36aec0bcd96438d3e05bb0ae8123df`; `tests/PENDING` merged without a conflict (no f08-01 line on master yet), the `tests/f09-refund` line in place.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: released to done/. round 2 PASS; board items folded
