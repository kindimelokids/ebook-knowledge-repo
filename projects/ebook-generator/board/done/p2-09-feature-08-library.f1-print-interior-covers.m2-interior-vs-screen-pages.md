---
id: p2-09-feature-08-library.f1-print-interior-covers.m2-interior-vs-screen-pages
title: "Feature 08: "page for page the screen PDF" against the print interior's bleed and margins"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-09-feature-08-library.f1-print-interior-covers]
repo: knowledge-repo
severity: Medium
source: review of p2-09-feature-08-library.f1-print-interior-covers round 1, 2026-12-22 (finding 2, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-09-feature-08-library.f1-print-interior-covers.m2-interior-vs-screen-pages — Feature 08: "page for page the screen PDF" against the print interior's bleed and margins

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC15 says the print interior is "page for page" the screen PDF except two pages, which reads as identical pages, while AC18 gives the interior bleed and inner margins by page count (mirrored for Urdu, feature-12 AC17) that the screen PDF need not have.

## Acceptance criteria

- [ ] AC1 — AC15 says what "page for page" compares (the same content in the same order, one page for one page) and that page size, bleed and margins follow AC18 for the interior; traced to the existing sources.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-08-library.md` AC15, AC18, Open questions D3 | the rule |
| `specs/features/feature-12-languages.md` AC17 | the mirrored margins |

## Out of scope

- Anything else in the f1 card's review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f08.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f08.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: filed from `p2-09-feature-08-library.f1-print-interior-covers` round 1 (finding 2). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f08.md. folded into known-issues-f08.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
