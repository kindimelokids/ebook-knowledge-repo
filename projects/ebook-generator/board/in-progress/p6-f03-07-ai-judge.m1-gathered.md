---
id: p6-f03-07-ai-judge.m1-gathered
title: "AI judge follow-ups: the retry prompt keeps the chapter and the reason, and the judge's surviving mutants are killed"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/validator, ebook-app/src/modules/ai-text, ebook-app/test/validator.test.ts, ebook-app/test/ai-text.test.ts]
depends_on: [p6-f03-07-ai-judge]
milestone: side
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-30T14:32:37+0530
branch: card/p6-f03-07-ai-judge.m1-gathered
---

# p6-f03-07-ai-judge.m1-gathered — AI judge follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f03-07-ai-judge` round 1 (FAIL on Highs 1-2, fixed on that card; the verdict is on its `## Review`): Medium 3 and Low 6 of round 1, and Lows 1-2 of round 2 (PASS), each row word for word. Medium 4 is in `known-issues-f04.md` (needs a decision); Medium 5 was settled by the coordinator on that card.

## Acceptance criteria

- [ ] AC1 — Round 1 finding 3 (Medium), word for word, below. Done when a test shows the second ask of a retried chapter carries the same chapter text and the same four criteria as the first, plus the refusal's own message, and both mutants the finding names are killed.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | test/validator.test.ts, test "an invalid answer is asked for once more…" | The retry test only checks that the 2nd prompt contains `refused`. Two mutants survive: (a) the retry prompt keeps only `judgeChapterLine(index)` plus the refusal, dropping the chapter and the criteria; (b) the refusal reason `e.message` is dropped. | After regression (a), the second call scores a chapter the model never saw. A valid answer then passes that chapter unread. |

- [ ] AC2 — Round 1 finding 6 (Low), word for word, below. Done when tests kill each of the four mutants the finding names: `uniqueItems` removed from `judgeSchema` (a repeated kind is refused), an unavailable report with `images: []` (it keeps the marks' image rows), the look-alike marker escapes removed from the judge's `ESCAPED`, and the tier hard-wired to `basic` (a `standard` book's request carries tier `standard`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | src/modules/ai-text/judge.ts `judgeSchema`; judge.ts `unavailable`, `ESCAPED`, `tier: profile.tier` | Four more mutants pass every test: `uniqueItems` removed (passes the ai-text and validator suites, 59/59), an unavailable report with `images: []`, the look-alike marker escapes removed (only `<` and `>` kept), and tier hard-wired to `basic`. | No failure scenario identified on default settings. Judge routing per tier is out of scope (ADR 0004's bar). |

- [ ] AC3 — Round 2 finding 1 (Low), word for word, below. Done when the fence test's hostile text also holds the closing look-alikes (`\uff1e`, `\u203a`, `\u3009`) and removing any one of them from `ESCAPED` fails a test.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/validator.test.ts, test "the chapter is sent as data ... look-alikes and line separators in its text are escaped inside the fence"; src/modules/validator/judge.ts `ESCAPED` | The test's hostile text holds only the opening look-alikes (`\uff1c`, `\u2039`, `\u3008`). The closing ones (`\uff1e`, `\u203a`, `\u3009`) are never put in, so the `doesNotMatch` check on them proves nothing. Removing any one of them from `ESCAPED` passes 44/44 (3 separate mutants, all passed). | No fence break found. A closing look-alike without its escaped opening partner cannot form a marker. This is the round 1 Low 6 class, made narrower. |

- [ ] AC4 — Round 2 finding 2 (Low), word for word, below. Done when a test puts the hostile text in every text field of a chapter (its `intro` and `summary` included, not only the title and the first paragraph) and the mutant the finding names is killed.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Low | the same test; judge.ts `promptFor` | Hostile text goes only into the title and the first paragraph. A mutant that escapes the whole chapter but leaves `intro` (another text field) unescaped passes 44/44. | Needs the code changed to escape field by field, which it does not do today: `asData` covers the chapter in one call. If that change happened, `</chapter>` in an intro would leave the fence and the tests would stay green. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/review/p6-f03-07-ai-judge.md` or its `done/` copy §Review | the verdict these rows come from |
| `ebook-app/src/modules/validator/judge.ts`, `ebook-app/src/modules/ai-text/judge.ts` | AC1-AC2 |
| `ebook-app/test/validator.test.ts`, `ebook-app/test/ai-text.test.ts` | the tests to extend |

## Out of scope

- A backstop for `kinds` against text that steers the judge (`known-issues-f04.md`, needs a decision).
- Judge routing per tier (ADR 0004's bar).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written from `p6-f03-07-ai-judge` round 1, finding 3 and finding 6. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: AC3-AC4 added from `p6-f03-07-ai-judge` round 2 (PASS), Lows 1 and 2, word for word.
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: claimed.
