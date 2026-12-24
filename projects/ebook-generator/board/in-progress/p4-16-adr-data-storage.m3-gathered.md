---
id: p4-16-adr-data-storage.m3-gathered
title: "Storage ADR: gathered findings (restore sweep, cancelled replay, stream floor)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0006-data-and-storage.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-16-adr-data-storage.m2-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:32:34+0530
branch: 
created: 2026-12-24
---

# p4-16-adr-data-storage.m3-gathered — Storage ADR: gathered findings (restore sweep, cancelled replay, stream floor)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-16-adr-data-storage.m2-gathered` round 1 (quoted on its done card). Findings 2-3 can lose a kept plan's cancellation or bring back an erased account after a second restore: run before the gate.

## Acceptance criteria

- [ ] AC1 — Findings 2-3 of `p4-16-adr-data-storage.m2-gathered`'s round 1 are closed: a cancelled replay re-runs the confirmation's effects then the cancel's (as account-deletion.md's cancelClosure does); the runbook's blob sweep never deletes erasure records (closure/erasures/, library/erasures/), and a second restore from the same backup still finds them.
- [ ] AC2 — Findings 1, 4, 5 are closed: OQ3's streaming floor prices a function's cached read with Blob Data Transfer (vercel.com/docs/vercel-blob, quoted and dated); :95 says a store outage delays the start of erasure; edge-test steps run in dependency order.
- [ ] AC3 — ≤300 lines; INDEX exact; the f1 and restore-cancel inline checks still hold.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-16-adr-data-storage.m2-gathered.md` | the findings |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | the ADR |
| `projects/ebook-generator/architecture/account-deletion.md` | confirmClosure, cancelClosure, beginErasure |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC21-AC30 |

## Out of scope

- Owner answers (OQ1, OQ1b, OQ2, OQ3 stay questions).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-16-adr-data-storage.m2-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
