---
id: p2-05-feature-04-validator
title: "Feature file 04: Validate every version of a book"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7e030123
claimed_at: 2026-12-22T10:37:06+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-05-feature-04-validator — Feature file 04: Validate every version of a book

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [What changed, per criterion](#what-changed-per-criterion)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-04-validator.md` holds the acceptance criteria for flow F4 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F4 in SPEC.md, and every requirement (R-id) and NFR that F4 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.
- [x] AC5 (from `p2-19` review, finding 7, Low) — The feature file settles: "The attempt fails and counts as one of the 3 retries" can read as 3 attempts in all; F3 says up to 3 more (4). Ask the owner if it is a choice. Read the other flows it names (F3, F4) in SPEC.md; record the answer for `p2-15` to carry into SPEC.md.
- [x] AC6 (from `p2-19` review, finding 11, Low) — The feature file settles: The at-level rule writes chapters until 5 score 4+, with no stop and no record of the failure rate. Ask the owner if it is a choice. Record the answer for `p2-15` to carry into SPEC.md.

## What changed, per criterion

File: `specs/features/feature-04-validator.md` (224 lines, opens with an INDEX).

| AC | Change | Checked by |
|---|---|---|
| AC1 | Written from `factory/templates/feature.md`. F4's trigger (AC1–AC5, plus previews AC6–AC7), every step (free checks AC8–AC15, AI judge AC16–AC17), the success state (AC28–AC29) and both failure modes (AC20–AC22; AC24–AC25) are covered; R10, R13, R18, R24, R28, R29, R31, R32, R36, R43, R49 and N3, N5, N6, N7 each have a criterion | Traceability table; grep of the file for each R-id and N-id |
| AC2 | 30 criteria, each Given / when / then; AC20, AC21 and AC22 are error paths | Read of §Acceptance criteria |
| AC3 | Every AC traced (§Traceability). Four open points asked of the owner on 2026-12-22 (Q1–Q4) and recorded as "owner 2026-12-22"; seven one-answer points stated as the author's assumptions A1–A7, not as owner answers. No `TBD` | `grep -n TBD` finds none; §Open questions, §Assumptions |
| AC4 | No library, schema or API named. SPEC.md, TRACEABILITY.md and specs/INDEX.md untouched; the owner answers are listed below for `p2-15` | `git diff --stat` shows only the feature file and this card |
| AC5 | Settled as assumption A1 (one real answer: R32's "up to 3 more" makes 4 attempts in all, each with up to 2 regenerations per part); AC20 states it. Not a choice, so not asked. For `p2-15`: R49 could read "the attempt fails, and the next of the 3 more attempts (R32) starts while one is left" | AC20, A1 |
| AC6 | Asked (Q4); owner chose a stop at 20 per kind per pair, rates recorded, no free readability check for a pair at 20 without 5. AC30 and AC11 | AC30; handoff log below |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F4, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/book-design.md` C5.5 | the research rows F4 cites; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 2 items fixed (AC14's and
      AC26's traces cited `book-design` C7.2 and C5.5 for more than they say).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 added from `p2-19`'s review (finding 7), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC6 added from `p2-19`'s review (finding 11), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: feature file written; 4 questions asked of the owner. **Owner answers for p2-15**
  (all 2026-12-22), to carry into SPEC.md F4 / F2 / glossary and TRACEABILITY.md:
  1. AI judge pass mark: each chapter scores 4 or more out of 5 on accuracy, repetition and topic fit, as on
     simplicity (N6). (feature-04 AC16)
  2. Free preview: it passes the free checks and the AI judge before it is shown (up to 2 regenerations per part);
     in the paid book the previewed contents and chapter 1 are never regenerated, and a repetition with a later
     chapter is fixed in the later chapter; a preview that still fails is not shown and does not count toward the
     3 a month. Touches F2 step 4, R45. (AC6, AC7)
  3. Disclaimer wording: the page carries the admin's wording for each kind (medical, legal, financial) the order's
     topic check or the AI judge found; a ticked book in which neither found one carries all three. Touches C6,
     R13, F11 (wordings per kind). (AC12, AC26)
  4. R43's calibration: at most 20 at-level and 20 harder chapters per reader-level and language pair; each pair's
     counts and rates recorded; a pair at 20 without 5 has no free readability check, and the AI judge alone checks
     its readability. Touches "Left to Phase 4" and R43. (AC30)
  Also for `p2-15` (not owner answers): R49's wording per AC5 above (assumption A1); "part" and "kind" are defined
  in the feature file and could join SPEC's glossary.
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: released to review/ (round 1). AC1-AC4: feature-04-validator.md, 30 Given/when/then ACs traced, 3 error paths; AC5: assumption A1 (4 attempts); AC6: owner answer Q4 -> AC30
