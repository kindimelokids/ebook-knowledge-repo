---
id: p6-f12-02-book-text-in-its-language
title: "Fail a part whose running text holds a whole sentence in another script than the book's, unless set apart"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/validator]
depends_on: [p6-f12-01-language-check-tests, p6-f04-13-validator-e2e]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f12-02-book-text-in-its-language — The `language` free check

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

A generated book is never delivered with a whole sentence of its running text in another script than its own: an
English sentence in a Hindi book, a Devanagari one in an English book, a Tamil one in a Hindi book (feature-12 AC22,
as `p5-08` edited it). `validator.freeChecks` gains the check `language`, by the rule of `plans/feature-12-languages.md`
§Languages interface, and a failing part is regenerated as any free-check failure is. Only prose elements are judged, and
formulas, code, names, acronyms, units and lists pass; English set apart in quotation marks, brackets or a table passes
(AC22a); a word or term in another script inside a sentence of the book's own passes. The profile, the cover and the
disclaimer page are never judged; body Texts are, whoever wrote them (known-issues-f12 round 1 finding 9, for feature
07's plan). Nothing is refused by character class.

## Why these dependencies

`p6-f12-01-language-check-tests` writes G1, which this card must pass. `p6-f04-13-validator-e2e` (E) closes the f04 chain (it follows `p6-f04-11`, the last card on `validator`), so its end-to-end suite, and through it every suite AC5 names, is upstream and can be re-run here. Milestone E: AC5 needs that E suite, a real test need (`p5-reorder-milestones-b-to-e` round 2).

## Acceptance criteria

- [ ] AC1 — Given `p6-f12-01`'s group G1, when this card's code is in, then every G1 test passes unchanged, and every
  `freeChecks` call returns one `results` row `{check: 'language', result: 'passed' | 'failed'}`.
- [ ] AC2 — Given a Hindi chapter whose paragraph holds "This is a very important step.", then the part fails with
  `detail.sentences` naming that sentence, its `path`, `index` and `script: 'Latn'`; the same chapter with the sentence
  in “ ” or ( ), or with `कहिए: "How are you?"`, or with the sentence in a table cell, passes (feature-12 AC22a,
  known-issues-f12 m11).
- [ ] AC3 — Given an English book with `राम घर जाता है।` in a paragraph, then it fails with `script: 'Deva'`; given one
  Hindi word in English text, or an English author's name of 4 words on the cover, then it passes; given `ai-text`'s
  fake writing a Hindi maths chapter whose paragraphs hold `y = mx + c`, `10 kg, 5 km, 3 cm`, `DNA RNA ATP` and code in
  “ ”, then it passes on the first answer with no regeneration (plan Risks 1, 21; known-issues-f04 §8 finding 2).
- [ ] AC4 — Given `ai-text`'s fake made to write one Hindi chapter with a whole English sentence on its first answer
  only, when an order runs through `generation` (f03-11, f03-12, unchanged), then that part is regenerated and the book
  delivered with `language` `passed` in its validation record (`p6-f04-07`); made to write it on every answer, the
  attempt fails and `generation_attempts` keeps `{partRef, check: 'language', detail}` as its failure.
- [ ] AC5 — Given the earlier suites, then the tests `p6-f03-06` and `p6-f04-11` wrote, `tests/f04-disclaimer`
  (`p6-f04-03`), `tests/f03-generation` (`p6-f03-08`) and `tests/f04-e2e` (`p6-f04-13`) pass with no edit; each of
  those cards is in this card's `depends_on` closure.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (row `language`), §Risks (rows 1, 2, 15, 16, 21) | the rule, the options weighed, its cost |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `freeChecks`, `ValidationRecord`, failed attempt) | the call, the record, the attempt's failures |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC15, AC22, AC22a, AC24) | the behaviour |
| `projects/ebook-generator/architecture/book-schema.json` `$defs` `BookContent`, `Profile`, `Language` | `profile.language.script` |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `validator`), §Allowed calls (row `validator`) | interfaces |
| `projects/ebook-generator/board/done/p6-f12-01-language-check-tests.md` §Acceptance criteria | G1 |
| `projects/ebook-generator/board/done/p6-f04-13-validator-e2e.md` §Acceptance criteria | the e2e suite AC5 keeps passing |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (the feature planned); m11 is AC2; its §p5-08-plan-f12-languages round 1, findings 3, 6-9, 12-13 included, findings 3, 9 (`validator`): 9 is the Goal's corrected claim; its §p5-08-plan-f12-languages round 2, findings 1-7 (tagged `validator`) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/specs/features/known-issues-f04.md` whole | by the rule (its header names `validator`); §8 finding 2 is AC3, §6 finding 2 is AC5 |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §2, §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §6 | by the rule (tagged `validator`); accounted in the plan |

Known-issues lists by the rule for `validator` (re-run 2026-12-29): the four above.

## Out of scope

- A user's own edit: AC24's warning uses this check through feature-04 AC4 → feature 07's plan.
- Code or quotation blocks in the book schema → the schema's next version (plan Risk 2).
- The other seven languages' scripts beyond what the rule already reads from `profile.language.script` → their launches.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-08-plan-f12-languages` (plan `plans/feature-12-languages.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: coordinator-delegated loading edit after `p5-08-plan-f12-languages` round 2 (PASS): Files to load now names known-issues-f12 §p5-08-plan-f12-languages round 2, findings 1-7 in its whole-list row.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f04-13`, `p6-f12-01`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`) (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC4): `milestone: M3`, but `depends_on` holds `p6-f04-13-validator-e2e` (M4), a shared-module serialisation edge; `p5-milestone-reorder` re-orders it (`plans/milestones.md` §Dependency conflicts). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): Why: `p6-f04-13` is D now and follows `p6-f04-11`; depends_on unchanged; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): milestone D → E (AC2 of `p5-reorder-milestones-b-to-e`, round 2: AC5 needs `p6-f04-13`'s suite, E). depends_on unchanged; no criterion changed.
