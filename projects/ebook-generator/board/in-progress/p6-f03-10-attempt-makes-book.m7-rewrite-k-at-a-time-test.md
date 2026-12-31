---
id: p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test
title: "Test that a fit change's and a check round's rewrites run exactly k at a time"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/generation, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.m3-parallel-writes]
milestone: A
repo: ebook-app
severity: Medium
source: p6-f03-10-attempt-makes-book.m3-parallel-writes round 2, finding 1, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-31T07:48:04+0530
branch: card/p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test
---

# p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test — Test that rewrites run exactly k at a time

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f03-10-attempt-makes-book.m3-parallel-writes` round 2, finding 1 (Medium, a follow-up card by `review-loop.md` §Follow-up cards),
verbatim:

> | 1 | Medium | test/generation.test.ts:1143-1146 (`inWaves`, upper bound (waves + 4) x DELAY) with test/generation.test.ts:1189 (`atOnce <= 4 && > 1`) | For a fit change and a check round, the rewrite tests prove the rewrites run more than 1 at a time, at most 4 at a time, and not one after another. They do not prove the rewrites run k at a time. With 8 calls in 3 expected waves, the widened margin accepts up to 7 waves. Nothing gates the rewrites at exactly k, as the AC4 tests do for the first writes and the pictures. | I ran a mutant that writes rewrites 2 at a time instead of k (`runsOf(2, parts` in `writeAgain`). generation.test.ts, generation-rewrite.test.ts and generation-one-attempt.test.ts all still pass: 135 pass, 0 fail. The rewrites take about 5 waves (about 750 ms), under the 1050 ms bound. At k=6 and r=45 that is 23 waves instead of 9, about 3.5 min more per fit change, and nothing catches it. No real code path produces this today, so it is a Medium and goes to a follow-up card. |

Test-only: no change under `src/`.

## Acceptance criteria

- [ ] AC1 — A test gates the rewrites (a fit change's or a check round's, after the first written alone) at exactly k under way at once, as
  the m3 AC4 tests do for the first writes and the pictures (the `held(..., gate)` hook), and asserts k at once; it fails under the mutant
  `runsOf(2, parts` in `writeAgain` (`src/modules/generation/attempt.ts`), run by hand with src restored after.
- [ ] AC2 — Test-only: the diff changes no file under `ebook-app/src/`, and `test/generation.test.ts`, `test/generation-rewrite.test.ts` and
  `test/generation-one-attempt.test.ts` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/test/generation.test.ts` (the m3 section: `held`, `inWaves`, the m3 AC1 and AC4 tests) | the hook with a gate, the rewrite tests |
| `ebook-app/src/modules/generation/attempt.ts` (`writeAgain`) | the mutant's site |

## Out of scope

- Any change to how rewrites run (`src/`).
- The judge's own chapters → `p6-f03-10-attempt-makes-book.m5-parallel-judge`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: filed from `p6-f03-10-attempt-makes-book.m3-parallel-writes` round 2 (PASS with 1 Medium) on the coordinator's instruction. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: claimed.
