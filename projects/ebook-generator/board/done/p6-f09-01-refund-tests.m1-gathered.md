---
id: p6-f09-01-refund-tests.m1-gathered
title: "Refund suite: alert-once checks, the nudge count, the reissue trigger, the close window, the crash fault, onCall coverage, and four small gaps"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: done
modules: [ebook-app/tests/f09-refund]
depends_on: [p6-f09-01-refund-tests]
milestone: C
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-99bafb33
claimed_at: 2026-12-30T17:44:08+0530
branch: card/p6-f09-01-refund-tests.m1-gathered
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p6-f09-01-refund-tests.m1-gathered — Refund suite: the round 1 Mediums and Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f09-01-refund-tests` round 1 (FAIL, 2026-12-30), Mediums 3-8 and Lows 9-12, word for word on
that card's §Review. Its Highs 1 and 2 were fixed there. **Findings 6 and 7 touch the double-refund window** (a close
committed between an entry's read and its POST), so this card must close before `p6-f09-05` starts: `p6-f09-05`
depends on it. A test-first card: the suite still fails at the end, for the right reason, before 03-05.

## Acceptance criteria

- [x] AC1 — Finding 3 (Medium), issue.test.ts:138-147; invariants.test.ts:16-46; VERIFY.md:42, :56-57. Finding: The test is titled "alerted at the first refusal only", but it never checks anything after a second refusal. VERIFY's invariant 7 (one alert per situation) says it is "asserted by invariants.test.ts", but `assertInvariants` checks no alert at all. Concrete failure: Billing alerts on every refusal. Each refusal moves to a new attempt, which gives a new key and so a new email. With 04's capture nudges and daily retries, the owner gets one email per refused row on every capture by any user, and the suite stays green. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [x] AC2 — Finding 4 (Medium), sweep-and-stop.test.ts:81-94, :270-285 (rows left at :36, :59). Finding: The capture-nudge tests share one world with refused rows that earlier tests left behind (low balance kept in force). So the row they expect to be nudged is the 3rd, then the 4th, oldest refused row. provider-calls says only "the oldest refused rows", with no count, and VERIFY settles none. Concrete failure: 04 nudges only the oldest refused row per capture. Then :92 fails with "the capture did not nudge the oldest refused row" and :281 times out, even though the oldest row was nudged. To pass with the tests unchanged, 04 must nudge every refused row. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [x] AC3 — Finding 5 (Medium), owner.test.ts:39-40, :76-77. Finding: A reissued row must reach `pending`/`processed` within 20 s without any sweep. To do that, 05 must enqueue under a trigger key that provider-calls §Keys does not list (decided/cap/day/sweep/close/restored), or call the provider during the owner's request. VERIFY §Settled interfaces does not record this choice. Concrete failure: 05 follows §Keys and leaves the `owed` row for the next 10-minute sweep. Both AC2 tests then fail, with the tests unchanged. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [x] AC4 — Finding 6 (Medium), close-race.test.ts:22-30. Finding: The owner closes during the entry's read, its first provider call. A build that checks the row again after its read and before its POST passes. A close that commits between that check and the POST still has a refund sent after it, which is the window in known-issues-architecture §risk-001…m1 round 2, finding 2. A POST in flight when the close commits stays open in the design as well. Concrete failure: 05 adds only a re-check. The owner closes inside the gap and is told to pay outside, then the refund lands: the user is refunded twice. The suite passes. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [x] AC5 — Finding 7 (Medium), invariants.test.ts:137-150. Finding: The write fault is armed at the entry's first provider call (its read). So any `billing_refunds` update between the read and the POST blocks the POST while the fault is armed. That would be the case for persisting a raised attempt, or for the claim that would close #6's window. The test then fails with "the entry made no refund call". This limit on the design is not stated anywhere. Concrete failure: A correct build that writes a claim after its read fails this invariant permanently, with the test unchanged. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [x] AC6 — Finding 8 (Medium), invariants.test.ts:64; support.ts:263-264. Finding: The invariant "no provider call inside a `db.tx`" relies on the fake that 03 builds calling `onCall` in its refund, read and notes ops (map A20). Nothing checks that it does. The guard `w.calls.length > 0` is already met by `createOrder`. Concrete failure: 03's fake `refund()` omits `onCall`, and the entry wraps `select … for update`, the refund POST and the record in one `db.tx`. Every inTx check passes. Only a call inside the caller's own deciding transaction is still caught, through the fake's own log in the rollback tests. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [x] AC7 — Finding 9 (Low), invariants.test.ts:32-35. Finding: "A failed receipt is never sent again" is checked only against live refunds. The fake answers a reused receipt with "Duplicate receipt found", which leaves no live refund to check. Concrete failure: A build that resends a failed key passes the invariant. Only the per-case attempt asserts in issue/answers catch it. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [x] AC8 — Finding 10 (Low), decide.test.ts:78, :93; sweep-and-stop.test.ts:134. Finding: Some titles promise more than the bodies run: decide.test promises an "empty" id but the list has none, and sweep-and-stop.test promises "and timeouts" but only runs a refusal. Concrete failure: `refund('')` and a timeout counted toward the failure bound are never run. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [x] AC9 — Finding 11 (Low), sweep-and-stop.test.ts:264; owner.test.ts:240; VERIFY.md:74-75. Finding: The close-note alert must carry the close time, a fifth param. The output contract lists only four params. Concrete failure: An implementer who keeps to the four params fails two tests. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [x] AC10 — Finding 12 (Low), answers.test.ts:59; support.ts:168-178. Finding: The own-fault row's two idempotency-key format 400s are missing, since provider-calls gives no text for them. The pre-flight says 38 rows, but ROWS has 43. 05 AC2/AC3 "with the owner's id" has no readable interface and no test. Concrete failure: Those 400s fall to `owner-fix` instead of the stop. Losing the owner's id goes unnoticed. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [x] AC11 — Finding 3 of round 2 (Low), tests/f09-refund/owner.test.ts:154, :220; VERIFY.md:98. Finding: VERIFY does not say which reason comes first when both `state` and `in-flight` apply. Both tests allow only `state` on a `closing` row right after `drainFor(...).catch(() => {})`, while a close step may still be retrying. Concrete failure: Suppose 05 marks any `billing.refunds` step as in flight and checks that before the row state. Both tests then fail with "refused for in-flight, expected state" even though the refusal is correct. 05 would have to reorder its checks to pass the tests unchanged. (Source: review of `p6-f09-01-refund-tests` round 2, added by the coordinator 2026-12-30.)

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `projects/ebook-generator/board/*/p6-f09-01-refund-tests.md` §Review | the findings, word for word |
| `ebook-app/tests/f09-refund/VERIFY.md`, `support.ts` and the files the findings name | the suite to change |
| `projects/ebook-generator/architecture/provider-calls.md` §Refunds, §Keys, attempts and job keys, §The stop and the failure bound | the behaviour (findings 4-7) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5 | finding 6's window |

## Out of scope

- Making the tests pass (`p6-f09-03`, `-04`, `-05`). A design answer the provider-calls text does not give (finding 5's
  trigger key): ask the coordinator, do not invent it. Finding 6's `in-flight` is settled (handoff log, 2026-12-30).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (test-first card) on 2026-12-30, 2 items fixed: the
  empty id matched every row through `like '%%'` (now checked by what it adds); a hook armed by `atNextCall` could fire
  in a later test (now `disarmAll()` in `finally`).

App branch `card/p6-f09-01-refund-tests.m1-gathered`, head `dd3e950` (rebased on origin/master `b6d3cc4`). Every file
named is under `tests/f09-refund/`.

| AC | Evidence | Met |
|---|---|---|
| AC1 (F3) | `issue.test.ts` refusal test also asserts reason `refund-refused`; new 04 test in `sweep-and-stop.test.ts`: one row refused 3 times by the daily retry (attempt ≥ 4, ≥ 3 calls) has exactly one alert, `[refund-refused]`; `assertInvariants` now counts alerts by reason (≤ 1 each, one of the seven ids); VERIFY invariant 7 says so | Yes |
| AC2 (F4) | The two capture tests moved to `capture-nudge.test.ts` and `capture-nudge-past-mark.test.ts`, one database each, so the test's row is the oldest refused row; VERIFY §Settled: the count per capture is 04's, at least the oldest | Yes |
| AC3 (F5) | VERIFY §Settled (owner-delegated, recommended): the reissued `owed` row is sent by the next sweep, no new key; `owner.test.ts` `nextSweep` after both reissues | Yes |
| AC4 (F6) | `close-race.test.ts` second test: the close runs inside the entry's `refund` call (after any re-check); only `{refused: 'in-flight' \| 'state'}` passes, no close key, the landed refund recorded `pending`, no note. A re-check-only 05 answers a success there and fails | Yes |
| AC5 (F7) | The crash test arms the write fault inside the `refund` call, not the read, so a claim or raised attempt written before the POST lands; VERIFY §Fixtures says so | Yes |
| AC6 (F8) | VERIFY §Settled: `onCall('read' \| 'refund' \| 'notes')`; the first invariant test asserts `onCall('refund')` count = the fake's `refundCalls` and ≥ 1 `read`; `owner.test.ts` AC3 asserts ≥ 1 `notes`, ≥ 2 `read`; the crash and race tests fail with a message naming the missing `onCall` | Yes |
| AC7 (F9) | `assertInvariants` takes snapshots of the provider's `failed` receipts per step of the seeded test; any call after a snapshot carrying one fails, whatever the fake answered | Yes |
| AC8 (F10) | `decide.test.ts` runs `''` among the unknown ids; the bound test runs 4 timeouts on attempt 1's key, then 4 refusals: ≥ 8 calls, no failed refund, row `owed` | Yes |
| AC9 (F11) | VERIFY §Output contract: `close-note-found` carries `closedAt`; `alertsFor` requires it; both tests assert `params.closedAt` | Yes |
| AC10 (F12) | Two idempotency-key 400s added to `OWN_FAULTS`, quoted from create-normal.md (URL, read 2026-12-30); VERIFY gives `ROWS` as 45; the owner's id reads back as `payment(id).refund.ownerCall`, asserted after a reissue and a close | Yes |
| AC11 (R2 L3) | VERIFY §Settled and §Output contract: reasons checked `not-found`, `state`, `in-flight`; `in-flight` only on a `stopped`/`owner-fix` row | Yes |

Suite run by hand (the `tests/PENDING` header's command): 59 tests, 0 pass, 59 fail, 65 s. By first message: 41 "the
fake provider has no script(…)… p6-f09-03's", 8 "billing has no billing.refund… (p6-f09-03…)", 3 "no setPayment…", 3
"table billing_refunds does not exist… (p6-f09-03…)", 1 "the queue billing.refunds was not created… (p6-f09-03)", 1 "no
schedule with cron */10… (p6-f09-04)", 1 "no billing.payments… (p6-f09-04…)", 1 the ten-callers answer list (each
"threw: billing has no billing.refund…"). No import, TypeError or setup failure. `tsc --noEmit` clean; `pre-review.sh`
(a)-(e) pass; `pending-rule.sh --card` passes (the `tests/f09-refund` line is already on master).

Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52750052347 on `dd3e950`:
**success** (type check, `npm test`, build; 7.5 min). `npm test` skips `tests/f09-refund` through its `tests/PENDING` line.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code's tests). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: FAIL, 2026-12-30 (fresh `reviewer-code`). High 1 fixed for round 2; Medium 2 folded (coordinator exception to rule 6, owner-delegated 2026-12-30); Lows 3, 4 to `p6-f09-01-refund-tests.m2-gathered`.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | tests/f09-refund/invariants.test.ts:184-195 | This card's AC5 change introduced a race. The fault is now armed inside the `refund` call. The poll loop at :187-189 stops as soon as `refundCalls(...)` is non-empty, and then `assert.ok(unfault, ...)` runs at once with no await. support.ts:215 says the hook runs "after the fake records it, before it answers", so for a few milliseconds the call is already logged while `failWrites` is still creating its function and trigger, and `unfault` is still `null`. | 03 builds the fake as support.ts documents it (record the call, then run `onCall`). In about 2-3% of runs the poll lands inside that window. The crash test then fails with "the fake's refund call reported no onCall('refund')", which is false. The `finally` calls `null?.()`, so the trigger is never dropped. Every later `billing_refunds` update in the file is refused, so the seeded invariants test fails as well. I measured this on embedded PG 17 with a copy of the loop: the hook took 1.2 / 1.8 / 8.4 ms (min / median / max), and `unfault` was still null at the assert in 2 of 60 trials. A correct 03 cannot pass this test reliably without changing it. |
| 2 | Medium | tests/f09-refund/capture-nudge.test.ts:15-20 | AC2 is not fully closed. `refunding(newer)` performs a capture, and that capture nudges `older` (low balance still in force), so `older` is refused again at T+1m. `newer` is also refused at T+1m on the fake clock. VERIFY §Settled says the oldest refused row is always among the nudged, but it never defines "oldest". | Suppose 04 nudges one row per capture, ordered by least recently tried (`updated_at`). `older` and `newer` then tie at T+1m, and 04 may pick `newer`. :24 fails with "the capture did not nudge the oldest refused row". That is the same false failure finding 4 described, now caused by a tie instead of leftover rows. |
| 3 | Low | tests/f09-refund/close-race.test.ts:30 | The 15 s bound's message blames "a lock held across a provider call (invariant 1)". Invariant 1 is about `db.tx` only. | Suppose 05's close waits for a session advisory lock that the entry holds around its POST (not a `db.tx`), and then answers `state`. The test deadlocks itself, because the hook holds up the POST. 05 is then told it broke invariant 1, which it did not. Only the message misleads: the safe outcome is still rejected because of how the hook is built. |
| 4 | Low | tests/f09-refund/owner.test.ts:50-56 | The new `nextSweep` in iteration 1 also sweeps iteration 2's `owner-fix` row, which still has its fault in force. `rowBecomes` then drains only iteration 1's row before iteration 2 reads `before` and reissues. | On a slow runner, iteration 2's entry is still past its read when `{reissue}` is called. A correct 05 answers `{refused: 'in-flight'}` and `expectResolved` fails. Alternatively the attempt is bumped after `before` was read, and :59 fails. I judge this unlikely with a 1.2 s quiet drain, but it is new to this diff. |

Notes:
- Diff b6d3cc4..dd3e950 touches only `tests/f09-refund/` (10 files; no `.only`, skip or bare TODO).
- AC1, AC3, AC4, AC6, AC7, AC8, AC9, AC10 and AC11 met. AC5 met, but its change introduced finding 1. AC2 mostly met; finding 2 remains.
- Suite run: 59 tests, 0 pass, 59 fail, each on a named missing piece; no import, setup or TypeError failure.
- `npx tsc --noEmit` exit 0. `pending-rule.sh --card … --base b6d3cc4 --head dd3e950` exit 0. Both idempotency 400 texts match create-normal.md word for word.
- Timing: the 60 s drain and the 15 s close bound are generous; finding 1 is the only timing flake found.
- CI: the run page shows Success on dd3e9502c82c… for the branch.
````


- Round 2: PASS, 2026-12-30 (fresh `reviewer-code`).
- Closure: Passed round 2; round 1 High 1 fixed, Medium 2 folded (coordinator exception to rule 6, owner-delegated 2026-12-30), Lows 3, 4 to `p6-f09-01-refund-tests.m2-gathered`; merged at 9744ac0 (app master).

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| — | — | — | No Critical or High findings. Round 1 High 1 is fixed and Medium 2 is closed. | — |

Notes:
- Round 2 diff dd3e950..1b98650 touches only 4 files under `tests/f09-refund/`. Not a chain card.
- High 1 fixed: a harness on embedded PG 17 using the suite's own `failWrites`/`dropFault`/`faultName`, 60 trials in each of 6 timing variants, had 0 null or unarmed asserts and left 0 triggers behind. The old dd3e950 form had `unfault` null in 54 of 60, so the harness reproduces the race. A fake that never calls `onCall` fails the named assert with nothing left behind.
- Medium 2 closed: VERIFY §Settled defines "oldest" as the earliest refund-row `created_at`; the `capture-nudge` rows are an hour apart. The HANDOFF §Decisions row does not mention the definition yet (outside this card's modules).
- `tsc` exit 0. VERIFY's command: 59 tests, 0 pass, 59 fail, each on a named missing piece; no import, TypeError or setup failure. `pending-rule.sh` exit 0.
- CI run 52753573912: Success on 1b9865021d2b….
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: seeded from `p6-f09-01-refund-tests` round 1, findings 3-12 (coordinator's instruction). Not claimed.
- 2026-12-30 coordinator (via s-Prashants-MacBook-Pro-f266b915): the refusal reason `in-flight` (a refund entry of the row is past its read and its answer not yet recorded) is now settled, in `ebook-app/tests/f09-refund/VERIFY.md` §Settled interfaces and HANDOFF §Decisions made since KICKOFF (2026-12-30); finding 6 (AC4) defines its window against that name, not a new one. AC11 added: round 2's Low 3, word for word. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: suite changed on `card/p6-f09-01-refund-tests.m1-gathered` (app `dd3e950`): `tests/f09-refund/` gains `capture-nudge.test.ts` and `capture-nudge-past-mark.test.ts`; `support.ts`, `VERIFY.md` and seven test files edited (Pre-flight table). Run by hand, from `ebook-app` (AI keys emptied, local embedded Postgres 17, no key, no network): `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f09-refund/**/*.test.ts'`. Expected now: 59 tests, 0 pass, 59 fail, about 1-2 minutes; failures by first message as in the Pre-flight. Tests of 04 and 05 fail first on 03's absence, then on their own card's call. The `tests/PENDING` line for `tests/f09-refund` is already on master, unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: the design answers this card needed (finding 5's trigger key, which §Out of scope sends to the coordinator: the coordinator's instruction was to take the recommended option) are **owner-delegated 2026-12-30, recommended options**, in VERIFY.md §Settled interfaces and one HANDOFF §Decisions row (the `resolveRefund` row kept as it was): reissue → next sweep, no new key; capture nudges at least the oldest refused row; refusal order `not-found`, `state`, `in-flight`; `refund.ownerCall {ownerId, call, at}`; `closedAt` on `close-note-found`; the fake's `onCall` names.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: **outside this card's modules, for the coordinator**: (1) provider-calls.md §What each provider answer does names "either idempotency-key format 400" with no text: create-normal.md gives "The idempotency key must be at least 10 characters long." and "The idempotency key must only contain alphanumeric characters, underscores, and hyphens" (https://razorpay.com/docs/api/refunds/create-normal.md, read 2026-12-30); (2) the map's and plan's `billing` rows lack this card's settled choices as well as the earlier ones (`known-issues-architecture-part3.md` §p6-f09-01-refund-tests round 2, finding 2): `payment(id).refund.ownerCall`, `closedAt`, the refusal order; (3) `p6-f09-05` AC2/AC3 and `p6-f09-04` AC2 may name `ownerCall` and the nudge rule in their text; (4) `worktree.sh create` branched from a stale local `master` (`c969741`, before origin's `tests/f09-refund`); reset to origin/master by hand before any commit.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: full suite on GitHub Actions, run 52750052347 (`dd3e950`): success. Released to review/ (round 1); not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: released to review/ (round 1). round 1: suite changed, 59 tests fail by design; CI run 52750052347 success
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: released to in-progress/. round 1 FAIL: High 1 to fix, Medium 2 folded
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: round 1 FAIL (verdict on §Review). Fixed High 1; Medium 2 folded as a coordinator exception to rule 6 (it could fail a correct build; owner-delegated 2026-12-30, recommended option); Lows 3, 4 filed word for word as `todo/p6-f09-01-refund-tests.m2-gathered.md`. New app head `1b98650` (pushed). Fix table:

  | Finding | Reproduced? | Change | Verified by |
  |---|---|---|---|
  | H1 — the crash test asserts `unfault` while `failWrites` may still be arming; a never-set `unfault` leaves the trigger in place | Yes: a scratch harness on embedded PG 17 (a stand-in fake that logs the call, then runs `onCall`; the old poll) had `unfault` null at the assert in 55 of 60 trials (its poll is 1 ms, tighter than the test's 100 ms; the reviewer measured 2 of 60) | `invariants.test.ts`: the hook sets `armed` (the arming promise) at its start; the poll waits for the call to be logged **and** `armed` set, then awaits `armed`; the `finally` awaits any arming under way and drops the fault by name (`support.ts` `faultName`, `failWrites(…, id)`, `dropFault`: `drop … if exists`) | the same harness, new form: 60 trials, 0 null asserts, the trigger present after `await armed` in 60 of 60, 0 triggers left; a never-armed name drops without an error |
  | M2 — "oldest" undefined; `older` and `newer` tie on last tried | Yes, by reading: `refunding(newer)`'s capture nudges `older`, both re-refused at T+1m | VERIFY §Settled: oldest = earliest `created_at` of the refund row (its decision), never last tried; `capture-nudge.test.ts` fixtures an hour apart, test named for it | suite run below; tsc clean |

  Run by hand (VERIFY's command): 59 tests, 0 pass, 59 fail, 19 s; the same named first messages as before (41 / 8 / 3 / 3 / 1 / 1 / 1 / 1), no import, TypeError or setup failure. `tsc --noEmit` clean; `pending-rule.sh --card` and `pre-review.sh` pass.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: full suite on GitHub Actions, run https://github.com/kindimelokids/ebook-app/actions/runs/52753573912 (`1b98650`): success (type check, `npm test`, build). Released to review/ for round 2; not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: released to review/ (round 2). round 2: High 1 fixed, Medium 2 folded; CI run 52753573912 success
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52753573912. `merge-card.sh p6-f09-01-refund-tests.m1-gathered` with `FACTORY_MERGE_INSTALL='npm ci --offline'`, the AI keys emptied and `--suite 'npx tsc --noEmit'`: exit 0, merged and pushed as app master `9744ac047da205a95cf24cc2c3780688e5c75f0e`; the `tests/f09-refund` line of `tests/PENDING` in place. HANDOFF Decisions refund-suite row gains "oldest refused row = earliest refund-row `created_at`" (owner-delegated).
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: released to done/. round 2 PASS
