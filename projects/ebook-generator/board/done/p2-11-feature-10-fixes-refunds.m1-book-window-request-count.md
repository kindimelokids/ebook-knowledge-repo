---
id: p2-11-feature-10-fixes-refunds.m1-book-window-request-count
title: "A fix request in the book's 7 days: which windows it counts against"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-11-feature-10-fixes-refunds]
repo: knowledge-repo
severity: Medium
source: review of p2-11-feature-10-fixes-refunds round 1, 2026-12-22 (finding 3, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-11-feature-10-fixes-refunds.m1-book-window-request-count — A fix request in the book's 7 days: which windows it counts against

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Assumption A4 of `specs/features/feature-10-fixes-refunds.md` says a fix request made inside the book's window counts against the book's window only, even when it names a part whose own rewrite window is open. That is a policy choice with another reasonable reading (it counts in both windows), so it is the owner's to make. Example from the review: chapter 2 rewritten on day 5, 3 requests used on it on day 6; on day 8 A4 gives 3 more, the other reading none.

## Acceptance criteria

- [ ] AC1 — The owner chooses (spec-interview) whether such a request counts against the book's window only or against every window it names; the feature file's A4 becomes that answer with its date, and AC8 and the Traceability table follow it.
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
