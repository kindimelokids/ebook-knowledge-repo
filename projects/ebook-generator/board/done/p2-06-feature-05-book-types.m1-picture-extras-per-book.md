---
id: p2-06-feature-05-book-types.m1-picture-extras-per-book
title: "Feature 05: picture-book extras per book vs feature-04 AC8"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-06-feature-05-book-types]
repo: knowledge-repo
severity: Medium
source: review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 3, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p2-06-feature-05-book-types.m1-picture-extras-per-book — Feature 05: picture-book extras per book vs feature-04 AC8

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC17 and AC19 put a picture book's extras once per book, but feature-04 AC8 checks extras in every chapter, and feature-02 AC6/AC7 offer extras "after each chapter" to picture books too; the handoff names neither file.

## Acceptance criteria

- [ ] AC1 — The conflict with feature-04 AC8 and feature-02 AC6/AC7 is resolved: feature-05 states how the per-chapter check applies to a picture book, and the change each sibling file and SPEC F2/R2 needs is recorded for `p2-15`. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-05-book-types.md` | the file to change |
| `specs/SPEC.md` F5 | the flow and its sources |
| `specs/TRACEABILITY.md` | the requirements |
| `specs/features/feature-04-validator.md` AC8, `specs/features/feature-02-order.md` AC6, AC7` | the other side of the finding |

## Out of scope

- Anything else in `p2-06-feature-05-book-types`'s review; each finding has its own card. SPEC.md and other feature files themselves (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f05.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f05.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: filed from `p2-06-feature-05-book-types` round 1 (finding 3). No card waits for it.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the owner settled X8 (SIGN-OFF.md, 2026-12-23): extras once at the end of a picture book. `p2-20` brought feature-04 AC8 and SPEC F2 in line. Still open here: feature-02 AC6 and AC7 offer picture books extras "after each chapter" (p2-20 round 1 finding 4).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f05.md. folded into known-issues-f05.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
