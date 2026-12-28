---
id: p2-20-spec-reconcile.m9-f5-answer-key-f2-numbers
title: "SPEC F5's answer key and F2's extras numbers"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-20-spec-reconcile]
repo: knowledge-repo
severity: Low
source: p2-20-spec-reconcile review round 1, 2026-12-23 (finding 13)
created: 2026-12-23
---

# p2-20-spec-reconcile.m9-f5-answer-key-f2-numbers — SPEC F5's answer key and F2's extras numbers

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

SPEC F5 says "one answer key" with no condition (feature-05 AC1 has one only with MCQs or QnA). F2 step 2 says the extras come "in fixed numbers" without the numbers (feature-05 D4: 3 tips, 1 worksheet, 5 MCQs, 3 QnA, 4 checklist statements).

## Acceptance criteria

- [ ] AC1 — F5 conditions the answer key, and F2 step 2 gives D4's numbers; SPEC.md stays within 300 lines.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md` | named in the goal |
| `specs/features/feature-05-book-types.md` | named in the goal |
| `board/done/p2-20-spec-reconcile.md` | round 1 finding 13 |

## Out of scope

- Every other finding of `p2-20`'s reviews; anything the owner has not decided is asked, never guessed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Review — outcome: FOLDED into projects/ebook-generator/specs/known-issues-spec.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/known-issues-spec.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-20-spec-reconcile` round 1 (finding 13, Low).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
