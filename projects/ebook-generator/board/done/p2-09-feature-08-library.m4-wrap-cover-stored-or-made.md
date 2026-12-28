---
id: p2-09-feature-08-library.m4-wrap-cover-stored-or-made
title: "Feature 08: are both printers' wrap covers stored, or made when asked for"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-09-feature-08-library]
repo: knowledge-repo
severity: Medium
source: review of p2-09-feature-08-library round 1, 2026-12-22 (finding 7, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-09-feature-08-library.m4-wrap-cover-stored-or-made — Feature 08: are both printers' wrap covers stored, or made when asked for

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The printer is chosen at download (owner Q14), so each version may have two wrap covers (KDP and IngramSpark). The file says "four files" and does not say whether both covers are made and kept with the version, or one is made when asked for. The feature-03 and feature-08 builders cannot tell which files generation makes, and AC22's "stored file of a format" is ambiguous for the cover.

## Acceptance criteria

- [ ] AC1 — The feature file states, from an owner answer (asked, or "owner-delegated"), what a version's stored files are for the wrap cover, and AC22 says how a cover that cannot be served is made again; traced to that answer.
- [ ] AC2 — The answer is recorded on this card for `p2-15` (R9, F3 step 4).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-08-library.md` | the file to change |
| `specs/SPEC.md` F3, F8; C2 | the flow and its sources |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-09`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f08.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f08.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: filed from `p2-09` round 1 (finding 7). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f08.md. folded into known-issues-f08.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
