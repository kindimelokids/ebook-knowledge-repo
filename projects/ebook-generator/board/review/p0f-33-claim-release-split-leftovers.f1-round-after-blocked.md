---
id: p0f-33-claim-release-split-leftovers.f1-round-after-blocked
title: Fix surviving finding — round-after-blocked
phase: 0
agent: implementer
status: review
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
review_round: 1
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
- Round 1: pending — **not** a reviewer who graded either round of `p0f-33-claim-release-split-leftovers`
- Round 2: pending — fresh

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: created by split.sh from p0f-33-claim-release-split-leftovers round 2 (depth 1).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 3 criteria. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
