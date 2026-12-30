---
id: p2-q3-curriculum-and-region
title: "An order can name a curriculum and a region; the book covers that syllabus, nothing outside it, in that region's conventions"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: review
modules: [projects/ebook-generator/specs/features/feature-02-order.md, projects/ebook-generator/specs/features/feature-03-generation.md, projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/specs/features/known-issues-f02.md, projects/ebook-generator/specs/features/known-issues-f03.md, projects/ebook-generator/specs/features/known-issues-f04.md, projects/ebook-generator/specs/SPEC.md, projects/ebook-generator/specs/TRACEABILITY.md, projects/ebook-generator/specs/features/feature-02-order-curriculum.md, projects/ebook-generator/specs/features/feature-04-validator-curriculum.md, projects/ebook-generator/specs/features/feature-04-validator-book-wide.md, projects/ebook-generator/specs/GLOSSARY.md]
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
  230 V or 240 V, is UNVERIFIED here); the review's 220 V is NCERT's (UNVERIFIED, no NCERT page fetched). So 230 V is a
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

- Round 2: pending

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
