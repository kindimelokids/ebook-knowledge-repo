---
id: p4-02-book-schema.m6-gathered
title: "Book schema: two-way pointer between item counts and worksheet items"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/book-schema.md]
depends_on: [p4-02-book-schema.m5-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:15:41+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-02-book-schema.m6-gathered — Book schema: two-way pointer between item counts and worksheet items

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-02-book-schema.m5-gathered` round 1 (quoted on its done card). One Low; gates nothing; run with the other gathered cards before p4-12.

## Acceptance criteria

- [x] AC1 — Finding 1 of `p4-02-book-schema.m5-gathered`'s round 1 is closed: the C19 bullet (book-schema.md:44) says worksheet items are not the extras' item counts and points at them, as :47 points back.
- [x] AC2 — ≤300 lines; INDEX exact; architecture/INDEX.md's count for book-schema.md exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-02-book-schema.m5-gathered.md` | the finding |
| `projects/ebook-generator/architecture/book-schema.md` | C19 |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-25, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 0 Low), reviewer-architecture, 2026-12-25, pinned 869ff51
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | none | - | - | no finding |
  One-hunk change checked against the finding; INDEX exact; no fact lost.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-02-book-schema.m5-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 architect: C19 bullet (book-schema.md:44) now says worksheet items are not the extras' item counts, fixed below; :47 already points back. Still 228 lines; INDEX counts unchanged.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. C19 bullet now points at the extras' item counts; 228 lines, INDEX unchanged.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS, no findings.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
