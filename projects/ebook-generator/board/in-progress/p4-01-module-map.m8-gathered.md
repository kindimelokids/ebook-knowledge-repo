---
id: p4-01-module-map.m8-gathered
title: "Module map: paused-plan late capture, stuck restored payments, owner AC"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m7-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:15:18+0530
branch: 
created: 2026-12-24
---

# p4-01-module-map.m8-gathered — Module map: paused-plan late capture, stuck restored payments, owner AC

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-01-module-map.m7-gathered` round 1 (quoted on its done card). Findings 1-2 went to p4-06, 5 to risk-001.

## Acceptance criteria

- [ ] AC1 — Findings 3-4 of `p4-01-module-map.m7-gathered`'s round 1 are closed: every payment whose mandate f09 AC28 cancelled (a plan's first payment and a paused plan's own payment, AC25) has a stated outcome on a late capture, and OQ-D3 asks about both; a restored payment still created or authorized when its window ends has an owner action that re-reads it at the provider and closes it.
- [ ] AC2 — check_map2 clean; every file ≤300 lines; INDEX exact; check_m7 still passes.
- [ ] AC3 — Moved from `p4-01-module-map.m7-gathered` AC4 (owner): a pack payment pending at confirmation follows the owner's Phase 4 gate answer in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m7-gathered.md` | the findings |
| `projects/ebook-generator/architecture/deletion-payments.md` | late captures, the window |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | AC25, AC28 |

## Out of scope

- Owner answers.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m7-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
