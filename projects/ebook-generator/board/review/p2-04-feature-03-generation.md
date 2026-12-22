---
id: p2-04-feature-03-generation
title: "Feature file 03: Generate a book with progress, or return the credits"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-4a0dce5d
claimed_at: 2026-12-22T10:36:48+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-04-feature-03-generation — Feature file 03: Generate a book with progress, or return the credits

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-03-generation.md` holds the acceptance criteria for flow F3 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F3 in SPEC.md, and every requirement (R-id) and NFR that F3 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.
- [x] AC5 (from `p2-19` review, finding 8, Low) — The feature file settles: R44 (returned allowance credits never expire) is stated only in F9. Ask the owner if it is a choice. Read the other flows it names (F3, F7, F10) in SPEC.md; record the answer for `p2-15` to carry into SPEC.md.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-03-generation.md` (188 lines) from `factory/templates/feature.md`, INDEX first. F3's steps → AC1–AC5, AC7; success → AC6, AC8, AC13; failure modes → AC11–AC17; R12, R17, R18, R32, R40, R44, R45, R48, R49 and N2, N3, N4 each named in an AC and its trace row | Reading SPEC F3 line by line against the AC list; `grep -o 'R[0-9]*\|N[0-9]' ` of F3 vs the file's Traceability |
| AC2 | 19 criteria, all `Given / when / then`; 8 error paths (AC11, AC12, AC14, AC15 marked "Error path"; AC16–AC19 on the failure path) | Read through; every "then" names something a tester can see (page, notice, library, balance, refund) |
| AC3 | Every AC has a Traceability row: R-ids, SPEC F3, `payments-india` C6.1 and `pdf-rendering` C9.6 (both CONFIRMED), owner 2026-12-22 (Q1–Q7), owner 2026-12-23 (Q8), or a stated assumption A1–A5 with its one answer. 8 owner questions asked with `AskUserQuestion`; no `TBD` | `grep -i 'tbd\|to be decided'` returns nothing; verification files checked for C6.1, C9.6 |
| AC4 | No library, framework, schema or API shape; "how generation runs beyond one server request" left to Phase 4. SPEC.md, TRACEABILITY.md, INDEX.md, HANDOFF.md not touched; the 8 owner answers are listed below for `p2-15` | `git diff --stat` shows only the feature file and this card |
| AC5 | R44 has one real answer for F3: its own wording covers allowance credits "returned after a failure", F3's included, so no question was asked. Stated as assumption A2, applied in AC14. For `p2-15` (author's reading, not an owner answer): SPEC F3's failure mode, and by the same wording F7's and F10's, should cite R44 | SPEC F3, F7, F9, F10 and TRACEABILITY R44 read together |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F3, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/payments-india.md` C6.1 | refund times in F3's failure message (R40); read its verification verdict |
| `research/pdf-rendering.md` C1.1, C9.2 | the research rows F3 cites; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 2 items fixed (the reflowing EPUB's N3 rule added to AC6; notice timing had no bound, asked of the owner as Q8).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 added from `p2-19`'s review (finding 8), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-4a0dce5d: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: `feature-03-generation.md` written; 8 owner questions asked; to review.

  **Owner answers for p2-15** (to carry into SPEC.md F3 and TRACEABILITY.md):
  1. Q1, owner 2026-12-22: no cancel; a paid order runs to delivery or to the automatic refund.
  2. Q2, owner 2026-12-22: a finally failed order leaves nothing in the library (no partial book).
  3. Q3, owner 2026-12-22: a per-book refund is the full amount paid; the owner bears the provider's kept fee and GST.
  4. Q4, owner 2026-12-22: a previewed chapter 1 that fails the validator in the full book is regenerated like any
     part (R49); the ready notice says it differs from the preview.
  5. Q5, owner 2026-12-22: the progress page shows named stages (contents, chapters k of n, images k of m,
     checking, making files, ready), each done, in progress or to come.
  6. Q6, owner 2026-12-22: a retry shows on the progress page as "attempt k of 4", with no reason.
  7. Q7, owner 2026-12-22: a change on the progress page shows within 10 seconds, without reloading.
  8. Q8, owner 2026-12-23: every F3 notice (ready, delayed, could not be made) is sent within 1 minute of its event.

  Not an owner answer (author's reading, for `p2-15`, AC5): R44 already covers F3's returned allowance credits;
  SPEC F3 (and F7, F10) could cite it.
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: released to review/ (round 1). AC1 F3 steps/success/failures + R/N ids in AC1-AC19; AC2 G/W/T, 8 error paths; AC3 every AC traced, 8 owner answers, no TBD; AC4 no impl, only feature file + card changed; AC5 R44 applied (A2, AC14), noted for p2-15
