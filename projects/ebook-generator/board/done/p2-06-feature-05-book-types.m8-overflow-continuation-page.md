---
id: p2-06-feature-05-book-types.m8-overflow-continuation-page
title: "Feature 05: a saved overflow's continuation page vs AC12, AC15, AC21"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-06-feature-05-book-types]
repo: knowledge-repo
severity: Medium
source: review of p2-06-feature-05-book-types round 2, 2026-12-23 (finding 1, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p2-06-feature-05-book-types.m8-overflow-continuation-page — Feature 05: a saved overflow's continuation page vs AC12, AC15, AC21

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC30/D3 let a user's edit saved past its warning run a case over two pages or continue a picture-book page onto the next page, but the preamble applies AC12 (one page per case), AC15 (a picture on every content page) and AC21 (every required place filled) to every version, the user's edits included; whether a continuation page needs a picture is unstated.

## Acceptance criteria

- [ ] AC1 — feature-05 states which criteria a continuation page made by AC30 is exempt from, and whether it is a content page needing a picture (a free text edit cannot make an AI image). Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-05-book-types.md` | the file to change |
| `specs/SPEC.md` F5 | the flow and its sources |
| `specs/TRACEABILITY.md` | the requirements |
| `specs/features/feature-07-editor.md` AC13` | the other side of the finding |

## Out of scope

- Anything else in `p2-06-feature-05-book-types`'s reviews; each finding has its own card. SPEC.md and other feature files themselves (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f05.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f05.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: filed from `p2-06-feature-05-book-types` round 2 (finding 1). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f05.md. folded into known-issues-f05.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
