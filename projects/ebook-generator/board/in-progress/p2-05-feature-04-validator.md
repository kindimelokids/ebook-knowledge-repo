---
id: p2-05-feature-04-validator
title: "Feature file 04: Validate every version of a book"
phase: 2
agent: spec-writer
status: in-progress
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
- Round 1:

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-04-validator.md:39-43 (AC2, AC3) with :91-98 (AC18, AC20) and :44-46 (AC4) | AC2 runs the free checks on the whole version but lets only the rewritten part be regenerated. No criterion says what happens when a part that was not rewritten fails. Under AC18 and AC20 that part "still fails", so the attempt fails. AC3 inherits the same gap for a one-chapter fix. | A user saves chapter 3 despite a warning (AC4, R28), then rewrites chapter 5 with AI: the whole-version free checks fail on chapter 3, AC2 forbids regenerating it, all 4 attempts fail and the credits come back. The user can never rewrite another chapter, and a one-chapter fix fails the same way. |
| 2 | High | projects/ebook-generator/specs/features/feature-04-validator.md:68-70 (AC12), :145 (A5) | AC12 checks the disclaimer page against the wording "in force when the order, rewrite or fix was placed". A5 calls this a one-answer assumption resting on F11, but F11 says only that a change applies to orders placed after it; taking the wording from a later rewrite or fix goes beyond F11. A choice, not asked. A5 also leaves out a user's own edit. | The admin changes the medical wording on day 3; a book ordered on day 1 is rewritten on day 4: AC12 requires the new wording, AC2 forbids changing the page, every attempt fails. If the implementer swaps the wording in, an old order receives the change. A plain edit after the change shows a false warning. |
| 3 | High | projects/ebook-generator/specs/features/feature-04-validator.md:53-54 (AC7) vs :91-93 (AC18), :96-98 (AC20) | AC7 says the previewed contents page and chapter 1 are never regenerated in the paid book, but AC1 and AC16 still have the AI judge score every chapter and AC18 regenerates any part that fails. Nothing says whether previewed parts are judged again, or what happens when they fail. | Chapter 1 passed in the preview; in the paid book the judge scores it 3 for accuracy. AC18 says regenerate it, AC7 says never; following AC20, a paid book whose preview passed is refunded. |
| 4 | Medium | projects/ebook-generator/specs/features/feature-04-validator.md:63-64 (AC10) | "Exactly one answer marked correct" traces to no source. | An MCQ with two correct options fails the version on a rule nobody decided. |
| 5 | Medium | projects/ebook-generator/specs/features/feature-04-validator.md:114-116 (AC26), :86-87 (AC17) | AC26's "kinds the AI judge found" does not say which run of the judge counts; in a rewrite the judge sees only the rewritten part. | A rewritten chapter is found financial in a book whose page exists: one test-writer adds the financial wording, another keeps the page. |
| 6 | Medium | projects/ebook-generator/specs/features/feature-04-validator.md:32-33, :56-79 | An image is a part and F6 sends an unmade image to F4, but no check fails a missing or unmade image. | Chapter 4's image cannot be made; the version passes every criterion and is delivered without it. |
| 7 | Low | projects/ebook-generator/specs/features/feature-04-validator.md:49-50 (AC6) | "The free checks that apply to those parts" does not say which. | The test-writer cannot tell whether counts, sections or page count apply to a preview. |

Notes: Reviewed the card's AC1-AC6, the reviewer-spec checklist, and the feature file (225 lines, INDEX present, no TBD, no
library, schema or API named, three error paths) against SPEC F2-F12, N2-N7, C2/C6, the glossary, TRACEABILITY R10-R50,
KICKOFF §3/§6, HANDOFF decisions, and book-design C5.5, C7.2 with their verdicts. Q1-Q4 match the owner answers on the card;
could not verify that Q2's and Q3's extra detail was part of the options the owner chose. AC5 (A1: 4 attempts) accepted as
one real answer. Differences from SPEC recorded for p2-15 are not counted as contradictions.
```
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
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: released to in-progress/. round 1 FAIL: fixing findings 1-3
