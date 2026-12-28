---
id: p2-12-feature-11-admin.f1-rewrite-credits-twice.m2-question-order
title: "Feature 11: Open questions rows out of order"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-12-feature-11-admin.f1-rewrite-credits-twice]
repo: knowledge-repo
severity: Low
source: p2-12-feature-11-admin.f1-rewrite-credits-twice review round 1, 2026-12-22 (finding 3)
created: 2026-12-22
---

# p2-12-feature-11-admin.f1-rewrite-credits-twice.m2-question-order — Feature 11: Open questions rows out of order

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The Open questions table of `feature-11-admin.md` lists rows 13, 15, 16, 14: a reader scanning by number may think Q14 is absent.

## Acceptance criteria

- [ ] AC1 — The Open questions rows are in number order.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-11-admin.md` | the criterion to change |
| `specs/SPEC.md` (F11, and F9/F10 where named) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-12-feature-11-admin.f1-rewrite-credits-twice.md` | its round 1 finding 3 |

## Out of scope

- Every other finding of `p2-12-feature-11-admin.f1-rewrite-credits-twice`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f11.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f11.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: filed by `p2-12-feature-11-admin.f1-rewrite-credits-twice` (round 1, finding 3, Low).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f11.md. folded into known-issues-f11.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
