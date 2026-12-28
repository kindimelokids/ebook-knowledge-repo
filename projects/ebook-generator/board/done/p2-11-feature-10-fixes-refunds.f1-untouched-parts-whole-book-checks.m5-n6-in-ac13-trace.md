---
id: p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m5-n6-in-ac13-trace
title: "Feature-10's trace of AC13 lists N6 among whole-book checks"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks]
repo: knowledge-repo
severity: Low
source: review of p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks round 1, 2026-12-22 (finding 5, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m5-n6-in-ac13-trace — Feature-10's trace of AC13 lists N6 among whole-book checks

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The Traceability row for AC13 in `specs/features/feature-10-fixes-refunds.md` lists N6 among the NFRs whose "whole-book checks hold for 100% of versions". N6 is the AI judge's per-chapter score, which AC13 deliberately does not apply to parts the fix may not change.

## Acceptance criteria

- [ ] AC1 — AC13's trace separates N3, N5, N7 (whole-book) from N6 (per chapter, only on parts the fix may change).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-10-fixes-refunds.md` | the file to change |
| `specs/SPEC.md` F7, F10 | the flows |
| `specs/TRACEABILITY.md` R41, R50 | the requirements |

## Out of scope

- Anything else in `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f10.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f10.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: filed from `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks` round 1. No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f10.md. folded into known-issues-f10.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
