---
id: p2-08-feature-07-editor.f1-rewrite-validates-user-text.m2-unshowable-characters-on-save
title: "Feature 07: an edit with characters the book cannot show"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-08-feature-07-editor.f1-rewrite-validates-user-text]
repo: knowledge-repo
severity: Medium
source: review of p2-08-feature-07-editor.f1-rewrite-validates-user-text round 1, 2026-12-22 (round 1 notes, outside the fix)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-08-feature-07-editor.f1-rewrite-validates-user-text.m2-unshowable-characters-on-save — Feature 07: an edit with characters the book cannot show

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

feature-07 AC13 lets the user save past "any other free check", while feature-12 AC23 says an edit with characters the book cannot show cannot be saved (and feature-04 A9 relies on it).

## Acceptance criteria

- [ ] AC1 — feature-07 AC12/AC13 say an edit with a character the book cannot show cannot be saved, as feature-12 AC23 says, traced to it; or, if feature-12 changes, the two agree.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-07-editor.md` | the file to change |
| `specs/features/feature-04-validator.md`, `specs/features/feature-12-languages.md` | what it must agree with |
| `specs/SPEC.md` F4, F7, F12 | the flows |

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

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: filed from `p2-08…f1` round 1 (round 1 notes, outside the fix). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f07.md. folded into known-issues-f07.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
