---
id: p0f-05-undeclared-directories
title: Declare the directories agents write to, and settle design/book-themes naming
phase: 0
agent: janitor
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 1, 2026-12-19 (findings 12)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:39:39+0530
branch: card/p0f-05-undeclared-directories
---

# p0f-05-undeclared-directories — Declare the directories agents write to, and settle design/book-themes naming

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Agents write to and load from `projects/<project>/plans/`, `e2e/`, `prototypes/` and `design/themes/`, none of which appear in `projects/ebook-generator/INDEX.md` or KICKOFF section 4's structure. KICKOFF section 7 names `design/book-themes/`, while `ui-designer.md` writes `design/themes/`. A session orienting from indexes alone — the stated resumability mechanism — never finds a plan the planner wrote, and `cleanup.sh`'s drift check only inspects directories that already contain an `INDEX.md`.

## Acceptance criteria

- [ ] AC1 — Every directory any agent file writes to or loads from has a row in `projects/ebook-generator/INDEX.md` with a "read it when" clause.
- [ ] AC2 — `design/book-themes/` versus `design/themes/` is settled to one spelling, matching KICKOFF section 7, and `ui-designer.md` uses it.
- [ ] AC3 — A grep for directory paths across `factory/agents/*.md` finds no path absent from the project index.
- [ ] AC4 — The index-drift check reports a directory that exists but has no `INDEX.md`, not just files missing from an existing one.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/INDEX.md` | the index to extend |
| `factory/agents/planner.md`, `e2e-tester.md`, `ui-designer.md`, `reviewer-architecture.md` | the paths they name |
| `factory/scripts/cleanup.sh` | section 6, the drift check |

## Out of scope

- Creating the directories' contents. Only their declaration is in scope.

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
