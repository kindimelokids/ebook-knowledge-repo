---
id: p2-06-feature-05-book-types.m9-tier-count-fixed-place-types
title: "Feature 05: tier image count for types with no optional places"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-06-feature-05-book-types]
repo: knowledge-repo
severity: Medium
source: review of p2-06-feature-05-book-types round 2, 2026-12-23 (finding 2, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p2-06-feature-05-book-types.m9-tier-count-fixed-place-types — Feature 05: tier image count for types with no optional places

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

A5 bounds the tier's count T by required + optional places, but case books and picture books have no optional places, so T would have to equal a required count that changes with N and the number of cases and is the same in every tier; the handoff passes on only the lower bound.

## Acceptance criteria

- [ ] AC1 — feature-05 says how the tier's image count applies to case books and picture books (with the owner, or owner-delegated, where it is a choice), and the rule is recorded for `p2-15` and Phase 4 alongside feature-06 AC7. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-05-book-types.md` | the file to change |
| `specs/SPEC.md` F5 | the flow and its sources |
| `specs/TRACEABILITY.md` | the requirements |
| `specs/features/feature-06-images.md` AC7, AC8` | the other side of the finding |

## Out of scope

- Anything else in `p2-06-feature-05-book-types`'s reviews; each finding has its own card. SPEC.md and other feature files themselves (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f05.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f05.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: filed from `p2-06-feature-05-book-types` round 2 (finding 2). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f05.md. folded into known-issues-f05.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
