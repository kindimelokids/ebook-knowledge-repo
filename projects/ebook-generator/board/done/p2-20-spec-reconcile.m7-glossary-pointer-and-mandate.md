---
id: p2-20-spec-reconcile.m7-glossary-pointer-and-mandate
title: "SPEC's glossary pointer overclaims; the Mandate row is shortened"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-20-spec-reconcile]
repo: knowledge-repo
severity: Low
source: p2-20-spec-reconcile review round 1, 2026-12-23 (finding 11)
created: 2026-12-23
---

# p2-20-spec-reconcile.m7-glossary-pointer-and-mandate — SPEC's glossary pointer overclaims; the Mandate row is shortened

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

SPEC.md's Glossary section says a term used by one feature file only is also defined in GLOSSARY.md; Window, Style guide and Fixed-size place are not. GLOSSARY's Mandate row drops feature-09's "any other registered for it lives only until its payment ends".

## Acceptance criteria

- [ ] AC1 — The pointer says what GLOSSARY.md holds, and the Mandate row matches feature-09's definition.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md` | named in the goal |
| `specs/GLOSSARY.md` | named in the goal |
| `specs/features/feature-09-payments.md` | named in the goal |
| `board/done/p2-20-spec-reconcile.md` | round 1 finding 11 |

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

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-20-spec-reconcile` round 1 (finding 11, Low).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
