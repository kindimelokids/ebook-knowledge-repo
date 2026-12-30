---
id: p6-f03-10-attempt-makes-book.m4-check-after-fit-spent
title: "A judge failure on a part the fit already regenerated twice is decided by the spec"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/generation, ebook-app/test/generation-rewrite.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.m1-gathered]
milestone: A
repo: ebook-app
severity: Medium
source: p4-premium-attempt-time-measured round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-31T03:14:14+0530
branch: card/p6-f03-10-attempt-makes-book.m4-check-after-fit-spent
review_round: 0
review_lines: 1
---

# p6-f03-10-attempt-makes-book.m4-check-after-fit-spent — A judge failure on a part the fit already regenerated twice is decided by the spec

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p4-premium-attempt-time-measured` (`bias1-check` in `prototypes/render-time/attempt-runs.csv`), verbatim: a judge failure on a part the
fit already regenerated twice ends the attempt. `bias1-check` fails the judge on chapter 0, which the fit had already written twice: the attempt
ends (`chapter 1 has no regeneration left`, `rewrite()` in `attempt.ts`). A check cannot repair a part the fit used up.

## Acceptance criteria

- [ ] AC1 — Decide by the spec (feature-03/04 AC18) whether a check failure on a part whose regenerations the fit spent ends the attempt, or
  whether the part may be written again (and how many times), and record the decision on this card.
- [ ] AC2 — A test reaches that case on fakes (the fit rewrites a chapter twice, then the judge fails it) and shows the decided behaviour.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/generation/attempt.ts` | `rewrite()`, `REGENERATIONS`, `left` |
| `projects/ebook-generator/specs/features/feature-04-validator.md` (and feature-03-generation.md) | AC18 and the regeneration rules |
| `projects/ebook-generator/prototypes/render-time/README.md` §A whole Premium attempt | the `bias1-check` finding |

## Out of scope

The concurrency of writes (`m3-parallel-writes`); the fit's first plan.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: filed from `p4-premium-attempt-time-measured` round 1 on the coordinator's instruction (owner-delegated 2026-12-30: recommended option). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: widened `modules:` before work (claim-protocol.md exit 0 row) with `ebook-app/test/generation-rewrite.test.ts`, the file whose fakes reach a check after the fit (AC2); no card in flight declares it.
