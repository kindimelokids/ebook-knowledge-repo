---
id: p4-01-module-map.m12-gathered
title: "Module map: check_m11 comment and AC wording"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m11-gathered]
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-24
---

# p4-01-module-map.m12-gathered — Module map: check_m11 comment and AC wording

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b); gates nothing. Source: `p4-01-module-map.m11-gathered` round 2 (quoted on its done card). No architecture doc changes; the card carries a corrected copy of check_m11.

## Acceptance criteria

- [ ] AC1 — Findings 1-2 of `p4-01-module-map.m11-gathered`'s round 2 are closed: a copy of check_m11 on this card whose header comment claims only what AC5's limits paragraph claims, and restated AC1/AC4 guarantees that name the same limits (a synonym outside W; a phrase placed after the anchor); the copy is byte-identical to check_m11 apart from the comment and passes.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p4-01-module-map.m11-gathered.md` | the findings and check_m11 |

## Out of scope

- Hardening the checks further.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/architecture/known-issues-architecture.md

Folded, not reviewed: its content is in projects/ebook-generator/architecture/known-issues-architecture.md.

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m11-gathered`'s round-2 PASS.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to done/ as folded into projects/ebook-generator/architecture/known-issues-architecture.md. folded into known-issues-architecture.md (owner D9, Phase 4 gate 2026-12-29)
