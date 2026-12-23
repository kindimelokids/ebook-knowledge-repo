---
id: p2-20-spec-reconcile
title: "Bring SPEC.md and the feature files in line with the owner's sign-off decisions"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-15-spec-index]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T08:19:28+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p2-20-spec-reconcile — Bring SPEC.md and the feature files in line with the owner's sign-off decisions

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p2-15` carried every feature-file answer into `specs/ANSWERS-F01-F06.md` and `ANSWERS-F07-F12.md`, and listed in
`specs/SIGN-OFF.md` the delegated answers to review (§1), the conflicts to settle (§2) and the edits that follow
(§3). Once the owner has decided §1 and §2, this card makes the §3 edits, so the signed-off SPEC.md and feature files
say one thing.

## Acceptance criteria

- [x] AC1 — Each §1 and §2 decision is recorded in SIGN-OFF.md with the owner's word and date ("owner <date>"); a
      delegated answer the owner keeps becomes "owner <date>" in its ANSWERS row and feature file.
- [x] AC2 — Every SPEC.md edit in SIGN-OFF.md §3 is made, and each flow's "Changed by" line is removed once its text
      says what the answers say; SPEC.md stays within 300 lines.
- [x] AC3 — Every feature-file edit in §3 is made, each with its criteria re-traced; no other criterion changes.
- [ ] AC4 — The §2 and §3 cards it settles (named there) are closed with a pointer to this card.
- [x] AC5 — `specs/INDEX.md` line counts are right; `cleanup.sh` reports no drift.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SIGN-OFF.md` | the decisions and the edit list |
| `specs/SPEC.md`, `specs/TRACEABILITY.md`, `specs/ANSWERS-*.md` | what changes |
| the feature files §3 names | their criteria |

## Out of scope

- Medium and Low cards not named in SIGN-OFF.md §2 or §3 (they wait for each feature's Phase 5 planning card).
- New behaviour: anything the sign-off did not decide is asked of the owner.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 6 items fixed (the glossary rows reworded to
      the feature files' own definitions; "running" misdefined; the ANSWERS legend; feature-04 D3 and A8; two trace rows).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-15` (SIGN-OFF.md §3). Waits for the owner's §1 and §2 decisions.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: depends on `p2-15-spec-index.m4-both-sides-of-x9-x11` (p2-15 round 2 finding 1): §3 must name both sides of X5, X9 and X11 before these edits are made.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the owner accepted every recommendation (AskUserQuestion, 2026-12-23: "Accept all"), so only the recommended side of X5, X9 and X11 is edited and `.m4` no longer gates this card; dependency removed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: edits made, for review.
  - AC1: SIGN-OFF.md's header, §1 and §2 record the owner's "Accept all" of 2026-12-23. The 43 kept answers read
    "owner 2026-12-23 (delegated, kept)" in the ANSWERS rows, and "owner 2026-12-23 (delegated 2026-12-22, kept)" in the
    feature files' Open questions tables. feature-05 (D1–D9) and feature-08 (D1–D5) have no "By" column, so a note above
    their tables names them. A note at the top of every feature file's Open questions says the same, so inline citations
    ("owner-delegated 2026-12-22", "delegated Q13") resolve to the owner's word.
  - AC2: every §3 SPEC.md edit is made, and the "Changed by" lines are gone. ANSWERS' "Changes in SPEC.md" column keeps
    the links. To stay within 300 lines, the glossary moved to a new `specs/GLOSSARY.md` (43 lines), with the §3 terms
    in the feature files' own words. SPEC.md is 272 lines. TRACEABILITY R9 and R48 were brought in line.
  - AC3: the feature-file edits:
    - 01: AC19, AC21, new AC22a, AC28.
    - 04: AC3, AC7, AC8, D3; A8 withdrawn.
    - 07: AC7, AC15, new AC25a.
    - 09: AC29.
    - 10: AC13, new AC13a, AC24, AC28. AC30 already matched X1.
    - 11: AC26, AC28, and its Open questions answers 2 and 5.
    - 12: AC14. AC25 and AC26 already matched X2.
    - Each edit has its trace row.
    - "three files" became "four files" in features 03, 06, 07, 10, 11 and 12, so they match SPEC (feature-08 Q1).
  - AC4 is left for after the review. The cards to close are `p2-06…m1-picture-extras-per-book` (X8),
    `p2-08…m6-disclaimer-wording-version`, `p2-09…f1…m1-feature-12-print-covers` (X7), `p2-12…m4-admin-fix-after-7-days`
    (X1), `p2-12…m7-n4-refunded-fix` (N4) and `p2-15…m4` (moot).
    - For m1-feature-12-print-covers' AC2, feature-12 AC14 now says that an Urdu book's wrap cover runs front, spine,
      back from left to right. It follows from answer 1 (binding on the right) and has one real answer.
    - Not closed: `p2-09…f1…m2-interior-vs-screen-pages` (SIGN-OFF does not settle it) and
      `p2-06…m3-required-images-vs-n1` (§5, Phase 4).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). edits made; round 1 next
