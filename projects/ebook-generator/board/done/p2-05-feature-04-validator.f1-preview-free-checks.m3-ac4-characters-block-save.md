---
id: p2-05-feature-04-validator.f1-preview-free-checks.m3-ac4-characters-block-save
title: "Feature 04: AC4 and feature-12 on saving an edit with unshowable characters"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-05-feature-04-validator.f1-preview-free-checks]
repo: knowledge-repo
severity: Medium
source: review of p2-05-feature-04-validator.f1-preview-free-checks round 2, 2026-12-22 (finding 2, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-05-feature-04-validator.f1-preview-free-checks.m3-ac4-characters-block-save — Feature 04: AC4 and feature-12 on saving an edit with unshowable characters

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

One Medium finding from `p2-05-feature-04-validator.f1-preview-free-checks`'s round 2, in `specs/features/feature-04-validator.md`.

## Acceptance criteria

- [ ] AC1 — (finding 2) D4 lets AC15 decide a rewrite on any page because a user's edit cannot be saved with an
      unshowable character (feature-12's owner answer 2, AC23), but feature-04's AC4 still says only the page count
      blocks a save. Make AC4 agree with feature-12 (an edit with characters the book's language cannot show cannot
      be saved), traced to that owner answer, and record it for `p2-15`.
      Concrete failure it prevents: from feature-04 alone, an edit with an emoji is saved with a warning, and every
      later rewrite of that book then fails AC15 on that page.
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

- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: filed from `p2-05-feature-04-validator.f1-preview-free-checks` round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f04.md. folded into known-issues-f04.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
