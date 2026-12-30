---
id: p2-q3-curriculum-and-region
title: "An order can name a curriculum and a region; the book covers that syllabus, nothing outside it, in that region's conventions"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: [projects/ebook-generator/specs/features/feature-02-order.md, projects/ebook-generator/specs/features/feature-03-generation.md, projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/specs/features/known-issues-f02.md, projects/ebook-generator/specs/features/known-issues-f03.md, projects/ebook-generator/specs/features/known-issues-f04.md, projects/ebook-generator/specs/SPEC.md, projects/ebook-generator/specs/TRACEABILITY.md, projects/ebook-generator/specs/features/feature-02-order-curriculum.md, projects/ebook-generator/specs/features/feature-04-validator-curriculum.md, projects/ebook-generator/specs/features/feature-04-validator-book-wide.md, projects/ebook-generator/specs/GLOSSARY.md, projects/ebook-generator/specs/features/known-issues-f04-part2.md, projects/ebook-generator/specs/INDEX.md]
depends_on: [p2-q2-book-wide-checks]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-30T23:44:32+0530
branch: 
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p2-q3-curriculum-and-region — Curriculum and region on the order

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

The order carries a topic and a reader level, so a "Class 10 physics" book guessed its topics: it missed Snell's law,
atmospheric refraction and earthing, spent a chapter on topics the CBSE board exam excludes, and used UK mains values
(`prototypes/book-quality-review/README.md` I3-I5). After this card the spec lets an order name a curriculum and a region,
the outline is built from that syllabus's topic list, and a coverage check fails a book that leaves a topic out or teaches
one outside it. **This is new scope (SPEC change): every choice is the owner's.**

## Owner questions

Ask with `AskUserQuestion`; never guess. Recommended options first.

1. **Is a curriculum on the order?** (a) optional, offered for Course books (recommended); (b) required for Course
   books; (c) not in v1 (the card then records that and ends).
2. **Which curricula at first?** (a) CBSE classes 9-12 by subject (recommended: matches the first market); (b) CBSE and
   state boards; (c) any, typed by the user.
3. **Where do syllabus topic lists come from?** (a) kept by the admin, one list per curriculum, with the official source
   URL and its year (recommended: no guessing at generation); (b) extracted by AI from an official URL at order time.
4. **Region:** (a) from the account's country, India by default, used for units, mains values, currency and examples
   (recommended); (b) chosen on the order; (c) none.
5. **A topic in the list the book's pages cannot hold:** (a) the form says before paying how many pages the syllabus needs
   (recommended); (b) cover it more thinly.

## Acceptance criteria

- [x] AC1 — SPEC.md and feature-02 carry the owner's answers 1, 2 and 4 as order fields, defaults and refusals, with
  testable ACs.
- [x] AC2 — feature-03: given an order with a curriculum, the outline maps every syllabus topic to a section, and lists
  none outside it except what the list marks optional.
- [x] AC3 — feature-04: a coverage check fails the outline (before writing) and the book (after) for a missing topic or
  one outside the list, naming it (I3, I4).
- [x] AC4 — Owner answer 3 is specified: who keeps the lists, the source URL and year each carries, and what happens when
  the list is older than the curriculum's current year.
- [x] AC5 — The region reaches the writer and the judge; a value from another region (e.g. 230 V for India) is a judge
  entry under `p2-q1`'s list (I5).
- [x] AC6 — Owner answer 5 is an AC in feature-02.
- [x] AC7 — The decisions go to HANDOFF §Decisions as one dated line each.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/standards/definition-of-done.md` §Which gate applies | the gate |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` | the evidence |
| `projects/ebook-generator/specs/SPEC.md` §INDEX, then the order and scope sections it points to | scope change |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria | order fields |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (outline) | AC2 |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B, §C | AC3, AC5 |
| `projects/ebook-generator/specs/features/known-issues-f02.md`, `-f03.md`, `-f04.md` | by the rule |
| `KICKOFF.md` §3 and `board/HANDOFF.md` §Decisions made since KICKOFF | never re-ask |

## Out of scope

- Question formats per curriculum → `p2-q4-practice-mix-by-type`. Admin screens for the lists → the planner, after review.
- Hindi and other languages: feature-12's rules apply unchanged.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-30, 3 items fixed: AC37's must-fail made
  concrete (Standard's maximum is Phase 4's), AC44's must-fail made AC44's own, feature-03's new D9 and trace rows put
  in order. GLOSSARY.md, at first outside the modules, now holds the new terms (round 1, Medium 7).
- Correction to the card's AC5 example: 230 V is not by itself wrong for India (India's nominal value under IS 12360,
  230 V or 240 V, is UNVERIFIED here); the review's 220 V is NCERT's (verified 2026-12-31 by round 1's fix: https://ncert.nic.in/textbook/pdf/jesc112.pdf §12.4). So 230 V is a
  region entry only against a list's curriculum value of 220 V (feature-04 AC43, D20); the 13 A plug fuse is the plain
  India must-fail.

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-30

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | specs/features/feature-03-generation.md:144-148 (AC22); feature-04-validator-curriculum.md:84 (AC43); feature-04-validator-book-wide.md:61-64 (AC31) | AC22 puts the region and curriculum values into the conventions, but no check judges the conventions for a *region* error. AC31 checks them only for factual, formula, unit or sign errors, and D20(b) says outright that 230 V is not a factual error. AC43 judges chapters only. So a wrong region value in the conventions is never caught, and two checks then disagree: AC32 fails a chapter that departs from a convention, and AC43 fails a chapter that uses the wrong region value. | Take a previewed CBSE Class 10 Science order whose list holds "mains supply 220 V", and whose conventions record "230 V". If the electricity chapter says 230 V, AC43 fails it. Regenerated to say 220 V, it then fails AC32 against the convention. It cannot pass both within 2 regenerations. The previewed contents and conventions are kept in every attempt (feature-03 AC11, AC20; feature-04 AC7), so all 4 attempts fail and the order is refunded. |
| 2 | High | specs/features/feature-02-order-curriculum.md:98-103 (AC41), :105-107 (AC42); feature-04-validator-curriculum.md:90-92 (AC43), :146 (D20) | A list has one official source URL, and each curriculum value must say "where in the source it stands". D20's reason for letting a curriculum value win, and AC43's must-fail example, both rest on 220 V, which the spec itself attributes to NCERT, a different document that was not fetched. Nothing says the CBSE syllabus PDF (the example list's source) states 220 V. So the curriculum-wins rule has no input that can be sourced for its main case. | When the admin builds the example list, either "mains supply 220 V" cannot be given a true place in the list's source (so AC43's must-fail cannot be set up), or it is entered with a place that is not in that source. That breaks C10 ("each with its source"), and AC42 does not catch it. R54's "a curriculum's own value winning" never fires on I5's 230 V, so AC42's "every I5 item" cannot be met. |
| 3 | High | specs/features/feature-04-validator-curriculum.md:70-72 (AC41); feature-04-validator.md:106-113 (AC16); feature-04-validator-book-wide.md:114-118 (AC37) | AC41's entry for a missing topic gives only "its place: the section; its correct statement". It has no "statement as written" or "what is wrong", because nothing was written. AC16 says an entry with a field missing or empty makes the judge's whole answer invalid, which is AC21's case: the attempt cannot finish. AC40's entries, made inside AC31's call, give no correct statement either, and AC37 fails the attempt for that too. | This is I3's main must-fail: a chapter naming "Refraction; laws of refraction, refractive index" never states Snell's law. If the judge reports it with an empty statement-as-written, AC16 voids the answer, and the attempt counts as one that cannot finish (AC21) instead of the chapter being regenerated with the entry (AC41 "fails the chapter", AC18). A test of AC41's must-fail cannot tell which outcome is correct. |
| 4 | Medium | specs/features/feature-04-validator-curriculum.md:42 (AC42); book-wide AC36 | AC40, the AI check of the outline's teaching, has no recall bar. AC36 samples only AC31's two halves, and AC42's planted syllabus errors are "each alone in a checked chapter", so they never reach the contents call. | A judge that never flags an off-syllabus section line (I4's "7.1 Electromagnetic induction") passes every gate. AC41 still catches it later, but only after the chapters are written, which D19(c) says is the cost D19 was chosen to avoid. |
| 5 | Medium | specs/features/feature-04-validator-curriculum.md:80-83 (AC42) vs :93-94 (AC43 must-pass) | "Every … I5 item" must be listed, but I5's 230 V is an error only against a curriculum value of 220 V. AC43's must-pass says 230 V in an India book with no curriculum is correct. AC42 does not say which context I5's items are planted in. | Someone building the sample plants "230 V" in a no-curriculum India chapter. A judge that behaves correctly does not list it, so it misses "every I5 item" and the tier cannot open. |
| 6 | Medium | specs/features/feature-04-validator-curriculum.md:101-104 (AC45) | It is unclear what AC45 covers. "Given a curriculum book whose … list version cannot be read, or a region sheet version …" reads as limited to curriculum books, and it triggers only "when an attempt reaches the contents stage". Region values reach every book and every rewrite or fix (feature-03 AC22), and a rewrite or fix has no contents stage. | An India book with no curriculum, or a rewrite, whose region sheet cannot be read: the spec does not say whether the attempt fails or the writing goes ahead without region values, which C10 forbids. |
| 7 | Medium | specs/features/feature-03-generation.md:137; feature-02-order-curriculum.md:32-38; GLOSSARY.md | A topic's "list id" is used by AC21, AC39 and D9, but nothing defines it: AC41 does not list it among a topic's fields. The new terms (curriculum, unit, syllabus list, topic, page figure, syllabus pages, region, region sheet, curriculum value, list id) are not in GLOSSARY.md, which SPEC §Glossary requires. The author noted the glossary gap on the card, not in the spec. | A planner cannot tell whether an id survives a new list version (AC43). AC39's free check counts over a field the list does not have. |
| 8 | Medium | feature-02-order-curriculum.md AC31, AC33, AC38, AC41-AC46; feature-04-validator-curriculum.md AC42, AC45; feature-03 AC21, AC22 | The brief asks for must-pass and must-fail inputs on every AC, and these lack one or both. Each is still observable as Given/When/Then. | No failure scenario identified. A tester has to make up the boundary cases. |
| 9 | Low | specs/features/feature-04-validator-curriculum.md:84-88 (AC43) | The rule says "a value … that belongs to another region". Its own must-fail (230 V, India's region-sheet value, against a 220 V curriculum value) fails only through the "curriculum value wins" clause, not through the main rule. | A judge reading the main rule literally could pass 230 V. |
| 10 | Low | specs/features/feature-02-order.md:66-68 (AC8), :247 | AC8 and its trace row still give adult as the default for every course book. AC33/A8's teen override for curriculum orders is not mentioned there. | Someone reading only feature-02 builds adult as the default for curriculum orders. |
| 11 | Low | specs/features/feature-02-order.md:122-126 (AC24); feature-02-order-curriculum.md:91-93 (AC40) | AC24's list of fields (and AC40) does not name the curriculum or its units. A change of units after a preview is covered only by AC24's general words "any field". | Unticking Unit IV after a preview could be built as keeping the preview. |
| 12 | Low | specs/features/feature-02-order-curriculum.md:46-47 | The example list is 2025-26. Under AC34's own rule it is already out of date on 2026-12-30, so AC30's must-pass example goes through AC34's notice, and AC44 marks it. | A tester expects AC30's example to pass with no notice. |

Notes:
- Every file at most 300 lines with an INDEX; no TBD; unverified claims tagged.
- Card AC1, AC2, AC4, AC6, AC7 met; AC3 met except #3; AC5 met in shape but undermined by #1 and #2. Decisions not re-argued.
- No new AI calls; AC38's caps unchanged; AC16 and AC16c updated to seven kinds.
- The author's correction of the AC5 example is sound, but now depends on a 220 V curriculum value the single-source rule cannot cite (#2).
- Not verified: whether the CBSE 086 2025-26 PDF states 220 V (if it does, #2 drops to Low).
````

- Round 1 fixes (review-loop §What the author may fix; recorded after the fact, round 2 finding 9):

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | The reviewer's case: example list 220 V, conventions 230 V; feature-04 AC31 had no region kind | feature-03 AC22 builds the conventions from list and sheet values; feature-04 AC46 and D21 check them in AC31's call; book-wide AC31 points to it | AC46's must-pass walk-through (230 V → contents regenerated → 220 V → AC32 and AC43 pass) |
| 2 | The CBSE 086 2025-26 and 2026-27 PDFs, read as text: no mains value | feature-02 AC41, AC42: one or more sources, each curriculum value citing its own; D22; 220 V cited to https://ncert.nic.in/textbook/pdf/jesc112.pdf §12.4; AC42's I5 planting context | jesc112 read 2026-12-31: "AC electric power of 220 V with a frequency of 50 Hz"; round 2 notes High 2 resolved |
| 3 | AC16's "field missing or empty" against AC41's missing-topic entry | Three *syllabus* placeholder strings (D23); feature-04 AC16 and book-wide AC37 edited in place; AC41's outcome: regenerated | Round 2 notes High 3 resolved |

- Round 2: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | specs/features/feature-04-validator-curriculum.md:85-96 (AC42); feature-04-validator-book-wide.md:106-113 (AC36) | AC46, the new region check on the conventions inside AC31's call, has no recall bar. AC36 measures only "each half of AC31" (overlaps, wrong conventions). AC42 plants region errors in chapters only. | A judge that never flags a 230 V convention passes every gate. If the writer also ignores AC22, the convention keeps 230 V. Then round 1's High 1 deadlock comes back: AC43 fails the chapter, AC32 fails the 220 V regeneration. Worst with a preview, whose conventions are kept for all 4 attempts. Same shape as round 1's Medium 4. |
| 2 | Medium | feature-04-validator-curriculum.md:97-106 (AC43), :120-123 (AC46); feature-04-validator.md:108-113 (AC16); feature-04-validator-book-wide.md:64-65 (AC31) | "The curriculum value wins" is stated only against the region sheet. Nothing says a curriculum value cannot be a factual or unit error under AC16, or under AC31's factual check on the conventions. | On the example list, the judge is given India's sheet value of 230 V. It may list NCERT's "220 V" as a factual error. AC46 requires 220 V, so the contents page fails both ways. After 2 regenerations the attempt fails; after 4 attempts the order is refunded. This depends on the judge's knowledge, so it is not graded High; the orchestrator may judge. |
| 3 | Medium | feature-04-validator-curriculum.md:120-123 (AC46); feature-03-generation.md:149 (AC22) | AC46 lists every convention that "differs ... from the region sheet". It has no "given as the reader's own" limit, which AC43 has. AC22 also copies every sheet value the book uses into the conventions. | Suppose a US sheet gives the measurement system as US customary. A US physics course book's conventions in newtons and metres then become region entries. The contents page is regenerated toward imperial units, or fails. This needs a non-India sheet, which no AC requires yet. |
| 4 | Medium | feature-04-validator.md:22 and :183; feature-02-order-curriculum.md:196 | These pointers still say §I is "AC39 to AC45, D19, D20". AC46 and D21-D24 are missing. | A planner who scopes §I from feature-04's INDEX leaves out AC46, the High 1 fix, and the deadlock comes back. |
| 5 | Low | feature-04-validator-curriculum.md:113-116 (AC45) | Fail-closed covers an order, a free preview, a rewrite and a fix. It does not cover a paid "check with AI" (AC5), which runs AC43. A failed preview's path is F3/F7/F10's, not AC6's. | A paid check on a book whose sheet version cannot be read could report "no region entries" without the sheet. |
| 6 | Low | specs/INDEX.md:8, 9, 11, 16 | Line counts are stale: SPEC is 276 in the index, 284 now; GLOSSARY 43, now 53; TRACEABILITY 89, now 94. The index also says "feature 04 in two files"; it is now three. | A reader budgeting context is misled. |
| 7 | Low | feature-04-validator-curriculum.md:52-54; feature-04-validator.md:113; D23 (:178) | The text says "two placeholders" but names three strings: "(not stated)", "topic missing" and "(drop the section)". | An implementer may allow only two of them as placeholders. |
| 8 | Low | feature-04-validator-curriculum.md:176-179 (D21-D24); TRACEABILITY.md:67 (R51) | D21-D24 are dated "owner-delegated 2026-12-30", but they were made on 2026-12-31. R51 cites curriculum_2026.html; feature-02 cites curriculum_2027.html. | The trail shows the wrong decision date and two different sources for one claim. |
| 9 | Low | board/review/p2-q3-curriculum-and-region.md:94-96, :144-153; board/HANDOFF.md:235 | Three problems with the records. The card has no per-finding fix table (review-loop §What the author may fix), only a handoff narrative. The Pre-flight still says 220 V is "UNVERIFIED, no NCERT page fetched". HANDOFF's D7 row still says "the official source URL", in the singular. | A reader of the card or the HANDOFF sees a superseded claim. |
| 10 | Low | feature-02-order-curriculum.md:54-55 (AC30) | The "no notice" must-pass depends on the date and states none; AC34 and AC44 do state one. | From 2027-04-01 the example list shows AC34's notice, and the test breaks. |

Notes:
- Round 1 High 1 resolved (conventions built from list and sheet values; AC46 inside AC31's call; walk-through holds; judge recall left, #1, #2). High 2 resolved (multiple sources, D22; 220 V cited to NCERT jesc112 §12.4; I5 planted in both contexts). High 3 resolved (syllabus-kind placeholders only; other empty fields still void the answer).
- Mediums 4-8 and Lows 9-12 present in the files.
- AC38's caps unchanged; no new calls. Every file has an INDEX and is at most 300 lines. No TBD. Decisions not re-argued.
- Not verified (no web access): NCERT jesc112 §12.4 wording; CBSE 2026-27 "assessed only formatively" text.
````

- Round 2 folds (coordinator exception to rule 6, 2026-12-31): #4 §I pointers name AC46 and D21-D24 (feature-04 INDEX
  and §H/§I heading, feature-02-order-curriculum out of scope); #6 `specs/INDEX.md` counts and "three files"; #7 "three
  placeholder strings"; #8 D21-D24 dated 2026-12-31, R51 and HANDOFF on curriculum_2027.html; #9 this table, the
  Pre-flight 220 V line, HANDOFF's D7 row; #10 AC30's example dated. #1, #2, #3, #5 verbatim in
  `specs/features/known-issues-f04-part2.md` §p2-q3 round 2.
- Closure: Passed (round 2 `VERDICT: PASS`; round 1 FAIL's three Highs fixed; round 2's #4 and #6-#10 folded, #1-#3 and
  #5 in known-issues-f04-part2.md), 2026-12-31. Lines: feature-02-order-curriculum.md 233,
  feature-04-validator-curriculum.md 192, feature-04-validator.md 300, feature-03-generation.md 262, feature-02-order.md
  269, SPEC.md 284, known-issues-f04-part2.md 67, HANDOFF.md 299.

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. Depends on
  `p2-q2` because both edit feature-03 and -04. Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7 (spec-writer, Opus 5.5 at high): written. Q1-Q5 each taken as its
  recommended option (a), owner-delegated 2026-12-30, not asked (the owner's standing instruction): feature-02 D5-D9.
  New files `feature-02-order-curriculum.md` (AC30-AC46) and `feature-04-validator-curriculum.md` (§I, AC39-AC45,
  D19-D20); feature-03 AC21, AC22, D9; SPEC scope, F2-F4, F11, C10; TRACEABILITY R51-R55; five HANDOFF §Decisions rows.
  CBSE Science 086 2025-26 syllabus read at its official URL (no induction, generator or motor in Class 10 Unit IV).
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). spec written: feature-02-order-curriculum (AC30-AC46, D5-D9), feature-04 §I (AC39-AC45, D19-D20), feature-03 AC21-AC22 D9, SPEC, R51-R55, HANDOFF; Q1-Q5 owner-delegated (a)
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: released to in-progress/. round 1 FAIL: fixing Highs 1-3, folding M4-M8, L9-L12
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (spec-writer, Opus 5.5 at high): round 1 fix. High 1: conventions built
  from the list's and sheet's values, checked in AC31's call (feature-04 AC46, D21), the reviewer's case walked through.
  High 2: a list has one or more sources, each curriculum value naming its own (D22); 220 V cited to NCERT ch. 12 §12.4
  (https://ncert.nic.in/textbook/pdf/jesc112.pdf, read 2026-12-31; the CBSE 086 PDFs state no mains value); AC42's I5
  planting states its context. High 3: the *syllabus* placeholders (D23), AC16 and book-wide AC37 edited in place.
  Mediums 4-8 and Lows 9-12 folded: AC40's recall bar, AC45 fail closed for every book and every rewrite or fix, list
  ids (D24), GLOSSARY terms, must-pass/must-fail cases, AC43's wording, AC8 and AC24 pointers, and the example list
  moved to 2026-27 (in date). Found on the way: CBSE's 2026-27 Class 10 Science syllabus includes motor, electromagnetic
  induction and generator "assessed only formatively", so they are optional topics on the example list; I4's
  off-syllabus case now uses the 2025-26 list, which names none of them.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 2). round 1 fix: Highs 1-3 fixed (feature-04 AC46, D21-D23), M4-M8 and L9-L12 folded; ready for round 2
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (spec-writer): round 2 PASS recorded verbatim; #4, #6-#10 folded; #1-#3, #5 to
  known-issues-f04-part2.md; closure line.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 2 PASS
