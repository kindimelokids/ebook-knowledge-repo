---
id: p2-05-feature-04-validator.f1-preview-free-checks.m1-feature-12-regeneration
title: "Feature 04 vs 12: regenerating a part with unshowable characters"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-05-feature-04-validator.f1-preview-free-checks]
repo: knowledge-repo
severity: Medium
source: review of p2-05-feature-04-validator.f1-preview-free-checks round 1, 2026-12-22 (finding 3, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-05-feature-04-validator.f1-preview-free-checks.m1-feature-12-regeneration — Feature 04 vs 12: regenerating a part with unshowable characters

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

One Medium finding from `p2-05-feature-04-validator.f1-preview-free-checks`'s round 1, in `specs/features/feature-04-validator.md`.

## Acceptance criteria

- [ ] AC1 — (finding 3) feature-12 AC21 regenerates, up to 2 times, a part on a page with characters it cannot show in
      any generated, rewritten or fixed version; feature-04 AC7 and AC2 forbid regenerating previewed parts and
      parts not rewritten, and fail the attempt instead. Record the difference for `p2-15` (feature-12 is not
      edited here) and make feature-04 name the exception it makes to feature-12 AC21.
      Concrete failure it prevents: a broken character on a previewed chapter-1 page; a feature-12 test expects
      chapter 1 regenerated, a feature-04 test expects the attempt to fail.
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

- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: filed from `p2-05-feature-04-validator.f1-preview-free-checks` round 1.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f04.md. folded into known-issues-f04.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
