# Known issues — feature 04, validator

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 10 open `p2-05-feature-04-validator.…` follow-up cards
> (`.f1-preview-free-checks.m*` and `.f1-…f1-previewed-vs-not-rewritten.m*` included), under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal and
> acceptance criteria, copied word for word. "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 04
2. [Medium](#medium) — 8 entries; each can change a criterion of `feature-04-validator.md`
3. [Low](#low) — 2 entries; a missing limit, unnamed checks

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 04, beside
  [feature-04-validator.md](feature-04-validator.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card, citing its card id; one that no longer applies is
  dropped with a line why, on the planning card. No card is filed per entry.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F01-F06.md](../ANSWERS-F01-F06.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### f1.f1.m1-d5-narrows-q2-d3
`p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten.m1-d5-narrows-q2-d3` · Medium · review of p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten round 1, 2026-12-22 (finding 1, Medium)
**Feature 04: Q2, D3 and A8 say "paid book" without D5's limit to the order**

One Medium finding from `p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 1) D5 limits Q2 and D3 to the version made for the order, but the Q2 row, the D3 row and A8 of
      `feature-04-validator.md` still say "in the paid book" / "the paid version" with no limit and no note that D5
      narrows them. Add the note to each, as D1's and D3's rows do, and make sure `p2-15` gets Q2 and D3 with D5's limit.
      Concrete failure it prevents: a test-writer working from Q2 or D3 expects a whole-book fix to leave chapter 1
      unchanged, while one working from AC3 or D5 lets it be regenerated.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### f1.m1-feature-12-regeneration
`p2-05-feature-04-validator.f1-preview-free-checks.m1-feature-12-regeneration` · Medium · review of p2-05-feature-04-validator.f1-preview-free-checks round 1, 2026-12-22 (finding 3, Medium)
**Feature 04 vs 12: regenerating a part with unshowable characters**

One Medium finding from `p2-05-feature-04-validator.f1-preview-free-checks`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 3) feature-12 AC21 regenerates, up to 2 times, a part on a page with characters it cannot show in
      any generated, rewritten or fixed version; feature-04 AC7 and AC2 forbid regenerating previewed parts and
      parts not rewritten, and fail the attempt instead. Record the difference for `p2-15` (feature-12 is not
      edited here) and make feature-04 name the exception it makes to feature-12 AC21.
      Concrete failure it prevents: a broken character on a previewed chapter-1 page; a feature-12 test expects
      chapter 1 regenerated, a feature-04 test expects the attempt to fail.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### f1.m2-ac2-fail-at-once
`p2-05-feature-04-validator.f1-preview-free-checks.m2-ac2-fail-at-once` · Medium · review of p2-05-feature-04-validator.f1-preview-free-checks round 1, 2026-12-22 (finding 4, Medium)
**Feature 04: whether a broken page not rewritten fails a rewrite at once**

One Medium finding from `p2-05-feature-04-validator.f1-preview-free-checks`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 4) AC7 says a failure on a part that cannot be regenerated fails the attempt; AC2 only says
      "as in AC18 to AC20", and AC18 regenerates "that part". Say in AC2 whether a page count or character failure
      on a page not rewritten fails the attempt at once, or first uses up the rewritten part's 2 regenerations.
      Concrete failure it prevents: a test-writer cannot tell which of the two to test.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### f1.m3-ac4-characters-block-save
`p2-05-feature-04-validator.f1-preview-free-checks.m3-ac4-characters-block-save` · Medium · review of p2-05-feature-04-validator.f1-preview-free-checks round 2, 2026-12-22 (finding 2, Medium)
**Feature 04: AC4 and feature-12 on saving an edit with unshowable characters**

One Medium finding from `p2-05-feature-04-validator.f1-preview-free-checks`'s round 2, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 2) D4 lets AC15 decide a rewrite on any page because a user's edit cannot be saved with an
      unshowable character (feature-12's owner answer 2, AC23), but feature-04's AC4 still says only the page count
      blocks a save. Make AC4 agree with feature-12 (an edit with characters the book's language cannot show cannot
      be saved), traced to that owner answer, and record it for `p2-15`.
      Concrete failure it prevents: from feature-04 alone, an edit with an emoji is saved with a warning, and every
      later rewrite of that book then fails AC15 on that page.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### m1-mcq-one-correct-answer
`p2-05-feature-04-validator.m1-mcq-one-correct-answer` · Medium · review of p2-05-feature-04-validator round 1, 2026-12-22 (finding 4, Medium)
**Feature 04: how many correct options an MCQ may have**

One Medium finding from `p2-05-feature-04-validator`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 4) AC10 of `feature-04-validator.md` requires every MCQ to have exactly one answer marked correct, which no source sets (R33, KICKOFF §6 "MCQs with answers", F4 "MCQ and QnA answers"). Ask the owner whether an MCQ has one correct option or may have more, record the answer, and make AC10 trace to it.
      Concrete failure it prevents: An MCQ with two correct options, a normal format, fails the version on a rule nobody decided.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### m2-which-judge-run-sets-kinds
`p2-05-feature-04-validator.m2-which-judge-run-sets-kinds` · Medium · review of p2-05-feature-04-validator round 1, 2026-12-22 (finding 5, Medium)
**Feature 04: which run of the AI judge sets the disclaimer page's kinds**

One Medium finding from `p2-05-feature-04-validator`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 5) AC26 of `feature-04-validator.md` says the page carries the wording for each kind "the AI judge found", but not which run counts; in a rewrite the judge sees only the rewritten part (AC2). Settle whether a kind found in a rewritten part adds its wording to an existing page (ask the owner if it is a choice; under the delegation of 2026-12-22, take the recommended option and mark it delegated).
      Concrete failure it prevents: A rewritten chapter is found financial in a book whose page exists: one test-writer adds the financial wording, another keeps the page.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### m3-missing-image-check
`p2-05-feature-04-validator.m3-missing-image-check` · Medium · review of p2-05-feature-04-validator round 1, 2026-12-22 (finding 6, Medium)
**Feature 04: a check that fails a missing or unmade image**

One Medium finding from `p2-05-feature-04-validator`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 6) `feature-04-validator.md` defines an image as a part, and F6 sends "an image that cannot be made" to F4, but no free check or AI-judge criterion fails a missing or unmade image. Add a criterion (the image count per tier is R6's, its number Phase 4's), traced to F6 and R6.
      Concrete failure it prevents: Chapter 4's image cannot be made; the version passes every criterion and is delivered without it.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### m5-pass-with-warnings
`p2-05-feature-04-validator.m5-pass-with-warnings` · Medium · review of p2-05-feature-04-validator round 2, 2026-12-22 (finding 2, Medium)
**Feature 04: what a rewritten version with warnings on other parts shows**

One Medium finding from `p2-05-feature-04-validator`'s round 2, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 2) D1 (AC2, AC3 of `feature-04-validator.md`) lets a rewritten or one-chapter-fixed version
      be delivered with a warning on a part that was not rewritten, but AC18 records a pass only for content that
      passed every check and AC28 shows "passed the validator" only for a version that passes. Say what such a
      version records and shows (ask the owner if it is a choice; under the delegation of 2026-12-22, take the
      recommended option and mark it delegated), with a row in §States and edge cases.
      Concrete failure it prevents: a user rewrites chapter 5 while chapter 3 carries an earlier warning; one test
      expects "passed the validator" plus the warning, another expects no pass mark.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

## Low

### f1.f1.m2-ac19-one-chapter-fix
`p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten.m2-ac19-one-chapter-fix` · Low · review of p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten round 1, 2026-12-22 (finding 2, Low)
**Feature 04: AC19 leaves out the one-chapter fix's limit**

One Low finding from `p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 2) AC19's parenthetical limits what may be lengthened or shortened for an order's version and a
      rewrite, but not for a one-chapter fix (only the fixed chapter, through AC3's "as in AC2"). Name it in AC19.
      Concrete failure it prevents: a test-writer reading AC19 alone lengthens a chapter that was not fixed.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### m4-preview-free-checks
`p2-05-feature-04-validator.m4-preview-free-checks` · Low · review of p2-05-feature-04-validator round 1, 2026-12-22 (finding 7, Low)
**Feature 04: which free checks apply to a free preview**

One Low finding from `p2-05-feature-04-validator`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 7) AC6 of `feature-04-validator.md` says a preview passes "the free checks that apply to those parts" without naming them. Name the checks that apply to a contents page and chapter 1 (counts, sections, MCQ/QnA answers, readability, characters, consistency) and those that do not (page count).
      Concrete failure it prevents: The test-writer cannot tell whether counts, sections or page count apply to a preview.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.
