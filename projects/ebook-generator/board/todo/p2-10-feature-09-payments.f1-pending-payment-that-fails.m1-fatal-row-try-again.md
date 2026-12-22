---
id: p2-10-feature-09-payments.f1-pending-payment-that-fails.m1-fatal-row-try-again
title: "Feature 9: the error (fatal) row offers "try again" to every failed payment"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: todo
modules: []
depends_on: [p2-10-feature-09-payments.f1-pending-payment-that-fails]
repo: knowledge-repo
severity: Medium
source: p2-10-feature-09-payments.f1-pending-payment-that-fails review round 2, 2026-12-22 (finding 1)
created: 2026-12-22
---

# p2-10-feature-09-payments.f1-pending-payment-that-fails.m1-fatal-row-try-again — Feature 9: the error (fatal) row offers "try again" to every failed payment

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The States table's "error (fatal)" row still says every failed payment may be tried again, while the "extra payment ended" row and AC20's second case offer no new try for a purchase already paid.

## Acceptance criteria

- [ ] AC1 — The States table's rows agree with AC20's two cases.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-09-payments.md` | the criterion to change |
| `specs/SPEC.md` (F9, and the flows it names) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-10-feature-09-payments.f1-pending-payment-that-fails.md` | round 2 finding 1 |

## Out of scope

- Every other finding of `p2-10-feature-09-payments.f1-pending-payment-that-fails`'s review.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: filed by `p2-10-feature-09-payments.f1-pending-payment-that-fails` (round 2, finding 1, Medium).
