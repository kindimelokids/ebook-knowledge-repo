---
id: p2-03-feature-02-order.m6-page-count-not-a-number
title: "Feature 02: a page count that is not a whole number"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-03-feature-02-order]
repo: knowledge-repo
severity: Low
source: review of p2-03-feature-02-order round 1, 2026-12-23 (finding 8, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p2-03-feature-02-order.m6-page-count-not-a-number — Feature 02: a page count that is not a whole number

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC5 covers counts outside 24 to the tier's maximum, but not an entry that is not a whole number ("30.5", "abc"), though "Data in" says whole number.

## Acceptance criteria

- [ ] AC1 — The feature file has an error-path criterion for a page count that is not a whole number, traced to SPEC F2 step 1 and R11.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-02-order.md` | the file to change |
| `specs/SPEC.md` F2 | the flow |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-03`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f02.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f02.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: filed from `p2-03` round 1 (finding 8). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f02.md. folded into known-issues-f02.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
