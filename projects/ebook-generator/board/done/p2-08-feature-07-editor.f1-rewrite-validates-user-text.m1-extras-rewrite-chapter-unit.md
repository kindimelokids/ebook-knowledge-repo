---
id: p2-08-feature-07-editor.f1-rewrite-validates-user-text.m1-extras-rewrite-chapter-unit
title: "Feature 07: rewriting a chapter's extras when the user typed its text"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-08-feature-07-editor.f1-rewrite-validates-user-text]
repo: knowledge-repo
severity: Medium
source: review of p2-08-feature-07-editor.f1-rewrite-validates-user-text round 1, 2026-12-22 (finding 2, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-08-feature-07-editor.f1-rewrite-validates-user-text.m1-extras-rewrite-chapter-unit — Feature 07: rewriting a chapter's extras when the user typed its text

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC38 calls a chapter's text "a different part" from its tips, worksheet or QnA, so a rewrite of the extras does not judge the user's chapter text; but feature-04 AC16 and A7 score per chapter, extras judged with their chapter. Example from the review: the user retypes chapter 3 (3/5 if judged), then pays to rewrite chapter 3's tips; scored as a unit, every attempt fails.

## Acceptance criteria

- [ ] AC1 — feature-07 says, in agreement with feature-04 AC16 and A7, what the AI judge scores when one extra of a chapter whose text the user wrote is rewritten; if that is a choice, the owner makes it (or "owner-delegated" while the delegation holds), recorded on this card for `p2-15`.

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

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: filed from `p2-08…f1` round 1 (finding 2, Medium). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f07.md. folded into known-issues-f07.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
