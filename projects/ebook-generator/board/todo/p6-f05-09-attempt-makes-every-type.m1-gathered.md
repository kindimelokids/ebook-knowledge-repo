---
id: p6-f05-09-attempt-makes-every-type.m1-gathered
title: "Every type's attempt: pictures follow a rewritten case or story part; a grown story part spends a regeneration; a how-to's least words keep one step"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/generation, ebook-app/test/generation-types.test.ts]
depends_on: [p6-f05-09-attempt-makes-every-type]
milestone: C
repo: ebook-app
created: 2027-01-02
---

# p6-f05-09-attempt-makes-every-type.m1-gathered — Every type's attempt: the Mediums of round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f05-09-attempt-makes-every-type` round 1 (FAIL on Highs 1-2, fixed on that card), Mediums 3 and 4, verbatim below.
Medium 4's M6 and M8 were killed by tests on that card (coordinator exception to rule 6, 2027-01-02); M3 (finding 3), M5 and M7
are here.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | typed.ts:323-335 with :153 | When the check path rewrites a story part or a case, the part keeps every picture it already had: `pictureKey` of a story-picture or case-photo is just its placeRef. Only how-to step figures are keyed by revision. This is the regeneration path, which the card puts out of scope (p6-f03-11), so it is a follow-up. | The handoff-log test's part 0 is rewritten after its pictures are made. Its 5 pages get new text, but the pictures were drawn from the old pages' `pictureDescriptions`. |
| 4 | Medium | typed.ts:153, :270-271, fit.ts howToFit `leastWords`, typed.ts:311-317 | More of my mutants survive the card's tests. (M6) `pictureKey` without the step-figure revision: a rewritten how-to chapter keeps its old figures, though the JSDoc at :62 promises new ones. (M5) growing a story part spends no regeneration. (M7) the how-to least words drop the "+ one step". (M8) `known()` always true. | Each is a wrong behaviour that CI would not catch. For example, with M6 a how-to chapter rewritten by the post-picture fit (:368) or by a check shows the figures of steps that no longer exist. |

## Acceptance criteria

- [ ] AC1 — Finding 3: when the checks write a case or a story part again after its pictures are made, the places whose
  description changed get pictures of their own (as a how-to step's do), or the card records, with the owner's choice, that a
  rewritten part keeps its pictures; a test shows which, on the fakes.
- [ ] AC2 — Finding 4, M5: a story part written again to grow it in the whole-page fit spends one of its 2 regenerations; a test
  kills the mutant that spends none.
- [ ] AC3 — Finding 4, M7: a how-to chapter's least words are its other parts' words and one step (`fit.ts` `howToFit`); a test
  kills the mutant that drops the step.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/generation/typed.ts`, `fit.ts` | the code |
| `ebook-app/test/generation-types.test.ts` | the harness (`checked`) the tests extend |

## Out of scope

- The save and the regeneration policy (`p6-f03-11`, `-12`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: written from `p6-f05-09-attempt-makes-every-type` round 1, Mediums 3 and 4 (coordinator instruction). Not claimed.
