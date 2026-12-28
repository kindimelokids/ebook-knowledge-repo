---
id: p2-12-feature-11-admin.m8-card-record
title: "Feature 11: the parent card's AC3 evidence and its answers list"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-12-feature-11-admin]
repo: knowledge-repo
severity: Low
source: p2-12-feature-11-admin review round 2, 2026-12-22 (finding 3)
created: 2026-12-22
---

# p2-12-feature-11-admin.m8-card-record — Feature 11: the parent card's AC3 evidence and its answers list

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The parent card's AC3 evidence row still says "Q1-Q11, or an assumption A1-A8" (A2 and A8 were removed; Q12-Q14 added), and two handoff-log lines sit between answer 11 and answer 12 under "Owner answers for p2-15".

## Acceptance criteria

- [ ] AC1 — `p2-15` reads all 14 owner answers of `p2-12` (11 owner, 3 delegated) from one unbroken list, and the AC3 evidence row names Q1-Q14 and A1, A3-A7.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-11-admin.md` | the criterion to change |
| `specs/SPEC.md` (F11, and F9/F10 where named) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-12-feature-11-admin.md` | round 2 finding 3, and the owner answers |

## Out of scope

- Every other finding of `p2-12`'s rounds 1 and 2.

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

- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: filed by `p2-12-feature-11-admin` (round 2, finding 3, Low).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f11.md. folded into known-issues-f11.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
