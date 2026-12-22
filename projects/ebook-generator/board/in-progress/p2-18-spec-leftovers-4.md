---
id: p2-18-spec-leftovers-4
title: "SPEC.md: the Medium and Low findings of p2-17 round 1, before any feature file"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-17-spec-leftovers-3]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T08:14:46+0530
branch: 
severity: Medium
source: review of p2-17-spec-leftovers-3 rounds 1 and 2, 2026-12-22
created: 2026-12-22
---

# p2-18-spec-leftovers-4 — SPEC.md: the Medium and Low findings of p2-17 round 1, before any feature file

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Close the Medium and Low findings of `p2-17`'s round 1 before any feature card is claimed.

## Acceptance criteria

- [ ] AC1 (2) — R43 says what Phase 4 does when too few of a pair's harder chapters score 2 or less (ask the
      owner if it is a choice), so no pair's fail bound is empty.
- [ ] AC2 (3) — F11 and N4 say the admin view lists orders and fixes older than 30 minutes that have not yet
      ended.
- [ ] AC3 (4) — F7 and R38 agree on when a failed rewrite's or check's credits return: when its attempts are
      used up, and at the latest at 30 minutes.
- [ ] AC4 (5) — F10 and R41 say what a failed fix returns when the part fixed was changed by more than one
      rewrite in its window (ask the owner if it is a choice).
- [ ] AC5 (p2-17 round 2: 1) — `factory/agents/reviewer-spec.md` loads `specs/TRACEABILITY.md` when it exists.
- [ ] AC6 (p2-17 round 2: 2) — HANDOFF's decisions point to `specs/TRACEABILITY.md` for R19 and R24.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md`, `specs/TRACEABILITY.md` | the findings' lines |
| `board/done/p2-17-spec-leftovers-3.md` | the findings |

## Out of scope

- The feature files themselves.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed from round 1 of `p2-17` (1 Medium, 3 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 and AC6 added from round 2 of `p2-17` (2 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
