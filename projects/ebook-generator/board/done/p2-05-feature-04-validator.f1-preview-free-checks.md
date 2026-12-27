---
id: p2-05-feature-04-validator.f1-preview-free-checks
title: "Fix surviving finding — preview-free-checks: free checks on previewed pages of the paid book"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-05-feature-04-validator]
repo: knowledge-repo
severity: High
parent: p2-05-feature-04-validator
depth: 1
source: review of p2-05-feature-04-validator round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-7e030123
claimed_at: 2026-12-22T11:08:42+0530
branch: 
review_round: 2
review_lines: 1
---

# p2-05-feature-04-validator.f1-preview-free-checks — fix surviving finding: preview-free-checks

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [What changed, per criterion](#what-changed-per-criterion)
5. [Fixes before round 2](#fixes-before-round-2)
6. [Files to load](#files-to-load)
7. [Out of scope](#out-of-scope)
8. [Pre-flight](#pre-flight)
9. [Review](#review)
10. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p2-05-feature-04-validator`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/specs/features/feature-04-validator.md:37-39 (AC1) with :56-60 (AC7); against specs/SPEC.md:216 (N5), :188 (F12 success), :259 (glossary "Free checks") | This was introduced by the fix for round-1 finding 3. AC1 sends both the free checks and the AI judge to AC7 for previewed parts ("on previewed parts, as AC7 says"). AC7 says "They are not judged again: the results of their preview checks stand", and the only exception is a check over the whole book (page count, repetition). Read plainly, none of the per-page free checks runs again on the contents page or chapter 1 in the paid version: not AC14 (each page matched to the template) and not AC15 (every character shows). That contradicts SPEC's glossary ("free checks ... run on every version"), N5 ("0 pages of the PDFs and fixed-layout EPUBs" differ; "the validator compares each page") and F12 ("no missing or broken characters"). D3, the delegated decision, only asked whether previewed parts are *judged* again. Nothing asked or decided about the free checks. | A Tamil or Urdu book is previewed, then paid for. The paid version's print-ready PDF and EPUB are rendered for the first time, and a character on a chapter-1 page fails to show. Under AC1 and AC7 the preview's results stand, so AC15 and AC14 never run on those pages, and the book reaches the library with broken characters, breaking N5 and F12. A test-writer who reads "judged" as the AI judge alone writes the opposite test, which re-checks those pages. In that version, a failure there fails the attempt under AC7's last sentence and leads to a refund. The two tests contradict each other. |

## Reproduction

```sh
sed -n 37,60p projects/ebook-generator/specs/features/feature-04-validator.md   # AC1 and AC7
grep -n "Free checks" projects/ebook-generator/specs/SPEC.md                     # glossary: run on every version
```

Observed 2026-12-22: AC1 points the free checks and the AI judge for previewed parts to AC7, and AC7 lets the
preview's check results stand except for page count and repetition, so AC14 (template match) and AC15 (characters)
do not run on the contents page and chapter 1 of the paid version, whose files are rendered for the first time.

## Acceptance criteria

- [ ] AC1 (open in `p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten`: AC7 vs AC2/D1/D4 for a previewed part not rewritten) — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing criteria under which every free check that
      concerns a version's pages or files (AC13 to AC15 at least) runs on every page of the paid version, the
      previewed contents and chapter 1 included, and which say what a failure on a previewed page leads to, given
      that those parts are never regenerated (owner 2026-12-22, Q2). Where that outcome is a choice, it is asked of
      the owner, or taken as the recommended option under the owner's delegation of 2026-12-22 and recorded as
      "owner-delegated 2026-12-22: recommended option".
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found (every other place where a criterion exempts parts from checks: AC2's
      warnings on parts not rewritten, AC3's one-chapter fix, AC4's user edit, AC5's check with AI).
- [x] AC3 — A regression check fails without the fix: the reproduction, run on the parent's version of the file,
      still shows AC14 and AC15 skipped for previewed pages.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## What changed, per criterion

File: `specs/features/feature-04-validator.md` (247 lines after the round-1 fixes).

| AC | Change | Checked by |
|---|---|---|
| AC1 | AC7 now says the AI judge does not judge previewed parts again (D3), but every free check (AC8 to AC15) runs on the whole paid version, previewed parts and their pages included; a failure on a previewed part's own content or pages fails the attempt (AC20), since the part is never regenerated. AC1 says only the AI judge defers to AC7. Not a choice: the one reading that keeps Q2, the glossary, N5 and F12 together, so stated as assumption A8, not delegated. D3's answer row says its scope is the AI judge | `sed -n 37,62p` of the feature file: AC1 and AC7 |
| AC2 | Class searched: every criterion that exempts parts from checks. AC2 (rewrite) had the same shape: a page or file check failing on a page not rewritten was a warning under D1, so a rewritten version could be delivered with broken characters or off-template pages. Fixed: AC13 to AC15 on any page decide the result (A9). AC3 (one-chapter fix) follows AC2. AC4 (user's edit) runs every free check: no skip. AC5 (check with AI) makes no version and no files: nothing to skip | AC2 and §Assumptions A9 |
| AC3 | The reproduction on the parent's version (`git show 357ad66:…/feature-04-validator.md`, lines 56–60) still reads "the results of their preview checks stand", with page count and repetition the only exceptions; the fixed file runs AC8 to AC15 on previewed pages | `git show` of the parent's commit vs the file |

For `p2-15` and the other feature files (not edited here):
- feature-02 (preview, `p2-03`): the paid book's previewed parts must pass every free check, and their preview AI-judge results stand (A8, D3).
- feature-12 (`p2-13`, owner answer 2): a user's edit with characters the book's language cannot show cannot be saved. That narrows R28, and feature-04's AC4 still says only the page count blocks a save; p2-15 should carry feature-12's answer into AC4's wording or SPEC F7.

## Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High) — A9 was a product choice for AC14, filed as an assumption, reversing part of D1 | Yes: AC4 lets a user save with an AC14 warning (R28), and A9 then failed every later rewrite on that page | A9 withdrawn. Delegated choice D4: the page count (AC13) and a character that cannot be shown (AC15) on any page decide a rewrite's or one-chapter fix's result; an AC14 difference on a page not rewritten is a warning, as D1. AC2's wording and the traces of AC2 and AC3 changed | Feature file AC2, §Assumptions A9, §Open questions D4 |
| 2 (High) — D1's answer row still said every failure on a part not rewritten is a warning, against AC2; p2-15's record named only D3 | Yes: D1 row unlimited, AC2 limited | D1's row now says it is narrowed by D4; the handoff log below lists D4 (delegated) and D1's narrowing for p2-15 | Feature file D1 row; handoff log |

Findings 3 and 4 (Medium) are filed as `p2-05-feature-04-validator.f1-preview-free-checks.m1-feature-12-regeneration` and `.m2-ac2-fail-at-once` in `board/todo/`.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-04-validator.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` (F4, F12, N5, glossary), `specs/TRACEABILITY.md` | the rules it breaks |
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/board/done/p2-05-feature-04-validator.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed (AC1's trace did not
      cite the glossary entry the fix rests on).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1:

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-04-validator.md:40-45 (AC2), :159 (A9), against :48-50 (AC4) and :209 (D1) | The class fix A9 is filed as a one-answer assumption, but for AC14 it is a product choice that reverses part of D1, a delegated owner decision; not marked "owner-delegated 2026-12-22: recommended option" and not asked. A9's reason ("the user's own edit cannot leave such a page") covers AC13 and AC15 (feature-12's characters) but not AC14: AC4 still lets a user save with an AC14 failure, which A9 then makes fail every later rewrite and one-chapter fix. Brings back round-1 finding 1 for AC14. | A user saves chapter 3 with an AC14 spacing warning (AC4, R28), then pays to rewrite chapter 5: under AC2/A9 the AC14 failure on chapter 3 decides, AC2 forbids regenerating it, all 4 attempts fail and the credits come back; every later rewrite and fix fails the same way. |
| 2 | High | projects/ebook-generator/specs/features/feature-04-validator.md:209 (D1 answer row) vs :43-45 (AC2); board/review/p2-05-feature-04-validator.f1-preview-free-checks.md:113-114 | D1's answer row still says, with no limit, that a failing part not rewritten is a warning; AC2 now says AC13 to AC15 on any page decide. Unlike D3's row, D1's row does not say it was narrowed, and the card's record for p2-15 mentions only D3. Two statements in one file contradict each other. | One test-writer, trusting D1, delivers a rewrite with a broken character on a page not rewritten with a warning; another, trusting AC2, fails it. p2-15 copies D1 into SPEC F7/F10 unchanged. |
| 3 | Medium | projects/ebook-generator/specs/features/feature-12-languages.md:119-125 (AC21) vs feature-04-validator.md:57-62 (AC7), :40-45 (AC2) | feature-12 AC21 regenerates a part on a page with unshowable characters in any generated, rewritten or fixed version; feature-04 now runs AC15 on previewed and not-rewritten pages and forbids regenerating those parts. Not recorded for p2-15. | A broken character on a previewed chapter-1 page: a feature-12 test expects chapter 1 regenerated, a feature-04 test expects the attempt to fail. |
| 4 | Medium | projects/ebook-generator/specs/features/feature-04-validator.md:43-45 (AC2) | AC7 says a failure on a part that cannot be regenerated fails the attempt; AC2 only says "as in AC18 to AC20", and AC18 regenerates "that part". | A test-writer cannot tell whether a broken page not rewritten fails the attempt at once or uses up the rewritten part's 2 regenerations first. |

Notes: The original finding is gone: AC1 sends only the AI judge to AC7; AC7 runs AC8 to AC15 on the whole paid version and a
failure there fails the attempt, matching Q2; A8 is a genuine one-answer assumption (F12, N5). AC3 holds on the saved
parent file (lines 56-60); `git show 357ad66` could not be run from the pinned copy. Checklist otherwise met (246 lines,
INDEX, no TBD, no implementation, error paths AC20-AC22, every AC traced). Findings 1-2 are limited to the class fix
(A9/AC2). m1-m5 not re-raised.
```
- Round 2:

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-04-validator.md:57-62 (AC7) vs :40-45 (AC2), :209 (D1), :212 (D4) | The fix creates a new contradiction between AC7 and AC2/D1/D4. AC7 applies to "a paid book whose contents and chapter 1 were previewed, when it is validated". It is not limited to the order's first version: its "never regenerated" plainly covers every later version of the book. AC7 now runs AC8 to AC15 on the previewed parts and says "a failure on a previewed part's own content or pages fails the attempt". AC2/D1 say that a check failing only on a part that was not rewritten is a warning, and D4 (the round-1 fix) says the same for an AC14 difference on a page not rewritten. In a rewrite or a one-chapter fix of a previewed book, the previewed chapter 1 is both a previewed part and a part not rewritten. Neither criterion says which one wins, and AC18 lists AC2, AC3 and AC7 as exceptions with no order between them. The parent's AC7 ("the results of their preview checks stand") did not have this clash. The card's AC2 class search looked at AC2 alone, not at where AC2 and AC7 overlap. | A user previews a book, pays, then edits chapter 1 and saves it with a readability (AC11) or template-spacing (AC14) warning, which AC4 and R28 allow. Later they pay to rewrite chapter 5. A test written from AC2/D1/D4 delivers the rewrite with a warning. A test written from AC7 fails the attempt, and since chapter 1 is never regenerated, all 4 attempts fail and the credits come back. The same happens to every later rewrite and one-chapter fix of that book. This is round-1 finding 1's outcome again, now through AC7. |
| 2 | Medium | projects/ebook-generator/specs/features/feature-04-validator.md:48-50 (AC4) vs :212 (D4); feature-12-languages.md:135-137 (AC23) | D4's reason for letting AC15 decide on any page is that a user's edit cannot be saved with an unshowable character (feature-12 owner answer 2). feature-04's AC4 still says only the page count blocks a save. Within feature-04 alone, an AC15 warning can be saved, and D4 then fails every later rewrite. The card records this for p2-15, but only "into AC4's wording or SPEC F7", so AC4 itself may never be changed. | A test-writer working from feature-04 alone saves an edit containing an emoji with a warning (AC4). Under AC2/D4 every later rewrite of that book fails AC15 on that page, while feature-12 AC23 says the save should have been refused. |

Notes: The verbatim finding is gone: AC1 sends only the AI judge to AC7, and AC7 runs AC8 to AC15 on previewed pages, a failure
failing the attempt (A8 a genuine one-answer assumption: Q2 + F12/N5). AC3 holds on the saved parent file (AC7 lines 56-60,
AC1 line 38). Round-1 findings 1 and 2 fixed as stated: A9 withdrawn, D4 added and marked delegated, D1's row narrowed, D4
listed (delegated) with its options. Checklist otherwise met (247 lines, INDEX, no TBD, no implementation, error paths
AC20-AC22, every AC traced). m1-m5 and f1.m1/.m2 not re-raised; git could not be run from the pinned copy.
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: created by split.sh from p2-05-feature-04-validator round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: fixed (AC7, AC1, AC2; assumptions A8, A9). No owner or delegated choice
  was needed. **Owner answers for p2-15:** none new; D3 (delegated) is narrowed to the AI judge.
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: released to review/ (round 1). AC1: AC7/AC1 run every free check on previewed pages (A8); AC2: AC2 class fix (A9); AC3: parent text shows the skip
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: released to in-progress/. round 1 FAIL: fixing findings 1-2
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: round 1 FAIL (2 High), fixed. The earlier line's "none new" is
  superseded. **Owner answers for p2-15 — (delegated)**, for the owner's review at the Phase 2 sign-off:
  8. (delegated) D4 — in a rewrite with AI or a one-chapter fix, the page count and a character that cannot be shown,
     on any page, decide the result; an AC14 difference from the template on a page not rewritten is a warning.
     Weighed: (a) AC13 and AC15 decide, AC14 a warning, recommended; (b) all three decide; (c) all three are
     warnings. Why (a): a user's edit cannot leave a wrong page count (it cannot be saved, AC4) or, under
     feature-12's owner answer 2, an unshowable character, so a failure there is the new files' fault and F12 and
     N3 hold for every version; a user's edit can be saved with an AC14 warning (R28), and (b) would then fail
     every later rewrite and fix of that book; (c) would deliver broken characters, against F12. Touches F7,
     F10, N5. (feature-04 AC2, AC3)
  D1 (delegated) is narrowed by D4; D3 (delegated) is narrowed to the AI judge (A8). p2-15 should carry both
  narrowings with D1 and D3.
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: released to review/ (round 2). round-1 findings 1-2 fixed: D4 delegated, A9 withdrawn, D1 row narrowed; m1-m2 filed

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| previewed-vs-not-rewritten | `p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten` |

See standards/review-loop.md#the-split.
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: round 2 FAIL (1 High, 1 Medium). High split to `p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten` (depth 2; not taken by
  this session); Medium filed as `p2-05-feature-04-validator.f1-preview-free-checks.m3-ac4-characters-block-save`. D4 (delegated) and the D1/D3 narrowings above stand
  for `p2-15`.
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: released to done/. round 2 split into 1 fix card(s)
