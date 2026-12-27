---
id: p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks
title: "Fix surviving finding — a fix's whole-book checks against parts it may not touch"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-11-feature-10-fixes-refunds]
repo: knowledge-repo
severity: High
parent: p2-11-feature-10-fixes-refunds
depth: 1
source: review of p2-11-feature-10-fixes-refunds round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-0f3aead8
claimed_at: 2026-12-22T11:08:35+0530
branch: 
review_round: 1
review_lines: 1
---

# p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks — fix surviving finding: untouched-parts-whole-book-checks

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p2-11-feature-10-fixes-refunds`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/specs/features/feature-10-fixes-refunds.md:71-75 (AC13) against :76-80 (AC33), :191 (D1 row), :66-68 (AC11) | Round 1's finding 1 is only partly fixed. AC13 now applies the content checks (readability, MCQ and QnA answers, AI judge) only to the parts the fix changed. It still applies "the required sections" to the whole version, and that is one of F4's free checks. SPEC F7 (SPEC.md:132-133) lets a user save any edit that fails a free check other than page count, with a warning. So a protected part can still fail a whole-book check that the fix is not allowed to repair. D1 says "untouched parts' failures are warnings", which contradicts AC13 for this check. AC33 covers only readability. | A user empties chapter 3's worksheet text, and the edit is saved with a warning. Inside the book's window they ask for a fix naming chapter 5 only. Under AC13 the required-sections check fails on chapter 3, which AC11 forbids the fix to touch. Every attempt fails, AC20 refunds the full price and AC24 lets the user keep the book, so the user can win a refund through their own edit, again and again. Under D1 and AC33's "every part outside", the same input should pass with a warning. A test-writer cannot write one expected outcome. |
>
> Reviewer's note: "I did not read feature-07 (outside the load list): if it forbids saving an edit that leaves out a required section, finding 1 drops to Medium."

## Reproduction

```text
1. Read feature-10-fixes-refunds.md AC11, AC13, AC33 and the D1 row of Open questions.
2. Take the case: chapter 3's worksheet emptied by the user (saved with a warning, F7); a fix in the book's
   window names chapter 5 only.
3. Ask what the fix's validation returns for the required-sections check.
```

Observed 2026-12-22: AC13 makes it fail (whole-book check on the whole version, so every attempt fails and AC20
refunds the book), while D1 and AC33 make it a warning (the fix passes). Two expected outcomes for one input.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing one expected outcome, written as a Given/when/then
      criterion of the feature file, that AC13, AC33 and D1 all agree with. If the answer is a choice, it is
      asked of the owner (or taken under the owner's delegation and marked so), never guessed. First read
      feature-07 (`p2-08`): if F7 forbids saving an edit that drops a required section, say so with the line.
- [x] AC2 — The **class** is addressed, not only this instance: every one of F4's free checks (counts,
      required sections, MCQ and QnA answers, readability, the disclaimer page, page count) and the AI judge is
      placed either on the whole version or on the parts the fix changed, with what an untouched part's failure
      does; this also settles `p2-11-feature-10-fixes-refunds.m4-counts-check-in-a-fix`.
- [x] AC3 — A regression check fails without the fix: an error-path criterion whose Given is the
      reproduction's case, which the round-2 text of AC13 contradicts.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Finding real: feature-07 AC13 (`specs/features/feature-07-editor.md:80-83`) lets a user save "a required section left empty" or "an MCQ with no marked answer" with a warning. feature-10 AC13 now places every free-check failure by the part it is found in: only in a part the fix may not change → warning, never fails the fix (D1); in a changed part, or a whole-book check → decides. The reproduction's case (worksheet emptied in chapter 3, fix names chapter 5) now has one outcome: warning, fix decided on chapter 5. AC13, AC33 and the D1 row say the same. No new choice: D1 already said untouched parts' failures are warnings; the whole-book checks must hold for 100% of versions (N3, N5, N7), so they cannot be warnings | Read AC11–AC13, AC33, D1 row against feature-07 AC13 and feature-04 AC2 |
| 2 | Class: AC13 names every free check by kind. Per-part checks (counts, required sections, MCQ and QnA answers, readability): warning when only in an untouched part. Whole-book checks (N to N+2 pages, template, disclaimer page): decide, met by changing only the parts the fix may change. AI judge: on the parts the fix may change, with repetition against the rest (as feature-04 AC2). This settles `.m4-counts-check-in-a-fix` (left for whoever takes it to close with this evidence) | Read AC13 |
| 3 | AC33 (error path) now has the reproduction's Given (worksheet emptied, readability failing, fix names chapter 5); under round 2's AC13 that case failed the fix, so AC33 contradicts the old text | Read AC33 against round 2's AC13 at `566d6f9` |

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-10-fixes-refunds.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` F4, F7 | the free checks; what a user's edit may save |
| `projects/ebook-generator/specs/features/feature-07-editor.md`, if written | whether an edit may drop a required section |
| `projects/ebook-generator/board/done/p2-11-feature-10-fixes-refunds.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 0 items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: PASS (reviewer-spec, fresh, pinned copy at e2163ae, 2026-12-22; an earlier reviewer stopped at the usage limit with no verdict and does not count)
  ```
  VERDICT: PASS

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 1 | Medium | feature-10-fixes-refunds.md:83 (AC33) against :71-79 (AC13), :38-39 (AC1) | AC33's "the fix passes or fails on chapter 5 and the checks of the whole book" is narrower than AC13: in the book's window the fix may change every part but the user's edits, so AC13 lets other unedited chapters decide too; AC33's sentence holds only for a rewrite-window fix | A book-window fix names chapter 5; the AI judge scores unchanged, unedited chapter 4 at 3; AC13 says it decides, AC33's sentence says not. AC33's own Given still has one outcome, so not High |
  | 2 | Medium | feature-10-fixes-refunds.md:195 (D1 row); card :109, against board/done/p2-11-feature-10-fixes-refunds.md:143 | D1 says "same choice, no new one", but the parent card's handoff item 13 still puts "required sections" among whole-book checks; nothing tells p2-15 item 13 is superseded | p2-15 copies D1 from item 13 and brings the contradiction back |
  | 3 | Low | card :112-115 (note 1); feature-10-fixes-refunds.md:73-78 | Note 1's proposed alignment with feature-04 AC2 is incomplete: feature-04 AC2 lets page count and the page/file checks AC13-AC15 (characters, F12) decide; feature-10 AC13 names pages, template, disclaimer, and never places the characters check | A broken character on an untouched page has no stated outcome in feature-10; nearly unreachable (feature-04 A9) |
  | 4 | Low | card :119-121 (note 3) | The sentence conflicting with O11 is in feature-11 AC25 (feature-11-admin.md:119-121), not AC26 | p2-15 edits AC26 and leaves the conflict in AC25 |
  | 5 | Low | feature-10-fixes-refunds.md:226 (Traceability AC13) | N6 listed among NFRs whose "whole-book checks hold for 100% of versions"; N6 is the AI judge's per-chapter score, deliberately not applied to untouched parts | A reader takes N6 as a reason to AI-judge chapter 3, which D1 forbids |

  Notes: Read feature-10 in full (247 lines, INDEX first, no TBD, no implementation), the card, the parent's round-2 verdict, SPEC F4/F5/F7/F10/N3-N7, glossary, TRACEABILITY R10/R28/R41/R47/R49/R50, feature-07 AC7-AC15, feature-04 in full, feature-11 AC25/AC26, Q2/Q13, KICKOFF §3/§6. The round-2 High is gone: for the reproduction AC13, AC33 and D1 give one outcome (warning; chapter 3 cannot cause a refund); feature-07:80-83 confirms an empty required section may be saved with a warning. Every F4 free check plus template and AI judge is placed with one outcome; AC33 is an error path, traced, D1 kept apart as delegated. Notes 2-3 accurate except finding 4; note 1 except finding 3. Round 2's AC13 at 566d6f9 checked only via the parent verdict's quotation.
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: created by split.sh from p2-11-feature-10-fixes-refunds round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: claimed; AC13 and AC33 of feature-10 rewritten; released to review.

**Owner answers for p2-15:** none new. D1 (delegated, from `p2-11`) is restated per check, same choice.

**Notes for p2-15: other feature files that must change (not edited here)**
1. `feature-04-validator.md` AC3 validates a whole-book fix "as in AC1" (every part judged, failing parts
   regenerated) and a one-chapter fix with "the fixed chapter". To agree with feature-10 (O1, O5, D1, AC13), a fix
   is validated as in feature-04 AC2, with "the parts the fix may change" in place of the rewritten part, for a
   whole-book fix too: text the user edited and the request does not name is never regenerated.
2. Owner answers in conflict, both "owner 2026-12-22": `feature-11-admin.md` Q2 (row at line 197: a failed
   admin-triggered fix after the 7 days returns what was paid, as in F10) against feature-10 O10 (nothing
   returns automatically; the admin decides). The owner must pick one at the Phase 2 sign-off.
3. `feature-11-admin.md` delegated 13 (line 208: a refunded book may still be fixed, nothing returns twice)
   against feature-10 O11, an owner answer (a book refund closes every fix window on the book). An owner answer
   outranks a delegated one; feature-11 AC26 follows O11 unless the owner says otherwise.
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: released to review/ (round 1). AC1-AC3: AC13 places each failure by part; AC33 reproduction; class covers every free check
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: round 1 PASS; its 2 Medium and 3 Low filed as `.m1`–`.m5`.
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: released to done/. round 1 PASS
