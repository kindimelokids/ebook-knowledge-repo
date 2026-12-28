---
id: p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten.m2-ac19-one-chapter-fix
title: "Feature 04: AC19 leaves out the one-chapter fix's limit"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten]
repo: knowledge-repo
severity: Low
source: review of p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten round 1, 2026-12-22 (finding 2, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten.m2-ac19-one-chapter-fix — Feature 04: AC19 leaves out the one-chapter fix's limit

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

One Low finding from `p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten`'s round 1, in `specs/features/feature-04-validator.md`.

## Acceptance criteria

- [ ] AC1 — (finding 2) AC19's parenthetical limits what may be lengthened or shortened for an order's version and a
      rewrite, but not for a one-chapter fix (only the fixed chapter, through AC3's "as in AC2"). Name it in AC19.
      Concrete failure it prevents: a test-writer reading AC19 alone lengthens a chapter that was not fixed.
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

- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: filed from `p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten` round 1.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f04.md. folded into known-issues-f04.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
