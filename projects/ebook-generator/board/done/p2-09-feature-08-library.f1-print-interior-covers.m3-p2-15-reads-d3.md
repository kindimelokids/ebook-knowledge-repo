---
id: p2-09-feature-08-library.f1-print-interior-covers.m3-p2-15-reads-d3
title: "p2-15 must read D3, not the parent's Q1 row, for the print interior"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-09-feature-08-library.f1-print-interior-covers]
repo: knowledge-repo
severity: Medium
source: review of p2-09-feature-08-library.f1-print-interior-covers round 1, 2026-12-22 (finding 3, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-09-feature-08-library.f1-print-interior-covers.m3-p2-15-reads-d3 — p2-15 must read D3, not the parent's Q1 row, for the print interior

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The parent card's closed "Owner answers for p2-15" Q1 row still says "N3's print-ready PDF is the print interior, covers included (A4)"; only its "A4 (OPEN)" row and the f1 card's D3 override it, and `p2-15`'s `depends_on` does not name the f1 card.

## Acceptance criteria

- [ ] AC1 — `p2-15` lists `p2-09-feature-08-library.f1-print-interior-covers` among the cards whose owner answers it carries, and says D3 replaces the parent's Q1 "covers included" wording (a dated note, the closed record unchanged).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-08-library.md` AC15, AC18, Open questions D3 | the rule |
| `board/todo/p2-15-spec-index.md`; `board/done/p2-09-feature-08-library.md`; `board/done/p2-09-feature-08-library.f1-print-interior-covers.md` | the records |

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

- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: filed from `p2-09-feature-08-library.f1-print-interior-covers` round 1 (finding 3). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f08.md. folded into known-issues-f08.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
