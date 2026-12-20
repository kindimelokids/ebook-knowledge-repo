---
id: p0f-10-phase1-card-context-budgets
title: Fix the Phase 1 cards' Files to load so they obey the factory's own task-sizing rule
phase: 0
agent: planner
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Low
source: factory review round 1, 2026-12-19 (findings 16, 18)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:47:44+0530
branch: 
---

# p0f-10-phase1-card-context-budgets — Fix the Phase 1 cards' Files to load so they obey the factory's own task-sizing rule

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Two problems in the first cards the factory ships. All six domain research cards require loading `research/INDEX.md`, but that file is created by `p1-08` — the last card in the phase — so the first researcher session hits a missing required input. And `p1-07` and `p1-08` list `research/*.md`, which `task-sizing.md` names as a reject-at-plan-review smell: "Files to load listing a whole directory — context budget is not a budget". The factory's first cards violate the rule it will grade later cards by.

## Acceptance criteria

- [ ] AC1 — No card lists a file that does not exist when the card becomes claimable, unless the row says it is optional and why.
- [ ] AC2 — No card lists a directory or glob in `Files to load`; `p1-07` and `p1-08` name what they actually read.
- [ ] AC3 — `reviewer-plan`'s smell checklist run against all eight Phase 1 cards produces no findings.
- [ ] AC4 — Each card's context budget is still sufficient to do the work; stated in the handoff log.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p1-0*.md` | the eight cards |
| `factory/standards/task-sizing.md` | the rule they are graded by |

## Out of scope

- Changing the research questions or the phase structure.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
