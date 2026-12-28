---
id: p2-20-spec-reconcile.m8-stale-p2-15-notes
title: "feature-08's note to p2-15 and card p2-15.m2 are out of date"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-20-spec-reconcile]
repo: knowledge-repo
severity: Low
source: p2-20-spec-reconcile review round 1, 2026-12-23 (finding 12)
created: 2026-12-23
---

# p2-20-spec-reconcile.m8-stale-p2-15-notes — feature-08's note to p2-15 and card p2-15.m2 are out of date

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

feature-08's "For p2-15" note (lines 216–223) still says SPEC says three files. Card `p2-15-spec-index.m2-changed-by-gaps` AC1 asks to rebuild the "Changed by" lines that p2-20 removed.

## Acceptance criteria

- [ ] AC1 — feature-08's note says the edits were made by p2-20.
- [ ] AC2 — p2-15.m2 is re-scoped to what is still open, or closed with the reason, dated.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-08-library.md` | named in the goal |
| `board/todo/p2-15-spec-index.m2-changed-by-gaps.md` | named in the goal |
| `board/done/p2-20-spec-reconcile.md` | round 1 finding 12 |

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

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-20-spec-reconcile` round 1 (finding 12, Low).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
