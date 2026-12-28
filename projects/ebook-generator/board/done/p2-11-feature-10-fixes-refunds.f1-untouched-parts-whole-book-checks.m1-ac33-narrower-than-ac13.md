---
id: p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m1-ac33-narrower-than-ac13
title: "AC33's \"passes or fails on chapter 5\" is narrower than AC13 in the book's window"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks]
repo: knowledge-repo
severity: Medium
source: review of p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks round 1, 2026-12-22 (finding 1, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m1-ac33-narrower-than-ac13 — AC33's "passes or fails on chapter 5" is narrower than AC13 in the book's window

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC33 of `specs/features/feature-10-fixes-refunds.md` says a fix naming chapter 5 "passes or fails on chapter 5 and the checks of the whole book". In the book's window the fix may change every part but text the user edited (AC1, AC11), so under AC13 other unedited chapters also decide. AC33's sentence holds only for a rewrite-window fix. Example: a book-window fix names chapter 5; the AI judge scores unchanged, unedited chapter 4 at 3.

## Acceptance criteria

- [ ] AC1 — AC33's closing sentence agrees with AC13 for both a book-window fix and a rewrite-window fix: what decides is the parts the fix may change and the whole-book checks; the chapter 4 example has one stated outcome.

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
