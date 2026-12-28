---
id: p2-07-feature-06-images.m9-cover-overflow
title: "Feature 06: more uploads attached to the cover than it has image places"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-07-feature-06-images]
repo: knowledge-repo
severity: Medium
source: review of p2-07-feature-06-images round 2, 2026-12-23 (finding 3, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p2-07-feature-06-images.m9-cover-overflow — Feature 06: more uploads attached to the cover than it has image places

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Uploads may be attached to "the cover" (AC15, AC16), but the overflow rule AC17 covers only "one chapter", and neither says which upload is the "extra" one.

## Acceptance criteria

- [ ] AC1 — The file says which upload takes the cover when several are attached to it, and where the others go; the same "which is extra" rule for a chapter; owner asked (or delegated) where it is a choice.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-06-images.md` | the file to change |
| `specs/SPEC.md` F6 | the flow |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-07`'s reviews; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f06.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f06.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: filed from `p2-07` round 2 (finding 3). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f06.md. folded into known-issues-f06.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
