---
id: p2-11-feature-10-fixes-refunds.m2-rewrite-after-refund
title: "Rewrites made after a book refund, or after a rewrite's credits came back, and their fix windows"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-11-feature-10-fixes-refunds]
repo: knowledge-repo
severity: Medium
source: review of p2-11-feature-10-fixes-refunds round 1, 2026-12-22 (finding 4, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-11-feature-10-fixes-refunds.m2-rewrite-after-refund — Rewrites made after a book refund, or after a rewrite's credits came back, and their fix windows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC24 of `specs/features/feature-10-fixes-refunds.md` refuses any fix of a refunded book "in its window or a rewrite's"; AC28 refuses a fix of a part whose rewrite credits came back. As written, both also refuse windows opened by paid rewrites made after the refund. The owner's answers O11 and O12 were about windows already open at the refund; R41 gives every rewrite its own 7-day window. Example: book refunded on day 3, chapter 4 rewritten (paid) on day 10, a fix asked on day 11 is refused.

## Acceptance criteria

- [ ] AC1 — The owner chooses (spec-interview) whether a rewrite paid for after a book refund (or after its part's rewrite credits came back) opens its own fix window; AC24 and AC28 of the feature file say so, traced to the answer with its date.
- [ ] AC2 — The answer is recorded on this card for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-10-fixes-refunds.md` | the file to change |
| `specs/SPEC.md` F7, F10 | the flows |
| `specs/TRACEABILITY.md` R41, R50 | the requirements |

## Out of scope

- Anything else in `p2-11`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f10.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f10.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: filed from `p2-11` round 1. No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f10.md. folded into known-issues-f10.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
