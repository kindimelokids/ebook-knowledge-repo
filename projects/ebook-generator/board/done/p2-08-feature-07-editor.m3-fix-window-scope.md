---
id: p2-08-feature-07-editor.m3-fix-window-scope
title: "Feature 07: which fix window a rewrite or a paid image swap opens"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-08-feature-07-editor]
repo: knowledge-repo
severity: Medium
source: review of p2-08-feature-07-editor round 1, 2026-12-22 (finding 4, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-08-feature-07-editor.m3-fix-window-scope — Feature 07: which fix window a rewrite or a paid image swap opens

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

"a rewrite's version starts its own 7-day fix window" (Data out, Persisted) reads as a window on the whole version, where R41 limits it to the rewritten chapter. The file is also silent on whether a paid image swap opens any fix window or counts under R50; the swap answers were routed to F6, not F10.

## Acceptance criteria

- [ ] AC1 — The Persisted line names the rewritten part only, as R41 says.
- [ ] AC2 — The owner chooses whether a paid image swap opens a fix window (and whether a failed fix returns its credits, R50); the feature file states it, and the answer is recorded on this card for `p2-15` and for feature-10.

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

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: filed from `p2-08` round 1 (finding 4). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f07.md. folded into known-issues-f07.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
