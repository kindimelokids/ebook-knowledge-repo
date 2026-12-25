---
id: p4-02-book-schema.m5-gathered
title: "Book schema: three Low wording findings"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/book-schema.md, projects/ebook-generator/architecture/book-schema-notes.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-02-book-schema.m4-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:02:21+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-02-book-schema.m5-gathered — Book schema: three Low wording findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b); all Low, gates nothing. Source: `p4-02-book-schema.m4-gathered` round 1 (quoted on its done card).

## Acceptance criteria

- [x] AC1 — Findings 1-3 of `p4-02-book-schema.m4-gathered`'s round 1 are closed: 'extras' item counts' vs worksheet items named distinctly; C20 labelled the author's reading with a trigger that also fires if Rewrite with AI may change the part count; the D-Q4 line says 'Read wider by the author: C19'.
- [x] AC2 — ≤300 lines; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-02-book-schema.m4-gathered.md` | the findings |
| `projects/ebook-generator/architecture/book-schema.md` | the doc |

## Out of scope

- Schema rule changes.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-25, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned 24a96df
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | book-schema.md:44-45 | the two terms point one way only: :47 says "not the worksheet's own items above", but :44 does not say worksheet items are not the extras' item counts |
  Findings 1-3 closed (C20 the author's reading with the wider trigger; D-Q4 reads "Read wider by the author: C19"); no owner answer invented; moved section identical bar one trailing blank line; the one link resolves; both INDEXes match; architecture/INDEX.md counts exact (274, 273, 133, 228, 1404, 83); JSON parses and the validation command reproduces its output.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-02-book-schema.m4-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 architect: AC1 findings 1-3 closed in book-schema.md; AC2 Validation run moved unchanged to book-schema-notes.md (83 lines), book-schema.md 228 lines, architecture/INDEX.md counts exact; book-schema.json unchanged.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: the split added book-schema-notes.md and touched architecture/INDEX.md (rows 4 and 6), which p4-01.m7 also holds; modules widened after the fact, and the INDEX merge is checked by hand when m7 ships.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. extras' item counts vs worksheet items named; C20 the author's reading with a wider trigger; D-Q4 'Read wider by the author: C19'; Validation run moved unchanged to book-schema-notes.md (83); book-schema.md 228.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; the Low filed as `p4-02-book-schema.m6-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
