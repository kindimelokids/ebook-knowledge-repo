---
id: p2-03-feature-02-order.m7-give-back-across-months
title: "Feature 02: a failed preview given back across a month boundary"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-03-feature-02-order]
repo: knowledge-repo
severity: Low
source: review of p2-03-feature-02-order round 2, 2026-12-23 (finding 1, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p2-03-feature-02-order.m7-give-back-across-months — Feature 02: a failed preview given back across a month boundary

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Since D2 a preview counts from when it is asked for and is given back if it fails (AC21). Nothing says which calendar month (India time) gets it back when the request and the failure fall in different months. Example from the review: asked at 23:58 IST on 31 January, failed at 00:28 on 1 February.

## Acceptance criteria

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) which month a failed preview is given back to when its request and its end fall in different months; the feature file gets a criterion for it, traced to that answer.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-02-order.md` | the file to change |
| `specs/SPEC.md` F2 | the flow |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-03`'s reviews; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f02.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f02.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: filed from `p2-03` round 2 (finding 1). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f02.md. folded into known-issues-f02.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
