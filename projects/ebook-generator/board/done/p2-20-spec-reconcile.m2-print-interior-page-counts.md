---
id: p2-20-spec-reconcile.m2-print-interior-page-counts
title: "Three criteria count pages of "the print-ready PDF", which now includes the wrap cover"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-20-spec-reconcile]
repo: knowledge-repo
severity: Medium
source: p2-20-spec-reconcile review round 1, 2026-12-23 (finding 5)
created: 2026-12-23
---

# p2-20-spec-reconcile.m2-print-interior-page-counts — Three criteria count pages of "the print-ready PDF", which now includes the wrap cover

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

GLOSSARY.md defines the print-ready PDF as the interior plus the wrap cover. feature-04 AC13, feature-03 AC6 and feature-12 AC20 still require "the print-ready PDF" to have N to N+2 pages, so the wrap cover could be counted and a valid book fail at N+3.

## Acceptance criteria

- [ ] AC1 — Each of the three criteria counts the print interior PDF's pages, as N3 and feature-10 AC13 do, re-traced to feature-08 Q1.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-04-validator.md` | named in the goal |
| `specs/features/feature-03-generation.md` | named in the goal |
| `specs/features/feature-12-languages.md` | named in the goal |
| `specs/GLOSSARY.md` | named in the goal |
| `board/done/p2-20-spec-reconcile.md` | round 1 finding 5 |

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

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-20-spec-reconcile` round 1 (finding 5, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
