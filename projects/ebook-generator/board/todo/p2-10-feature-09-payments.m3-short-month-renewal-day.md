---
id: p2-10-feature-09-payments.m3-short-month-renewal-day
title: "Feature 9: renewal day after a short month"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: todo
modules: []
depends_on: [p2-10-feature-09-payments]
repo: knowledge-repo
severity: Medium
source: p2-10-feature-09-payments review round 1, 2026-12-22 (finding 7)
created: 2026-12-22
---

# p2-10-feature-09-payments.m3-short-month-renewal-day — Feature 9: renewal day after a short month

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

A1 and AC11 move a plan begun on the 31st to the 28th for good (31 Jan, 28 Feb, 28 Mar); keeping day 31 where the month has it, or 30-day cycles, are also real answers, so it must be the owner's.

## Acceptance criteria

- [ ] AC1 — AC11's renewal-day rule is traced to an owner answer (asked, or delegated and so marked), and A1 is removed or rewritten to match.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-09-payments.md` | the criterion to change |
| `specs/SPEC.md` (F9, and the flows it names) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-10-feature-09-payments.md` | round 1 finding 7, and the owner answers |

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

- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: filed by `p2-10-feature-09-payments` (round 1, finding 7, Medium).
