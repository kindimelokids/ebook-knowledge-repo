---
id: p2-15-spec-index
title: "SPEC.md feature index, specs/INDEX.md and owner answers from the feature files"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-02-feature-01-accounts, p2-03-feature-02-order, p2-04-feature-03-generation, p2-05-feature-04-validator, p2-06-feature-05-book-types, p2-07-feature-06-images, p2-08-feature-07-editor, p2-09-feature-08-library, p2-10-feature-09-payments, p2-11-feature-10-fixes-refunds, p2-12-feature-11-admin, p2-13-feature-12-languages]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T01:14:04+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-15-spec-index — SPEC.md feature index, specs/INDEX.md and owner answers from the feature files

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

After the 12 feature files pass review, one card brings SPEC.md and `specs/INDEX.md` up to date, so parallel
feature cards never edit the same file.

## Acceptance criteria

- [x] AC1 — SPEC.md's feature index marks each passed feature file written, with its link.
- [x] AC2 — Every owner answer recorded on a feature card is in `specs/TRACEABILITY.md`, and any flow, NFR or
      constraint it changes says so.
- [x] AC3 — `specs/INDEX.md` lists SPEC.md, TRACEABILITY.md and every feature file with its line count; `cleanup.sh` reports no
      drift.

### What changed, per criterion

| Criterion | Change | Verified by |
|---|---|---|
| AC1 | SPEC.md's feature index: all twelve rows "written, reviewed", each a link to its file | `grep -c "written, reviewed" specs/SPEC.md` = 12 |
| AC2 | All 177 answers from the 24 feature and fix cards (134 the owner's own, 43 delegated) are in `specs/ANSWERS-F01-F06.md` and `ANSWERS-F07-F12.md`, one row each with the SPEC.md items it changes. TRACEABILITY.md gains a section that links both, per feature file, with counts: the answers live in files it links because TRACEABILITY.md plus 177 rows would pass 300 lines (the same move `p2-16` made for the R table). Each flow F1–F12 has a "Changed by" line, and the NFR and constraint tables a "Changed by" line, built by script from the ANSWERS "Changes" columns. `specs/SIGN-OFF.md` lists the delegated answers (§1), the conflicts between answers (§2, X1–X8, each with options and a recommendation) and the SPEC.md and feature-file edits that follow (§3), made by the new card `p2-20-spec-reconcile` after the sign-off | Each card's "Owner answers for p2-15" read against the ANSWERS rows; ids checked against each feature file's Open questions table; the per-feature counts in TRACEABILITY.md computed from the ANSWERS tables |
| AC3 | `specs/INDEX.md` lists SPEC.md, SIGN-OFF.md, TRACEABILITY.md, both ANSWERS files and the twelve feature files, each with its line count | `cleanup.sh`: "INDEX.md drift: none", findings 0 |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md`, `specs/TRACEABILITY.md` | the feature index and the requirements |
| `board/done/p2-02-…` to `p2-13-…` | owner answers recorded on the feature cards |

## Out of scope

- Changing a feature file's criteria.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 2 items fixed (feature-03 Q9's row misread when the order ends; two card names in SIGN-OFF.md were short forms). No TBD in specs/; no implementation named; SPEC.md 292 lines.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed after all twelve feature cards and their fix cards closed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: ANSWERS-F01-F06.md, ANSWERS-F07-F12.md and SIGN-OFF.md written; SPEC.md
  feature index, "Changed by" lines, TRACEABILITY.md section and specs/INDEX.md updated; `p2-20-spec-reconcile`
  filed. No behaviour in SPEC.md or any criterion changed (Out of scope); those edits are SIGN-OFF.md §3, for `p2-20`.
  The cards' notes for p2-15 (cross-file needs) are all in SIGN-OFF.md §2 or §3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). AC1 index 12 written; AC2 177 answers in ANSWERS-F01-F06/F07-F12 linked from TRACEABILITY, Changed-by lines, SIGN-OFF.md; AC3 INDEX, no drift
