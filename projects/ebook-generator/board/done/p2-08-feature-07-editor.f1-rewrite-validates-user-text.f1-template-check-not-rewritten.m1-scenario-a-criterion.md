---
id: p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten.m1-scenario-a-criterion
title: "Feature 07: a rewrite that shifts an AI-made page off its template"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten]
repo: knowledge-repo
severity: Low
source: review of p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten round 1, 2026-12-22 (finding 1, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten.m1-scenario-a-criterion — Feature 07: a rewrite that shifts an AI-made page off its template

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC38's template clause sits under a Given that needs a part the user wrote; the scenario of an AI-made chapter 7 page shifted off its template by a chapter 5 rewrite has no criterion of its own (its result, a warning, follows from AC18 and feature-04 AC2/D4).

## Acceptance criteria

- [ ] AC1 — A criterion (or AC21/AC38 reworded) covers a template difference on a page not rewritten, whoever wrote it, with its result traced to feature-04 AC2 and D4.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-07-editor.md` | the file to change |
| `specs/features/feature-04-validator.md` AC2, D1, D4 | what it must agree with |

## Out of scope

- Anything else in the review; each finding has its own card. SPEC.md and other feature files (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f07.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f07.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: filed from the depth-2 card's round 1 (finding 1). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f07.md. folded into known-issues-f07.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
