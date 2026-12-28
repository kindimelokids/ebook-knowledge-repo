---
id: p0f-57-board-test-folded-cards
title: Make board-scripts test 27 accept cards folded into a known-issues list
phase: 0
agent: implementer
status: done
modules: [factory/scripts/tests/board-scripts.sh, factory/scripts/lib.sh]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-29T04:03:21+0530
branch: 
created: 2026-12-29
review_round: 2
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
| AC3 | test `57 AC3` (fixture has a Round 1 line, so it reaches the done gate): `release.sh fold-marked done` refused; red under the release.sh:204 mutation, see handoff log | yes |

Other readers of closures: `split.sh:32` and `release.sh:196,204` name SPLIT/ACCEPTED explicitly and correctly leave FOLDED out; no `cleanup.sh` or gate check reads it. Tests written first (commit before the fix): 156 failures red, 0 green.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: FAIL

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/tests/board-scripts.sh:126 (fixture `fold-marked`), :517 (`57 AC3`) | The AC3 test does not test what its name says. `fold-marked` has no `- Round 1:` line. So `release.sh fold-marked done` is refused by `require_round_line` (release.sh:196), which runs before the done gate at release.sh:204 is reached. The test would pass whatever the done gate does with FOLDED. The card's pre-flight gives this test as the AC3 evidence. | I made a scratch copy at 9baa7cd and changed release.sh:204 to `[ "$closing" = SPLIT ] \|\| [ "$closing" = ACCEPTED ] \|\| [ "$closing" = FOLDED ] \|\| [ "$verdict" = PASS ]`, so the done gate now accepts a FOLDED marker alone, which AC3 forbids. `board-scripts.sh` still prints `ok 57 AC3 FOLDED alone does not take review/ to done/` and `0 failure(s)`. This is the natural next mistake, since FOLDED now sits next to SPLIT and ACCEPTED in `card_closure`, and nothing would catch it. |
| 2 | Low | factory/scripts/tests/board-scripts.sh:513-516 | `closure_of` takes two placeholder arguments (`x x`) that it never uses. Only `$3` and `$4` are read. | The next reader has to work out what the `x x` arguments are for. They do nothing. |
| 3 | Low | factory/scripts/tests/board-scripts.sh:515 | AC2 says "a `done/` card with no closing record ... test 27 still fails on it (shown on a scratch board)". The test instead calls `card_closure` on a `review/` card. The test-27 loop itself never runs on a scratch `done/` card. | If the loop at :508-512 were changed (for example, a different glob, or `continue` on an empty closure), 57 AC2 would stay green. The risk is small because the loop is not part of this diff. |
| 4 | Low | factory/scripts/lib.sh:282 | `card_closure` now treats a hand-written `## Review — outcome: FOLDED into <anything>` heading as a closure. Test 27 does not check that the card is a non-code card, or that the list exists and holds its id. These are the checks `release.sh --folded` makes. This is the same weakness SPLIT and ACCEPTED already have. | A code card moved by hand into `done/` with that heading pasted in passes test 27. |

Notes: All six tests at 9baa7cd exit 0 (board-scripts 0 failures; 57 AC1/AC2/AC2-fence/AC3 ok; no `27 AC2 ... still matches`). At 0766b38 (before fix): 156 failures (155 + 57 AC1); AC2 and AC3 already green there, expected for AC3 given finding 1. FOLDED inside a code fence is ignored. release.sh does not accept FOLDED at :196 or :204; split.sh:32 matches only SPLIT or ACCEPTED; no gate or cleanup script calls card_closure. Nothing in board/done/ changed; all 155 FOLDED headings are release.sh:84's exact form and resolve to FOLDED.
````
- Round 2: PASS

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|

Notes: Reviewed f1a8e29 at 5e902a5: board-scripts.sh :126 and :513-517. Round 1 High 1 is fixed. `fold-marked` now has `- Round 1: pending`, so require_round_line (release.sh:196) lets it through and `57 AC3` reaches the done gate at release.sh:204. On a scratch clone with that gate also accepting `[ "$closing" = FOLDED ]`, board-scripts.sh printed `FAIL 57 AC3 FOLDED alone does not take review/ to done/` and `FAIL 56 AC4 the other session sees the fold`: 2 failures, exit 1. The 56 AC4 failure is expected: under the mutation `fold-marked` really moves to done/ and is pushed, and 56 AC4 (:1062) counts `^fold-` in done/ expecting exactly 4; `fold-marked` makes it 5 — a side effect of the fixture's name, not a second defect (reasoned from code; count not printed). The new Round line does not change the verdict (`pending` is not PASS) or 57 AC1 (still FOLDED). closure_of cleanup keeps behaviour. Unmutated real checkout: board-scripts.sh 0 failures (57 AC1, AC2, AC2-fence, AC3 ok; no `27 AC2 ... still matches`); any-tool, session-identity, gate-records, dry-run, known-issues-rule all exit 0. Round-1 Lows 3 and 4 unchanged, not made worse. Low 2 fixed.
````

Closure: Passed. No new findings; round-1 Lows 3-4 remain on `p0f-57-board-test-folded-cards.m1-gathered` (Low 2 fixed).

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: created from `p0f-55-lean-review.f1-load-every-list` (board-scripts.sh fails on master: 155 folded cards, test 27).
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: test commit then fix commit; all five tests plus known-issues-rule green. To review.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 1). FOLDED outcome now a closure in card_closure; test 27 green
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: round 1 High 1 fixed. Before: `fold-marked` had no `- Round 1:` line, so `57 AC3` was refused by `require_round_line` (release.sh:196) and stayed green with release.sh:204 also accepting FOLDED. Change: the fixture has a `- Round 1: pending` line, so release.sh reaches the done gate; `closure_of` lost its unused `x x` arguments (finding 2). After, in a scratch copy with the mutation `[ "$closing" = FOLDED ] ||` added at release.sh:204: board-scripts.sh prints `FAIL 57 AC3 FOLDED alone does not take review/ to done/` (also `FAIL 56 AC4 the other session sees the fold`, under the mutation only; 2 failures, exit 1). Unmutated: 0 failures, exit 0; the other five tests exit 0. Findings 2-4 gathered on `p0f-57-board-test-folded-cards.m1-gathered`. To review.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 2). round 1 High 1 fixed; Lows gathered
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: round 2 PASS recorded; closing to done/.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to done/. Passed: round 2 VERDICT: PASS
