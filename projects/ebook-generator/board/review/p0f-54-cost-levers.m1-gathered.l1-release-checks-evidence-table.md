---
id: p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table
title: "release.sh refuses a card whose Pre-flight has no AC-to-evidence table"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
modules: [factory/scripts/release.sh, factory/scripts/tests/board-scripts.sh, factory/standards/review-loop.md]
depends_on: [p0f-54-cost-levers.m1-gathered]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-31T11:11:31+0530
branch: 
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table — release.sh refuses a card whose Pre-flight has no AC-to-evidence table

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Follow-up of `p0f-54-cost-levers.m1-gathered` round 1, Low 1, verbatim:

> The evidence-table check is only a checklist item in reviewers' files. Nothing in a script fails a card with no
> table or a row missing. The text does say who checks it, so this meets the document-card gate. — An author ticks the
> Pre-flight line and omits the table. The reviewer must catch it as a finding, and a lazy reviewer misses it. It costs
> a round at worst.

## Acceptance criteria

- [ ] AC1 — `release.sh <id> review` refuses (non-zero exit, a message naming the missing rows) a card whose Pre-flight
  lacks the AC-to-evidence table or lacks a row for one of its `ACn` criteria.
- [ ] AC2 — Existing fixtures and the board's current cards in review/ still release; test fixtures gain a table where
  needed. A self-test covers: no table, one row missing, complete table.
- [ ] AC3 — `review-loop.md` §Pre-flight says the script now checks it; still ≤300 lines with an exact INDEX.
- [ ] AC4 — `board-scripts.sh` and `any-tool.sh` pass under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/release.sh` | the Pre-flight check near line 340 |
| `factory/standards/review-loop.md` | §Pre-flight |

## Out of scope

- Judging whether each row's evidence is right: that stays the reviewer's.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 1 item fixed (the first fixtures piped into `make_card` with `</dev/null` and so had no body; a prose mention of AC1/AC2 and an AC10 row were added as tests after two mutants survived).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `factory/scripts/release.sh:354-365` (the check, naming the missing rows); `board-scripts.sh` 54.l1 AC1: no table, prose-only mention, one row missing, AC10 is no row for AC1, each refused with the rows named and the card left in in-progress/ | yes |
| AC2 | `board-scripts.sh` 54.l1 AC2: a complete table releases into review/; the fixtures with no `ACn` line are unchanged (full run 1035 ok, 0 FAIL); the two cards now in review/ have every row (checked with the same awk/grep) | yes |
| AC3 | `factory/standards/review-loop.md:75` says `release.sh` refuses a missing table or `ACn` row; `wc -l` = 300, INDEX unchanged (no heading changed) | yes |
| AC4 | `/bin/bash factory/scripts/tests/board-scripts.sh`: 1035 ok, 0 FAIL (rc=0); `any-tool.sh`: 158 ok, 0 FAIL; all 12 `tests/*.sh` run, rc=0 each | yes |

Failed first: commit `0023bf57` alone gave 7 failures in `board-scripts.sh`, all `54.l1`.

Self-review mutants, each on `release.sh`, run with the 54.l1 section alone:

| Mutant | Killed by |
|---|---|
| the refusal never fires (`[ -z "x" ]` for `[ -z "$missing" ]`) | 54.l1 AC2 a complete table releases (and the naming checks) |
| `missing` never collects a row | every 54.l1 AC1 refusal check |
| loop over `AC1` only, not the card's ids | 54.l1 AC1 one row missing; naming only AC2 |
| a row is any line containing `ACn` (anchor dropped) | 54.l1 AC1 the ACs named in prose are no rows (added for it) |
| drop the `([^0-9]\|$)` boundary, so AC10 counts for AC1 | 54.l1 AC1 a row AC10 is no row for AC1; naming AC1 only (fixture changed for it) |

## Review

- Round 1: pending

## Handoff log

- 2026-12-31 coordinator: filed from p0f-54-cost-levers.m1-gathered round 1, Low 1.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2027-01-01 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). 
