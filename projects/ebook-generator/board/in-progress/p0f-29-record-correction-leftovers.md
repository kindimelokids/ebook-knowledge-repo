---
id: p0f-29-record-correction-leftovers
title: Date the last stale records, and describe the gate check exactly
phase: 0
agent: janitor
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0h-02.f1 round 1, 2026-12-20 (findings 1 to 5)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:48:59+0530
branch: 
created: 2026-12-20
---

# p0f-29 — Date the last stale records, and describe the gate check exactly

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Five small leftovers of the record correction. Some old records still read as current, and the new
check is described as doing more than it does.

## Acceptance criteria

- [ ] AC1 — `p0-00` §H1 and `p0h-02`'s Goal and round 2 summary say that they describe the state
      before the fix.
- [ ] AC2 — `factory-review.md` says which of its lines were corrected on 2026-12-20, and what they
      said before.
- [ ] AC3 — `factory/INDEX.md` and the header of `gate-records.sh` say exactly what the script
      compares, and what it cannot see.
- [ ] AC4 — The wrong reviewer name in `p0h-02….f1`'s log has a correcting line below it.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p0h-02-scope-research-dod-gate.f1-stale-ac4-record.md` | the findings |
| `projects/ebook-generator/board/done/p0-00-factory-build.md`, `p0h-02-scope-research-dod-gate.md` | the records |
| `projects/ebook-generator/board/factory-review.md` | the record |
| `factory/INDEX.md`, `factory/scripts/tests/gate-records.sh` | the check and its description |

## Out of scope

- The gates themselves.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the review of p0h-02.f1.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
