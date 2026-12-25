---
id: p4-01-module-map.m10-gathered
title: "Module map: check changelog, finality scoping"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m9-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:30:18+0530
branch: 
created: 2026-12-24
---

# p4-01-module-map.m10-gathered — Module map: check changelog, finality scoping

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-01-module-map.m9-gathered` round 1 (quoted on its done card). Keep this card short: reference check_map_all.py on `p4-01-module-map.m9-gathered` rather than re-embedding it, adding only new assertions.

## Acceptance criteria

- [ ] AC1 — Finding 1 of `p4-01-module-map.m9-gathered`'s round 1 is closed: this card lists every assertion in check_map_all.py that differs from the inline copy on the done card it came from (m4, m5, m6, f1, m7), each with the later wording or design it follows.
- [ ] AC2 — Findings 2-3 are closed: the still-created reason is scoped like the finality split, and the split says on which side a payment that registers a mandate (f09 AC10, AC25) falls, tagged UNVERIFIED if the late-authorization page does not cover it.
- [ ] AC3 — check_map_all.py (from `p4-01-module-map.m9-gathered`, plus any new assertion) passes; check_map2 clean; every file ≤300 lines; INDEX exact.
- [ ] AC4 — Moved from `p4-01-module-map.m9-gathered` AC4 (owner): a pack payment pending at confirmation follows the owner's Phase 4 gate answer in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m9-gathered.md` | the findings and check_map_all.py |
| `projects/ebook-generator/architecture/deletion-payments.md` | finality |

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

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m9-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
