---
id: p2-05-feature-04-validator.f1-preview-free-checks
title: "Fix surviving finding — preview-free-checks: free checks on previewed pages of the paid book"
phase: 2
agent: spec-writer
status: review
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
review_round: 1
review_lines: 1
---

# p2-05-feature-04-validator.f1-preview-free-checks — fix surviving finding: preview-free-checks

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [What changed, per criterion](#what-changed-per-criterion)
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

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

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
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

File: `specs/features/feature-04-validator.md` (246 lines).

| AC | Change | Checked by |
|---|---|---|
| AC1 | AC7 now says the AI judge does not judge previewed parts again (D3), but every free check (AC8 to AC15) runs on the whole paid version, previewed parts and their pages included; a failure on a previewed part's own content or pages fails the attempt (AC20), since the part is never regenerated. AC1 says only the AI judge defers to AC7. Not a choice: the one reading that keeps Q2, the glossary, N5 and F12 together, so stated as assumption A8, not delegated. D3's answer row says its scope is the AI judge | `sed -n 37,62p` of the feature file: AC1 and AC7 |
| AC2 | Class searched: every criterion that exempts parts from checks. AC2 (rewrite) had the same shape: a page or file check failing on a page not rewritten was a warning under D1, so a rewritten version could be delivered with broken characters or off-template pages. Fixed: AC13 to AC15 on any page decide the result (A9). AC3 (one-chapter fix) follows AC2. AC4 (user's edit) runs every free check: no skip. AC5 (check with AI) makes no version and no files: nothing to skip | AC2 and §Assumptions A9 |
| AC3 | The reproduction on the parent's version (`git show 357ad66:…/feature-04-validator.md`, lines 56–60) still reads "the results of their preview checks stand", with page count and repetition the only exceptions; the fixed file runs AC8 to AC15 on previewed pages | `git show` of the parent's commit vs the file |

For `p2-15` and the other feature files (not edited here):
- feature-02 (preview, `p2-03`): the paid book's previewed parts must pass every free check, and their preview AI-judge results stand (A8, D3).
- feature-12 (`p2-13`, owner answer 2): a user's edit with characters the book's language cannot show cannot be saved. That narrows R28, and feature-04's AC4 still says only the page count blocks a save; p2-15 should carry feature-12's answer into AC4's wording or SPEC F7.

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
- Round 1: pending — **not** a reviewer who graded either round of `p2-05-feature-04-validator`
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: created by split.sh from p2-05-feature-04-validator round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: fixed (AC7, AC1, AC2; assumptions A8, A9). No owner or delegated choice
  was needed. **Owner answers for p2-15:** none new; D3 (delegated) is narrowed to the AI judge.
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: released to review/ (round 1). AC1: AC7/AC1 run every free check on previewed pages (A8); AC2: AC2 class fix (A9); AC3: parent text shows the skip
