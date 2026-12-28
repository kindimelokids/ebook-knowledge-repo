---
id: p2-20-spec-reconcile.m10-answer-holds-except-sign-off
title: "SPEC's "the answer holds" rule lost its SIGN-OFF §2 exception"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-20-spec-reconcile]
repo: knowledge-repo
severity: Medium
source: p2-20-spec-reconcile review round 2, 2026-12-23 (finding 1)
created: 2026-12-23
---

# p2-20-spec-reconcile.m10-answer-holds-except-sign-off — SPEC's "the answer holds" rule lost its SIGN-OFF §2 exception

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

SPEC.md Core flows says that where a flow and an owner answer differ, the answer holds. It no longer says "except the conflicts in SIGN-OFF.md §2". Answers the owner overruled on 2026-12-23 (04 Q2 by X9, 11 #2 by X1, 11 #5 by X2, 05 Q10 in part by X3) still read "owner" in ANSWERS, so read literally, X9 is reversed.

## Acceptance criteria

- [ ] AC1 — The rule excepts the answers SIGN-OFF.md §2 overruled, or those ANSWERS rows are marked overruled with the X that overrules them; SPEC.md stays within 300 lines.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md` | named in the goal |
| `specs/ANSWERS-F01-F06.md` | named in the goal |
| `specs/ANSWERS-F07-F12.md` | named in the goal |
| `specs/SIGN-OFF.md` | named in the goal |
| `board/done/p2-20-spec-reconcile.md` | round 2 finding 1 |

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

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-20-spec-reconcile` round 2 (finding 1, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
