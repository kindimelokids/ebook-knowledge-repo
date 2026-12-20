---
id: p0f-34-gates-and-reviewers-leftovers
title: Gates and reviewer checklists cover every card kind
phase: 0
agent: spec-writer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-03, p0f-07, p0f-18, p0f-20, p0f-21 and p0f-22 round 1, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T10:30:41+0530
branch: 
created: 2026-12-20
---

# p0f-34 — Gates and reviewer checklists cover every card kind

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The new gates work, but some card kinds have no row, some gates have no reviewer checklist, and two documents still hint at the old cleanup order.

## Acceptance criteria

- [ ] AC1 — `definition-of-done.md` §Not done and `implementer.md` §Done agree with the closing order.
- [ ] AC2 — The table "Which gate applies" has a row for an investigation card, for a card that removes dead code, and for indexes and the router. The kind table on `p0f-18` lists the script part of `p0f-13`, `p0f-29` and the `p0h-02` fix card.
- [ ] AC3 — Each gate in the table names the reviewer whose file has the matching checklist, and that checklist exists, also for prototype and operations cards.
- [ ] AC4 — `reviewer-code.md` sends a Phase 7 card to the end-to-end list. `reviewer-spec.md` §What you load allows the files that a factory document card needs.
- [ ] AC5 — `review-loop.md` says what keeps reviewers read-only, and the copy command in `reviewer-architecture.md` keeps the path it made.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the gates and the table |
| `factory/agents/reviewer-*.md`, six files | the checklists |
| `factory/agents/implementer.md` | §Done |
| `factory/standards/review-loop.md` | §Who reviews |

## Out of scope

- What a split code card does with its branch → `p0f-26`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the round 1 reviews of the factory cards.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
