---
id: p2-08-feature-07-editor.m6-disclaimer-wording-version
title: "Feature 07: whose disclaimer wording an edited version carries"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-08-feature-07-editor]
repo: knowledge-repo
severity: Medium
source: review of p2-08-feature-07-editor round 2, 2026-12-22 (finding 2, Medium)
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T08:45:04+0530
branch: 
created: 2026-12-22
---

# p2-08-feature-07-editor.m6-disclaimer-wording-version — Feature 07: whose disclaimer wording an edited version carries

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC15 says the new version keeps the disclaimer page "with the admin's wording", which is ambiguous once the admin has changed it (R13): V's wording, or the wording at save time. Example from the review: the admin corrects the medical disclaimer, then a user saves an edit to an older version.

## Acceptance criteria

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) which wording an edited or rewritten version carries; AC15 states it, traced to that answer, and the answer is recorded on this card for `p2-15`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-07-editor.md` | the file to change |
| `specs/SPEC.md` F7 | the flow |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-08`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: filed from `p2-08` round 2 (finding 2). No card waits for it.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
