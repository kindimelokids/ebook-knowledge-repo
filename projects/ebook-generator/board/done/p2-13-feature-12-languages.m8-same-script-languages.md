---
id: p2-13-feature-12-languages.m8-same-script-languages
title: "Hindi and Marathi in one book: owner decision or stated assumption"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-13-feature-12-languages]
repo: knowledge-repo
severity: Medium
source: review of p2-13-feature-12-languages round 1, 2026-12-22 (finding 8, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-13-feature-12-languages.m8-same-script-languages — Hindi and Marathi in one book: owner decision or stated assumption

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Close round 1 finding 8 of `p2-13-feature-12-languages` in `specs/features/feature-12-languages.md`. The reviewer's row, unedited:

> | 8 | Medium | feature-12-languages.md:183 | "Hindi and Marathi told apart" out of scope is the author's decision, not owner-cited nor marked Assumption | A Marathi order delivered largely in Hindi passes every check |

## Acceptance criteria

- [ ] AC1 — The out-of-scope line on languages that share a script is either decided by the owner (or owner-delegated) and cited so, or replaced by a check that a Marathi book is not delivered in Hindi (and the like).
- [ ] AC2 — `specs/features/feature-12-languages.md` stays ≤300 lines with its INDEX first; any choice goes to the owner (or, while delegation stands, takes the recommended option marked owner-delegated); SPEC.md is not edited (recorded for `p2-15` if it changes SPEC).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-12-languages.md` | the file |
| `specs/SPEC.md` F12, `specs/TRACEABILITY.md` R4, R5 | what it must agree with |
| `board/done/p2-13-feature-12-languages.md` §Handoff log | the owner's answers for this feature |

## Out of scope

- Anything else in `p2-13-feature-12-languages`'s review; each finding has its own card.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f12.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f12.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: filed from `p2-13-feature-12-languages` round 1. No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f12.md. folded into known-issues-f12.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
