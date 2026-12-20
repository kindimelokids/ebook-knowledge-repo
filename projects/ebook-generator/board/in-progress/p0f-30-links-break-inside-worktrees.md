---
id: p0f-30-links-break-inside-worktrees
title: Agents, skills and the knowledge repo resolve inside a card's worktree
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: found while working on p0f-08, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:55:43+0530
branch: 
created: 2026-12-20
---

# p0f-30 — Agents, skills and the knowledge repo resolve inside a card's worktree

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`ebook-app/.claude/agents` points at `../../knowledge-repo/...`, and its `settings.json` allows
`../knowledge-repo`. Both are right in `ebook-app`. In a card's worktree,
`../ebook-app-wt/<card-id>`, the same paths lead to `ebook-app-wt/knowledge-repo`, which does not
exist. Every Phase 6 session works in a worktree, so none of them would find the factory agents.

## Acceptance criteria

- [ ] AC1 — Given a worktree made by `worktree.sh create`, then `.claude/agents`, `.claude/skills`
      and `../knowledge-repo` resolve from inside it.
- [ ] AC2 — `cleanup.sh` does not report or remove whatever makes that work.
- [ ] AC3 — Both have a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/worktree.sh` | where worktrees are made |
| `factory/scripts/cleanup.sh` | section 2, worktrees |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |

## Out of scope

- The missing `skills` link itself → `p0f-08`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed while working on p0f-08.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
