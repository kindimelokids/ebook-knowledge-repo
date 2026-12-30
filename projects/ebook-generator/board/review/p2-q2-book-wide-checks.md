---
id: p2-q2-book-wide-checks
title: "A book is checked as a whole: one set of conventions, no contradictions, no topic taught twice, every promise kept, every answer key solved independently"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: review
modules: [projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/specs/features/feature-03-generation.md, projects/ebook-generator/specs/features/known-issues-f04.md, projects/ebook-generator/specs/features/known-issues-f03.md, projects/ebook-generator/specs/features/feature-04-validator-book-wide.md, projects/ebook-generator/specs/features/known-issues-f04-part2.md, projects/ebook-generator/specs/INDEX.md]
depends_on: [p2-q1-judge-lists-every-error]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-30T22:50:30+0530
branch: 
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p2-q2-book-wide-checks — A book is checked as a whole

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

Every check today sees one chapter. A demo book said "negative" on p54 where its own p9 rightly said "positive"
(`prototypes/book-quality-review/README.md` I1), taught two topics twice (I8), promised worked problems it never gave
(I6), and had answer keys nobody solved (I10). After this card the spec has the book's conventions fixed once and given to
every chapter, and four checks over the whole book, each failing a named part that AC18 rewrites.

## Owner questions

Ask with `AskUserQuestion`; never guess. Recommended options first.

1. **Solver:** (a) a separate AI call answers every MCQ and numerical without the key; a mismatch fails the item; numbers
   are also recomputed in code where the item gives a formula (recommended); (b) AI call only; (c) none.
2. **When does the outline check run?** (a) before any chapter is written, so an overlap costs one outline rewrite
   (recommended); (b) after the book is written.

## Acceptance criteria

- [x] AC1 — feature-03: given a book's outline, the writer records its conventions (sign rules, symbols, units, constants,
  formulas) once, and every chapter's writing and judging is given them.
  *Evidence:* feature-03 AC20 (§Writing): written once with the contents page, a part with it; a line per section on
  what it teaches (for AC31); given to every chapter's writing, rewriting, fixing, judging and book-wide checks; a
  previewed order keeps the preview's; known input: the optics topic's conventions include the distance sign rule.
  D8 (owner-delegated 2026-12-30: recommended option). Data in, Persisted and Traceability updated.
- [x] AC2 — feature-04: given a written book, a contradiction check compares every chapter with the conventions and with
  each other; a contradiction fails the later part, naming both places (I1).
  *Evidence:* `specs/features/feature-04-validator-book-wide.md` AC32: must fail I1 (p54 "negative" vs p9 "positive", p54's chapter fails, both places named);
  must pass a concave/convex focal-length pair (two cases). A conflict with a convention fails its chapter. D16.
- [x] AC3 — feature-04: given an outline, two sections that teach the same thing fail the outline (I8), at the time owner
  question 2 settles.
  *Evidence:* AC31: before any chapter is written (D15 = question 2 (a)); must fail I8's two overlaps and a wrong sign
  convention; must pass a section that names and applies an earlier one. The conventions are judged here too.
- [x] AC4 — feature-04: a heading or sentence that promises content (an example, practice, a table) the part does not
  hold fails that part (I6).
  *Evidence:* AC33: must fail I6's two promises (one entry each); must pass a "Worked example" heading over one.
- [x] AC5 — feature-04: the solver as owner question 1 settles; a key that does not match fails its item (I10).
  *Evidence:* AC34, D14 = question 1 (a): shown no key; a numerical's working computed without an AI; match = equal at
  the key's significant figures or within 1%. Must fail a wrong marked option and a key 10% off; must pass "1.5 m"
  for 1.4634 m.
- [x] AC6 — feature-04: repetition across chapters (the same sentence or box in several chapters) is reported, and which of
  it is the layout's own text (not the writer's) is stated, so `p2-q4` can remove it.
  *Evidence:* AC35 (a free check, fails nothing): ≥ 6 words or a tip/callout, in ≥ 2 chapters, listed with its
  chapters and template-or-writer. Must list I9's tip box (template) and a writer's sentence in 2 chapters; must not
  list a one-chapter or 5-word sentence.
- [x] AC7 — Each new check names what it costs in AI calls per book, for `p4-measure-quality-check-cost` to measure.
  *Evidence:* each of AC31 to AC35 ends with its AI calls; AC38 makes the record state each check's calls per attempt
  and bounds them (AC31 ≤ 3; AC32, AC33 n + g; AC34 c + h; AC35 and the conventions 0).
  *Beyond the card:* AC36, a catch bar per check (≥ 10 planted faults, ≥ 20 clean items per language; ≥ 90% caught,
  the I1, I6, I8 items always, ≤ 10% of clean flagged) so no check passes by never flagging; AC37, the error path.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/standards/definition-of-done.md` §Which gate applies | the gate |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` | the evidence |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B, §C, §D | what changes |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (outline and chapter writing) | AC1 |
| `projects/ebook-generator/specs/features/known-issues-f04.md`, `known-issues-f03.md` | by the rule |

## Out of scope

- The curriculum and the coverage check → `p2-q3-curriculum-and-region`.
- Code → the planner, after review.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-30, 3 items fixed: an unused term
  (*round*) removed; AC31's "before any chapter is written" made true for a whole-book fix ("written to them"); AC17's
  compaction first dropped "medical, legal, financial", which known-issues-f04 §p2-q1 round 2 finding 4 ("kind" used
  twice) made ambiguous, restored. Walked: observable (each check has a must-fail and a must-pass input, AC36 a
  catch bar, AC38 a recorded count); error path (AC37 → feature-04 AC20 to AC22); traced (D14 to D16, feature-03 D8,
  I1, I6, I8 to I10); no TBD (grep); no library, schema or API shape; terms defined in the file (*contents*,
  *conventions*, *numerical*, *entries*); no KICKOFF or ADR contradiction (AC36 runs in AC16c's run, ADR 0004's bar).
- **Room in feature-04 (300 lines, the limit).** The new criteria could not fit by compaction alone (about 45 lines),
  so §H is split into its own file, as `factory/standards/index-first.md` §Size limits says (parent links the child,
  no copy): `specs/features/feature-04-validator-book-wide.md`, 156 lines, with a row in `specs/INDEX.md` (outside
  `modules:`, an index row only; feature-03 and -04 counts there corrected). feature-04 gains INDEX item 9 and a §H
  pointer (+3 lines), paid for by three compactions, meaning unchanged:
  1. AC10: "(one correct option per MCQ, D6)" → "(D6)" (D6 says exactly that); 3 lines → 2.
  2. AC17: round 1 cut it to one line and lost "whether the content is" (Low 9); round 1 fix restored it, 2 lines:
     "records whether the content is medical, legal or financial: each kind it finds, or none".
  3. AC27: "Given a version that carries a disclaimer page, when any later version of the book is made, then that later
     version carries it too" → "Given a version with a disclaimer page, when any later version of the book is made,
     then that has the page too"; 2 lines → 1.
    4. (round 1 fix, paying for AC17) AC13: "and a reflowing EPUB carries the same content as the PDF (N3)" → "; a
     reflowing EPUB has the PDF's content (N3)"; 3 lines → 2.
  Nothing moved to known-issues-f04 (297 lines; a finding on this card goes to a `-part2` file).
- **Modules note (round 1 Low 12):** `modules:` now also names `feature-04-validator-book-wide.md` (created here),
  `known-issues-f04-part2.md` (created in the round 1 fix for Medium 8) and `specs/INDEX.md` (their rows, and the
  03, 04 and known-issues-f04 counts). No other card in todo/, in-progress/ or review/ lists these files.
- [x] Round 1 fix walked against the same checklist on 2026-12-30. High 1: AC38 counts calls per regeneration (a part
  regenerated twice counts twice, at most 2 under AC18); AC31's cap is 1 + r the same way; AC32, AC33 and AC34 say
  "one per regeneration"; the reviewer's 10-chapter case is AC38's worked case (12 calls). Mediums, folded as a
  coordinator exception to rule 6, owner-delegated 2026-12-30: recommended option, recorded as D17: M2 previewed
  parts never re-run by any check in the paid version, n and c exclude a previewed chapter 1; M3 AC36 bars each half
  of AC31 (wrong conventions, I1's sign rule among them); M4 must-fail key "1.61 m", 3 figures, 10% off 1.4634 m;
  M5 AC32 compares with the conventions, the contents and the earlier chapters' claims lists, each at most 400
  tokens, cut and marked past it (≤ 17,600 tokens at K = 45), one call per chapter kept; M6 numbered places looked
  for in the version; M7 the paid check with AI runs the checks on changed parts against the rest, report only.
  Lows: L9 AC17 restored; L10 specs/INDEX counts; L11 I6 is three entries (p9; 8.2, 8.3), each required; L12 AC37
  names "what is wrong", modules added. M8 (SPEC/GLOSSARY, outside the files) copied verbatim to the new
  `specs/features/known-issues-f04-part2.md` (21 lines, with INDEX; `known-issues-rule.sh` ok). Lines: feature-04
  300, book-wide 175, feature-03 239. No TBD.
- **For the reviewer:** AC16 to AC16c are untouched on purpose: `p4-adr-judge-different-model` (in progress) cites
  AC16c's five kinds; the promise check is therefore its own check (AC33) with its own bar (AC36), not a sixth kind.
  Outside `modules:`, not edited: SPEC F4 steps and GLOSSARY do not yet name the book-wide checks, *contents* (with
  its section lines) or *conventions*; known-issues-f03 m-entry "previewed contents that fail the validator" is
  narrowed (AC31 runs in the preview, AC6) but not closed (it asks the owner).

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-30 (fresh `reviewer-spec`, Opus 5.5 `high`), verbatim:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | specs/features/feature-04-validator-book-wide.md:99-102 (AC38), :65-66 (AC32 calls), :80 (AC34 calls) | AC38 defines g as "the chapters regenerated after AC32 first ran" and h as "the MCQ and QnA parts regenerated after AC34 first ran". Both count chapters or parts, not regenerations. A part can be regenerated twice (feature-04 AC18), and AC18 re-runs the checks after each regeneration. So a check can make two calls for one chapter while g counts it once. AC31's cap ("at most 3": one writing plus 2 regenerations) counts writings, so the file uses two different ways of counting. | A 10-chapter book. Chapter 7 fails AC32, is regenerated, fails again, is regenerated again, then passes. AC32 has made 10 + 2 = 12 calls, but the cap is n + g = 10 + 1 = 11. A test written to AC38 fails this correct run. Or the builder keeps to the cap and skips the second re-check, delivering a chapter AC32 never passed, which breaks AC37. p4-measure-quality-check-cost would also budget against a bound that is too low. |
| 2 | Medium | feature-04-validator-book-wide.md:47-49 (the rules) vs feature-04-validator.md:61-63 (AC7), :251 (D3) | The rules say previewed parts "are not checked again against each other (their preview results stand, D3)". That covers the checks between two parts. It leaves open whether AC33's promise check and AC34's solver run again on chapter 1 in the paid version. AC7 says the AI judge does not judge previewed parts again, and AC31 to AC34 are "run by the AI judge". AC38's c (chapters with MCQs or numericals) includes chapter 1 either way. | Builder A re-solves chapter 1's keys in the paid book. The solver gives a different answer this time on an MCQ that passed in the preview, so chapter 1's MCQs are regenerated and the ready notice says chapter 1 changed. Builder B does not re-run. Both follow the text, and the paying user sees different books. |
| 3 | Medium | feature-04-validator-book-wide.md:87-93 (AC36) vs :54-57 (AC31) | AC31 has two halves: overlap between sections, and errors in the conventions. AC36's planted faults for AC31 are "overlaps" only, so the conventions half has no catch bar. Only AC31's single I1 example tests it. | A judge catches overlaps but misses most wrong conventions, and still meets AC36. AC32 then treats the wrong convention as correct (":63 against a convention it fails its chapter"), so chapters that state the rule correctly fail and are regenerated to the wrong rule. |
| 4 | Medium | feature-04-validator-book-wide.md:78-79 (AC34 must-fail) | The must-fail case "a model answer 10% off" does not fix how many significant figures the key has. Under AC34's own rule, a key with 1 significant figure can be 10% off and still pass. For example "2 m" when the solver gets 1.82 m: 1.82 rounded to 1 significant figure is 2. | A tester picks a 1-significant-figure key for the must-fail case, and the correct implementation passes it, so the test contradicts the criterion. Other testers pick 3 significant figures and get the opposite result. The must-fail input is not determinate. |
| 5 | Medium | feature-04-validator-book-wide.md:65-66 (AC32), :143 (D16 rationale) | AC32 makes one call per chapter, comparing the chapter "with every other chapter". D16 rejects a single call over the whole book because "a 300-page book may not fit one call", and feature-03 allows books of up to 300 pages (feature-03:152). One chapter plus every other chapter is nearly the whole book. This is my inference: I did not verify any model's context size. | On a 300-page book, each AC32 call either does not fit, or must be split into several calls, which breaks AC38's n + g. The spec gives no rule for which of the two gives way. |
| 6 | Medium | feature-04-validator-book-wide.md:67-70 (AC33) | A promise names "a place named by its number", including a table or a figure. If that place is in another chapter, the check only asks whether the contents list it. The contents never list tables or figures. | A correct cross-reference such as "see Table 5.2" in chapter 3 fails chapter 3. Clean books are regenerated, and a check that follows the spec exactly breaks AC36's limit of 10% of clean items flagged. |
| 7 | Medium | feature-04-validator-book-wide.md:41-43 (where the checks run) vs feature-04-validator.md:56-57 (AC5) | The checks run on an order's version, a free preview, and the parts a rewrite or fix changes. The paid "check with AI" (AC5) is not mentioned, and the user's own edit runs only free checks (AC4). | A user edits an answer key and pays for "check with AI". One build reports solver mismatches and contradictions; another reports only AC16's findings. The paid action is unspecified. |
| 8 | Medium | feature-04-validator-book-wide.md:35-37; specs/GLOSSARY.md | *contents* (now including the per-section lines), *conventions* and *numerical* are defined only in this file. SPEC F4 and GLOSSARY do not name them, and the card's pre-flight says so. This breaks the reviewer-spec checklist item "defined in the glossary". | A planner reading SPEC and GLOSSARY, or feature-03's citation "feature-04 AC31", does not learn that "contents" now carries section lines, and misses the book-wide checks in F4's steps. |
| 9 | Low | feature-04-validator.md:133 (AC17) | The shortened AC17 drops "whether the content is", so the record no longer has to state that no kind was found. AC28 still records each check's result, so the effect is small. | A version with no medical, legal or financial content gets no explicit "none" in the record. Unlike before, the record cannot show "classified, none found" apart from "not classified". |
| 10 | Low | specs/INDEX.md:42 | The card edited this file to correct line counts but left known-issues-f04 at 264 lines. The card's own pre-flight says it is 297, and the file is 297. | A session sizing its context, or deciding whether a `-part2` file is due, reads a figure 33 lines short. |
| 11 | Low | feature-04-validator-book-wide.md:70-71 (AC33 must-fail) vs prototypes/book-quality-review/README.md:25 (I6) | I6 names two empty "numerical practice" sections, 8.2 and 8.3. The must-fail case names one section, and AC36 requires "every I6 item". | A check that flags 8.2 but not 8.3 meets AC33. Whether it meets AC36 depends on how I6's items are counted. |
| 12 | Low | feature-04-validator-book-wide.md:95 (AC37); card :8 | AC37's list of required entry fields leaves out "what is wrong", which :45-46 requires. Separately, the new file and the specs/INDEX.md row are outside the card's `modules:`. | An entry with no "what is wrong" is not caught by the error path. The missing modules risk a parallel card editing the same specs/INDEX.md lines unnoticed; the risk is small because the new file did not exist before. |

Notes:
- Read the four changed files whole and compared feature-04 with its pre-card version. AC10 and AC27 compactions keep meaning; AC17 loses only "none found" (finding 9); AC16-AC16c unchanged.
- feature-04 300 lines, new file 156, feature-03 239; each with an INDEX, no TBD.
- AC36 rules out "never flags" and "flags everything", except AC31's conventions half (finding 3).
- The split is the sanctioned form, followed loosely; the modules omission is Low.
- D14, D15, D16 and feature-03 D8 not reopened. Could not verify model context sizes (finding 5 is an inference).
````


- Round 2: pending

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. Depends on
  `p2-q1` because both edit feature-04. Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-30 spec-writer (Opus 5.5 `high`, s-Prashants-MacBook-Pro-ab3cb2d4): owner autopilot, both owner questions not
  asked: each took the recommended option, recorded "owner-delegated 2026-12-30: recommended option" (question 1 →
  D14 (a), question 2 → D15 (a)); D16 and feature-03 D8 likewise. §H split to `feature-04-validator-book-wide.md`
  (see Pre-flight). For the planner: `plans/feature-04-validator.md` and the built judge have no book-wide step.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). spec written
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to in-progress/. round 1 fix
- 2026-12-30 spec-writer (Opus 5.5 `high`, s-Prashants-MacBook-Pro-ab3cb2d4): round 1 FAIL (High 1, Mediums 2-8, Lows
  9-12) recorded verbatim; all fixed or folded as the coordinator directed (Pre-flight, round 1 fix); M8 to
  `known-issues-f04-part2.md`. Released for round 2.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 2). round 1 fix
