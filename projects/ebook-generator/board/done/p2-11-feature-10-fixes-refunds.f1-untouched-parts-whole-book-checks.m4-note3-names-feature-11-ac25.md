---
id: p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m4-note3-names-feature-11-ac25
title: "Note 3 for p2-15 names feature-11 AC26, but the conflict with O11 is in AC25"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks]
repo: knowledge-repo
severity: Low
source: review of p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks round 1, 2026-12-22 (finding 4, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m4-note3-names-feature-11-ac25 — Note 3 for p2-15 names feature-11 AC26, but the conflict with O11 is in AC25

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Note 3 on `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks` says feature-11 AC26 must follow O11 (a book refund closes every fix window). The conflicting sentence is in feature-11 AC25 (`feature-11-admin.md:119-121`, "A refunded book can still be fixed"); AC26 is the admin-triggered fix.

## Acceptance criteria

- [ ] AC1 — The note for `p2-15` names feature-11 AC25 (and AC26 only where it also conflicts), with the line.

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
