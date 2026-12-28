---
id: p2-20-spec-reconcile.m11-nfr-rows-and-answers
title: "NFR and constraint rows say less than the answers that name them"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-20-spec-reconcile]
repo: knowledge-repo
severity: Medium
source: p2-20-spec-reconcile review round 2, 2026-12-23 (finding 2)
created: 2026-12-23
---

# p2-20-spec-reconcile.m11-nfr-rows-and-answers — NFR and constraint rows say less than the answers that name them

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The NFR and constraint "Changed by" lines were removed with the flows', but the "answer holds" rule covers only flows. N1 is checked on 3 measured books per tier, while 12 #10 and feature-12 AC28 need each of the nine languages. N2 and N4 leave out paid swaps (06 O11, 07 Q5) and remade files (08 Q13), and N4's Phase 7 forced failures include no swap.

## Acceptance criteria

- [ ] AC1 — The rule covers NFRs and constraints, or N1, N2 and N4 are brought in line with those answers; SPEC.md stays within 300 lines.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md` | named in the goal |
| `specs/ANSWERS-F07-F12.md` | named in the goal |
| `specs/features/feature-12-languages.md` | named in the goal |
| `board/done/p2-20-spec-reconcile.md` | round 2 finding 2 |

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

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-20-spec-reconcile` round 2 (finding 2, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
