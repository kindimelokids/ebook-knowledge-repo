---
id: p2-20-spec-reconcile.m3-stale-d1-d4-d5-records
title: "feature-04 D1, D4, D5 and feature-10 D1 still describe the rule before X5 and X11"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-20-spec-reconcile]
repo: knowledge-repo
severity: Medium
source: p2-20-spec-reconcile review round 1, 2026-12-23 (finding 7)
created: 2026-12-23
---

# p2-20-spec-reconcile.m3-stale-d1-d4-d5-records — feature-04 D1, D4, D5 and feature-10 D1 still describe the rule before X5 and X11

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

feature-10 D1 says the whole-book checks "(pages, template, disclaimer) decide"; feature-04 D5 says a whole-book fix is validated "(AC3, as AC1)", while AC3 now follows AC2; D1 and D4 still say "in a rewrite or a one-chapter fix". feature-04 Q2 and feature-11 answers 2 and 5 carry "narrowed/replaced by the owner" notes; these do not. See also `p2-11-feature-10-fixes-refunds.m2-d1-record-superseded`.

## Acceptance criteria

- [ ] AC1 — Each record carries a dated note that X5 or X11 (owner 2026-12-23) narrowed it, and what it now says.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-04-validator.md` | named in the goal |
| `specs/features/feature-10-fixes-refunds.md` | named in the goal |
| `specs/SIGN-OFF.md` | named in the goal |
| `board/done/p2-20-spec-reconcile.md` | round 1 finding 7 |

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

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-20-spec-reconcile` round 1 (finding 7, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
