---
id: p2-q4-practice-mix-by-type
title: "A book's practice follows its type, curriculum and length: the right question formats, worked solutions, no empty forms"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: [projects/ebook-generator/specs/features/feature-05-book-types.md, projects/ebook-generator/specs/features/known-issues-f05.md, projects/ebook-generator/specs/features/feature-05-practice.md, projects/ebook-generator/specs/INDEX.md]
depends_on: [p2-q3-curriculum-and-region]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:32:36+0530
branch: 
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p2-q4-practice-mix-by-type — Practice that fits the book

## INDEX
1. [Goal](#goal)
2. [Owner questions](#owner-questions)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

feature-05 AC19 (D4) fixes every chapter's extras at 3 tips, 1 worksheet, 5 MCQs, 3 QnA and 4 checklist lines. A
physics book so made had no numericals, assertion-reason, case-based or long-answer items, worksheets with no answers,
and about a third of its pages in empty forms and a repeated tip box (`prototypes/book-quality-review/README.md` I7, I9).
After this card the spec sets the practice by type, curriculum and pages, and drops what does not serve the reader.
**D4 is an owner decision: changing it is the owner's call.**

## Owner questions

Ask with `AskUserQuestion`; never guess. Recommended options first.

1. **Counts:** (a) scale with pages, with a floor and ceiling per chapter (recommended); (b) keep D4's fixed counts.
2. **Formats for a Course book with a curriculum:** (a) the formats that curriculum's exam uses, with marks (for CBSE:
   MCQ, assertion-reason, short, long, case-based, numerical) (recommended); (b) MCQ and QnA only, as now.
3. **Worked examples:** (a) required in each section that teaches a formula, set out as given, formula, substitution,
   answer, check (recommended); (b) optional.
4. **Worksheet:** (a) only where the chapter has something to fill or draw, and with answers in the key; no name/date
   fields (recommended); (b) as now.

## Acceptance criteria

- [ ] AC1 — feature-05 AC19 is rewritten with the owner's answers 1 and 2, as testable counts and formats per type. (Schema and `book-model` rows → `p2-q4-practice-mix-by-type.f1-book-schema-practice`.)
- [x] AC2 — Worked examples per owner answer 3 are an AC, with their parts named so `p2-q2`'s solver can check them.
- [x] AC3 — The worksheet per owner answer 4; every practice item has its answer in the key (feature-05 AC20 kept).
- [x] AC4 — Layout text printed in every chapter regardless of content (the repeated tip box, the self-check prompt) is
  listed and each kept or dropped by the owner (I9).
- [x] AC5 — feature-05's other book types are stated as unchanged, or changed with the owner's answer.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/standards/definition-of-done.md` §Which gate applies | the gate |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` | the evidence |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §Acceptance criteria (AC17-AC20) | what changes |
| `projects/ebook-generator/specs/features/known-issues-f05.md` | by the rule |
| `board/HANDOFF.md` §Decisions made since KICKOFF | D4's history; never re-ask a settled point |

## Out of scope

- Layout code and the course template → the planner, after review (`layout` module).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-31, 6 items fixed (AC34 pointed at the
  wrong AC; A8's 2-mark items re-read in the paper; AC36's "AC34's rule" ambiguous; AC37's worksheet place; unitless
  answers; a list with no QnA format; SPEC F2, feature-02 AC6, feature-07 and GLOSSARY added to the changes table).

| AC | Evidence | Met |
|---|---|---|
| AC1 | (round 1 fix: numerical its own format with its marks, short answer at 2 and 3 marks, A8 re-read in the paper) feature-05 AC19 rewritten → feature-05-practice AC32 (counts, s = floor(N / c), floors and ceilings), AC33 to AC35 (CBSE formats with marks, numericals); D13, D14 | yes |
| AC2 | feature-05-practice AC36: Given, Formula, Substitution, Answer, Check, named for feature-04-book-wide AC34's solver; D15 | yes |
| AC3 | AC37 (round 1 fix: exactly 1 worksheet a chapter when ordered, 0 when not, 2-6 tasks of five kinds, no name/date fields), AC38 and feature-05 AC20 (every item's answer in the key); D19 superseding D16 | yes |
| AC4 | AC39, AC40: L1 to L8 from `ebook-app/demo/src/html.js` (app `dc41b31`), each kept or dropped; D17 | yes |
| AC5 | D18: case and how-to take D13, D15, D16; picture book keeps D4's numbers once per book, D16 applies; feature-05 D4 row marked superseded | yes |

Round 1 fix (2026-12-31): High 1 (numerical a format of its own, six formats each with marks, AC33-AC35, D14, the
feature-02 AC41 row; must-hold with marks, 40 a chapter); High 2 (D19 supersedes D16: exactly 1 worksheet a chapter
when ordered, AC37, the AC8 row); Medium 3 (A8 corrected from the paper itself: three sections by subject, physics
Q30-39; 3-mark short answers added); Medium 4 (Modules paragraph); Medium 5 (L9-L12 in AC40); Medium 6 (feature-04
AC10, AC16a rows, AC41 routes answers to AC10); Medium 7 (A9, and a sizing card in known-issues-f05 item 9); Lows 8-11
(index count, AC40 heading and L2, AC34 numericals no longer drawn from short/long items, AC8 wording). Folded by the
coordinator's exception to rule 6 (2026-12-31); nothing overflowed 300 lines. Lines: feature-05-practice.md 243,
feature-05-book-types.md 299, known-issues-f05.md 210.

What changed (as of the round 1 fix and round 2's Lows): `specs/features/feature-05-book-types.md` 298 → 299 lines
(INDEX, AC1, AC18, AC19, AC20, D4, traces); `specs/features/feature-05-practice.md` new, 246 lines (AC32 to AC41, D13
to D19, A8 to A10); `known-issues-f05.md` 174 → 211 (changes other files need, with the sizing card); `specs/INDEX.md`
(row 05b and counts). Owner questions 1 to 4 not asked: the owner delegated every open question to the recommended
option (coordinator, 2026-12-31), recorded "owner-delegated 2026-12-31: recommended option".

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-31 (a fresh reviewer-spec, Opus 5.5 high)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-05-practice.md:52-53 (AC33 "Each item shows its marks, as the list records them for its format"), :63 (AC35 "AC33's five"), :167-168 (A8), :199 (D14), :132 (changes row for feature-02 AC41 "of AC33's five") | A numerical's marks cannot be worked out. A8 says CBSE gives numericals 3 marks, short items 2 and long items 5. D14 lists "numerical" as a sixth format "with marks". But AC33/AC35 allow five formats, numerical is not one of them, and AC34 makes a numerical just a short- or long-answer item. So AC33's rule gives a numerical the short item's 2 marks (or the long item's 5), against A8. The syllabus list that feature-02 AC41 is to keep ("of AC33's five" formats) has nowhere to record a 3-mark numerical. AC33's must-hold example states no marks, so it does not settle this. | Example: the CBSE list records short = 2, and a mirror-formula chapter has 3 numericals among its 4 short-answer items. (a) The writer follows the paper (A8) and prints "3 marks". AC41 then fails the part as "without its marks … as the list records them", regenerates it, and the attempt fails. Or (b) the book prints every numerical at 2 marks, which is not what the exam gives, though D14 promises "the formats that curriculum's exam uses, with marks". |
| 2 | High | feature-05-practice.md:80-85 (AC37 "it has a worksheet only if it teaches something to fill in or draw"), :129 (AC8 change "0 or 1"), :154-155 | AC37 says only when a worksheet is forbidden, never when one is required. "Teaches something to fill in or draw" is also no test: "fill the blanks in sentences" and "match two lists" can be made from any chapter's text. The checker AC37 implies (the AC8 change: "0 or 1") accepts 0 in every chapter. Neither the spec nor the changes table records that this departs from KICKOFF §6 ("worksheets/activities after each chapter") and feature-02 AC6. | A user orders worksheets on an 8-chapter physics course full of tables and ray diagrams. The writer makes none. AC37, AC41 and the changed AC8 all pass, and the book is delivered with no worksheet, so the ordered extra has no criterion that ensures it. Or the other way: one build reads "only if" as "if and only if", and the AI judge flips on whether a chapter "teaches something to fill", so the same book passes on one run and fails on the next. |
| 3 | Medium | feature-05-practice.md:167-170 (A8) | A8's question numbers do not fit the CBSE Class X Science design that A8 itself says is unchanged. From my own knowledge, not the PDF, which I could not open: Section A Q1-20 (1 mark), B Q21-26 (2 marks), C Q27-33 (3 marks), D Q34-36 (5 marks, long), E Q37-39 (4 marks, case-based). On that design Q33 is a 3-mark item (A8 says 2), Q35 is a 5-mark long answer, Q37 is case-based (A8 calls both 3-mark numericals), and Q39 is case-based (A8 says 5-mark long). The 3-mark short-answer section, which includes non-numerical items, matches no format in AC33. | A Life Processes chapter gets 2-mark short items only, while the exam's largest section asks 3-mark non-numerical answers. If the PDF confirms this, it is High: the source would not support the claim it is cited for. |
| 4 | Medium | projects/ebook-generator/specs/features/known-issues-f05.md:177-191 (INDEX line 14) | The new section has no `Modules:` paragraph. Its INDEX line names `validator`, `writer`, `generation`, `layout`, `admin`, `edits`. Under review-loop.md §Finding every list step 3, an untagged section in another feature's list is skipped. `known-issues-rule.sh` checks tagged sections only, so it passes. | The feature-04, feature-02 and feature-03 planners skip this section and never see the AC8/AC9, AC41 or writer changes. Only the feature-05 planner reads it. |
| 5 | Medium | feature-05-practice.md:99-114 (AC39, AC40) against ebook-app/demo/src/html.js:49, :56, :58, :61 | The L1-L8 quotes are right, but the list is not complete. html.js also prints, in every chapter, the opener's "You will be able to" box, the "Summary" label, the checklist's "I can ..." column and the worksheet's "Worksheet" side box. None of these is in AC40. AC39 says the only fixed text allowed in every chapter is the labels AC40 keeps. | A validator built from AC39 fails every chapter's "Summary" label, though feature-05 AC10 requires a summary. Or the layout card has to guess whether these are kept. |
| 6 | Medium | feature-05-practice.md:116-120 (AC41), :127-135 | The changes table leaves out feature-04 AC10 (the answer check: an MCQ's answer and a QnA model answer only) and AC16a (the judge reads MCQs, QnA and worksheet tasks). It gives no change for assertion-reason, short, long or case-based items. AC41 sends "no answer in the key" to AC8 or AC9, not to the check that looks at answers. | A case-based item with an empty sub-answer, or an assertion-reason item with no marked letter, gets past AC10 as written. |
| 7 | Medium | feature-05-practice.md:171-174 (A9) | A9 says a small book is "no heavier" apart from long-answer and case-based items. It leaves out AC36's worked examples, which every formula section of every type now carries, and the extra numericals. The fit is `UNVERIFIED`, and no card measures it. | A 24-page, 7-chapter curriculum book: each chapter has 2 assertion-reason, 3 short, 1 long, 1 case-based item, 2 numericals, and a worked example in every formula section. The book overruns N+2, fails AC27, and the order is refunded. Nothing on the board would see this before launch. |
| 8 | Low | projects/ebook-generator/specs/INDEX.md:47 | The known-issues-f05 row says 174 lines; the file now has 191. | The next session trusts the wrong count. |
| 9 | Low | feature-05-practice.md:105, :108, :114 | AC40's heading says "printed in every chapter", but L8 is printed once (html.js:66, keyHtml). L2's name and date labels come from the writer's content (`w.fields`), not from the template's own text. | A reader looks for an L8 per chapter, or takes L2 for a template constant. |
| 10 | Low | feature-05-practice.md:56-59 (AC34) | AC34 cannot be met when a list records only case-based among the QnA formats and a chapter teaches a formula: there are no short or long items to be the ≥2 numericals. | Every such book fails AC41. This is hypothetical for CBSE. |
| 11 | Low | known-issues-f05.md:184 | It says feature-04 AC8 "still checks D4's fixed counts". AC8 actually defers to "the number its type's template sets (feature-05)". | The feature-04 planner looks for a number to change that is not in AC8. |

Notes:
- Worked by hand: AC32 N=62, c=8 → s=7, 7 MCQs, 4 QnA; N=24, c=7 → s=3, 5 MCQs, 3 QnA; s=30 → 15 MCQs, 8 QnA. AC33 at s=7: 2 assertion-reason, 4 short, 2 long, 1 case-based. AC34 at s=7: 3 numericals. Floors at s=0 hold. AC36's mirror example is right (−60 cm; check −1/20).
- L1-L8 quotes all match html.js; `dc41b31` is an origin/master commit.
- INDEX and line counts hold (217 and 299); no TBD.
- Not a finding: SPEC F2 and feature-02 AC6 contradictions are recorded in the changes table.
- Could not check: the CBSE sample paper PDF (no web access); finding 3 rests on the reviewer's knowledge.
````


- Round 2: FAIL, 2026-12-31 (a fresh reviewer-spec, Opus 5.5 high)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-05-practice.md:136-151 (Changes other files need); known-issues-f05.md:184-186 (Modules tag) vs architecture/book-schema.md:46-48, :97-99, architecture/book-schema.json:379-382, and the built ebook-app/src/modules/book-model/book-schema.json:381 | The changes table is not complete. It leaves out the book schema and the `book-model` module. book-schema.md:47 says the extras' counts "3 tips, 1 worksheet, 5 MCQs, 3 QnA, 4 checklist statements" never change, in any version. The schema, both in architecture and already built in the app, fixes `mcqs` at minItems 5 / maxItems 5 and `qna` at 3/3. It also has nowhere to put an assertion-reason, short-answer, numerical, case-based or long-answer item, a mark value, a case passage, or a worked example's five labelled parts (a section holds only paragraphs, a figure and Tip/Key point callouts). `writer/schemas.ts` copies these definitions. The known-issues section's Modules tag leaves out `book-model`, so §Finding every list does not send this section to any `book-model` planning card. | A planner works from the table and the list, and schedules writer, validator and layout cards. Take the demo-sized book, N=62, c=8, s=7. AC32 asks for 7 MCQs, but the built `book-model.validate` and the writer's strict schema allow exactly 5. So either every such attempt fails AC8/AC41 and the order is refunded, or the writer card stops halfway because module rules keep it out of `book-model` and a schema version bump has to be re-planned. Every course, case or how-to book with s ≥ 6 is affected, and so is every curriculum book whatever its s, because its new formats have no field. |
| 2 | Low | known-issues-f05.md:14 | The INDEX line says "(D13 to D18)". The section itself (:180) and the spec say D13 to D19. | A planner reading only the INDEX (step 2 of the rule) does not know that D19, the worksheet rule, is part of this section. |
| 3 | Low | feature-05-practice.md:150; known-issues-f05.md:201 | Both say that feature-02 AC6 "still state[s] D4's numbers". AC6 (feature-02-order.md:59-62) gives no numbers: it says "worksheets after each chapter". Only SPEC.md:82-83 states D4's numbers. | The feature-02 editor goes looking for numbers to replace and finds none. |
| 4 | Low | specs/ANSWERS-F01-F06.md:121 | The owner-answers ledger still records D4 as "Each chapter has 3 tips, 1 worksheet, 5 MCQs…". The changes table does not list it. | Someone checking owner answers reads D4 as still in force for every type. |
| 5 | Low | feature-05-practice.md:50-56 (AC33) | Each QnA-place format gets "its own heading". AC33 does not say whether the assertion-reason items inside the MCQs get a heading or are mixed in with the other MCQs. | The layout card or the checker has to guess, and two builds may differ. |
| 6 | Low | board/review/p2-q4-practice-mix-by-type.md:99-103 | The "What changed" paragraph is still round 1's ("217 lines", "D13 to D18", "174 → 191"). It sits next to the round-2 line counts (243/299/210). | A reader of the card trusts the stale figures. |
| 7 | Low | feature-05-practice.md:66-70 (AC35) | A list that records assertion-reason but not MCQ is not covered. AC33 makes the rest of the MCQs plain MCQs, a format the list does not record, and AC41 fails them. No failure scenario for CBSE, whose list records both. | A future list built this way fails every chapter. |

Notes:
- Both round-1 Highs fixed: numerical has its own format and marks; AC37 gives exactly 1 worksheet per chapter when ordered, 0 when not, agreeing with feature-04 AC8's row, D19 and KICKOFF.md:126.
- Must-hold example at s=7 totals 40 marks; floors at s=0 and ceilings at s=30 check out; A9, AC32 and AC36 figures correct.
- AC37 holds for picture books; AC40 L9-L12 match html.js; A8 treated as verified.
- No new contradiction with feature-04 AC8/AC9/AC10/AC16a or book-wide AC34.
````

Round 2 Lows 2-7 folded the same day, by the coordinator's exception to rule 6 (2026-12-31).

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. Depends on
  `p2-q3` for the curriculum it names. Milestone `side` until the owner places it.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926 (spec-writer, Opus 5.5 high): spec written; Q1-Q4 and AC4-AC5 taken as
  recommended options, owner-delegated 2026-12-31 (D13-D18). Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). spec written: feature-05-practice.md AC32-AC41, D13-D18 owner-delegated 2026-12-31; feature-05 AC19/AC20 rewritten
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to in-progress/. round 1 FAIL: fixing Highs 1-2, folding 3-11
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: round 1 FAIL recorded; Highs 1-2 fixed, Mediums 3-7 and Lows 8-11 folded
  (coordinator's exception to rule 6). Released to review for round 2.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 2). round 1 fix: Highs 1-2 fixed, M3-M7 and L8-L11 folded

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| book-schema-practice | `p2-q4-practice-mix-by-type.f1-book-schema-practice` |

See standards/review-loop.md#the-split.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 2 split into 1 fix card(s)
