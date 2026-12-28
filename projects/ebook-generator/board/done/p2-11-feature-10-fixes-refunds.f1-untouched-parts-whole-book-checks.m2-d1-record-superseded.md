---
id: p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m2-d1-record-superseded
title: "The parent card's record of D1 for p2-15 still lists required sections as a whole-book check"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks]
repo: knowledge-repo
severity: Medium
source: review of p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks round 1, 2026-12-22 (finding 2, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m2-d1-record-superseded — The parent card's record of D1 for p2-15 still lists required sections as a whole-book check

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`board/done/p2-11-feature-10-fixes-refunds.md`, handoff item 13 (D1, delegated), still puts "required sections" among the whole-book checks applied to the whole version. The fix card `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks` moved required sections to the per-part checks; nothing tells `p2-15` that item 13 is superseded by the feature file's D1 row.

## Acceptance criteria

- [ ] AC1 — A dated record (on this card, or a dated line on the parent's handoff log, as `factory/standards/definition-of-done.md` allows for a closed card) tells `p2-15` that D1 is the feature file's D1 row, as restated by `.f1`, and that the parent's item 13 is superseded; `p2-15` reads the feature file, not item 13.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-10-fixes-refunds.md` | the file to change |
| `specs/SPEC.md` F7, F10 | the flows |
| `specs/TRACEABILITY.md` R41, R50 | the requirements |

## Out of scope

- Anything else in `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f10.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f10.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: filed from `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks` round 1. No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f10.md. folded into known-issues-f10.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
