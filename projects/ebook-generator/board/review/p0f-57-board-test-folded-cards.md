---
id: p0f-57-board-test-folded-cards
title: Make board-scripts test 27 accept cards folded into a known-issues list
phase: 0
agent: implementer
status: review
modules: [factory/scripts/tests/board-scripts.sh, factory/scripts/lib.sh]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-29T04:03:21+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-57-board-test-folded-cards — make board-scripts test 27 accept folded cards

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: found while running `factory/scripts/tests/board-scripts.sh` for `p0f-55-lean-review.f1-load-every-list`,
2026-12-29. Test 27 AC2 (`board-scripts.sh:503-509`) requires every card in the real `board/done/` to satisfy
`card_closure` (`lib.sh:357-363`), which knows only PASS, SPLIT and ACCEPTED. Commit `644ec46` folded 155 `p2-…`
cards into `done/` with `## Review — outcome: FOLDED into <list>` (the fourth closure, `claim-protocol.md`
§Releasing a card), so the suite now prints 155 `FAIL 27 AC2 <card> still matches` lines and exits non-zero on
master, whatever the change under test. Every later card that must run this suite is blocked by it.

## Acceptance criteria

- [ ] AC1 — Given the current board, when `board-scripts.sh` runs, then no `27 AC2 ... still matches` line fails
      for a card whose last review record is a FOLDED outcome written by `release.sh --folded`.
- [ ] AC2 — Given a `done/` card with no closing record at all, when the suite runs, then test 27 still fails on it
      (shown on a scratch board).
- [ ] AC3 — `release.sh` still refuses to move a card from `review/` to `done/` on a FOLDED marker alone, unless
      the card decides otherwise with a reason recorded here.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/tests/board-scripts.sh` lines 495-520 | the failing check |
| `factory/scripts/lib.sh` §card_closure (lines 340-365) | what counts as closed |
| `factory/standards/claim-protocol.md` §Releasing a card | the fourth closure |

## Out of scope

- The other `p0f-56-fold-release.m1-gathered` findings.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 0 items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `lib.sh` card_verdicts emits FOLDED, card_closure returns it; test `57 AC1`; `board-scripts.sh` exits 0, no `27 AC2 ... still matches` fails (was 155) | yes |
| AC2 | tests `57 AC2` (review-card with no closing record, and a FOLDED line inside a fence, give no closure) | yes |
| AC3 | test `57 AC3`: `release.sh fold-marked done` refused; `release.sh:204` unchanged | yes |

Other readers of closures: `split.sh:32` and `release.sh:196,204` name SPLIT/ACCEPTED explicitly and correctly leave FOLDED out; no `cleanup.sh` or gate check reads it. Tests written first (commit before the fix): 156 failures red, 0 green.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: created from `p0f-55-lean-review.f1-load-every-list` (board-scripts.sh fails on master: 155 folded cards, test 27).
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: test commit then fix commit; all five tests plus known-issues-rule green. To review.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 1). FOLDED outcome now a closure in card_closure; test 27 green
