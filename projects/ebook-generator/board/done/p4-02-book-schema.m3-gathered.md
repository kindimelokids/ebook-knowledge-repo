---
id: p4-02-book-schema.m3-gathered
title: "Book schema: gathered findings"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/book-schema.md, projects/ebook-generator/architecture/book-schema.json]
depends_on: [p4-02-book-schema.m2-owner-answer-ripple]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T20:39:50+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-02-book-schema.m3-gathered — Book schema: gathered findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b): run near the Phase 4 gate. Source: `p4-02-book-schema.m2-owner-answer-ripple` round 1 (quoted on its done card).

## Acceptance criteria

- [x] AC1 — Findings 1-3 of `p4-02-book-schema.m2-owner-answer-ripple`'s round 1 are closed: every count in the schema is in exactly one of Fixed or Free (picture-book parts, blankRows included, citing F07 AC8 or labelled the author's reading); the Choices heading credits m2 for C18-C19; the chapter count cites F07 AC8.
- [x] AC2 — ≤300 lines; §Validation run re-run if the schema changes; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-02-book-schema.m2-owner-answer-ripple.md` | the findings |
| `projects/ebook-generator/architecture/book-schema.md` | the doc |
| `projects/ebook-generator/architecture/book-schema.json` | the schema |
| `projects/ebook-generator/specs/features/feature-07-editor.md` | AC8 |

## Out of scope

- Accepting the schema (the Phase 4 gate does).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (Schema card) on 2026-12-24, 3 items fixed (the count groups, the Choices credit, the chapter-count cite); json unchanged, so no re-run.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 2 Low), reviewer-architecture, 2026-12-24, pinned 6623452
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | book-schema.md:42 | "(changed by Rewrite with AI, F07 AC16)" covers every Fixed count, but AC16 rewrites one chapter in place and F05 AC19/AC12 fix extras' items and a case's seven parts in every version; D-Q2's route covers only sections, steps, cases, pages |
  | 2 | Low | book-schema.md:280-281 | fixing picture-book parts reads F07 AC8, not D-Q4; the revisit trigger fires only on D-Q4 |
  | 3 | Low | book-schema.md:282 | no rejected alternative recorded for blankRows and picture-book parts |
  Every counted array is in exactly one group; citations match HANDOFF word for word; parts-as-chapters and blankRows-as-box sound; heading credits m2; chapters cite F07 AC8; json unchanged; 300 lines, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-02-book-schema.m2-owner-answer-ripple`'s round-1 PASS.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 architect: findings 1-3 closed in book-schema.md (300 lines; json unchanged, INDEX still exact); parts and blankRows labelled the author's reading in C19.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Fixed/Free groups complete (picture-book parts and blankRows fixed under C19, author's reading); chapters cite F07 AC8; Choices heading credits m2; json unchanged.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p4-02-book-schema.m4-gathered`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
