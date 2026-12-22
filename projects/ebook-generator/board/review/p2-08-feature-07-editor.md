---
id: p2-08-feature-07-editor
title: "Feature file 07: Edit a book and make a new version"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-2e1539d7
claimed_at: 2026-12-22T10:37:56+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-08-feature-07-editor — Feature file 07: Edit a book and make a new version

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-07-editor.md` holds the acceptance criteria for flow F7 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F7 in SPEC.md, and every requirement (R-id) and NFR that F7 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.
- [x] AC5 (from `p2-19` review, finding 5, Medium) — The feature file settles: A chapter rewrite says nothing of the chapter's MCQs and "how much did you learn" checklist. Ask the owner if it is a choice. Record the answer for `p2-15` to carry into SPEC.md.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-07-editor.md` (267 lines, INDEX first) from `factory/templates/feature.md`: AC1-AC37 in seven sections, covering F7's trigger (AC1), steps (AC7-AC32), success (AC2, AC18, AC24), every failure mode (AC12, AC13, AC34-AC36), and R18, R28, R29, R38, R42, R47 and N2-N5, N7 | Walked F7 sentence by sentence against the ACs |
| AC2 | Every AC is Given/when/then with an observable outcome; 6 error paths (AC6, AC12, AC26, AC27, AC34, AC36), and the warnings of AC13 | Read each AC |
| AC3 | Traceability table: every AC to an R-id, a SPEC flow, KICKOFF, or "owner 2026-12-22 (Qn)"; 11 owner questions asked, all answered; points with one real answer are listed as assumptions S1-S6, each with its source and marked as not the owner's; `grep -i tbd` finds none | Read the table; grep |
| AC4 | No library, schema or API named; SPEC.md, TRACEABILITY.md and specs/INDEX.md untouched; owner answers for `p2-15` in the handoff log below | `git diff --stat` |
| AC5 | AC17: a chapter rewrite remakes that chapter's MCQs and checklist at no extra cost (owner, Q1); AC7: the user may also edit both by hand (owner, Q2) | Read AC7, AC17 |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F7, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 2 items fixed (AC15 said "current" wording, a guess; AC35 lacked the owner answer for image swaps).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 added from `p2-19`'s review (finding 5), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: owner asked 11 questions (3 calls); feature file written; all 5 criteria done.
  **Owner answers for p2-15** (all "owner 2026-12-22"; each is a gap in SPEC.md F7 or glossary):
  1. Q1 (AC5 of this card): a chapter "rewrite with AI" also remakes that chapter's MCQs and "how much did you
     learn" checklist, at no extra cost; tips, worksheet and QnA stay. (F7, R47)
  2. Q2: the user may edit MCQs (question, options, marked answer) and checklist statements by hand. (F7 steps, C5)
  3. Q3: an image may be swapped for the user's upload (restyled to the style guide for credits, or "keep
     original" for free) or for a new AI image from the user's description, for credits. (F7, F6, C5)
  4. Q4: the user may edit while a rewrite runs; the rewrite ends as its own new version made from the version it
     started on. (F7)
  5. Q5: a paid image swap that fails follows the rewrite rules: up to 3 more attempts, 5 minutes, credits back
     when used up or at 30 minutes. (R38, R42, N2, N4)
  6. Q6: unsaved edits are kept as a draft per version until saved or discarded. (F7)
  7. Q7: title, subtitle and author are capped at what the fixed cover fits. (F7, N5)
  8. Q8: a user away from the app is told by in-app notice and email when a paid AI action ends or its credits
     return. (F7, like R17)
  9. Q9: a paid image swap's result is saved at once as its own new version, like a rewrite. (F7)
  10. Q10: the front cover's image may be swapped like any image; the cover layout stays fixed. (F7, C5)
  11. Q11: a "check with AI" report is kept with the version it checked. (F7, R29)
  For F6's file (`p2-07`): answers 3, 5, 9 and 10 concern image swaps.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to review/ (round 1). AC1 F7 covered by AC1-AC37; AC2 Given/when/then, 6 error paths; AC3 every AC traced, 11 owner answers, S1-S6 assumptions; AC4 no implementation, SPEC untouched; AC5 AC17 (owner Q1)
