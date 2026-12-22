---
id: p2-10-feature-09-payments.m1-retry-withdrawn-mandate
title: "Feature 9: automatic retries after a mandate is withdrawn"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: todo
modules: []
depends_on: [p2-10-feature-09-payments]
repo: knowledge-repo
severity: Medium
source: p2-10-feature-09-payments review round 1, 2026-12-22 (finding 5)
created: 2026-12-22
---

# p2-10-feature-09-payments.m1-retry-withdrawn-mandate — Feature 9: automatic retries after a mandate is withdrawn

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC24 retries a failed renewal up to 3 times even when it failed because the mandate was withdrawn at the bank (AC23, A4), when there is no mandate to debit under.

## Acceptance criteria

- [ ] AC1 — AC24 says whether retries happen after a withdrawn mandate, and what the user is told instead.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-09-payments.md` | the criterion to change |
| `specs/SPEC.md` (F9, and the flows it names) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-10-feature-09-payments.md` | round 1 finding 5, and the owner answers |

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

- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: filed by `p2-10-feature-09-payments` (round 1, finding 5, Medium).
