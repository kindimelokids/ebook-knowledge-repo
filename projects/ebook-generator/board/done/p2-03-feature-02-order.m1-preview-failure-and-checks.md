---
id: p2-03-feature-02-order.m1-preview-failure-and-checks
title: "Feature 02: what a failed preview is, its retries, and its checks"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-03-feature-02-order]
repo: knowledge-repo
severity: Medium
source: review of p2-03-feature-02-order round 1, 2026-12-23 (finding 3, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p2-03-feature-02-order.m1-preview-failure-and-checks — Feature 02: what a failed preview is, its retries, and its checks

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC21 ends a preview on any failure, but the file never says what a failed preview is, or whether a failed attempt is tried again ("like a rewrite": a rewrite gets up to 3 more attempts within 30 minutes). Out of scope sends "what the validator checks in a preview" to feature-04, but SPEC F4's trigger does not include previews. Example from the review: a first attempt crashing at minute 1, and a preview chapter 1 with an MCQ without an answer.

## Acceptance criteria

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) what makes a preview fail, whether a failed attempt gets more attempts within the 30 minutes, and which checks a preview passes before it is shown; the feature file gets criteria for them, traced to the answers, and its Out of scope line no longer points to feature-04 for it unless feature-04 covers previews.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-02-order.md` | the file to change |
| `specs/SPEC.md` F2 | the flow |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-03`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f02.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f02.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: filed from `p2-03` round 1 (finding 3). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f02.md. folded into known-issues-f02.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
