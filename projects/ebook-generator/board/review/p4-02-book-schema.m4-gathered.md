---
id: p4-02-book-schema.m4-gathered
title: "Book schema: gathered wording findings"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/architecture/book-schema.md]
depends_on: [p4-02-book-schema.m3-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T20:45:06+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-02-book-schema.m4-gathered — Book schema: gathered wording findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-02-book-schema.m3-gathered` round 1 (quoted on its done card).

## Acceptance criteria

- [x] AC1 — Findings 1-3 of `p4-02-book-schema.m3-gathered`'s round 1 are closed: each Fixed count says what may change it (Rewrite with AI only for sections, steps, cases, pages per D-Q2; chapters, parts, extras' items and case parts never); picture-book parts cite F07 AC8 with their own revisit trigger; blankRows and parts record the alternative they beat.
- [x] AC2 — ≤300 lines; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-02-book-schema.m3-gathered.md` | the findings |
| `projects/ebook-generator/architecture/book-schema.md` | the doc |
| `projects/ebook-generator/specs/features/feature-07-editor.md` | AC8, AC16 |

## Out of scope

- Schema rule changes.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 3 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-02-book-schema.m3-gathered`'s round-1 PASS.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 architect: findings 1-3 closed in book-schema.md (300 lines; json unchanged; INDEX exact): Fixed counts grouped by what may change them; picture-book parts now C20 (F07 AC8); C19 and C20 record the alternatives blankRows and parts beat.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Fixed counts grouped by what may change them (Rewrite with AI per D-Q2/D-Q4; no user edit, rewrite undecided under C19; never in any version per F07 AC8/AC16, F05 AC19/AC12); C19 narrowed with three beaten alternatives; new C20 for picture-book parts under F07 AC8 with its own trigger.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
