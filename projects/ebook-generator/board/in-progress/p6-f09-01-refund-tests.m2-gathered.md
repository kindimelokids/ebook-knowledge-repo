---
id: p6-f09-01-refund-tests.m2-gathered
title: "Refund suite: the close-race timeout's message, and the reissue loop's undrained second row"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/tests/f09-refund]
depends_on: [p6-f09-01-refund-tests.m1-gathered]
milestone: C
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-99bafb33
claimed_at: 2026-12-30T18:41:55+0530
branch: card/p6-f09-01-refund-tests.m2-gathered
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

- [ ] AC1 — Finding 3 (Low), tests/f09-refund/close-race.test.ts:30. Finding: The 15 s bound's message blames "a lock held across a provider call (invariant 1)". Invariant 1 is about `db.tx` only. Concrete failure: Suppose 05's close waits for a session advisory lock that the entry holds around its POST (not a `db.tx`), and then answers `state`. The test deadlocks itself, because the hook holds up the POST. 05 is then told it broke invariant 1, which it did not. Only the message misleads: the safe outcome is still rejected because of how the hook is built. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.
- [ ] AC2 — Finding 4 (Low), tests/f09-refund/owner.test.ts:50-56. Finding: The new `nextSweep` in iteration 1 also sweeps iteration 2's `owner-fix` row, which still has its fault in force. `rowBecomes` then drains only iteration 1's row before iteration 2 reads `before` and reissues. Concrete failure: On a slow runner, iteration 2's entry is still past its read when `{reissue}` is called. A correct 05 answers `{refused: 'in-flight'}` and `expectResolved` fails. Alternatively the attempt is bumped after `before` was read, and :59 fails. I judge this unlikely with a 1.2 s quiet drain, but it is new to this diff. Met when the suite (or `VERIFY.md`) no longer allows that failure, and the tests still fail before the implementer cards for the right reason.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `projects/ebook-generator/board/*/p6-f09-01-refund-tests.m1-gathered.md` §Review | the findings, word for word |
| `ebook-app/tests/f09-refund/VERIFY.md`, `support.ts`, `close-race.test.ts`, `owner.test.ts` | the suite to change |

## Out of scope

- Making the tests pass (`p6-f09-03`, `-04`, `-05`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: filed from `p6-f09-01-refund-tests.m1-gathered` round 1, Lows 3 and 4 (coordinator's instruction). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: claimed.
