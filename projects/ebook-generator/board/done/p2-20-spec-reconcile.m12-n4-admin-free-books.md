---
id: p2-20-spec-reconcile.m12-n4-admin-free-books
title: "N4 and feature-10 AC32 for the admin's own free books"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-20-spec-reconcile]
repo: knowledge-repo
severity: Medium
source: p2-20-spec-reconcile review round 2, 2026-12-23 (finding 3)
created: 2026-12-23
---

# p2-20-spec-reconcile.m12-n4-admin-free-books — N4 and feature-10 AC32 for the admin's own free books

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The admin's own books are free (11 #7), and refunding one is refused (feature-11 AC25). If a fix of one fails inside its 7 days, or a free order fails, nothing is returned, and neither fits N4's two exceptions or AC32's. Read literally, Phase 7 sample books made from the admin account would fail them. This is a different case from p2-12…m4's.

## Acceptance criteria

- [ ] AC1 — N4 and feature-10 AC32 count a failure where nothing was paid as ended, traced to 11 #7; any choice with more than one real answer goes to the owner.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md` | named in the goal |
| `specs/features/feature-10-fixes-refunds.md` | named in the goal |
| `specs/features/feature-11-admin.md` | named in the goal |
| `board/done/p2-20-spec-reconcile.md` | round 2 finding 3 |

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

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-20-spec-reconcile` round 2 (finding 3, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
