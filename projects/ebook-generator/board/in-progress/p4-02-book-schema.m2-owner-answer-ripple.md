---
id: p4-02-book-schema.m2-owner-answer-ripple
title: "Book schema: m1's round-1 findings"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/book-schema.md, projects/ebook-generator/architecture/book-schema.json]
depends_on: [p4-02-book-schema.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:34:23+0530
branch: 
created: 2026-12-24
---

# p4-02-book-schema.m2-owner-answer-ripple — Book schema: m1's round-1 findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-02-book-schema.m1-round-1-mediums` passed with 3 Medium and 1 Low (quoted on its done card). Finding 2 turns on what the owner's 'text only' answer covers; the owner is asked at the Phase 4 gate.

## Acceptance criteria

- [ ] AC1 — Findings 1 and 4 of `p4-02-book-schema.m1-round-1-mediums`'s round 1 are closed; finding 3 points to `p4-01-module-map.m3-deletion-hardening` AC4 (`book-model.sameShape`).
- [ ] AC2 — Finding 2: the md lists exactly which counts stay fixed under D-Q2, per the owner's answer on paragraphs, list items, callouts, options and table rows (HANDOFF §Decisions); json:39's emptied part agrees; D-C12 is named beside it.
- [ ] AC3 — §Validation run re-run with the installed validator and replaced; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-02-book-schema.m1-round-1-mediums.md` | the findings |
| `projects/ebook-generator/architecture/book-schema.md` | the doc |
| `projects/ebook-generator/architecture/book-schema.json` | the schema |

## Out of scope

- Spec text changes (card `p2-specs-owner-answers-2026-12-24`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-02-book-schema.m1-round-1-mediums`'s round-1 PASS (3 Medium, 1 Low).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
