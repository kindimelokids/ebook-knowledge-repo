---
id: p2-15-spec-index.m5-x11-one-chapter-only
title: "p2-15: X11 describes feature-04's rule as covering every fix"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-15-spec-index]
repo: knowledge-repo
severity: Low
source: p2-15-spec-index review round 2, 2026-12-23 (finding 2)
created: 2026-12-23
---

# p2-15-spec-index.m5-x11-one-chapter-only — p2-15: X11 describes feature-04's rule as covering every fix

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

X11 says feature-04 makes a template difference on a page the fix did not touch a warning. That holds only for a one-chapter fix (AC3 through AC2, D4); a whole-book fix is validated as AC1, where every page decides. Option (a) would extend D4 to whole-book fixes, and X11 should say so.

## Acceptance criteria

- [ ] AC1 — X11 states the one-chapter / whole-book difference, and what option (a) changes for a whole-book fix.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SIGN-OFF.md` | named in the goal |
| `specs/features/feature-04-validator.md` | named in the goal |
| `board/done/p2-15-spec-index.md` | round 2 finding 2 |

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

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-15-spec-index` round 2 (finding 2, Low).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
