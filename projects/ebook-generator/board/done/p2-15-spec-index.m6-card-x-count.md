---
id: p2-15-spec-index.m6-card-x-count
title: "p2-15: the card's record says X1–X8"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-15-spec-index]
repo: knowledge-repo
severity: Low
source: p2-15-spec-index review round 2, 2026-12-23 (finding 3)
created: 2026-12-23
---

# p2-15-spec-index.m6-card-x-count — p2-15: the card's record says X1–X8

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The card's "What changed" row for AC2 still says SIGN-OFF.md §2 has X1–X8; it has X1–X11 since round 1's fixes.

## Acceptance criteria

- [ ] AC1 — The card's record is corrected, dated, with what it said before.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `board/done/p2-15-spec-index.md` | named in the goal |
| `board/done/p2-15-spec-index.md` | round 2 finding 3 |

## Out of scope

- Every other finding of `p2-15`'s reviews. Behaviour in SPEC.md and feature-file criteria (that is `p2-20`).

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

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-15-spec-index` round 2 (finding 3, Low).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
