---
id: p4-02-book-schema.m2-owner-answer-ripple
title: "Book schema: m1's round-1 findings"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/book-schema.md, projects/ebook-generator/architecture/book-schema.json]
depends_on: [p4-02-book-schema.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:34:23+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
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

- [x] AC1 — Findings 1 and 4 of `p4-02-book-schema.m1-round-1-mediums`'s round 1 are closed; finding 3 points to `p4-01-module-map.m3-deletion-hardening` AC4 (`book-model.sameShape`).
- [x] AC2 — Finding 2: the md lists exactly which counts stay fixed under D-Q2, per the owner's answer on paragraphs, list items, callouts, options and table rows (HANDOFF §Decisions); json:39's emptied part agrees; D-C12 is named beside it.
- [x] AC3 — §Validation run re-run with the installed validator and replaced; INDEX exact.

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

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (Schema card) on 2026-12-24, 0 items fixed (3 of 3 held: every field typed and required explicit, checked by script; samples validated by the run; versioning stated).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 2 Low), reviewer-architecture, 2026-12-24, pinned e19d832
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | book-schema.md:42-46 | the fixed/free list leaves picture-book parts and WorksheetItem.blankRows in neither group; sameShape built from it would accept regrouping parts or changing blank rows (F07 AC8) |
  | 2 | Low | book-schema.md:245 | the Choices heading still credits only p4-02 and m1; C18, C19 are m2's |
  | 3 | Low | book-schema.md:43 | "chapters (F05 AC1)": the fixed chapter count is F07 AC8 |
  AC1 holds (ExtrasMatchOrder json:377; CourseIntrosFrom11 json:24, :918-934; sameShape pointer); AC2 holds (D-Q4 matches the owner, C19 labelled, json agrees); AC3 output byte-identical, 6/20/4; three own books fail on CourseIntrosFrom11 alone, three pass; md 300, json 1404, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-02-book-schema.m1-round-1-mediums`'s round-1 PASS (3 Medium, 1 Low).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): AC1 and AC3 done; AC2 held for the owner's answer (md 'Not editable' paragraph now lists only settled counts and the open question; json:39 untouched). F1: Extras description names ExtrasMatchOrder. F3: cross-version shape rule pointed to book-model.sameShape (p4-01…m3 AC4). F4: CourseIntrosFrom11 requires every course chapter's intro from schema 1.1 (C18). venv jsonschema 4.26.0: 6 samples valid, 20 broken fail, 4 legal pass; output re-run identical. json 1404 lines (schema 1-936), md 300; INDEX rows updated.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): AC2 done on the owner's D-Q4 'Free text, fixed boxes' (2026-12-24): md lists the fixed counts (chapters; sections, steps, cases, pages D-Q2; extras, case parts F05; callouts, MCQ options, table rows D-Q4; worksheet items and options, table columns, case table blocks C19 = author's reading) and the free ones (paragraphs, bullets D-Q4; back cover 1-4 D-C12; case paragraph and list blocks C19); open line removed; json:39, Lines, Block, callouts descriptions agree. Descriptions only, validation re-run identical (6 valid, 20 fail, 4 pass). md 300, json 1404, INDEX exact. Pre-flight ticked. Follow-on for p4-01: book-model.sameShape must compare only the fixed counts (paragraphs, bullets, case paragraph/list blocks free).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. D-Q4 (owner, free text, fixed boxes) and C19 (author's reading) list fixed and free counts; json descriptions agree; CourseIntrosFrom11 (C18) with a new broken book; validation 6/20/4 unchanged.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. D-Q4 (owner, free text, fixed boxes) and C19 (author's reading) list fixed and free counts; json descriptions agree; CourseIntrosFrom11 (C18) with a new broken book; validation 6/20/4 unchanged.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: PASS; findings 1-3 filed as `p4-02-book-schema.m3-gathered`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
