---
id: p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m3-characters-check-in-a-fix
title: "Feature-10 AC13 does not place the characters check; note 1 for p2-15 incomplete"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks]
repo: knowledge-repo
severity: Low
source: review of p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks round 1, 2026-12-22 (finding 3, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m3-characters-check-in-a-fix — Feature-10 AC13 does not place the characters check; note 1 for p2-15 incomplete

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Feature-10 AC13 names pages, template and disclaimer as the checks that decide a fix and never places feature-04's page and file checks AC13-AC15, the characters check (F12) among them. Note 1 on `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks` proposes aligning feature-04 AC3 with feature-04 AC2, which lets those checks decide; the two do not fully agree. Example: a broken character on an untouched page has no stated outcome in feature-10 (nearly unreachable, feature-04 A9).

## Acceptance criteria

- [ ] AC1 — Feature-10 AC13 places the characters check (and every page and file check of feature-04 AC13-AC15) with one outcome, and the note for `p2-15` about feature-04 AC3 matches it.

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
