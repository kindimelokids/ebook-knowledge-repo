---
id: p2-13-feature-12-languages.m13-ac22a-trace
title: "AC22a's trace credits F2 and R16 with a rule they do not state"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-13-feature-12-languages]
repo: knowledge-repo
severity: Low
source: review of p2-13-feature-12-languages round 2, 2026-12-22 (finding 4, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-13-feature-12-languages.m13-ac22a-trace — AC22a's trace credits F2 and R16 with a rule they do not state

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Close round 2 finding 4 of `p2-13-feature-12-languages` in `specs/features/feature-12-languages.md`. The reviewer's row, unedited:

> | 4 | Low | feature-12-languages.md:246 | AC22a's trace cites "F2 (a topic not refused before payment is not refused after it, R16)", but neither F2 nor R16 states that rule | p2-15 copying the trace credits R16 with a rule it does not contain |

## Acceptance criteria

- [ ] AC1 — AC22a's traceability row cites only what F2 and R16 say (refused topics are refused before any charge), or marks the rest as the author's reasoning.
- [ ] AC2 — `specs/features/feature-12-languages.md` stays ≤300 lines with its INDEX first; any choice goes to the owner (or, while delegation stands, takes the recommended option marked owner-delegated); SPEC.md is not edited (recorded for `p2-15` if it changes SPEC).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-12-languages.md` | the file |
| `specs/SPEC.md` F2, F4, F12, `specs/TRACEABILITY.md` R4, R16, R28 | what it must agree with |
| `board/done/p2-13-feature-12-languages.md` §Handoff log | the owner's answers for this feature |

## Out of scope

- Anything else in `p2-13-feature-12-languages`'s reviews; each finding has its own card.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f12.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f12.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: filed from `p2-13-feature-12-languages` round 2. No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f12.md. folded into known-issues-f12.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
