---
id: p2-20-spec-reconcile.m1-feature-05-ac28-previewed
title: "Feature 05 AC28 still cites the old feature-04 AC7 rule"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-20-spec-reconcile]
repo: knowledge-repo
severity: Medium
source: p2-20-spec-reconcile review round 1, 2026-12-23 (finding 3)
created: 2026-12-23
---

# p2-20-spec-reconcile.m1-feature-05-ac28-previewed — Feature 05 AC28 still cites the old feature-04 AC7 rule

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

feature-05 AC28 says a fixed-size-place failure is fixed "never [in] a previewed part of an order's version (feature-04 AC7)". Since the owner settled X9 (2026-12-23), feature-04 AC7 regenerates a previewed part that fails its own check, so AC28 cites a rule AC7 no longer states.

## Acceptance criteria

- [ ] AC1 — feature-05 AC28 agrees with feature-04 AC7 as X9 settles, re-traced.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-05-book-types.md` | named in the goal |
| `specs/features/feature-04-validator.md` | named in the goal |
| `specs/SIGN-OFF.md` | named in the goal |
| `board/done/p2-20-spec-reconcile.md` | round 1 finding 3 |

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

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-20-spec-reconcile` round 1 (finding 3, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
