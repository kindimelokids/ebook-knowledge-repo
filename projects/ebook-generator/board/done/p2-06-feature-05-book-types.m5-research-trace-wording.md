---
id: p2-06-feature-05-book-types.m5-research-trace-wording
title: "Feature 05: traces that lean on research beyond its safe form"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-06-feature-05-book-types]
repo: knowledge-repo
severity: Low
source: review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 7, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p2-06-feature-05-book-types.m5-research-trace-wording — Feature 05: traces that lean on research beyond its safe form

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC6 cites C5.7 for "3 or 4 short paragraphs" though C5.7's safe form says four; D5 cites C4.2 for 8.5×8.5 in picture books though C4.2 names colouring and art activity books; AC8 cites C5.5 without "(not followed)".

## Acceptance criteria

- [ ] AC1 — Each trace cites research only in its safe form and marks where the choice (D1, D5, Q9) is the real source. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-05-book-types.md` | the file to change |
| `specs/SPEC.md` F5 | the flow and its sources |
| `specs/TRACEABILITY.md` | the requirements |
| `research/book-design.md` C4.2, C5.5, C5.7, `research/verification-book-design.md` | the other side of the finding |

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

- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: filed from `p2-06-feature-05-book-types` round 1 (finding 7). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f05.md. folded into known-issues-f05.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
