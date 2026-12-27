---
id: p2-15-spec-index
title: "SPEC.md feature index, specs/INDEX.md and owner answers from the feature files"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-02-feature-01-accounts, p2-03-feature-02-order, p2-04-feature-03-generation, p2-05-feature-04-validator, p2-06-feature-05-book-types, p2-07-feature-06-images, p2-08-feature-07-editor, p2-09-feature-08-library, p2-10-feature-09-payments, p2-11-feature-10-fixes-refunds, p2-12-feature-11-admin, p2-13-feature-12-languages]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T01:14:04+0530
branch: 
created: 2026-12-22
review_round: 2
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

### Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High — previewed part failing in the paid book: feature-02 Q1 / feature-03 Q4 against feature-04 Q2 / AC7, not in §2 | Yes: feature-02 AC23 and feature-03 AC10 regenerate; feature-04 AC7 fails the attempt | SIGN-OFF.md §2 row X9 (options, recommendation); §3 feature-04 AC7 and D3 "as X9 settles"; the three ANSWERS rows point to X9 | Read X9 against feature-02 AC23, feature-03 AC10, feature-04 AC7 |
| 2 High — §3 copied feature-09 Q16's email after deletion into F1, against feature-01 Q10; no feature-01 edit | Yes: feature-01 AC22/AC28 keep no address after the final message | SIGN-OFF.md §2 row X10; §3 F1/R48 bullet now "told as X10 settles"; §3 adds feature-01 AC19, AC21 (every mandate, a pending payment's included), AC22, AC28 and feature-09 AC29; ANSWERS feature-01 Q10 and feature-09 Q16 point to X10 | Read X10 against feature-01 AC22, AC28 and feature-09 AC29 |
| 3 High — template check in a fix (feature-04 D4 against feature-10 AC13) missing; X5 mis-described; N5 bullet credited feature-10 D1 | Yes: feature-10 AC13 lists "every page matching the type's template" among the deciding whole-book checks | X5 reworded to content checks only; new row X11 for the template check; §3 N5 bullet credits feature-04 D4 "as X11 settles"; §3 feature-10 AC13 "as X11 settles" | Read X5 and X11 against feature-04 AC2, AC3, D4 and feature-10 AC13 |

Findings 4 (Medium), 5 (Medium) and 6 (Low) are cards `p2-15-spec-index.m1-missing-section-3-edits`, `.m2-changed-by-gaps`
and `.m3-new-r-id-wording`. The handoff log's line "all in SIGN-OFF.md §2 or §3" was wrong (finding 4); `.m1` holds what it missed.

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
- Round 1: FAIL (2026-12-23, `reviewer-spec`, pinned copy at 152fbfa)

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | specs/SIGN-OFF.md:42-51 (§2); specs/SPEC.md:54-55, :82 | Two owner answers contradict each other and §2 does not list it: feature-02 Q1 (AC23) and feature-03 Q4 (AC10) regenerate a previewed part that fails the validator in the paid book and tell the user; feature-04 Q2 with AC7 never regenerates previewed parts, and a failure on them fails the attempt. A p2-15 note asked for this (p2-05…f1-preview-free-checks.md:83). SPEC F2's "Changed by" lists both, and SPEC :54-55 says "the answer holds" | A paid previewed chapter 1 fails a free check: feature-02/03 tests expect it regenerated and the user told; a feature-04 test expects every attempt to fail and the order refunded. p2-20 makes only §3 edits, so the owner signs off with the contradiction |
| 2 | High | specs/SIGN-OFF.md:68-69 (§3 F1/R48), :85-93 (no feature-01 edit) | §3 copies feature-09 Q16 / AC29 (delegated) into SPEC F1: "a plan payment confirmed after deletion is refunded and the user told by email", against the owner's feature-01 Q10 and AC22/AC28 (no address kept after the final message; D2 exists because of it). §2 does not list it; the p2-15 notes asked for feature-01 to change too, yet §3 names no feature-01 edit (AC19/AC21 still say "the plan and its mandate") | A plan payment pending at deletion is confirmed the next day: F1 as p2-20 would write it plus feature-09 AC29 demand an email; feature-01 AC28 and Q10 have no address. A second pending mandate is not covered by feature-01 AC21 |
| 3 | High | specs/SIGN-OFF.md:48 (X5), :62-63 (§3 N5) | A conflict raised for p2-15 is missing (p2-08…f1-template-check-not-rewritten.md:113-115): in a one-chapter fix, feature-04 AC3 → AC2 and D4 make a template difference on an untouched page a warning; feature-10 AC13 lets "every page matching the type's template" decide over the whole version. §3's N5 bullet credits feature-10 D1 with not counting untouched pages, which D1 does not say; X5 mis-describes AC13 as judging "only the parts the fix may change", so X5 (a) would adopt the template rule against D4 | A user saves chapter 3 past a template warning, then asks for a fix of chapter 5: a feature-04 test delivers with a warning, a feature-10 test fails every attempt and refunds. After p2-20, SPEC N5 and feature-10 AC13 disagree |
| 4 | Medium | specs/SIGN-OFF.md:53-93 (§3); board/review/p2-15-spec-index.md:83 | Other edits the cards' p2-15 notes ask for are missing from §3, though the log says "all in §2 or §3": (a) feature-05 print title page, blank last page, wrap cover and spine; feature-12 Urdu wrap-cover side; (b) feature-02 preview kept in the order's version only; feature-10 whole-book fix may regenerate previewed parts; (c) feature-04 AC4 or SPEC F7: an unshowable character blocks a save; (d) R49's wording; (e) feature-05 Q5 into HANDOFF's decisions | After sign-off feature-05 still has no wrap cover or blank page, feature-02 keeps the preview in every version, feature-04 AC4 lets an edit with an unshowable character be saved against feature-12 AC23 |
| 5 | Medium | specs/SPEC.md:236-237, :185; specs/ANSWERS-F07-F12.md:98, :128; specs/ANSWERS-F01-F06.md:65, :97 | Some "Changes in SPEC.md" entries, and so "Changed by" lines, miss items: N4 lacks 11 #13; N5 lacks 10 D1; F10 lacks 10 O2 (narrows R50, worded in F10's failure modes); 04 D4 leaves out F5 (success: every page matches the template); 02 D1 drops N7 | p2-20 removes each "Changed by" line once its text matches the listed answers, so O2 never reaches F10 and N4/N5 readers find no pointer |
| 6 | Low | specs/SIGN-OFF.md:82-83; specs/ANSWERS-F01-F06.md:122, :134, :135, :139, :143 | §3 says answers cite their ANSWERS id "instead of a new R-id"; ANSWERS rows for 05 D5, 06 O1, O2, O6, O10 say "a new R-id" | A p2-20 author from ANSWERS adds R51+; one from §3 does not |

Notes: All 177 ids present (134 owner, 43 delegated), matching TRACEABILITY's counts; attribution and dates correct in every row checked; no summary changes an answer's meaning; no writer's choice credited to the owner. "Changed by" lines match the ANSWERS columns exactly. X1–X8 real and correctly sourced apart from X5's description. No TBD; every new document opens with an INDEX and is under 300 lines. Could not run cleanup.sh (no shell) or see a git diff. Accepted AC2's answers in files TRACEABILITY.md links, as the card explains (300-line limit).
```
- Round 2: PASS (2026-12-23, a fresh `reviewer-spec`, pinned copy at 571c72e)

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | specs/SIGN-OFF.md:93, :97 (also :48 for X5); board/todo/p2-20-spec-reconcile.md:40 | For X9 and X11 (and X5, as in round 1), §3 lists edits only on the recommended option's side: X9 names feature-04 AC7 and D3 but not feature-02 AC23 or feature-03 AC10; X11 names feature-10 AC13 but not feature-04 AC2, AC3 or D4. X1 and X2 name both sides. p2-20 AC3 says "no other criterion changes" | The owner picks X9 (b): p2-20 makes the §3 edit, leaves feature-04 as it is, and AC3 bars it from touching feature-02 AC23 and feature-03 AC10, so the round-1 contradiction survives sign-off. Only on a non-recommended option, and X9/X11 name the criteria, so not High |
| 2 | Low | specs/SIGN-OFF.md:54 (X11) | X11 says feature-04 makes a template difference on an untouched page a warning; true only of a one-chapter fix (AC3 → AC2, D4). A whole-book fix is validated as AC1, where every page decides | The owner reads (a) as feature-04's existing rule for every fix; for a whole-book fix it extends D4 |
| 3 | Low | board/review/p2-15-spec-index.md:47 | The card's "What changed" row for AC2 still says §2 is "X1–X8" | A reader expects 8 rows and finds 11 |

Round-1 findings 1–3 fixed in the files: X9 matches feature-02 AC23/Q1, feature-03 AC10/Q4 and feature-04 Q2/AC7/A8, all credited to the owner; §3 makes feature-04 AC7 and D3 depend on X9; SPEC.md:54-55 excludes the §2 conflicts. X10 matches feature-09 AC29/Q16 (delegated) and feature-01 AC28/Q10 and AC22's D2 reasoning; the F1/R48 bullet no longer decides it; §3 names feature-01 AC19, AC21, AC22, AC28 and feature-09 AC29. X5 now describes feature-10 AC13/D1 as content checks only; X11 matches feature-10 AC13 against feature-04 AC2/D4 and the p2-08…f1.f1 note; the N5 bullet credits R28 and feature-04 D4 "as X11 settles".

Notes: X9–X11 offer real options, recommendations marked as p2-15's; no answer credited to the wrong party; §1 adds to 43. Every document opens with an INDEX, all under 300 lines, INDEX counts checked right; no TBD. Could not diff against 152fbfa or run cleanup.sh (no .git in the pin, no shell). Kept finding 1 at Medium: only on a non-recommended option.
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed after all twelve feature cards and their fix cards closed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: ANSWERS-F01-F06.md, ANSWERS-F07-F12.md and SIGN-OFF.md written; SPEC.md
  feature index, "Changed by" lines, TRACEABILITY.md section and specs/INDEX.md updated; `p2-20-spec-reconcile`
  filed. No behaviour in SPEC.md or any criterion changed (Out of scope); those edits are SIGN-OFF.md §3, for `p2-20`.
  The cards' notes for p2-15 (cross-file needs) are all in SIGN-OFF.md §2 or §3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). AC1 index 12 written; AC2 177 answers in ANSWERS-F01-F06/F07-F12 linked from TRACEABILITY, Changed-by lines, SIGN-OFF.md; AC3 INDEX, no drift
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fixing findings 1-3 (High)
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (3 High); findings 1–3 fixed (X9, X10, X11, X5 reworded); 4–6 filed as `.m1`–`.m3`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 Highs fixed: X9 preview regeneration, X10 email after deletion, X11 template check in a fix; Medium/Low filed as m1-m3
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; its Medium and two Lows filed as `.m4-both-sides-of-x9-x11`, `.m5-x11-one-chapter-only`, `.m6-card-x-count`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 PASS
