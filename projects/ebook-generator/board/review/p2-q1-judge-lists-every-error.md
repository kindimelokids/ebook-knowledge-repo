---
id: p2-q1-judge-lists-every-error
title: "The AI judge names every wrong or unclear statement in a chapter and fails it on any"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: review
modules: [projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/specs/features/known-issues-f04.md]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-30T22:05:33+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p2-q1-judge-lists-every-error — The AI judge names every wrong or unclear statement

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

Today feature-04 AC16 has the judge give each chapter one 1-5 `accuracy` score, passing at 4. A demo book passed
statements that are wrong or incomplete (focus defined only where rays meet; a reason that does not follow; a garbled
question; `prototypes/book-quality-review/README.md` I2, I12). After this card the spec says the judge lists each such
statement with what is wrong and the correct form, a chapter with any listed error fails, and the list is the rewrite's
feedback (AC18).

## Owner questions

Ask with `AskUserQuestion`; never guess. Recommended options first.

1. **Which model judges?** (a) a different provider's model from the writer, so it does not share the writer's blind
   spots (recommended; amends ADR 0004's single-provider choice, cost measured by `p4-measure-quality-check-cost`);
   (b) the writer's model with a stricter prompt.
2. **What fails a chapter?** (a) any factual, formula, unit or sign error, or any question that a reader could take two
   ways; style points stay scores (recommended); (b) only factual errors.

## Acceptance criteria

- [x] AC1 — feature-04 AC16 is rewritten so that, given a chapter with its extras, the judge returns a list of
  statements, each with its place (section or extra item), what is wrong, and the correct statement; any entry of a
  failing kind (owner question 2) fails the chapter; simplicity and repetition stay as scores.
  *Evidence:* feature-04 AC16: entry = place, statement as written, kind, what is wrong, correct statement; five kinds
  (factual, formula, unit, sign, question), every one failing (D12); one entry fails the chapter whatever its scores;
  an entry missing a field is an invalid answer (AC21, the error path). Topic fit also stays a score: it is not an
  accuracy matter, and `p2-q3` owns its future.
- [x] AC2 — The judge reads each question and its answer as a student would, and an ambiguous or unanswerable question
  is an entry (I12). *Evidence:* feature-04 AC16a (MCQs, QnA, worksheet tasks; two readings, a missing value or
  condition, an MCQ with no or several right options; a wrong marked or model answer is an entry of its own kind).
- [x] AC3 — AC18's regeneration feedback names the listed entries, so a rewrite is told what to fix.
  *Evidence:* feature-04 AC18, last sentence: entries and each score under 4 are the regeneration's feedback; the
  judge judges the new chapter afresh.
- [x] AC4 — The owner's answer to question 1 is in feature-04 (and as a decision line for HANDOFF §Decisions); if it
  departs from ADR 0004, the card names the ADR that must supersede it and seeds that card (an accepted ADR is never edited).
  *Evidence:* feature-04 D11 and AC16b; HANDOFF §Decisions row 2026-12-30 "The AI judge lists every error and is
  another provider's model". It departs from ADR 0004 Decision 6 ("a different model"), and AC16's list departs from
  the accuracy score in 0004's §The release bar: ADR 0015 (`adr/0015-judge-other-provider.md`, proposed) must supersede
  both; seeded as `board/todo/p4-adr-judge-other-provider.md`.
- [x] AC5 — No other AC of feature-04 is changed except where AC1-AC3 require it, each such change listed in the card.
  *Evidence:* changes outside AC16/AC16a/AC18: AC16b (new, AC4's answer); AC28 "four scores" → three scores, the
  entries behind each regeneration and both models (else false after AC1, AC4); Data out, same; Q1 row, a note that
  D12 narrows its accuracy part; INDEX item 7 and the delegation paragraph name D11-D12; D11, D12 rows; Traceability
  rows AC16, AC16a, AC16b, AC18, AC28. Not changed: AC5 (its "findings" now carry the entries), AC7, AC17, AC22, AC30.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/standards/definition-of-done.md` §Which gate applies | the gate |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` | the evidence |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §C. AI judge, §D. Regeneration and attempts | what changes |
| `projects/ebook-generator/specs/features/known-issues-f04.md` | by the rule (feature-04) |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision | owner question 1 |

## Out of scope

- Checks across chapters, the solver → `p2-q2-book-wide-checks`. Curriculum → `p2-q3-curriculum-and-region`.
- Code: the planner cards it after this spec passes review.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-30, 2 items fixed: AC28 and Data out
  still said "four scores" (fixed); AC16 had no path for a malformed entry (now an invalid answer, AC21). Walked:
  observable (each entry's five fields, the record's two models and *same provider* mark); error path (AC16 → AC21,
  AC20-AC22 unchanged); traced (D11, D12 owner-delegated 2026-12-30, I2, I12); no TBD (grep); no library, schema or
  API shape (provider named by role only); KICKOFF §3 "independent LLM judge" met; ADR 0004 Decision 6 and its bar's
  accuracy score are departed from and handed to the seeded ADR card, not edited. feature-04 is 300 lines (the limit).

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from the blind review in
  `prototypes/book-quality-review/README.md`. Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2026-12-30 spec-writer (Opus 5.5 `high`): owner autopilot, both owner questions not asked: each took the recommended
  option, recorded as "owner-delegated 2026-12-30: recommended option" (feature-04 D11 = question 1 (a), D12 =
  question 2 (a)). Seeded `p4-adr-judge-other-provider`. No known-issues-f04 entry is touched by this change (the
  `p6-f03-07` `kinds` backstop is about AC17, unchanged). For the planner after review: `plans/feature-04-validator.md`,
  `plans/feature-03-generation.md`, `architecture/module-map*.md` and the built judge (`p6-f03-07`) still use an
  accuracy score; `specs/ANSWERS-F01-F06.md` Q1 still reads "accuracy ≥ 4" (an owner record, not edited here).
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). spec written; owner-delegated choices D11, D12
