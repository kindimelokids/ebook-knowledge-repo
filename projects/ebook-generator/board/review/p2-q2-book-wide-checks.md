---
id: p2-q2-book-wide-checks
title: "A book is checked as a whole: one set of conventions, no contradictions, no topic taught twice, every promise kept, every answer key solved independently"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: review
modules: [projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/specs/features/feature-03-generation.md, projects/ebook-generator/specs/features/known-issues-f04.md, projects/ebook-generator/specs/features/known-issues-f03.md]
depends_on: [p2-q1-judge-lists-every-error]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-30T22:50:30+0530
branch: 
created: 2026-12-30
review_round: 1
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
  2. AC17: "records whether the content is medical, legal or financial, naming each kind it finds" → "records each
     kind (medical, legal, financial) it finds"; 2 lines → 1.
  3. AC27: "Given a version that carries a disclaimer page, when any later version of the book is made, then that later
     version carries it too" → "Given a version with a disclaimer page, when any later version of the book is made,
     then that has the page too"; 2 lines → 1.
  Nothing moved to known-issues-f04 (297 lines; a finding on this card goes to a `-part2` file).
- **For the reviewer:** AC16 to AC16c are untouched on purpose: `p4-adr-judge-different-model` (in progress) cites
  AC16c's five kinds; the promise check is therefore its own check (AC33) with its own bar (AC36), not a sixth kind.
  Outside `modules:`, not edited: SPEC F4 steps and GLOSSARY do not yet name the book-wide checks, *contents* (with
  its section lines) or *conventions*; known-issues-f03 m-entry "previewed contents that fail the validator" is
  narrowed (AC31 runs in the preview, AC6) but not closed (it asks the owner).

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. Depends on
  `p2-q1` because both edit feature-04. Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-30 spec-writer (Opus 5.5 `high`, s-Prashants-MacBook-Pro-ab3cb2d4): owner autopilot, both owner questions not
  asked: each took the recommended option, recorded "owner-delegated 2026-12-30: recommended option" (question 1 →
  D14 (a), question 2 → D15 (a)); D16 and feature-03 D8 likewise. §H split to `feature-04-validator-book-wide.md`
  (see Pre-flight). For the planner: `plans/feature-04-validator.md` and the built judge have no book-wide step.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). spec written
