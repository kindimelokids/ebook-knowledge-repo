---
id: p0f-33-claim-release-split-leftovers
title: Small leftovers in claim.sh, release.sh and split.sh
phase: 0
agent: implementer
status: review
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-04, p0f-06, p0f-14, p0f-15, p0f-25 and p0f-28 round 1, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T10:30:31+0530
branch: 
created: 2026-12-20
review_round: 1
---

# p0f-33 — Small leftovers in claim.sh, release.sh and split.sh

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Six places where a script does the wrong thing in a less common case, or prints a step that cannot be followed as printed.

## Acceptance criteria

- [x] AC1 — A review round that ends with no verdict is given back on every move out of `review/`.
- [x] AC2 — A fix card starts with its parent's `modules`, and `modules` written as a block list is read or refused, never treated as empty.
- [x] AC3 — When git keeps refusing a push with "cannot lock ref", the last message shows git's own words.
- [x] AC4 — The printed recovery command runs from any directory. `--claimed-as` with `--force-stale` is refused.
- [x] AC5 — `split.sh` marks every part of a `risk-` card that has to be filled in, keeps the severity, and prints the reminder about the gate before the release command. If git cannot put uncommitted edits back, the scripts stop before they move the card. Each behaviour of this card has a check.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `kr_push`, `kr_sync`, `fm_list` |
| `factory/scripts/release.sh` | rounds, recovery command |
| `factory/scripts/split.sh` | the cards it writes |
| `factory/templates/fix-card.md` | its `modules` line |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |

## Out of scope

- Reading verdicts → `p0f-31`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Given back on every move out of `review/` | `tests/board-scripts.sh` "33 AC1" |
| 2 | `split.sh` copies the parent's modules to fix cards and `risk-` cards. Lists with one item per line are read; one that is not closed on its line is refused at claim time | "33 AC2" |
| 3 | Git's words are in the last message | "33 AC3", with a lock that is never removed |
| 4 | The command has the full path. The two flags exclude each other | `tests/session-identity.sh` "25" now runs the printed command from a directory that is no checkout; "33 AC4" |
| 5 | A `risk-` card has a slot for the finding, the reproduction, the severity, the cost and what would change the decision. The gate is a step before the release. When git cannot combine your edits with origin's, the script stops before the card moves and names the files | "33 AC5" |

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the round 1 reviews of the factory cards.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
