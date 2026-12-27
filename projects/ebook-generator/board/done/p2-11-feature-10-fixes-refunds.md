---
id: p2-11-feature-10-fixes-refunds
title: "Feature file 10: Fix a delivered book within 7 days, or refund it"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-0f3aead8
claimed_at: 2026-12-22T10:38:41+0530
branch: 
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-11-feature-10-fixes-refunds — Feature file 10: Fix a delivered book within 7 days, or refund it

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-10-fixes-refunds.md` holds the acceptance criteria for flow F10 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F10 in SPEC.md, and every requirement (R-id) and NFR that F10 names.
- [ ] AC2 (open in `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks`: AC13 and D1/AC33 give two outcomes for an untouched part failing a whole-book free check) — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.
- [x] AC5 (from `p2-19` review, finding 4, Medium) — The feature file settles: A rewrite of a chapter's tips, worksheet or QnA opens a window that F10's steps, R41 and the glossary call "a chapter" but F10's trigger calls "a part". Ask the owner if it is a choice. Read the other flows it names (F7, F10) in SPEC.md; record the answer for `p2-15` to carry into SPEC.md.
- [x] AC6 (from `p2-19` review, finding 10, Low) — The feature file settles: R50's "window still open" does not say at the request or at the final failure. Ask the owner if it is a choice. Record the answer for `p2-15` to carry into SPEC.md.

**What changed, per criterion**

Owner asked 2026-12-22 (12 questions, four calls): O1 to O12 in the feature file's Open questions.

| AC | Change | Checked by |
|---|---|---|
| 1 | `specs/features/feature-10-fixes-refunds.md` (242 lines after round 1's fixes, INDEX first) from `factory/templates/feature.md`: AC1–AC32 cover F10's trigger (AC1–AC3), steps (AC10–AC13), success (AC14–AC15), every failure mode (AC4, AC18–AC20, AC25, AC29, AC30), and R12, R35, R39, R40, R41, R50, N2, N4 | Read F10 line by line against the Traceability table |
| 2 | Every AC is Given / when / then; 10 are marked *Error path* (AC4–AC8, AC18–AC20, AC25, AC33) | Read each AC |
| 3 | Traceability table: every AC to an R-id, SPEC flow, research claim (`competitors` C3.2, `payments-india` C6.1, both CONFIRMED) or owner 2026-12-22 (O1–O12); six author assumptions A1–A6 marked as not the owner's; no TBD | `grep -i tbd` empty; read the table |
| 4 | No library, schema or API; SPEC.md, TRACEABILITY.md and INDEX.md untouched; answers for `p2-15` in the handoff log | `git diff --stat` shows the feature file and this card only |
| 5 | A rewrite of tips, worksheet or QnA opens a window over only that part (O1): the window definition, AC2, AC5, AC12 | Read the Acceptance criteria preamble |
| 6 | R50's "window still open" is judged at the request (O2): AC9, AC25, AC26 | Read AC25, AC26 |

**Fixes before round 2**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High) protected parts judged by F4 | Yes: AC11/AC12 forbid touching a part AC13 required to pass | AC13 now applies whole-book checks to the whole version and content checks to the parts the fix changed; new AC33 (error path): an untouched failing part cannot fail the fix and is listed as a warning. A choice, so D1, owner-delegated 2026-12-22 | Read AC11–AC13, AC33, D1 row, Traceability AC13/AC33 |
| 2 (High) AC25 contradicts itself and AC5 | Yes: its request names a part with no open window, which AC5 refuses | AC25 rewritten: chapter 2 rewritten twice, first window closed at the request, second open; only the second's credits return. A fix covers the rewrites of the named parts whose windows are open at the request (R50, O2; one real answer, no new choice) | Read AC5 against AC25 |
| 3, 4 (Medium), 5 (Low) | Not fixed in the loop | Filed as `p2-11-feature-10-fixes-refunds.m1-book-window-request-count`, `.m2-rewrite-after-refund`, `.m3-request-names-no-part` in `board/todo/` | `ls board/todo` |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F10, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/competitors.md` C3.2 | the research rows F10 cites; read the matching `verification-*.md` verdicts |
| `research/payments-india.md` C6.1 | the research rows F10 cites; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 3 items fixed (AC3 counted in both windows, AC13 named the fixed-page files, AC29 made observable).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: FAIL (reviewer-spec, pinned copy at 1a103af, 2026-12-22)
  ```
  VERDICT: FAIL

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 1 | High | feature-10-fixes-refunds.md:66-73 (AC11, AC12 against AC13, then AC20 at :93-96) | AC11 (O5) keeps text the user edited exactly as it was unless the request names it; AC12 keeps every part outside a rewrite-window fix exactly as it was. AC13 still requires the whole fixed version to pass F4, free checks and "every chapter scores 4 or more". F7 lets a user save an edit that fails a free check, and the AI judge never sees that edit. Nothing says how those protected parts are judged, so a fix can fail for good because of text it may not touch | A user rewrites chapter 3 in dense text (saved with a warning), then asks for a fix naming only chapter 5; every attempt fails on chapter 3, AC20 returns the full price, AC24 lets them keep the book; repeatable on purpose. Same with AC12 and AC25's credits |
  | 2 | High | feature-10-fixes-refunds.md:106-109 (AC25) against :48-50 (AC5) | AC25's setup is a fix "covering" chapter 4's rewrite, "window closed at the request, so not covered": self-contradicting, and against AC5, which refuses a request naming a part with no open window. The other half of O2 (a rewrite whose window was closed at the request gets nothing back) is untestable; card AC6 asked to settle it | A test of AC25 is refused under AC5 before anything runs. The real case (a chapter rewritten twice, first window closed, second open) has no criterion; AC27 covers only both open |
  | 3 | Medium | feature-10-fixes-refunds.md:188 (A4), used at :57 (AC8) | A4 (a request inside the book's window counts only against the book's window, even naming a part whose rewrite window is open) is a policy choice labelled as the author's assumption; card AC3 says anything SPEC leaves open is asked | Chapter 2 rewritten day 5, 3 requests used on it day 6; on day 8 A4 gives 3 more, the other reading none |
  | 4 | Medium | feature-10-fixes-refunds.md:103-105 (AC24) | AC24 refuses any fix after a refund, also in windows of rewrites paid for after the refund; O11 was about windows open at the refund; R41 gives every rewrite its own window. Same for AC28 and a part rewritten again | Refund day 3; paid rewrite day 10; fix asked day 11 is refused, against R41 |
  | 5 | Low | feature-10-fixes-refunds.md:144-145, :159-163 | Data-in "names at least one" part after the book's 7 days has no criterion for a request naming none; the Open questions table lacks the template's "Asked of Amit on <date>" column | No expected message for a request after the book's window naming no part |

  Notes: Read the file in full (226 lines, INDEX first, no TBD, no implementation), card AC1-AC6, SPEC F1, F3, F4, F7-F11, N2-N7, glossary, TRACEABILITY, KICKOFF §3/§6, the template, competitors C3.2 and payments-india C6.1 (both CONFIRMED). Every step, success and failure mode of F10 and R12, R35, R39, R40, R41, R50, N2, N4 has a criterion; 9 error paths. O1-O12 used as recorded; differences from SPEC are O1/O2 answers on the card for p2-15. Card AC5 settled; AC6 settled for "at the request" (AC26), finding 2 leaves its "closed at the request" half untestable.
  ```
- Round 2: FAIL (reviewer-spec, fresh, pinned copy at 566d6f9, 2026-12-22)
  ```
  VERDICT: FAIL

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 1 | High | feature-10-fixes-refunds.md:71-75 (AC13) against :76-80 (AC33), :191 (D1), :66-68 (AC11) | Round 1's finding 1 only partly fixed: AC13 still applies "the required sections" (a free check) to the whole version; F7 lets a user save an edit failing any free check but page count, with a warning. A protected part can still fail a whole-book check the fix may not repair; D1 says untouched parts' failures are warnings, contradicting AC13 here; AC33 covers only readability | A user empties chapter 3's worksheet (saved with a warning), asks for a fix naming chapter 5; every attempt fails required sections on chapter 3; AC20 refunds the full price, repeatable. Under D1/AC33 the same input passes with a warning: no single expected outcome |
  | 2 | Medium | feature-10-fixes-refunds.md:71-75 (AC13) | F4's free check "counts" is in neither of AC13's lists | An untouched part failing a count check during a fix of another part has no expected outcome |

  Notes: Read the whole file (242 lines, INDEX first, no TBD, no implementation), card AC1-AC6, round-1 verdict and fix table, SPEC F1, F3, F4, F7-F11, N2-N7, glossary, TRACEABILITY R9-R50, KICKOFF §3/§6, template, C3.2 and C6.1 (CONFIRMED). Round 1 finding 2 fixed; card AC6 settled (O2) with AC25/AC26; AC5 settled by O1. Every step, success, failure of F10 and R12, R35, R39, R40, R41, R50, N2, N4 covered; 11 error paths; A1-A6 labelled the author's, D1 kept apart as delegated. Did not read feature-07: if it forbids saving an edit that drops a required section, finding 1 drops to Medium. Findings 3-5 filed as .m1-.m3, not re-raised.
  ```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 added from `p2-19`'s review (finding 4), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC6 added from `p2-19`'s review (finding 10), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: feature file written; released to review.

**Owner answers for p2-15** (all 2026-12-22, all the recommended option; carry into SPEC.md F10, R41, R50 and the glossary's "Fix"):
1. O1 — A rewrite's window covers only the part rewritten: the chapter text, or its tips, worksheet or QnA (F10 Steps, R41 and the glossary's "a chapter" become "the rewritten part").
2. O2 — R50's "window still open" is judged at the fix request.
3. O3 — A fix succeeds when its version passes the validator (F4); the complaint guides it but is not judged.
4. O4 — Up to 3 fix requests per window, one at a time.
5. O5 — A fix leaves text the user edited (F7) untouched unless the request names that part.
6. O6 — "7 days" is exactly 168 hours from delivery (book) or from the rewritten version (rewrite).
7. O7 — A book refunded as unfixable stays in My Library, downloadable and editable.
8. O8 — A failed whole-book fix returns the book's price only, not rewrite credits.
9. O9 — A fix never opens or extends a window.
10. O10 — An admin-triggered fix after the windows that fails returns nothing automatically; the admin decides (F11).
11. O11 — A book refund closes every fix window on the book, rewrites' included.
12. O12 — Returning a rewrite's credits (R50) closes that rewrite's window; other windows stay.
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: released to review/ (round 1). AC1-AC6: feature-10 file, 32 ACs traced; owner answers O1-O12 (AC5=O1, AC6=O2)
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: released to in-progress/. round 1 FAIL: fixing findings 1 and 2
13. D1 (delegated) — Parts a fix may not touch (the user's own edits it was not asked to change, O5; parts outside a rewrite-window fix, O1) are not judged by the content checks; the whole-book checks (pages N to N+2, template, required sections, disclaimer) apply to the whole version; an untouched part's failed free check is a warning, as in F7. Options weighed: (a, recommended) this; (b) judge the whole version, letting the fix change protected parts if they fail, against O5; (c) judge the whole version and refund when a protected part fails, which lets a user win a refund with their own bad edit. Recommended (a): it keeps O5 and F7's "the app never replaces the user's text", and refunds stay tied to what the fix itself made. Under the owner's 2026-12-22 "go ahead with your recommended approach", relayed by the coordinating session.
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: round 1 FAIL (2 High); both fixed (D1 delegated), Mediums/Low filed as .m1–.m3; back to review.
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: released to review/ (round 2). round 1 findings 1-2 fixed; 3-5 filed as .m1-.m3

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| untouched-parts-whole-book-checks | `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks` |

See standards/review-loop.md#the-split.
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: split filled in; round 2 Medium filed as `.m4-counts-check-in-a-fix`; AC2 unticked for `.f1`. Closing to done.
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: released to done/. round 2 split into 1 fix card(s)
