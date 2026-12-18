---
id: dry-03-dependent
title: Dry-run dependent card (must refuse to be claimed)
phase: 0
agent: implementer
status: todo
modules: [dry/module-01]
depends_on: [dry-01-dummy]
repo: ebook-app
claimed_by: 
claimed_at: 
branch: card/dry-03-dependent
created: 2026-12-19
---

# dry-03-dependent — Dry-run dependent card

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Handoff log](#handoff-log)

## Goal

Prove `claim.sh` refuses a card whose dependency is not in `done/`, and that the
module-exclusivity key is visible to the planner (`dry/module-01`, same as
`dry-01-dummy`, so the two may never share a phase).

## Acceptance criteria

- [ ] AC1 — `claim.sh dry-03-dependent` exits 1 while `dry-01-dummy` is not in `done/`.

## Handoff log

- 2026-12-19 phase-0-setup: card created for the Phase 0 dry run.
- 2026-12-19 sess-b: claimed.
- 2026-12-19 sess-a: STALE CLAIM BROKEN by sess-a (was 'sess-b'). dry run: simulating an abandoned session
- 2026-12-19 sess-b: claimed.
- 2026-12-19 sess-b: released to todo/. dry run complete; card is being deleted
