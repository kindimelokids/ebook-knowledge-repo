---
id: p2-20-spec-reconcile.m5-back-cover-description-overflow
title: "The editable back-cover description has no overflow rule"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-20-spec-reconcile]
repo: knowledge-repo
severity: Medium
source: p2-20-spec-reconcile review round 1, 2026-12-23 (finding 9)
created: 2026-12-23
---

# p2-20-spec-reconcile.m5-back-cover-description-overflow — The editable back-cover description has no overflow rule

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

X4 (owner 2026-12-23) makes the back cover's description editable (feature-07 AC7). Nothing caps its length; feature-07 AC9's cap covers title, subtitle and author only, and feature-05 AC30 lets a saved overflow make its box grow, which a back cover and wrap cover cannot do. The answer has more than one real option, so it goes to the owner.

## Acceptance criteria

- [ ] AC1 — What happens when the description overflows is settled by the owner (spec-interview) and stated in feature-07 and feature-05, traced.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-07-editor.md` | named in the goal |
| `specs/features/feature-05-book-types.md` | named in the goal |
| `board/done/p2-20-spec-reconcile.md` | round 1 finding 9 |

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

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-20-spec-reconcile` round 1 (finding 9, Medium).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the owner answered (AskUserQuestion), recorded in HANDOFF §Decisions made since KICKOFF.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
