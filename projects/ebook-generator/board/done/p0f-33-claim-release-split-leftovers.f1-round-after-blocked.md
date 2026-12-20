---
id: p0f-33-claim-release-split-leftovers.f1-round-after-blocked
title: Fix surviving finding — round-after-blocked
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
claimed_at: 2026-12-20T14:41:26+0530
branch: 
review_round: 2
review_lines: 1
---

# p0f-33-claim-release-split-leftovers.f1-round-after-blocked — fix surviving finding: round-after-blocked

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
> | 1 | High | lib.sh:281-285; release.sh:134-150 | "Was this round graded?" is decided only by whether the number of verdict records went up. After a BLOCKED, a FAIL recorded where the template and review-loop.md put it is not recognised. Introduced by this fix | Round 1 is BLOCKED, goes back, and to review again (still round 1). The FAIL replaces the block under the one "Round 1" line, or is pasted below it: `release in-progress` is refused, with advice that is already followed. `release todo` then gives the graded round back, and after the next verdict every exit is refused |

## Reproduction

```sh
# in a sandbox clone, on a card with "- Round 1: pending"
release.sh X review;  write "VERDICT: BLOCKED" under "- Round 1:", commit
release.sh X in-progress;  release.sh X review
replace the block by "VERDICT: FAIL" (or paste it below), commit
release.sh X in-progress;  release.sh X todo
```

Observed 2026-12-20: the first release is refused although the FAIL is where it belongs; the second gives the round back

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing a move to `in-progress/` with the round spent, or a refusal whose advice works when it is followed.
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
| 1 | On the way into `review/`, `release.sh` makes sure the card has an empty `- Round N:` line for the round. Only the verdict under the last line of that number counts. A FAIL elsewhere is refused, and the message names the line and says to move it | Both sequences of the review replayed on the scripts before and after; `tests/board-scripts.sh` "33.f1", where the advice is followed and works |
| 2 | The class is "a missing record is taken for a fact". The scripts no longer infer it anywhere: no card leaves `review/` without a verdict for its round or `--ungraded -m`, which writes a BLOCKED. Also covered: bold round lines, a block under the wrong round, a fence left open (`p0f-36`), FAIL in other words (`p0f-39`). The field `review_records` is gone | "33.f1", "39 AC1"; read every use of the verdict functions |
| 3 | 35 checks | The replay shows the defect on the old scripts. The suite itself cannot run on them past this point, because its steps use `--ungraded` |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | lib.sh:318-322; release.sh:152 | After a BLOCKED the same round number has two "Round N" lines. If the new one is not in the exact form, the older line is used and its old BLOCKED is taken for this round's verdict: a graded round is given back, exit 0, no warning. Regression | FAIL in round 1; BLOCKED in round 2; to review again; replace the new "Round 2" line by a bold one with the FAIL block below it; `release in-progress` exits 0 with round 1. Then round 2 again: FAIL, FAIL, PASS on one card |
| 2 | Medium | lib.sh:321; release.sh:120, 150; split.sh:32 | If the round has no readable line at all, the last verdict of an earlier round is reported as this round's | Round 1 FAIL, then "- **Round 2:** PASS": `split.sh` splits a card that passed |

Notes: run at 5b4ec63: 357, 67 and 0 unexpected. AC1 and AC3 hold. AC2 does not: finding 1 is the class it names. The same happens with "* Round 1:", "- Round 1 :", a heading, or the line inside the fence.
```

**Fixes after round 1**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes, with the steps of the review | `release.sh` notes on the card how many lines its round number has when the card enters `review/` (`review_lines`). If one is missing afterwards, the older line is not taken for it: no release and no split, and the message names the line to write back | `tests/board-scripts.sh` "33.f1 without its line": four other forms of the line, each to five targets and to a split; with the line written back the split works |
| 2 (Medium, same code) | Yes | The last verdict of an earlier round is never reported as this round's | "33.f1 a PASS is not read as the FAIL before it" |

The suites on the fix: `board-scripts.sh` 418 ok, 0 failures; `session-identity.sh` 67 ok; `dry-run.sh` 0 unexpected steps. With the scripts before the fix, the same board suite stops at "ABORT edit lost-1", because the old scripts had already moved that card. In a scratch copy where a failed setup step does not end the run, it has 36 failures, all in the new "33.f1", "33.f2", "36 AC1", "38 AC2" and "38 AC4" checks.

- Round 2: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Low | lib.sh:321 | "Write it back above the reviewer's block" does not say that it must be below the older lines of that number | Written above the old line, a graded round is given back |
| 2 | Low | lib.sh:312 | Without `review_lines` the count is taken as 1, so a card from before the field keeps the old defect | None on the board is affected |
| 3 | Low | templates/INDEX.md:21 | The list of keys the scripts read lacks `review_lines` | A reader does not learn that the field matters |

Notes: all three criteria hold, both findings of round 1 are fixed. One card given back five times, then FAIL, FAIL, split, done: every count right. With the old scripts 20 of the "33.f1" checks fail.

Tests: board suite 418 ok, 0 failures; identity 67 ok; dry run 0 unexpected. The new suite on the scripts before the fix: 36 failures, with `abort` made non-fatal in a copy.
```

Leftovers: All three findings are carried by `p0f-44-rare-board-and-cleanup-cases` (AC9).

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: created by split.sh from p0f-33-claim-release-split-leftovers round 2 (depth 1).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 3 criteria. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: fixed findings 1 and 2. Next: round 2, a fresh `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). round 1 findings fixed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
