---
id: p6-f09-01-refund-tests.m2-gathered
title: "Refund suite: the close-race timeout's message, and the reissue loop's undrained second row"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: review
modules: [ebook-app/tests/f09-refund]
depends_on: [p6-f09-01-refund-tests.m1-gathered]
milestone: C
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-99bafb33
claimed_at: 2026-12-30T18:41:55+0530
branch: card/p6-f09-01-refund-tests.m2-gathered
review_round: 1
review_lines: 1
---

# p6-f09-01-refund-tests.m2-gathered — Refund suite: the m1-gathered round 1 Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f09-01-refund-tests.m1-gathered` round 1 (FAIL, 2026-12-30), Lows 3 and 4, word for word on that
card's §Review. Its High 1 was fixed there and its Medium 2 folded there (coordinator exception to rule 6). A test-first
card: the suite still fails at the end, for the right reason, before `p6-f09-03`, `-04` and `-05`.

## Acceptance criteria

- [x] AC1 — Finding 3 (Low), tests/f09-refund/close-race.test.ts:30. Finding: The 15 s bound's message blames "a lock held across a provider call (invariant 1)". Invariant 1 is about `db.tx` only. Concrete failure: Suppose 05's close waits for a session advisory lock that the entry holds around its POST (not a `db.tx`), and then answers `state`. The test deadlocks itself, because the hook holds up the POST. 05 is then told it broke invariant 1, which it did not. Only the message misleads: the safe outcome is still rejected because of how the hook is built. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [x] AC2 — Finding 4 (Low), tests/f09-refund/owner.test.ts:50-56. Finding: The new `nextSweep` in iteration 1 also sweeps iteration 2's `owner-fix` row, which still has its fault in force. `rowBecomes` then drains only iteration 1's row before iteration 2 reads `before` and reissues. Concrete failure: On a slow runner, iteration 2's entry is still past its read when `{reissue}` is called. A correct 05 answers `{refused: 'in-flight'}` and `expectResolved` fails. Alternatively the attempt is bumped after `before` was read, and :59 fails. I judge this unlikely with a 1.2 s quiet drain, but it is new to this diff. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `projects/ebook-generator/board/*/p6-f09-01-refund-tests.m1-gathered.md` §Review | the findings, word for word |
| `ebook-app/tests/f09-refund/VERIFY.md`, `support.ts`, `close-race.test.ts`, `owner.test.ts` | the suite to change |

## Out of scope

- Making the tests pass (`p6-f09-03`, `-04`, `-05`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (test-first card) on 2026-12-30, 0 items fixed.

App branch `card/p6-f09-01-refund-tests.m2-gathered`, head `04e83df` (on origin/master `ed5970b`). Every file changed
is under `tests/f09-refund/` (`VERIFY.md`, `close-race.test.ts`, `owner.test.ts`).

| AC | Evidence | Met |
|---|---|---|
| AC1 (Low 3) | `close-race.test.ts` `raceAt`: the hook starts the close, holds the entry's call up to `HOLD_MS` (5 s) for its answer, then lets the call go; once the entry has drained, the close has `ANSWER_MS` (15 s) more. A close that waits for the entry (a lock around its POST) now answers by the row's new state and passes; one that never answers fails with "the close still hangs", which no longer names invariant 1. `callsAtClose` is taken when the close answers. VERIFY §Settled: new row "A close that waits for an entry in flight"; §Fixtures says so. Checked in a scratch model of the hook (scaled 10x down): a refusing close answers `in-flight` at once; a waiting close answers `{refused: 'state'}` after the hold, no deadlock; a hanging close fails on the hang message | Yes |
| AC2 (Low 4) | `owner.test.ts` reissue test: each row is made in its own iteration (`for (const make of [stoppedRow, ownerFixRow])`), so iteration 1's sweep runs before iteration 2's row exists; each iteration ends with `drainFor` on every row made so far. VERIFY §Fixtures (Isolation) states the rule | Yes |
| Still fails for the right reason | VERIFY's command: 59 tests, 0 pass, 59 fail, 22 s; first messages 41 / 8 / 3 / 3 / 1 / 1 / 1 / 1, as at m1-gathered round 2 (03's fake `script`, `billing.refund`, `setPayment`, `billing_refunds`, 03's queue, 04's schedule, 04's `payments`, the answers table); no import, TypeError or setup failure | Yes |
| Checks | `npx tsc --noEmit` exit 0; `pending-rule.sh --card` exit 0 (the `tests/f09-refund` line unchanged); `pre-review.sh` all PASS | Yes |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: filed from `p6-f09-01-refund-tests.m1-gathered` round 1, Lows 3 and 4 (coordinator's instruction). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: `worktree.sh create` again branched from a stale local app `master` (`c969741`); reset to origin/master `ed5970b` before any commit. Suite changed on `card/p6-f09-01-refund-tests.m2-gathered` (app `04e83df`, pushed): `close-race.test.ts` (Low 3), `owner.test.ts` (Low 4), `VERIFY.md` (Pre-flight table). Run by hand, from `ebook-app` (AI keys emptied, local embedded Postgres 17, no key, no network): `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f09-refund/**/*.test.ts'`. Expected now: 59 tests, 0 pass, 59 fail, about 20-30 s; first messages as in the Pre-flight. Tests of 04 and 05 fail first on 03's absence, then on their own card's call. The `tests/PENDING` line for `tests/f09-refund` is on master, unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: full suite on GitHub Actions, run https://github.com/kindimelokids/ebook-app/actions/runs/52757728781 (`04e83df`): success (type check, `npm test`, build). Released to review/ (round 1); not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: released to review/ (round 1). round 1: Lows 3, 4 fixed, 59 tests fail by design; CI run 52757728781 success
