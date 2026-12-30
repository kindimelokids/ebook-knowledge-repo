---
id: risk-006-operator-pseudocode-heads.f1-marked-code.m1-prose-places
title: "Follow-up from .f1-marked-code round 1: English in backticks where prose goes is trusted when one letter stands outside the marks"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: [risk-006-operator-pseudocode-heads.f1-marked-code, p6-f05-12-app-on-book-schema-2]
milestone: D
repo: ebook-app
created: 2026-12-30
claimed_by:
claimed_at:
branch:
---

# risk-006-operator-pseudocode-heads.f1-marked-code.m1-prose-places — marked English where prose goes

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `risk-006-operator-pseudocode-heads.f1-marked-code` round 1 (FAIL, 2026-12-30, `reviewer-code`): finding 3, the row word for word (the verdict is on that card's `## Review`). High 1 and Medium 2 are fixed on that card, whose mark becomes `⟦ … ⟧` (U+27E6, U+27E7) in place of backticks; read the finding's backticks as that mark. This card runs after it, on its `checks.ts` and tests.

## Acceptance criteria

- [ ] AC1 — Round 1 finding 3 (Medium), word for word, below. Done when the finding's MCQs and instructions, with their English marked, are refused, while a Hindi question or instructions around marked code (`⟦len(x)⟧ का आउटपुट क्या है?`) are still accepted; or when the choice to trust them is kept and stated in the module's comment, with a test for the finding's cases either way.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | src/modules/writer/checks.ts:122-129 (`placedLetters`: a prose place counts whole only when nothing is outside its marks) | English in backticks is also trusted where prose goes (a question, instructions, an explanation), provided one letter is outside the marks. The card's Out of scope covers only places where code goes. AC2 as worded is met. | 5 MCQs whose question is ``` `Which of these loops never ends in Python?` चुनें ``` and whose explanation is ``` `Because the condition is always true and nothing breaks it.` देखें ```: accepted in 1 call and returned as English questions. Instructions ``` `Write the output of each program in the box below.` लिखें ```: accepted in 1 call. Scenario: a model following "only code goes in them" would rarely write this. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/risk-006-operator-pseudocode-heads.f1-marked-code.md` §Review | the verdict this row comes from |
| `ebook-app/src/modules/writer/checks.ts` | `placedLetters` |
| `ebook-app/src/modules/writer/marked-code.ts` | the mark |
| `ebook-app/test/writer.test.ts` | the tests to extend |

## Out of scope

- High 1 and Medium 2 of the same round: fixed on `risk-006-operator-pseudocode-heads.f1-marked-code`.
- English marked where code goes (a worksheet item, an MCQ option): trusted by the approach.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: written from `risk-006-operator-pseudocode-heads.f1-marked-code` round 1 FAIL, finding 3 (review-loop §Follow-up cards; coordinator direction, owner-delegated 2026-12-30: recommended option). Not claimed. `depends_on` the fix card, so its mark and `checks.ts` are the base.
- 2026-12-31 planner: `depends_on` + `p6-f05-12-app-on-book-schema-2` (B), which shares `writer`/`book-model` with this card: the pair is ordered B first, not by a B card waiting on a later milestone (`plans/milestones.md` §Dependency conflicts). No criterion changed.
