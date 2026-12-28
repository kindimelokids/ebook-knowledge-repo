---
id: p2-02-feature-01-accounts.m1-preview-at-deletion
title: "Feature 01: a free preview running when deletion is confirmed"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-02-feature-01-accounts]
repo: knowledge-repo
severity: Medium
source: review of p2-02-feature-01-accounts round 1, 2026-12-23 (finding 4, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p2-02-feature-01-accounts.m1-preview-at-deletion — Feature 01: a free preview running when deletion is confirmed

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC24 stops a free preview still being made at confirmation and calls it an assumption; letting it finish is a real alternative (AC25 lets the user watch running work, AC27 lets them cancel), and whether a stopped preview counts toward R45's 3 a month is unstated.

## Acceptance criteria

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if delegated) whether a running free preview is stopped or finishes at deletion confirmation, and whether a stopped one counts toward R45; AC24 follows, traced to that answer.
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-01-accounts.md` | the file to change |
| `specs/SPEC.md` F1 | the flow and its sources |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-02-feature-01-accounts`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f01.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f01.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-44c3ef05: filed from `p2-02-feature-01-accounts` round 1 (finding 4). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f01.md. folded into known-issues-f01.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
