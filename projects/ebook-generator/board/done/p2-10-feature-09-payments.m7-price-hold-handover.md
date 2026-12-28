---
id: p2-10-feature-09-payments.m7-price-hold-handover
title: "Feature 9: how long a shown price holds"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-10-feature-09-payments]
repo: knowledge-repo
severity: Medium
source: p2-10-feature-09-payments review round 1, 2026-12-22 (finding 11)
created: 2026-12-22
---

# p2-10-feature-09-payments.m7-price-hold-handover — Feature 9: how long a shown price holds

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC4 hands how long a shown price holds to F2 step 3, which says nothing about it, and the card's hand-off to p2-15 does not list the gap.

## Acceptance criteria

- [ ] AC1 — AC4 points to where the hold is decided (feature-02's owner answer, once given), or the gap is on the hand-off for p2-15.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-09-payments.md` | the criterion to change |
| `specs/SPEC.md` (F9, and the flows it names) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-10-feature-09-payments.md` | round 1 finding 11, and the owner answers |

## Out of scope

- Every other finding of `p2-10`'s review.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f09.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f09.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: filed by `p2-10-feature-09-payments` (round 1, finding 11, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f09.md. folded into known-issues-f09.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
