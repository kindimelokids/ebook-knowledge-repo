---
id: p2-10-feature-09-payments.m9-paid-pause-stops-retries
title: "Feature 9: paying a paused plan and its pending retries"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: todo
modules: []
depends_on: [p2-10-feature-09-payments]
repo: knowledge-repo
severity: Medium
source: p2-10-feature-09-payments review round 2, 2026-12-22 (finding 3)
created: 2026-12-22
---

# p2-10-feature-09-payments.m9-paid-pause-stops-retries — Feature 9: paying a paused plan and its pending retries

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC25 registers a new method when a paused plan is paid, without saying the old mandate is replaced or that AC24's remaining retries stop; AC24 stops them only when a retry succeeds.

## Acceptance criteria

- [ ] AC1 — AC24 and AC25 say that paying a paused plan stops its remaining retries and what becomes of the old mandate (if `.f2-second-mandate` has not already settled it).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-09-payments.md` | the criterion to change |
| `specs/SPEC.md` (F9, and the flows it names) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-10-feature-09-payments.md` | round 2 finding 3, and the owner answers |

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

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: filed by `p2-10-feature-09-payments` (round 2, finding 3, Medium).
