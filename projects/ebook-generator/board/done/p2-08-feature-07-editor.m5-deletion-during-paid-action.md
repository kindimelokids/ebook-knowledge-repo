---
id: p2-08-feature-07-editor.m5-deletion-during-paid-action
title: "Feature 07: account deletion while a paid AI action runs"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-08-feature-07-editor]
repo: knowledge-repo
severity: Low
source: review of p2-08-feature-07-editor round 1, 2026-12-22 (finding 6, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-08-feature-07-editor.m5-deletion-during-paid-action — Feature 07: account deletion while a paid AI action runs

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Out of scope sends "account deletion while a paid AI action runs" to feature-01, but R48 and F1 cover only "an order or fix still running"; nothing records the gap for `p2-15`.

## Acceptance criteria

- [ ] AC1 — The owner chooses what happens to a running rewrite, paid image swap or check with AI when the account is deleted (it ends by its own rules, or stops with its credits forfeited with the rest); feature-07 or feature-01 states it, and the answer is recorded on this card for `p2-15`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-07-editor.md` | the file to change |
| `specs/SPEC.md` F7 | the flow |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-08`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f07.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f07.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: filed from `p2-08` round 1 (finding 6). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f07.md. folded into known-issues-f07.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
