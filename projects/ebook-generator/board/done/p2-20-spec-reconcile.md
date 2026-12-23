---
id: p2-20-spec-reconcile
title: "Bring SPEC.md and the feature files in line with the owner's sign-off decisions"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-15-spec-index]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T08:19:28+0530
branch: 
created: 2026-12-23
review_round: 2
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
- [x] AC4 — The §2 and §3 cards it settles (named there) are closed with a pointer to this card.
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
- Round 1: FAIL (2 High, 7 Medium, 4 Low), reviewer-spec, 2026-12-23, pinned 6dc74f8
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | SPEC.md:53-55, :156, :89-90 | AC2 removes "Changed by" only once the text says what the answers say; all were removed and the "answer holds" rule replaced by "the flows agree with every owner answer", yet F8 ("every version of every book stays"; feature-08 Q4 lets a user delete a book), F3 ("an email"; 01 Q12 gives phone-only accounts SMS), F7 and Users and roles still differ from answers their old lines listed |
  | 2 | High | SPEC.md:230 N4 vs feature-11 AC26, feature-10 AC30 | X1: an admin fix after every window that fails returns nothing; N4 still demands delivered or refunded, with only the refunded-book exception; feature-10 AC32 has the same gap |
  | 3 | Medium | feature-05 AC28 vs feature-04 AC7 | AC28 cites AC7 for "never in a previewed part", which X9 removed |
  | 4 | Medium | feature-02 AC6, AC7 | picture-book extras still "after each chapter" (X8); card m1 names them |
  | 5 | Medium | feature-04 AC13, feature-03 AC6, feature-12 AC20 | "print-ready PDF" N to N+2 pages, now that the glossary's print-ready PDF includes the wrap cover |
  | 6 | Medium | feature-11 AC26 | after the book's 7 days with a rewrite window open, "what was paid as F10 and F3 say" is still ambiguous (card m4) |
  | 7 | Medium | feature-10 D1; feature-04 D1, D4, D5 | records stale after X5/X11 |
  | 8 | Medium | SPEC C4 vs feature-06 AC36 | C4's "next swap or fix" is wider than AC36's paid swap or image-adding fix |
  | 9 | Medium | feature-07 AC7 vs feature-05 AC30 | the editable back-cover description has no overflow rule |
  | 10 | Low | features 03, 06, 07, 10, 11, 12 | "four files" in scope; trace rows do not cite feature-08 Q1 |
  | 11 | Low | SPEC.md:265-266; GLOSSARY Mandate | glossary pointer overclaims; Mandate row shortened |
  | 12 | Low | feature-08:217-223; p2-15.m2 | stale "three files" note; m2 asks to rebuild deleted lines |
  | 13 | Low | SPEC F5, F2 step 2 | "one answer key" unconditional; extras numbers not given |
  Settled cards: m6-disclaimer-wording-version SETTLED; f1…m1-feature-12-print-covers SETTLED; m7-n4-refunded-fix SETTLED;
  p2-15.m4 SETTLED (moot); m1-picture-extras-per-book NOT SETTLED (finding 4); m4-admin-fix-after-7-days NOT SETTLED (finding 6).
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | SPEC.md Core flows intro once more says "where a flow's words and an owner answer differ, the answer holds", and that a phone-only account gets SMS wherever email is named (01 Q12). The flows the reviewer named are brought in line: F8 and its trigger (a user may delete a whole book, never one version; feature-08 Q4), Users and roles (User may delete a book of their own), F3 step 2 (SMS), F7 failure modes (characters the language cannot show block a save; feature-12 #2). The F3 and F7 answers in ANSWERS were checked against the flows' text |
| 2 (High) | N4 counts as ended both a failed fix of an already-refunded book and a failed admin-triggered fix after every window (X1); feature-10 AC32 says the same, re-traced |

Medium and Low findings 3, 5 and 7 to 13 are cards `p2-20-spec-reconcile.m1` to `.m9`. Finding 4 stays with
`p2-06…m1-picture-extras-per-book` and finding 6 with `p2-12…m4-admin-fix-after-7-days`, both noted there and both
left open.

- Round 2: PASS (0 Critical, 0 High, 3 Medium), reviewer-spec, 2026-12-23, pinned ea78130
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | SPEC.md:56; ANSWERS 04 Q2, 05 Q10, 11 #2, #5 | the restored "answer holds" rule lost "except the conflicts in SIGN-OFF.md §2"; overruled answers still read "owner", so read literally X9 is reversed |
  | 2 | Medium | SPEC.md:53-57; N1, N2, N4 | the rule covers only flows, but NFR and constraint "Changed by" lines went too; N1 lacks the nine languages (12 #10), N2 and N4 lack paid swaps (06 O11, 07 Q5) and remade files (08 Q13) |
  | 3 | Medium | SPEC.md N4; feature-10 AC32 | a failed fix or order of the admin's own free book (11 #7) has nothing to return and fits neither exception |
  Settled cards: m6-disclaimer-wording-version SETTLED; f1…m1-feature-12-print-covers SETTLED; m7-n4-refunded-fix SETTLED; p2-15.m4 SETTLED (moot).
  Round-1 findings 1 and 2 fixed; AC1-3 and AC5 met; AC4 is the post-pass step.
  ```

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
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing findings 1 and 2
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; fixed findings 1 and 2; filed .m1 to .m9; findings 4 and 6 noted on their open cards. Cards to close after a pass: m6-disclaimer-wording-version, f1…m1-feature-12-print-covers, m7-n4-refunded-fix, p2-15.m4 (the reviewer judged them settled).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS. Filed `.m10` to `.m12` from its Mediums. Closed the four cards both reviewers judged settled (m6-disclaimer-wording-version, f1…m1-feature-12-print-covers, m7-n4-refunded-fix, p2-15.m4), each with the verdict recorded. Left open, with notes: m1-picture-extras-per-book (feature-02 AC6/AC7) and m4-admin-fix-after-7-days (the open-rewrite-window case). Next: the owner signs off SPEC.md and the twelve feature files (the Phase 2 gate).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
