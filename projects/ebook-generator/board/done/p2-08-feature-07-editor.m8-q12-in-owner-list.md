---
id: p2-08-feature-07-editor.m8-q12-in-owner-list
title: "p2-08: delegated answer 12 sits outside the owner-answers list"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-08-feature-07-editor]
repo: knowledge-repo
severity: Low
source: review of p2-08-feature-07-editor round 2, 2026-12-22 (finding 4, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-08-feature-07-editor.m8-q12-in-owner-list — p2-08: delegated answer 12 sits outside the owner-answers list

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Q12 (delegated) is appended to `p2-08`'s handoff log after the "released to in-progress/" line, not inside the "Owner answers for p2-15" list, which stops at 11; `p2-15` may miss where a keep-original swap goes.

## Acceptance criteria

- [ ] AC1 — Q12 ("owner-delegated 2026-12-22: recommended option": a free keep-original swap joins the user's unsaved edits) is item 12 of the "Owner answers for p2-15" list on `p2-08`'s card, so `p2-15` carries it into SPEC.md with the other eleven.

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

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: filed from `p2-08` round 2 (finding 4). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f07.md. folded into known-issues-f07.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
