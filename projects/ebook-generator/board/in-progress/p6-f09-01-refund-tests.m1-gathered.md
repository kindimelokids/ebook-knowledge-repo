---
id: p6-f09-01-refund-tests.m1-gathered
title: "Refund suite: alert-once checks, the nudge count, the reissue trigger, the close window, the crash fault, onCall coverage, and four small gaps"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/tests/f09-refund]
depends_on: [p6-f09-01-refund-tests]
milestone: C
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-99bafb33
claimed_at: 2026-12-30T17:44:08+0530
branch: card/p6-f09-01-refund-tests.m1-gathered
created: 2026-12-30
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

- [ ] AC1 — Finding 3 (Medium), issue.test.ts:138-147; invariants.test.ts:16-46; VERIFY.md:42, :56-57. Finding: The test is titled "alerted at the first refusal only", but it never checks anything after a second refusal. VERIFY's invariant 7 (one alert per situation) says it is "asserted by invariants.test.ts", but `assertInvariants` checks no alert at all. Concrete failure: Billing alerts on every refusal. Each refusal moves to a new attempt, which gives a new key and so a new email. With 04's capture nudges and daily retries, the owner gets one email per refused row on every capture by any user, and the suite stays green. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [ ] AC2 — Finding 4 (Medium), sweep-and-stop.test.ts:81-94, :270-285 (rows left at :36, :59). Finding: The capture-nudge tests share one world with refused rows that earlier tests left behind (low balance kept in force). So the row they expect to be nudged is the 3rd, then the 4th, oldest refused row. provider-calls says only "the oldest refused rows", with no count, and VERIFY settles none. Concrete failure: 04 nudges only the oldest refused row per capture. Then :92 fails with "the capture did not nudge the oldest refused row" and :281 times out, even though the oldest row was nudged. To pass with the tests unchanged, 04 must nudge every refused row. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [ ] AC3 — Finding 5 (Medium), owner.test.ts:39-40, :76-77. Finding: A reissued row must reach `pending`/`processed` within 20 s without any sweep. To do that, 05 must enqueue under a trigger key that provider-calls §Keys does not list (decided/cap/day/sweep/close/restored), or call the provider during the owner's request. VERIFY §Settled interfaces does not record this choice. Concrete failure: 05 follows §Keys and leaves the `owed` row for the next 10-minute sweep. Both AC2 tests then fail, with the tests unchanged. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [ ] AC4 — Finding 6 (Medium), close-race.test.ts:22-30. Finding: The owner closes during the entry's read, its first provider call. A build that checks the row again after its read and before its POST passes. A close that commits between that check and the POST still has a refund sent after it, which is the window in known-issues-architecture §risk-001…m1 round 2, finding 2. A POST in flight when the close commits stays open in the design as well. Concrete failure: 05 adds only a re-check. The owner closes inside the gap and is told to pay outside, then the refund lands: the user is refunded twice. The suite passes. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [ ] AC5 — Finding 7 (Medium), invariants.test.ts:137-150. Finding: The write fault is armed at the entry's first provider call (its read). So any `billing_refunds` update between the read and the POST blocks the POST while the fault is armed. That would be the case for persisting a raised attempt, or for the claim that would close #6's window. The test then fails with "the entry made no refund call". This limit on the design is not stated anywhere. Concrete failure: A correct build that writes a claim after its read fails this invariant permanently, with the test unchanged. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [ ] AC6 — Finding 8 (Medium), invariants.test.ts:64; support.ts:263-264. Finding: The invariant "no provider call inside a `db.tx`" relies on the fake that 03 builds calling `onCall` in its refund, read and notes ops (map A20). Nothing checks that it does. The guard `w.calls.length > 0` is already met by `createOrder`. Concrete failure: 03's fake `refund()` omits `onCall`, and the entry wraps `select … for update`, the refund POST and the record in one `db.tx`. Every inTx check passes. Only a call inside the caller's own deciding transaction is still caught, through the fake's own log in the rollback tests. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [ ] AC7 — Finding 9 (Low), invariants.test.ts:32-35. Finding: "A failed receipt is never sent again" is checked only against live refunds. The fake answers a reused receipt with "Duplicate receipt found", which leaves no live refund to check. Concrete failure: A build that resends a failed key passes the invariant. Only the per-case attempt asserts in issue/answers catch it. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [ ] AC8 — Finding 10 (Low), decide.test.ts:78, :93; sweep-and-stop.test.ts:134. Finding: Some titles promise more than the bodies run: decide.test promises an "empty" id but the list has none, and sweep-and-stop.test promises "and timeouts" but only runs a refusal. Concrete failure: `refund('')` and a timeout counted toward the failure bound are never run. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [ ] AC9 — Finding 11 (Low), sweep-and-stop.test.ts:264; owner.test.ts:240; VERIFY.md:74-75. Finding: The close-note alert must carry the close time, a fifth param. The output contract lists only four params. Concrete failure: An implementer who keeps to the four params fails two tests. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [ ] AC10 — Finding 12 (Low), answers.test.ts:59; support.ts:168-178. Finding: The own-fault row's two idempotency-key format 400s are missing, since provider-calls gives no text for them. The pre-flight says 38 rows, but ROWS has 43. 05 AC2/AC3 "with the owner's id" has no readable interface and no test. Concrete failure: Those 400s fall to `owner-fix` instead of the stop. Losing the owner's id goes unnoticed. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [ ] AC11 — Finding 3 of round 2 (Low), tests/f09-refund/owner.test.ts:154, :220; VERIFY.md:98. Finding: VERIFY does not say which reason comes first when both `state` and `in-flight` apply. Both tests allow only `state` on a `closing` row right after `drainFor(...).catch(() => {})`, while a close step may still be retrying. Concrete failure: Suppose 05 marks any `billing.refunds` step as in flight and checks that before the row state. Both tests then fail with "refused for in-flight, expected state" even though the refusal is correct. 05 would have to reorder its checks to pass the tests unchanged. (Source: review of `p6-f09-01-refund-tests` round 2, added by the coordinator 2026-12-30.)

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code's tests). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: seeded from `p6-f09-01-refund-tests` round 1, findings 3-12 (coordinator's instruction). Not claimed.
- 2026-12-30 coordinator (via s-Prashants-MacBook-Pro-f266b915): the refusal reason `in-flight` (a refund entry of the row is past its read and its answer not yet recorded) is now settled, in `ebook-app/tests/f09-refund/VERIFY.md` §Settled interfaces and HANDOFF §Decisions made since KICKOFF (2026-12-30); finding 6 (AC4) defines its window against that name, not a new one. AC11 added: round 2's Low 3, word for word. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: claimed.
