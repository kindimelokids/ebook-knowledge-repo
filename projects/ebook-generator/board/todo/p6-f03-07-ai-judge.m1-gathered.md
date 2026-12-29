---
id: p6-f03-07-ai-judge.m1-gathered
title: "AI judge follow-ups: the retry prompt keeps the chapter and the reason, and four judge mutants are killed"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/validator, ebook-app/src/modules/ai-text, ebook-app/test/validator.test.ts, ebook-app/test/ai-text.test.ts]
depends_on: [p6-f03-07-ai-judge]
milestone: M2
repo: ebook-app
created: 2026-12-29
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

Gathered from `p6-f03-07-ai-judge` round 1 (FAIL on Highs 1-2, fixed on that card; the verdict is on its `## Review`): Medium 3 and Low 6, each row word for word. Medium 4 is in `known-issues-f04.md` (needs a decision); Medium 5 was settled by the coordinator on that card.

## Acceptance criteria

- [ ] AC1 — Round 1 finding 3 (Medium), word for word, below. Done when a test shows the second ask of a retried chapter carries the same chapter text and the same four criteria as the first, plus the refusal's own message, and both mutants the finding names are killed.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | test/validator.test.ts, test "an invalid answer is asked for once more…" | The retry test only checks that the 2nd prompt contains `refused`. Two mutants survive: (a) the retry prompt keeps only `judgeChapterLine(index)` plus the refusal, dropping the chapter and the criteria; (b) the refusal reason `e.message` is dropped. | After regression (a), the second call scores a chapter the model never saw. A valid answer then passes that chapter unread. |

- [ ] AC2 — Round 1 finding 6 (Low), word for word, below. Done when tests kill each of the four mutants the finding names: `uniqueItems` removed from `judgeSchema` (a repeated kind is refused), an unavailable report with `images: []` (it keeps the marks' image rows), the look-alike marker escapes removed from the judge's `ESCAPED`, and the tier hard-wired to `basic` (a `standard` book's request carries tier `standard`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | src/modules/ai-text/judge.ts `judgeSchema`; judge.ts `unavailable`, `ESCAPED`, `tier: profile.tier` | Four more mutants pass every test: `uniqueItems` removed (passes the ai-text and validator suites, 59/59), an unavailable report with `images: []`, the look-alike marker escapes removed (only `<` and `>` kept), and tier hard-wired to `basic`. | No failure scenario identified on default settings. Judge routing per tier is out of scope (ADR 0004's bar). |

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
