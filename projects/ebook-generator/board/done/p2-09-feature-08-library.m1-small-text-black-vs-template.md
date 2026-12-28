---
id: p2-09-feature-08-library.m1-small-text-black-vs-template
title: "Feature 08: 100% black small print text against the templates' colours"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-09-feature-08-library]
repo: knowledge-repo
severity: Medium
source: review of p2-09-feature-08-library round 1, 2026-12-22 (finding 4, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-09-feature-08-library.m1-small-text-black-vs-template — Feature 08: 100% black small print text against the templates' colours

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC18 requires all print-interior text of 24 pt or below in 100% black (IngramSpark, `book-design` C6.5), while the print files are colour only (owner Q15), N5 holds every PDF to its type template's colours, and AC14/AC15 require the same pages in every file. Coloured 10 to 18 pt text in a template (tip labels, picture-book text) would fail AC18, or fail N5 and AC15 if dropped from the print file only.

## Acceptance criteria

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if delegated) between limiting every template's text of 24 pt or below to 100% black, letting the print interior differ from the screen PDF in text colour only, or not applying IngramSpark's rule; the feature file's AC18 (and AC15 if it changes) follows, traced to that answer.
- [ ] AC2 — The answer is recorded on this card for `p2-15` to carry into SPEC.md (N5, F5) and for feature-05.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-08-library.md` | the file to change |
| `specs/SPEC.md` F5, F8, N5 | the flow and its sources |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-09`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f08.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f08.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: filed from `p2-09` round 1 (finding 4). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f08.md. folded into known-issues-f08.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
