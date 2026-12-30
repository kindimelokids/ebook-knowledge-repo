---
id: p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.m1-gathered
title: "Code in extras follow-ups from round 1: English strings and comments in correct code, a lone True/False option"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: [p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads, p6-f05-12-app-on-book-schema-2]
milestone: D
repo: ebook-app
created: 2026-12-30
claimed_by:
claimed_at:
branch:
---

# p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.m1-gathered — Code in extras follow-ups from round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras` round 1 (FAIL, 2026-12-30, `reviewer-code`): findings 4 and 5, each row word for word (the verdict is on that card's `## Review`). Critical 1 and Highs 2-3 are fixed on that card; this card runs after it, on its `checks.ts` and tests.

## Acceptance criteria

- [ ] AC1 — Round 1 finding 4 (Medium), word for word, below. Done when correct code with English in a string literal or a `#` comment, such as the finding's worksheet, is accepted in 1 call, while English prose laid out as code is still refused; or when the choice to count such English is kept and stated in the module's comment, with a test for the finding's cases either way.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | src/modules/writer/checks.ts:76 | One run of three English words in a string literal or a `#` comment makes the whole line count, code names included. The author chose this on purpose and tests it in AC2. | A Hindi worksheet with `name = input("Enter your name: ")`, `print("Hello, " + name)` and `print("Welcome to the course")` is refused. So is `x = 2 + 3  # add two numbers` followed by `print(x)`. Correct code with English strings or comments costs re-asks. |

- [ ] AC2 — Round 1 finding 5 (Low), word for word, below. Done when a lone `True` / `False` option is either counted again outside code, with a test, or the choice to treat it as code is kept and recorded in the handoff log with the reason.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | src/modules/writer/code-words.ts:58 | A text that is only `True`/`False` counts as code wherever it appears. | A Hindi true/false MCQ whose options are English `True` / `False` (rather than सही / गलत) is no longer counted. It is a few letters, and the Hindi question carries the set either way. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.md` §Review | the verdict these rows come from |
| `ebook-app/src/modules/writer/checks.ts` | AC1, AC2 |
| `ebook-app/src/modules/writer/code-words.ts` | AC2 |
| `ebook-app/test/writer.test.ts` | the tests to extend |

## Out of scope

- Critical 1 and Highs 2-3 of the same round: fixed on `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras`.
- `p6-f03-01-write-course-book.m2-gathered` (Mediums 4 to 6 of the parent's round 2).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: written from `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras` round 1 FAIL, findings 4 and 5 (review-loop rule 6; coordinator direction, owner-delegated 2026-12-30). Not claimed. `depends_on` the fix card, so its tests and `checks.ts` are the base.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: depends_on re-pointed from the closed chain card `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras` to the chain's open card `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads` (split-code-cards.md §The held scope, step 2).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: checked after the chain merged (app master `20cd46d`). Finding 4: closed: `name = input("Enter your name: ")`, `print("Hello, " + name)`, `print("Welcome to the course")`, `x = 2 + 3  # add two numbers` and `print(x)`, marked `⟦ ⟧`, are each accepted (test `AC5 (marked code): every line of code from the reviews…`); English laid out as code, unmarked, is still refused. Finding 5: closed in behaviour: a lone `True`/`False` option is code only when marked (`⟦True⟧`); unmarked it is counted as written (no shape guessing in a worksheet or MCQs). No test names a lone unmarked `True` option yet: AC2's test is what is left. `depends_on` names a done card of a merged chain, so it is met.
- 2026-12-31 planner: `depends_on` + `p6-f05-12-app-on-book-schema-2` (B), which shares `writer`/`book-model` with this card: the pair is ordered B first, not by a B card waiting on a later milestone (`plans/milestones.md` §Dependency conflicts). No criterion changed.
