---
id: dry-01-dummy
title: Dry-run dummy card 01 (Phase 0 factory test; delete after)
phase: 0
agent: implementer
status: done
modules: [dry/module-01]
depends_on: []
repo: ebook-app
claimed_by: sess-a
claimed_at: 2026-12-19T01:46:54+0530
branch: card/dry-01-dummy
created: 2026-12-19
---

# dry-01-dummy — Dry-run dummy card 01

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Handoff log](#handoff-log)

## Goal

Exercise the claim protocol, worktree, and cleanup scripts from two concurrent
sessions. Produces no product value; deleted when the dry run is recorded.

## Acceptance criteria

- [ ] AC1 — Claimed by exactly one session, with the loser's push rejected.
- [ ] AC2 — Worktree and branch created and removed without touching the other card.

## Handoff log

- 2026-12-19 phase-0-setup: card created for the Phase 0 dry run.
- 2026-12-19 sess-a: claimed.
- 2026-12-19 sess-a: released to review/. dummy work complete

## Review — round 1

VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | dry-a.txt:1 | Dummy file has no content contract | Dry-run placeholder finding |

## Review — round 2 (fresh reviewer)

VERDICT: PASS

Notes: dry-run card; no real artifact to grade.
- 2026-12-19 sess-a: released to in-progress/. round-1 FAIL: fixing 1 High
- 2026-12-19 sess-a: released to review/. fixed the High finding
- 2026-12-19 sess-a: released to done/. 
