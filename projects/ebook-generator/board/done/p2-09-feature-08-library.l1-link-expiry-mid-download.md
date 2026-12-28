---
id: p2-09-feature-08-library.l1-link-expiry-mid-download
title: "Feature 08: a download started before the 15-minute link expiry ends"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-09-feature-08-library]
repo: knowledge-repo
severity: Low
source: review of p2-09-feature-08-library round 1, 2026-12-22 (finding 8, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-09-feature-08-library.l1-link-expiry-mid-download — Feature 08: a download started before the 15-minute link expiry ends

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC9 says a link "downloads the file for 15 minutes", without saying whether a download that starts before the 15 minutes end but finishes after them must complete. A large colour PDF started at minute 14 may be cut off, and tests cannot tell whether that is right.

## Acceptance criteria

- [ ] AC1 — AC9 and AC10 say whether the 15 minutes bound the start of a download or its end, traced to the owner's Q12 answer or a new answer (asked, or "owner-delegated").

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-08-library.md` | the file to change |
| `specs/SPEC.md` F8 | the flow and its sources |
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

- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: filed from `p2-09` round 1 (finding 8). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f08.md. folded into known-issues-f08.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
