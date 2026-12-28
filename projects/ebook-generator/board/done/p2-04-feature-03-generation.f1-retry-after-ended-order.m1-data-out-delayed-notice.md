---
id: p2-04-feature-03-generation.f1-retry-after-ended-order.m1-data-out-delayed-notice
title: "Feature 03: Data out's delayed-notice sentence matches refunded orders"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-04-feature-03-generation.f1-retry-after-ended-order]
repo: knowledge-repo
severity: Medium
source: p2-04-feature-03-generation.f1-retry-after-ended-order review round 1, 2026-12-23 (finding 1)
created: 2026-12-23
---

# p2-04-feature-03-generation.f1-retry-after-ended-order.m1-data-out-delayed-notice — Feature 03: Data out's delayed-notice sentence matches refunded orders

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Data out still says a notice goes out "at 30 minutes when not yet delivered"; an order refunded before minute 30 is also not yet delivered, so the sentence contradicts AC12.

## Acceptance criteria

- [ ] AC1 — Data out describes the 30-minute notice only for a running order, in agreement with AC12.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-03-generation.md` | the criterion to change |
| `specs/SPEC.md` (F3, and F2/F9 where named) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-04-feature-03-generation.f1-retry-after-ended-order.md` | its round 1 finding 1, and the delegated answer |

## Out of scope

- Every other finding of `p2-04-feature-03-generation.f1-retry-after-ended-order`'s round 1.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f03.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f03.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: filed by `p2-04-feature-03-generation.f1-retry-after-ended-order` (round 1, finding 1, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f03.md. folded into known-issues-f03.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
