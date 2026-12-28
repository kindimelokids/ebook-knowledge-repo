---
id: p2-04-feature-03-generation.m9-delayed-notice-inside-the-minute
title: "Feature 03: an order that ends inside AC12's 1-minute window"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-04-feature-03-generation]
repo: knowledge-repo
severity: Medium
source: p2-04-feature-03-generation review round 2, 2026-12-23 (finding 2)
created: 2026-12-23
---

# p2-04-feature-03-generation.m9-delayed-notice-inside-the-minute — Feature 03: an order that ends inside AC12's 1-minute window

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC12 decides at the 30-minute mark whether a delayed notice is due, and allows 1 minute to send it, but does not say what happens if the order ends by AC14/AC15 inside that minute; the exclusion covers only orders that ended before the mark.

## Acceptance criteria

- [ ] AC1 — AC12 states the outcome for an order that ends by AC14/AC15 within the minute after the 30-minute mark: no delayed notice after a 'could not be made' notice, and the page shows one state; traced.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-03-generation.md` | the criterion to change |
| `specs/SPEC.md` (F3, and F2/F9 where named) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-04-feature-03-generation.md` | round 2 finding 2, and the owner answers |

## Out of scope

- Every other finding of `p2-04`'s rounds 1 and 2.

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

- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: filed by `p2-04-feature-03-generation` (round 2, finding 2, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f03.md. folded into known-issues-f03.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
