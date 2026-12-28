---
id: p2-09-feature-08-library.m3-kdp-ink-for-spine
title: "Feature 08: which KDP colour ink the wrap cover's spine width follows"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-09-feature-08-library]
repo: knowledge-repo
severity: Medium
source: review of p2-09-feature-08-library round 1, 2026-12-22 (finding 6, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-09-feature-08-library.m3-kdp-ink-for-spine — Feature 08: which KDP colour ink the wrap cover's spine width follows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC19 sizes the wrap cover's spine by the chosen printer's rule "in colour on white paper", but KDP offers both standard colour and premium colour (`book-design` C6.1), and whether their spine rules differ is not in research (UNVERIFIED). (The page count the spine uses, the print interior's, was settled in the round-1 fixes.) A builder and a test writer may pick different inks, and a user's KDP setup then gets a cover of the wrong width.

## Acceptance criteria

- [ ] AC1 — Research (or the owner, by spec-interview or "owner-delegated") settles whether KDP's standard and premium colour give different spine widths; if they do, AC19 names the ink, or lets the user pick it, traced to the source or the answer.
- [ ] AC2 — Any SPEC change is recorded on this card for `p2-15`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-08-library.md` | the file to change |
| `specs/SPEC.md` F8; `research/book-design.md` C6.1, C6.7 | the flow and its sources |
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

- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: filed from `p2-09` round 1 (finding 6). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f08.md. folded into known-issues-f08.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
