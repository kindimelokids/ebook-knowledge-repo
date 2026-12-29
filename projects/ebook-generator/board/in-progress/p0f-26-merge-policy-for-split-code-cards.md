---
id: p0f-26-merge-policy-for-split-code-cards
title: Decide whether a code card that closes by splitting merges its branch
phase: 0
agent: spec-writer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: found while working p0f-19-universal-gate-vs-split, 2026-12-19
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T10:04:50+0530
branch: 
---

# p0f-26-merge-policy-for-split-code-cards — Decide whether a code card that closes by splitting merges its branch

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The universal gate requires "branch merged and deleted" for every card, and a split
closes the parent to `done/`. For a code card that means merging a branch with a known
Critical or High defect into the app's main branch. No document says whether that is
intended, or where the fix card should branch from if it is not. No code card exists
yet, so nothing is wrong today. Settle it before Phase 6.

## Acceptance criteria

- [ ] AC1 — The owner's decision is recorded with its date: merge, hold the branch
      for the fix card, or depend on severity.
- [ ] AC2 — `definition-of-done.md`, `review-loop.md#the-split`, `implementer.md`
      and `skills/cleanup/SKILL.md` state the same rule.
- [ ] AC3 — Following the rule literally, the parent can close and the fix card can
      start; walked through on paper for a Critical finding.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the cleanup item and the three closures |
| `factory/standards/review-loop.md` | §The split, §Depth guard |
| `factory/agents/implementer.md` | the merge step |
| `factory/skills/cleanup/SKILL.md` | §After every card |

## Out of scope

- When cleanup runs relative to `done/` → `p0f-03`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed while working p0f-19.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the owner answered (AskUserQuestion), recorded in HANDOFF §Decisions made since KICKOFF.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
