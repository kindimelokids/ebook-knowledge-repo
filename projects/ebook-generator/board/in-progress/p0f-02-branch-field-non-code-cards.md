---
id: p0f-02-branch-field-non-code-cards
title: Stop stamping a branch on cards that never get one
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 1, 2026-12-19 (findings 9)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:39:20+0530
branch: card/p0f-02-branch-field-non-code-cards
---

# p0f-02-branch-field-non-code-cards — Stop stamping a branch on cards that never get one

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`claim.sh` stamps `branch: card/<id>` on every card, but worktrees are for code cards only. All eight Phase 1 cards are `repo: knowledge-repo`, so claiming any of them makes `cleanup.sh` report "points at missing branch" and `findings` becomes non-zero — contradicting README's "should report cleanly" and the dry-run report's "expect: findings: 0". Routine false positives destroy the only clean/dirty signal the janitor has.

## Acceptance criteria

- [ ] AC1 — Claiming a `repo: knowledge-repo` card leaves `branch` empty, or `cleanup.sh` does not treat its absent branch as a finding.
- [ ] AC2 — Claiming a `repo: ebook-app` or `repo: both` card still stamps and still reports a genuinely missing branch.
- [ ] AC3 — With all eight Phase 1 cards claimed, `cleanup.sh` reports `findings: 0`; shown in the card's handoff log.
- [ ] AC4 — A regression test covers both card kinds and fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/claim.sh` | where the stamp happens |
| `factory/scripts/cleanup.sh` | section 4, the missing-branch check |
| `factory/templates/task-card.md` | the `repo` field's meaning |

## Out of scope

- Changing the worktree naming scheme.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
