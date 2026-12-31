---
id: p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table
title: "release.sh refuses a card whose Pre-flight has no AC-to-evidence table"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/release.sh, factory/scripts/tests/board-scripts.sh, factory/standards/review-loop.md]
depends_on: [p0f-54-cost-levers.m1-gathered]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-31T11:11:31+0530
branch: 
created: 2026-12-31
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

- [ ] Checked against the acceptance criteria.

## Review

- Round 1: pending

## Handoff log

- 2026-12-31 coordinator: filed from p0f-54-cost-levers.m1-gathered round 1, Low 1.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: claimed.
