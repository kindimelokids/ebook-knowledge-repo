---
id: p0f-33-claim-release-split-leftovers.f2-late-verdict-dead-end
title: Fix surviving finding — late-verdict-dead-end
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-33-claim-release-split-leftovers
depth: 1
source: review of p0f-33-claim-release-split-leftovers round 2, 2026-12-20
created: 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T14:41:35+0530
branch: 
review_round: 2
review_lines: 1
---

# p0f-33-claim-release-split-leftovers.f2-late-verdict-dead-end — fix surviving finding: late-verdict-dead-end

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

Paste the reviewer's row and its concrete failure from `p0f-33-claim-release-split-leftovers`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | # | Severity | File:line | Finding | Concrete failure |
> |---|---|---|---|---|
> | 2 | High | release.sh:148; lib.sh:269-275 | Round 1 finding 3 still happens through `todo/`, and the new warning leads the author into it. The dead end was there before; the warning is new | Release an ungraded round 1 to `todo/`; paste the FAIL as the warning says; claim, review, paste the next PASS. `done`, the other columns and `split.sh` all refuse with "probably a quote"; longer fences change nothing |

## Reproduction

```sh
# in a sandbox clone
release.sh X review;  release.sh X todo      # no verdict on the card
paste "VERDICT: FAIL" under "- Round 1:", commit
claim.sh X;  release.sh X review
paste "VERDICT: PASS" under "- Round 2:", commit
release.sh X done
```

Observed 2026-12-20: refused, and so is every other way out

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing a card that can be closed without removing a true verdict or editing `review_round`.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `this_rounds_verdict`, `require_countable_verdicts` |
| `factory/scripts/release.sh` | the rounds |
| `factory/standards/review-loop.md` | §The loop, §The verdict |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |
| `projects/ebook-generator/board/done/p0f-33-claim-release-split-leftovers.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | An ungraded card cannot leave without saying so, and the warning that led there is gone. A FAIL written in later counts as a spent round when the card next enters `review/`; below a BLOCKED it is text. Either way the next PASS closes the card | Both sequences of the review replayed on the scripts before and after; `tests/board-scripts.sh` "33.f2" |
| 2 | The other way in was "more verdicts than rounds", whose advice did not help. The message now names the lines and says to write the quote as plain text | "33.f2 ... as plain text it is out of the way" |
| 3 | 13 checks | As for `.f1` |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | release.sh:164-171, 143-146; split.sh:28 | A late FAIL that arrives after the next round was graded leaves the card in `in-progress/` with no way to close; the advice is refused when followed. Regression | `--ungraded`; round 1 again, FAIL; then the first reviewer's FAIL replaces the old BLOCKED: `release review` says to split, `split.sh` says the card is not in `review/` |
| 2 | Medium | split.sh:32 | Wants the last verdict in the file to be a FAIL, but lines of a repeated round 1 stand below the template's "Round 2" line | Round 1 given back twice, then a late FAIL: told to split, and the split is refused |
| 3 | Medium | lib.sh:305-312 | Following the advice to write one true verdict as plain text gives a graded round back | Late FAIL and a new FAIL: a third graded round becomes possible |
| 4 | Medium | lib.sh:268; release.sh:166-170 | Evidence in a section without round lines counts as a spent round | The first review starts as round 2 |
| 5 | Low | review-loop.md#the-loop | Does not say that a late FAIL counts if it replaces the BLOCKED and is text below it | No effect and no message |

Notes: AC1 and AC3 hold; AC2 does not, finding 1 is the same dead end one step later. 11 checks, not 13.
```

**Fixes after round 1**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: the split was refused, as the review says | A verdict that comes after the card was given back ungraded is no round, wherever it is pasted. Nothing counts it on the way into `review/`, so nothing can block the card. `--ungraded` writes this on the card, and `review-loop.md` says that it is input for the next round | "33.f2 a late FAIL after the next one": to review as round 2, and a PASS closes it |
| 2 to 5 (Medium, Low) | Yes | Gone with the counting: `graded_rounds` and `require_countable_verdicts` are removed, and a split asks only for the verdict under the line of this round | "33.f2 given back twice", "33.f2 evidence is no round", "33.f2 a quoted PASS closes nothing" |

The price: a reviewer who answers late has used no round. The cap counts rounds that were graded while the card was in `review/`.

The suites on the fix: `board-scripts.sh` 418 ok, 0 failures; `session-identity.sh` 67 ok; `dry-run.sh` 0 unexpected steps. With the scripts before the fix, the same board suite stops at "ABORT edit lost-1", because the old scripts had already moved that card. In a scratch copy where a failed setup step does not end the run, it has 36 failures, all in the new "33.f1", "33.f2", "36 AC1", "38 AC2" and "38 AC4" checks.

- Round 2: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium, regression | lib.sh:284, 314; release.sh | In a review pasted without a fence, a quoted round line with the current number and a bare verdict below it replace the real verdict | FAIL, then quoted "Round 1: pending" and a bare PASS: `release done` exits 0. With BLOCKED the graded round is given back |
| 2 | Medium, regression | split.sh:32 | "Was split already" looks only at the last verdict in the file | A bare FAIL below the SPLIT section: `release done` is refused, and a second split files a second card |
| 3 | Low | review-loop.md:46-47 | A late verdict "is no round, wherever it stands" is not true under the empty line of the current round | Pasted there, it counts as that round |

Notes: all three criteria hold, the five findings of round 1 are fixed. 1 is Medium because every verdict on the board is fenced and the quote needs both bare lines with the same number. With the old scripts 8 of the "33.f2" checks fail.

Tests: board suite 418 ok, 0 failures; identity 67 ok; dry run 0 unexpected. The new suite on the scripts before the fix: 36 failures, with `abort` made non-fatal in a copy.
```

Leftovers: All three findings are carried by `p0f-44-rare-board-and-cleanup-cases` (AC9).

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: created by split.sh from p0f-33-claim-release-split-leftovers round 2 (depth 1).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 3 criteria. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: fixed findings 1 to 5. Next: round 2, a fresh `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). round 1 findings fixed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
