---
id: feature-04-validator-book-wide
title: Check a book as a whole - one set of conventions, no contradiction, no topic taught twice, every promise kept, every key solved
flow: F4
priority: must
status: draft
spec: ../SPEC.md
parent: feature-04-validator.md
created: 2026-12-30
---

# feature-04, book-wide checks — Check a book as a whole

> Section H of [feature-04-validator.md](feature-04-validator.md), in a file of its own so that both stay within 300
> lines (`p2-q2-book-wide-checks`, 2026-12-30). feature-04's terms, criteria and decisions hold here; its AC numbers
> continue: AC31 to AC38, D14 to D16. The evidence is `prototypes/book-quality-review/README.md` (I1, I6, I8 to I10).

## INDEX
1. [User story](#user-story)
2. [Acceptance criteria](#acceptance-criteria) — the contract; read first
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Out of scope](#out-of-scope)
6. [Open questions](#open-questions) — D14 to D16, owner-delegated 2026-12-30
7. [Traceability](#traceability)

## User story

As a user who ordered a book, I want it checked as a whole before I get it, so that no page contradicts another, no
topic is taught twice, nothing promised is missing, and every answer in its keys has been worked out by a solver that
was not shown the key.

## Acceptance criteria

Terms are feature-04's: *part*, *attempt*, *version*, *AI judge*, *free checks*. The *contents* are the contents page
with feature-03 AC20's line per section on what it teaches; the *conventions* are feature-03 AC20's. A *numerical* is a
QnA question whose model answer is a number, with or without a unit.

These rules hold for every check below:

- AC31 to AC34 are run by the AI judge (feature-04 AC16b's model), each in calls of its own; AC35 is a free check. They
  run on the version made for an order, on a free preview (on the parts it holds, as feature-04 AC6), and on the parts
  a rewrite with AI or a fix changes (feature-04 AC2, AC3).
- A failure fails one named part, which is regenerated as feature-04 AC18 says, with the check's *entries* as what to
  fix. An entry gives its place (and, AC31 and AC32, the second place), the statement as written (and the second one),
  what is wrong and the correct statement, in the book's language.
- In a rewrite or a fix only a part it changes may fail; a failure that would fall on another part is a warning
  (feature-04 AC2, AC3, D1). In the version made for an order the previewed parts are not checked again against each
  other (their preview results stand, D3); a failure between a previewed part and another fails the other (AC7).

- **AC31** — Given a book's contents and conventions (feature-03 AC20), when they are written or rewritten, then
  before any chapter is written to them the AI judge checks them. Two sections that both teach one concept, formula or
  worked example as new fail the contents page, the entry naming both; a section that names an earlier one and
  practises or applies it does not. A factual, formula, unit or sign error in the conventions (as feature-04 AC16
  defines each) fails the contents page too. Must fail: I8's contents, the lens formula taught in 1.5 and in 2.1 and
  power in 4.5 and in 5.1, with one entry each; conventions saying distances measured along the incident light are
  negative (I1). Must pass: "1.5 The lens formula" beside "2.3 Problems on the lens formula of 1.5". AI calls: one per
  contents written, so at most 3 in an attempt (D15).
- **AC32** — Given a version whose chapters have each passed the AI judge, when the contradiction check runs, then each
  chapter is compared with the conventions and with every other chapter. A statement that cannot hold beside a
  convention, or beside another chapter's statement on the same case (a sign rule, a symbol's meaning, a unit, a
  constant's value, a formula, a definition), is a contradiction: against a convention it fails its chapter; between
  two chapters it fails the later one, its correct statement the earlier one's (D16). Must fail: I1, p54's "negative"
  for distances along the incident light against p9's "positive", failing p54's chapter and naming both pages' places.
  Must pass: a concave mirror's focal length stated negative and a convex mirror's positive (two cases, not one). AI
  calls: one per chapter when every chapter has passed the AI judge, and one per chapter regenerated after that.
- **AC33** — Given a chapter with its extras and the book's contents, when the promise check runs, then a heading or
  sentence that promises content (a worked example, practice problems, a table, a figure, a place named by its number)
  that the chapter and its extras do not hold, or, for a place named elsewhere, that the contents do not list, fails the
  part holding the promise; the entry quotes it, its correct statement the promise kept or dropped. Must fail: I6, "work
  through a numerical example" with no example after it, and a section headed "Numerical practice" holding no problem,
  one entry each. Must pass: a "Worked example" heading over a worked example. AI calls: as AC32.
- **AC34** — Given a chapter's MCQs and numericals, when the solver runs, then the AI judge answers each in a call shown
  the item, its chapter and the conventions but neither the marked option nor the model answer (only, for a numerical,
  its unit). For a numerical it gives its working as one arithmetic expression with the values in; the expression's
  value, computed without an AI, is its answer. An MCQ whose marked option is not the solver's one answer, or a
  numerical whose model answer neither equals the solver's value rounded to the model answer's significant figures nor
  lies within 1% of it, fails the MCQs or the QnA, the entry naming the item, its correct statement the solver's answer
  and working (I10, D14). Must fail: a wrong option marked; a model answer 10% off. Must pass: "1.5 m" where the
  expression gives 1.4634 m. AI calls: one per chapter with MCQs or numericals, and one per such part regenerated.
- **AC35** — Given a version, when its chapters are compared, then each sentence of 6 or more words, and each tip or
  callout, whose text is the same in 2 or more chapters (case, spacing and punctuation aside) is listed in the
  validation record with the chapters it is in and whether the book type's template printed it or the writer wrote it.
  Nothing fails for it; `p2-q4-practice-mix-by-type` decides what goes (D16). Must list: I9's tip box in all 8 chapters,
  as the template's; a 6-word sentence of the writer's in chapters 2 and 5, as the writer's. Must not list: a sentence
  in one chapter, or one of 5 words. AI calls: none.
- **AC36** — Given, per language a tier is sold in, a labelled sample with at least 10 planted faults per check (AC31:
  overlaps, I8's two among them; AC32: contradictions, I1 among them; AC33: broken promises, I6's two among them; AC34:
  5 wrong marked options and 5 wrong numerical keys) and at least 20 clean contents, chapters or keys per check, when
  the checks run on it before the tier opens and after any change of the judge's model or of what a check asks it,
  then each check flags at least 90% of its planted faults at their place, every I1, I6 and I8 item among them, and at
  most 10% of its clean items (D16). A check that flags nothing, or everything, fails. The tier takes new orders only
  while every check meets this, as feature-04 AC16b says for AC16c; the run is AC16c's.
- **AC37** — *Error path:* Given a part a check of AC31 to AC34 still fails after its 2 regenerations, or a check that
  cannot run or gives an entry with its place, statement or correct statement missing (or, AC34, an expression that
  cannot be computed), when the attempt continues, then the attempt fails (feature-04 AC20) or counts as one that
  cannot finish (AC21); no version is delivered with such a check failed or not run, except as a rewrite's or fix's
  warning, and the record names the check and the part (AC22).
- **AC38** — Given a version, when its validation record is read, then it states for AC31 to AC34 the AI calls each
  made in each attempt, and no count exceeds AC31's 3, AC32's and AC33's n + g each, or AC34's c + h, where n is the
  chapters, g the chapters regenerated after AC32 first ran, c the chapters with MCQs or numericals, and h the MCQ and
  QnA parts regenerated after AC34 first ran. AC35 and the conventions (feature-03 AC20) make no call of their own.
  `p4-measure-quality-check-cost` measures these calls in tokens and rupees.

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | Nothing new | A book with no MCQs and no numericals: AC34 makes no call, recorded as nothing to solve |
| loading | The progress page's contents stage, then its checking stage (feature-03 AC1) | AC31 runs in the contents stage, before chapters are written |
| partial / in progress | The same stages while parts are regenerated | Never waits for the user (feature-04 AC18) |
| error (recoverable) | Nothing new | The failed part is regenerated with the entries (AC18) |
| error (fatal) | F3's, F7's or F10's failure messages | AC37 |
| success | The version shows it passed | Entries, repetition list and calls in the record (AC35, AC38) |
| topic with no conventions | Nothing different | AC31 checks overlap only; AC32 compares chapters with each other |
| rewrite or fix | A warning for a failure on a part it did not change | The rules above; feature-04 AC2, AC3 |

## Data in / data out

**In:** the contents with a line per section, the conventions, each chapter with its extras, the language and reader
level, and the book type's template text (to tell its text from the writer's, AC35).
**Out:** per check, pass or fail per part with its entries; the repetition list (AC35); the AI calls per check per
attempt (AC38).
**Persisted:** with the version's validation record (feature-04 AC28), for as long as the version exists (C2).

## Out of scope

- A chapter's own errors, scores and question errors → feature-04 AC16 to AC16c.
- The curriculum, the region and the coverage check → `p2-q3-curriculum-and-region`.
- Removing the template's repeated text, question formats, worksheet answers → `p2-q4-practice-mix-by-type`.
- Which model judges, and the cost in tokens and rupees → `p4-adr-judge-different-model`,
  `p4-measure-quality-check-cost`. Diagrams → `p4-adr-drawn-diagrams`. Code → the planner, after review.

## Open questions

None open. By delegation, under the owner's standing instruction (HANDOFF §Decisions 2026-12-28), options weighed, for
the owner's next bulk review; D14 and D15 are `p2-q2`'s owner questions 1 and 2.

| # | Question | Blocks | Decided | Answer |
|---|---|---|---|---|
| D14 | Is every answer key solved by a step that is not shown it? | AC34, AC36 | owner-delegated 2026-12-30: recommended option (`p2-q2`) | (a): the AI judge's model answers every MCQ and numerical in a call shown no key; a numerical's working is one expression computed without an AI; a key that neither matches the solver's value at the key's significant figures nor lies within 1% of it, or an MCQ marked other than the solver's one answer, fails its item. Weighed: (a) a solver plus computed arithmetic — **recommended**: the key cannot bias the answer and an AI's arithmetic slip cannot fail a right key; (b) the AI only — its arithmetic slips fail right keys and cost regenerations; (c) none — I10's keys stay unchecked (all right in the demo, by luck) |
| D15 | When does the contents check run? | AC31 | owner-delegated 2026-12-30: recommended option (`p2-q2`) | (a) before any chapter is written: an overlap or a wrong convention costs one contents rewrite. Weighed: (a) — **recommended**: no chapter is written to a wrong outline, and a free preview's contents are checked before the user sees them; (b) after the book is written — an overlap regenerates written chapters, and a previewed order's contents can no longer change (AC7) |
| D16 | How are contradictions, broken promises and repetition found, and how strict is each? | AC32, AC33, AC35, AC36 | owner-delegated 2026-12-30: recommended option (`p2-q2`) | Contradictions and promises: checks of their own, one call per chapter and per chapter regenerated; a contradiction between chapters fails the later (the reader meets the earlier first, and a wrong earlier statement is AC16's to catch). Repetition: listed, never failed, since the template's own text is not the writer's to remove; 6 words and 2 chapters. Each check: AC16c's bar, 90% caught and at most 10% of clean items flagged. Weighed: (a) that — **recommended**: each fault fails the part that can mend it; (b) one call over the whole book — a 300-page book may not fit one call, and one fault would regenerate everything; (c) fail repetition — fails books for template text no regeneration removes |

## Traceability

| AC | Source |
|---|---|
| AC31 | SPEC F4 steps (repetition, accuracy); R10, R49; `prototypes/book-quality-review` I1, I8; feature-03 AC20; owner-delegated 2026-12-30 (D15) |
| AC32 | SPEC F4 steps (accuracy); R10; `prototypes/book-quality-review` I1; feature-04 AC2, AC3, AC7, D1, D3; owner-delegated 2026-12-30 (D16) |
| AC33 | SPEC F4 steps; R10; `prototypes/book-quality-review` I6; owner-delegated 2026-12-30 (D16) |
| AC34 | SPEC F4 steps (MCQ and QnA answers); R33; feature-04 AC10 (D6); `prototypes/book-quality-review` I10; owner-delegated 2026-12-30 (D14) |
| AC35 | SPEC F4 steps (repetition); `prototypes/book-quality-review` I9; owner-delegated 2026-12-30 (D16) |
| AC36 | feature-04 AC16b, AC16c (D13); ADR 0004 §The release bar (90%); `prototypes/book-quality-review` I1, I6, I8; owner-delegated 2026-12-30 (D16) |
| AC37 | SPEC F3, F4 failure modes; R32, R49; feature-04 AC20 to AC22 |
| AC38 | feature-04 AC28; `p4-measure-quality-check-cost` (cost per book); owner-delegated 2026-12-30 (D16) |
