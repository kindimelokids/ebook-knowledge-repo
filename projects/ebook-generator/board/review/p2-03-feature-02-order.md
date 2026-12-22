---
id: p2-03-feature-02-order
title: "Feature file 02: Order a book, with its price shown first"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-81d7f14d
claimed_at: 2026-12-22T10:36:34+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-03-feature-02-order — Feature file 02: Order a book, with its price shown first

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [What changed, per criterion](#what-changed-per-criterion)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-02-order.md` holds the acceptance criteria for flow F2 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F2 in SPEC.md, and every requirement (R-id) and NFR that F2 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.
- [x] AC5 (from `p2-19` review, finding 3, Medium) — The feature file settles: The paid book "keeps the preview" with no precedence over F4 regenerating a failing part or F5 fitting N to N+2; nothing for a preview whose order is changed before paying; no failure path for the preview. Ask the owner if it is a choice. Read the other flows it names (F2, F4, F5) in SPEC.md; record the answer for `p2-15` to carry into SPEC.md.
- [x] AC6 (from `p2-19` review, finding 6, Low) — The feature file settles: The checklist is "not in picture books" but F2 offers it on every order. Ask the owner if it is a choice. Record the answer for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F2, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## What changed, per criterion

File: `specs/features/feature-02-order.md` (242 lines).

| AC | Change | Checked by |
|---|---|---|
| AC1 | Written from `factory/templates/feature.md`: INDEX, 29 criteria in 7 groups covering F2's trigger, steps 1-5, success and the three failure modes; R2, R3, R4, R6, R7, R8, R11, R15, R16, R24, R25, R27, R33, R35, R45, R46 and N2, N3, N4, N7 each appear in an AC | Traceability table: every F2 step and failure mode maps to an AC (trigger AC1-AC2; step 1 AC3-AC5; step 2 AC6-AC13; step 3 AC14-AC17; step 4 AC18-AC24; step 5 and success AC25-AC26, AC29; failures AC10, AC27, AC5) |
| AC2 | Every AC is Given / when / then; 10 are error paths (AC2, AC3, AC5, AC9, AC10, AC11, AC19, AC21, AC27, AC28) | `grep -c "(error)"` on the file |
| AC3 | Traceability table: each AC to SPEC, an R-id, N-id, KICKOFF, or owner 2026-12-22 / 2026-12-23 (Q1-Q9); points with one real answer are assumptions A1-A7; no TBD | `grep -n "TBD"` finds none |
| AC4 | No library, schema or API shape; SPEC.md, TRACEABILITY.md and specs/INDEX.md not edited; the owner answers are listed below for `p2-15` | `git diff --stat` shows only the feature file and this card |
| AC5 | AC22-AC24 (preview kept unless a previewed part fails the validator; any order change drops it; told before paying), AC20-AC21 (a late or failed preview) | Owner answers Q1-Q3, Q8, Q9 |
| AC6 | AC7: the checklist is not offered on picture-book orders, and is dropped when the type switches to it | Owner answer Q4 |

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 1 item fixed (AC18's 5-minute promise contradicted AC20's late preview; AC18 now points to AC20).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 added from `p2-19`'s review (finding 3), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC6 added from `p2-19`'s review (finding 6), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-81d7f14d: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: `specs/features/feature-02-order.md` written; 9 questions asked of the owner.

### Owner answers for p2-15

To carry into SPEC.md (F2, F11, Glossary) and TRACEABILITY.md; asked with `AskUserQuestion` in this card's interview.

| # | Date | Question | Answer | Touches |
|---|---|---|---|---|
| Q1 | 2026-12-22 | When F4 or F5 would change a previewed part, which wins? | The previewed contents and chapter 1 are kept; page fitting changes only other chapters; only a previewed part that itself fails the validator is regenerated, and the user is told which part changed and why | F2 step 4, F4, F5, R45 |
| Q2 | 2026-12-22 | A previewed order changed before paying | Any change drops the preview: the user is told before paying, the paid book is made whole, the preview taken still counts toward the 3, and a new preview counts as another | F2 step 4, R45 |
| Q3 | 2026-12-22 | A preview that fails or is late | "Taking longer" after 5 minutes; one that fails or is not done at 30 minutes ends, the user is told, and it does not count toward the 3 | F2 step 4, N2, N4 |
| Q4 | 2026-12-22 | The checklist on picture-book orders | Not offered, and dropped if the user switches to that type; R46 stands | F2 step 2, R46 |
| Q5 | 2026-12-22 | What the per-book price depends on | Tier and page range: the admin sets a price per tier per page range; extras and language do not change it | F2 step 3, F11, R7 |
| Q6 | 2026-12-22 | How long a price the user saw holds | While the order is open and unchanged; if the user changes the order or comes back later, the current price is shown again before paying | F2 step 3, F11 success, R7 |
| Q7 | 2026-12-22 | "3 free previews a month": which month | Calendar month, India time | F2 step 4, R45 |
| Q8 | 2026-12-23 | Does the preview's chapter 1 include its extras? | Yes, and the paid book keeps them | F2 step 4, R45 |
| Q9 | 2026-12-23 | Does the preview's chapter 1 include its images? | Yes, at the tier's quality, and the paid book keeps them | F2 step 4, R45, N1 cost |
- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: released to review/ (round 1). AC1-AC4: feature-02-order.md from the template, 29 Given/when/then ACs, 10 error paths, traced, no TBD, SPEC untouched; AC5: AC20-AC24; AC6: AC7; owner answers Q1-Q9 in the handoff log
