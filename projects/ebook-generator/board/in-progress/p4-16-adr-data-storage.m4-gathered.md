---
id: p4-16-adr-data-storage.m4-gathered
title: "Storage ADR: gathered findings (done replay, drill, owner wording)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0006-data-and-storage.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-16-adr-data-storage.m3-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:39:15+0530
branch: 
created: 2026-12-24
---

# p4-16-adr-data-storage.m4-gathered — Storage ADR: gathered findings (done replay, drill, owner wording)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-16-adr-data-storage.m3-gathered` round 1 (quoted on its done card). Findings 1 and 3 are the map's and are fixed on p4-01.m5.

## Acceptance criteria

- [ ] AC1 — Findings 2, 4, 5 of `p4-16-adr-data-storage.m3-gathered`'s round 1 are closed: a done record always replays (a restored erasing row at the same stateAt finishes erasure without step 7), matching account-deletion.md; the twice-restore drill runs the runbook sweep between the restores and states what passes; 'once the owner opens the two accounts' is restored.
- [ ] AC2 — 0006's map follow-ups list 'a store outage delays the start of erasure'; ≤300 lines; INDEX exact; the f1 and restore-cancel checks still hold.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-16-adr-data-storage.m3-gathered.md` | the findings |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | the ADR |
| `projects/ebook-generator/architecture/account-deletion.md` | the replay |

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

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-16-adr-data-storage.m3-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
