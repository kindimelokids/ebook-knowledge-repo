---
id: p2-10-feature-09-payments.m10-c46-trace-on-ac10
title: "Feature 9: C4.6 cited as a source for AC10"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-10-feature-09-payments]
repo: knowledge-repo
severity: Medium
source: p2-10-feature-09-payments review round 2, 2026-12-22 (finding 4)
created: 2026-12-22
---

# p2-10-feature-09-payments.m10-c46-trace-on-ac10 — Feature 9: C4.6 cited as a source for AC10

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC10's trace cites `payments-india` C4.6 (a vendor: the rules apply only to domestic cards) as a source, though it argues against AC10's all-methods rule; the rule rests on delegated Q13 and C4.1.

## Acceptance criteria

- [ ] AC1 — AC10's trace names only what supports it, and C4.6 appears where it belongs: as the reason Q13 was a choice.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-09-payments.md` | the criterion to change |
| `specs/SPEC.md` (F9, and the flows it names) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-10-feature-09-payments.md` | round 2 finding 4, and the owner answers |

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

- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: filed by `p2-10-feature-09-payments` (round 2, finding 4, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f09.md. folded into known-issues-f09.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
