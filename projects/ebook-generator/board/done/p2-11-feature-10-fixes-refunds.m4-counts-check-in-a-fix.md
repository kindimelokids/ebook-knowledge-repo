---
id: p2-11-feature-10-fixes-refunds.m4-counts-check-in-a-fix
title: "F4's \"counts\" check is in neither of a fix's check lists"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-11-feature-10-fixes-refunds]
repo: knowledge-repo
severity: Medium
source: review of p2-11-feature-10-fixes-refunds round 2, 2026-12-22 (finding 2, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-11-feature-10-fixes-refunds.m4-counts-check-in-a-fix — F4's "counts" check is in neither of a fix's check lists

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC13 of `specs/features/feature-10-fixes-refunds.md` lists the checks a fix's version gets: whole-book checks on
the whole version, content checks on the parts the fix changed. F4's free check "counts" (SPEC.md F4) is in
neither list, so an untouched, user-edited part that fails a count check during a fix of another part has no
expected outcome. It may be settled by the fix card `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks`
(its AC2); if so, close this card with that evidence.

## Acceptance criteria

- [ ] AC1 — AC13 places the "counts" check on the whole version or on the changed parts, and says what an
  untouched part's failure of it does, traced to SPEC F4/F7 or an owner answer with its date.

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

- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: filed from `p2-11` round 2. No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f10.md. folded into known-issues-f10.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
