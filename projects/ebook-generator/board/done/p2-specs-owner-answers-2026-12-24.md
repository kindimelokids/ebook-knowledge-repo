---
id: p2-specs-owner-answers-2026-12-24
title: "Specs: carry the owner's 2026-12-24 editor answers into the feature files"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: [projects/ebook-generator/specs/features/feature-05-book-types.md, projects/ebook-generator/specs/features/feature-07-editor.md]
depends_on: [p4-02-book-schema.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:17:18+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p2-specs-owner-answers-2026-12-24 — Specs: carry the owner's 2026-12-24 editor answers into the feature files

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The owner answered four editor questions on 2026-12-24 (HANDOFF §Decisions): captions editable; text only; the course chapter intro kept; back cover 1-4 paragraphs. The book schema encodes them; two feature files still say otherwise.

## Acceptance criteria

- [x] AC1 — feature-05 AC6 allows a back-cover description of 1-4 paragraphs as written by the user (3 or 4 as generated), and the course type's chapter intro is listed where feature-05 lists what a course chapter contains; traceability rows cite 'owner 2026-12-24'.
- [x] AC2 — feature-07 states captions are editable text (AC7) and that a user's edit changes text only, never the number of parts, with shape changes through Rewrite with AI; traceability rows cite 'owner 2026-12-24'.
- [x] AC3 — No other acceptance criterion changes meaning; INDEX counts exact; no TBD.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions, the 2026-12-24 editor row |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` | AC6, course contents |
| `projects/ebook-generator/specs/features/feature-07-editor.md` | AC7 and the editing criteria |
| `projects/ebook-generator/architecture/book-schema.md` | D-Q1..D-Q3, D-C12 |

## Out of scope

- The paragraph-count question (asked at the Phase 4 gate).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-24, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 1 Low), reviewer-spec, 2026-12-24, pinned 36f175f
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | feature-07-editor.md:69-71 (AC8) vs :65-66 (AC7), :30-32 | "A user's edit changes text only" contradicts image swaps and keep-original uploads (AC7, AC23); the owner's answer was "adds or removes no section, step, case or page" |
  | 2 | Low | feature-05-book-types.md:211 (Q1 row) | Q1's course-chapter list omits the intro (the 2026-12-22 answer; defensible) |
  Owner answers faithful and traced; the open count question untouched; no other criterion changed; INDEX counts exact; no TBD.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-02-book-schema.m1-round-1-mediums`'s round-1 review notes.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 spec-writer: feature-05 AC6, AC10, D1 and feature-07 AC7, AC8 carry the owner's four answers; traceability rows cite owner 2026-12-24; specs/INDEX line counts updated (285, 295).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a spec-writer agent, for review. feature-05 285 lines (AC6, AC10, D1, traceability); feature-07 295 (AC7, AC8, traceability); specs/INDEX.md counts updated. The paragraph-count question is left open for the Phase 4 gate.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p2-specs-owner-answers-2026-12-24.m1-round-1-findings`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
