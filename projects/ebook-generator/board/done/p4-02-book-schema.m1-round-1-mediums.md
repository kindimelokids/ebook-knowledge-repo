---
id: p4-02-book-schema.m1-round-1-mediums
title: "Book schema: the round-1 Mediums and Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/book-schema.json, projects/ebook-generator/architecture/book-schema.md]
depends_on: [p4-02-book-schema]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:53:47+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-02-book-schema.m1-round-1-mediums — Book schema: the round-1 Mediums and Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-02-book-schema` round 1 had 6 Medium and 2 Low findings (quoted on its done card). Rule 6 makes each a card. Finding 2 waits on the owner's answer to the schema's Q2.

## Acceptance criteria

- [x] AC1 — Findings 2, 3, 4, 6, 7, 8 and 9 of `p4-02-book-schema`'s round 1 are closed in the schema and its doc, each shown by a broken or legal book run through the installed validator (`scratchpad/venv-js`).
- [x] AC2 — The §Validation run is re-run and its output replaced; architecture/INDEX.md counts exact.
- [x] AC3 — Round-2 Medium of `p4-02-book-schema` (quoted on its done card): the three profile-to-disclaimerPage rules are enforced in the schema or listed in §What the schema does not check, each shown by a book the validator rejects or the list names.
- [x] AC4 — book-schema.md no longer calls the cross-version rules a module-map gap (its lines ~150-153, 167): the module map (after p4-01…m1) gives them to `library.addVersion`; point there.
- [x] AC5 — The owner's answers of 2026-12-24 (HANDOFF §Decisions) are in the schema and doc: captions editable (Q1); text-only editing, so every part count is fixed at the ordered shape and the editor refuses adding or removing parts (Q2); a per-chapter intro field for the course type as schema 1.1 (Q3); the back-cover description 1-4 paragraphs (C12, owner-confirmed). Q1-Q3 move from questions to decisions, credited to the owner.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-02-book-schema.md` | the findings |

## Out of scope

- Cross-version rules (on p4-01…m1).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 3 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned b3372d3
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | book-schema.json:376 vs md:122-125 | Extras description still gives the presence check to book-model.validate; ExtrasMatchOrder now enforces it |
  | 2 | Medium | md:42-44 vs json:39, md:292 | whether "the number of anything" (D-Q2) covers paragraphs, Lines items and callouts is unclear; json:39's emptied part changes a count; D-C12's 1-4 not named beside it |
  | 3 | Medium | md:131; card handoff line 4 | the D-Q2 cross-version rule is on no board card at the pin (now p4-01-module-map.m3 AC4, in review) |
  | 4 | Low | json:502-505; md:290-291 | nothing names who ensures a generated 1.1 course chapter has its intro |
  Validation run re-run word for word (6 valid, 19 fail, 4 pass); 49 own cases as expected; 1.0 samples valid under 1.1; owner answers encoded and credited; feature-05 AC6 and feature-07 AC7 still to update to the owner's answers; INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-02-book-schema`'s round-1 FAIL (its Mediums and Lows).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): AC1-AC5 done. Schema 1.1: Text refuses every line break (not/pattern); ExtrasMatchOrder and DisclaimerMatchesOrder (round-2 Medium) and MCQ-answer and one-wording-per-kind rules in the schema; course chapter intro (owner Q3); caption editable, text-only editing, back cover 1-4 recorded as owner decisions D-Q1..D-Q3, D-C12; versioning promise corrected; preview deferred (C17); C10 alternatives; cross-version rules pointed to library.addVersion. Validation run re-run with jsonschema 4.26.0: 6 samples valid, 19 broken books fail, 4 legal books pass. book-schema.json 1385 lines (schema 1-917), book-schema.md 299 lines; architecture/INDEX.md rows updated. Pre-flight against reviewer-architecture Schema card: 0 open.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: follow-on for the module map (next p4-01 m-card): rule 6 gains 'a user's own edit keeps the same set of parts as its madeFrom version' (owner D-Q2).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. schema 1.1; venv jsonschema 4.26.0 run: 6 samples valid, 19 broken fail, 4 legal pass; output pasted and re-run identical; json 1385 lines, md 299
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p4-02-book-schema.m2-owner-answer-ripple`; spec updates as `p2-specs-owner-answers-2026-12-24`; the paragraph-count question joins the Phase 4 gate list.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
