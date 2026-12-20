---
id: p0f-24-readme-second-session-clone
title: Make the README's second-session clone command work in a new terminal
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0h-01-stable-session-identity round 1, 2026-12-19 (finding 3)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:48:50+0530
branch: 
---

# p0f-24-readme-second-session-clone — Make the README's second-session clone command work in a new terminal

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

README §Running two sessions at once clones with `$(git remote get-url origin)`, which
only resolves inside an existing checkout. In a new terminal at `$HOME` it fails with
`fatal: not a git repository`, then `repository '' does not exist`. `HANDOFF.md` sends
second sessions to this block.

## Acceptance criteria

- [ ] AC1 — Given a new terminal at `$HOME`, when the session B block is pasted, then
      the clone succeeds from the same remote the main checkout uses.
- [ ] AC2 — The block does not hard-code a remote that only one machine has.

## Files to load

| Path | Why |
|---|---|
| `README.md` | §Running two sessions at once |

## Out of scope

- How session identity works; it was reviewed under `p0h-01`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-19 sess-p0h01: filed from the round-1 review of p0h-01.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
