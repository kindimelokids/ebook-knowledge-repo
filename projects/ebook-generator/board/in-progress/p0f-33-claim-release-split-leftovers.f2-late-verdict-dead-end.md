---
id: p0f-33-claim-release-split-leftovers.f2-late-verdict-dead-end
title: Fix surviving finding — late-verdict-dead-end
phase: 0
agent: implementer
status: in-progress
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

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing a card that can be closed without removing a true verdict or editing `review_round`.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-33-claim-release-split-leftovers`
- Round 2: pending — fresh

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: created by split.sh from p0f-33-claim-release-split-leftovers round 2 (depth 1).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
