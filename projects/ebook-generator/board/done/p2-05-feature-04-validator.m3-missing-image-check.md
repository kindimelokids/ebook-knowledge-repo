---
id: p2-05-feature-04-validator.m3-missing-image-check
title: "Feature 04: a check that fails a missing or unmade image"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-05-feature-04-validator]
repo: knowledge-repo
severity: Medium
source: review of p2-05-feature-04-validator round 1, 2026-12-22 (finding 6, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-05-feature-04-validator.m3-missing-image-check — Feature 04: a check that fails a missing or unmade image

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

One Medium finding from `p2-05-feature-04-validator`'s round 1, in `specs/features/feature-04-validator.md`.

## Acceptance criteria

- [ ] AC1 — (finding 6) `feature-04-validator.md` defines an image as a part, and F6 sends "an image that cannot be made" to F4, but no free check or AI-judge criterion fails a missing or unmade image. Add a criterion (the image count per tier is R6's, its number Phase 4's), traced to F6 and R6.
      Concrete failure it prevents: Chapter 4's image cannot be made; the version passes every criterion and is delivered without it.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/specs/features/feature-04-validator.md` | the file to change |
| `projects/ebook-generator/specs/SPEC.md` F4 (and F6 for AC1 of the image card), `specs/TRACEABILITY.md` | sources |

## Out of scope

- Anything else in `p2-05`'s review; each finding has its own card.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f04.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f04.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: filed from `p2-05-feature-04-validator` round 1.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f04.md. folded into known-issues-f04.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
