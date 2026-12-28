---
id: p2-04-feature-03-generation.m3-q4-narrows-r45
title: "Feature 03: Q4 narrows R45; previewed contents that fail the validator"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-04-feature-03-generation]
repo: knowledge-repo
severity: Medium
source: p2-04-feature-03-generation review round 1, 2026-12-23 (finding 4)
created: 2026-12-23
---

# p2-04-feature-03-generation.m3-q4-narrows-r45 — Feature 03: Q4 narrows R45; previewed contents that fail the validator

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The Q4 answer (a previewed chapter 1 that fails the validator is regenerated) narrows R45 / SPEC F2 step 4 ("the paid book keeps them as previewed"), but the file cites R45 for AC10 without saying it narrows it; previewed contents that fail the validator have no expected outcome.

## Acceptance criteria

- [ ] AC1 — The feature file says Q4 narrows R45 and records it for `p2-15`; a criterion gives the outcome when the validator fails the previewed contents page; any choice is the owner's.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-03-generation.md` | the criterion to change |
| `specs/SPEC.md` (F3, and F2/F9 where named) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-04-feature-03-generation.md` | round 1 finding 4, and the owner answers |

## Out of scope

- Every other finding of `p2-04`'s round 1.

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

- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: filed by `p2-04-feature-03-generation` (round 1, finding 4, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f03.md. folded into known-issues-f03.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
