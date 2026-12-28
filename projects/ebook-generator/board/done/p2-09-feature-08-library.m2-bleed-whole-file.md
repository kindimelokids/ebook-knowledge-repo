---
id: p2-09-feature-08-library.m2-bleed-whole-file
title: "Feature 08: bleed per page or for the whole print file, and margins on full-bleed art"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-09-feature-08-library]
repo: knowledge-repo
severity: Medium
source: review of p2-09-feature-08-library round 1, 2026-12-22 (finding 5, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-22
---

# p2-09-feature-08-library.m2-bleed-whole-file — Feature 08: bleed per page or for the whole print file, and margins on full-bleed art

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC18 gives bleed "where art reaches the page edge", page by page, and margins of 0.5 in "on every side". KDP sets up the whole file with bleed when any page has art to the edge (`book-design` C6.3, not on research/INDEX.md's citable list: check its status first), and the text does not say whether the margin applies to art at the edge. A test writer either accepts mixed page sizes, which KDP refuses, or fails every full-bleed picture-book page on the margin.

## Acceptance criteria

- [ ] AC1 — AC18 says whether bleed applies to every page once any page has art to the edge, and that margins apply to text and not to edge-to-edge art; each traced to a citable research claim or an owner answer (asked, or "owner-delegated").
- [ ] AC2 — Any SPEC change is recorded on this card for `p2-15`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-08-library.md` | the file to change |
| `specs/SPEC.md` F5, F8; `research/book-design.md` C6.2, C6.3, C6.5; `research/INDEX.md` | the flow and its sources |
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

- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: filed from `p2-09` round 1 (finding 5). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f08.md. folded into known-issues-f08.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
