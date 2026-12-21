---
id: p2-11-feature-10-fixes-refunds
title: "Feature file 10: Fix a delivered book within 7 days, or refund it"
phase: 2
agent: spec-writer
status: todo
modules: []
depends_on: [p2-01-spec]
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-11-feature-10-fixes-refunds — Feature file 10: Fix a delivered book within 7 days, or refund it

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-10-fixes-refunds.md` holds the acceptance criteria for flow F10 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [ ] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F10 in SPEC.md, and every requirement (R-id) and NFR that F10 names.
- [ ] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [ ] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [ ] AC4 — No implementation choice; SPEC.md's feature index marks the file written.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F10, its R-ids, NFRs and constraints |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
