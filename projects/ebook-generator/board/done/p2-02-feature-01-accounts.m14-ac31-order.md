---
id: p2-02-feature-01-accounts.m14-ac31-order
title: "Feature 01: AC31 out of numeric order"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-02-feature-01-accounts]
repo: knowledge-repo
severity: Low
source: review of p2-02-feature-01-accounts round 2, 2026-12-23 (finding 5, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p2-02-feature-01-accounts.m14-ac31-order — Feature 01: AC31 out of numeric order

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC31 sits between AC10 and AC11 in the criteria and between AC28 and AC29 in Traceability.

## Acceptance criteria

- [ ] AC1 — Criteria and Traceability rows read in numeric order (moved or renumbered, with every pointer to them updated).
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-01-accounts.md` | the file to change |
| `specs/SPEC.md` F1 | the flow and its sources |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-02-feature-01-accounts`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f01.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f01.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-44c3ef05: filed from `p2-02-feature-01-accounts` round 2 (finding 5). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f01.md. folded into known-issues-f01.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
