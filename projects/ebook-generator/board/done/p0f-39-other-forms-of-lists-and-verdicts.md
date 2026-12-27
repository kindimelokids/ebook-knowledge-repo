---
id: p0f-39-other-forms-of-lists-and-verdicts
title: Lists and verdicts in forms the scripts do not know
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-33 round 2, 2026-12-20 (findings 3 to 6)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T14:41:45+0530
branch: 
created: 2026-12-20
review_round: 2
review_lines: 1
---

# p0f-39 — Lists and verdicts in forms the scripts do not know

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the round 2 review of `p0f-33` left over.

## Acceptance criteria

- [x] AC1 — A round is never given back because its FAIL is written in a form the scripts do not read, on the way to any column.
- [x] AC2 — `modules : [a]`, and a list that goes on at column 0, are read or refused.
- [x] AC3 — If the modules of a card in flight cannot be read, a card that needs a module is not claimed, and the message names the card in flight.
- [x] AC4 — The documents name every move that gives a round back. Each behaviour of this card has a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `fm_list`, `module_holder`, the verdict functions |
| `factory/scripts/claim.sh`, `release.sh` | where they are used |
| `factory/standards/review-loop.md` | §The loop |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |

## Out of scope

- The two findings that were split off → `p0f-33….f1` and `.f2`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Nothing but a verdict under the round line or `--ungraded` lets a card leave | `tests/board-scripts.sh` "39 AC1": three forms |
| 2 | Both refused | "39 AC2"; failed on the scripts before |
| 3 | Every card in flight must have readable modules before a card that needs one is claimed | "39 AC3"; failed on the scripts before |
| 4 | `review-loop.md#the-loop` names one rule for every column; `claim-protocol.md` points there | Read |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | lib.sh:318-322; release.sh:152 | Finding 1 of `p0f-33….f1`, one fix for both: a round is given back because its FAIL is in a form the scripts do not read | As there. The checks try three forms, never on a card that already has a BLOCKED for the round |
| 2 | Low | release.sh:154-160, 188-192 | The command printed for `blocked/` lacks `--external`, and a reason with "review" in it is refused | The advice does not work as printed |
| 3 | Low | claim.sh:36; claim-protocol.md, exit code 1 | The table does not name a list that cannot be read on another card in flight | Exit 1 is not found in the table |

Notes: AC2, AC3 and AC4 hold; 22 spellings of the field tried. AC1 does not, by finding 1.
```

**Fixes after round 1**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes | One fix with `p0f-33-claim-release-split-leftovers.f1-round-after-blocked`: the number of lines of the round is on the card, and a missing one stops every move | "33.f1 without its line", on cards that already have a BLOCKED for the round |

Findings 2 and 3 (Low): carried by `p0f-44-rare-board-and-cleanup-cases`.

The suites on the fix: `board-scripts.sh` 418 ok, 0 failures; `session-identity.sh` 67 ok; `dry-run.sh` 0 unexpected steps. With the scripts before the fix, the same board suite stops at "ABORT edit lost-1", because the old scripts had already moved that card. In a scratch copy where a failed setup step does not end the run, it has 36 failures, all in the new "33.f1", "33.f2", "36 AC1", "38 AC2" and "38 AC4" checks.

- Round 2: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | lib.sh:284, 314 | Finding 1 of `p0f-33….f2`, round 2: the BLOCKED variant also gives a graded round back | As there |

Notes: all four criteria hold. FAIL in an unreadable form refused for every column, also on cards that already have a BLOCKED; six spellings of a list tried, on cards in `in-progress/` and `review/`.

Tests: board suite 418 ok, 0 failures; identity 67 ok; dry run 0 unexpected. The new suite on the scripts before the fix: 36 failures, with `abort` made non-fatal in a copy.
```

Leftovers: Carried by `p0f-44-rare-board-and-cleanup-cases` (AC9).

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: fixed finding 1. Next: round 2, a fresh `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). round 1 findings fixed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
