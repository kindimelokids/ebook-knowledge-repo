---
id: p0f-57-board-test-folded-cards.m1-gathered
title: "Board-scripts test 27: tidy the closure_of helper, run its loop on a scratch done/ card, check folded cards like release.sh does"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
modules: [factory/scripts/tests/board-scripts.sh, factory/scripts/lib.sh]
depends_on: [p0f-57-board-test-folded-cards]
milestone: side
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p0f-57-board-test-folded-cards.m1-gathered — tidy closure_of, scratch done/ card, folded-card checks

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)
8. [Round 1 findings](#round-1-findings-p0f-57-board-test-folded-cards-2026-12-29-fresh-reviewer-code-medium)

## Goal

Gathered per speed-up (b). Source: `p0f-57-board-test-folded-cards` round 1, findings 2-4 (all Low), verbatim below.
Runs after `p0f-57-board-test-folded-cards` closes (same files).

## Acceptance criteria

- [ ] AC1 — Finding 2 (Low): `closure_of` in `board-scripts.sh` takes no unused placeholder arguments (already fixed on the parent in the round 1 fix;
  confirm only).
- [ ] AC2 — Finding 3 (Low): a scratch board has a `done/` card with no closing record, and the test-27 loop itself
  fails on it.
- [ ] AC3 — Finding 4 (Low): test 27 (or `card_closure`) rejects a FOLDED heading on a code card, or on a list that does
  not exist or does not hold the card's id, as `release.sh --folded` does; or the card records why not, as for
  SPLIT and ACCEPTED.
- [ ] AC4 — Full board-scripts suite passes, with the new tests failing first.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p0f-57-board-test-folded-cards.md` | §Review round 1, findings 2-4 |
| `factory/scripts/tests/board-scripts.sh` lines 495-520 | test 27 |
| `factory/scripts/lib.sh` §card_closure | what counts as closed |

## Out of scope

- Finding 1 (fixed on `p0f-57-board-test-folded-cards` itself).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this: see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: filed from `p0f-57-board-test-folded-cards` round 1 findings 2-4.

## Round 1 findings (p0f-57-board-test-folded-cards, 2026-12-29, fresh reviewer-code, medium)

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Low | factory/scripts/tests/board-scripts.sh:513-516 | `closure_of` takes two placeholder arguments (`x x`) that it never uses. Only `$3` and `$4` are read. | The next reader has to work out what the `x x` arguments are for. They do nothing. |
| 3 | Low | factory/scripts/tests/board-scripts.sh:515 | AC2 says "a `done/` card with no closing record ... test 27 still fails on it (shown on a scratch board)". The test instead calls `card_closure` on a `review/` card. The test-27 loop itself never runs on a scratch `done/` card. | If the loop at :508-512 were changed (for example, a different glob, or `continue` on an empty closure), 57 AC2 would stay green. The risk is small because the loop is not part of this diff. |
| 4 | Low | factory/scripts/lib.sh:282 | `card_closure` now treats a hand-written `## Review — outcome: FOLDED into <anything>` heading as a closure. Test 27 does not check that the card is a non-code card, or that the list exists and holds its id. These are the checks `release.sh --folded` makes. This is the same weakness SPLIT and ACCEPTED already have. | A code card moved by hand into `done/` with that heading pasted in passes test 27. |
