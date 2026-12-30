---
id: p2-q1-judge-lists-every-error
title: "The AI judge names every wrong or unclear statement in a chapter and fails it on any"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: in-progress
modules: [projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/specs/features/known-issues-f04.md]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-30T22:05:33+0530
branch: 
created: 2026-12-30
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

- [ ] AC1 — feature-04 AC16 is rewritten so that, given a chapter with its extras, the judge returns a list of
  statements, each with its place (section or extra item), what is wrong, and the correct statement; any entry of a
  failing kind (owner question 2) fails the chapter; simplicity and repetition stay as scores.
- [ ] AC2 — The judge reads each question and its answer as a student would, and an ambiguous or unanswerable question
  is an entry (I12).
- [ ] AC3 — AC18's regeneration feedback names the listed entries, so a rewrite is told what to fix.
- [ ] AC4 — The owner's answer to question 1 is in feature-04 (and as a decision line for HANDOFF §Decisions); if it
  departs from ADR 0004, the card names the ADR that must supersede it and seeds that card (an accepted ADR is never edited).
- [ ] AC5 — No other AC of feature-04 is changed except where AC1-AC3 require it, each such change listed in the card.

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

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from the blind review in
  `prototypes/book-quality-review/README.md`. Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: claimed.
