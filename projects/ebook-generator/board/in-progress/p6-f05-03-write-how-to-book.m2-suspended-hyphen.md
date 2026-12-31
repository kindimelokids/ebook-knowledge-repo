---
id: p6-f05-03-write-how-to-book.m2-suspended-hyphen
title: "How-to step titles: suspended-hyphen quantities are not step numbers, and a test pins the range lookahead"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/writer/checks.ts, ebook-app/test/writer-how-to.test.ts]
depends_on: [p6-f05-03-write-how-to-book.m1-step-guards]
repo: ebook-app
created: 2026-12-31
milestone: B
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T08:41:30+0530
branch: card/p6-f05-03-write-how-to-book.m2-suspended-hyphen
---

# p6-f05-03-write-how-to-book.m2-suspended-hyphen — How-to step titles: suspended-hyphen quantities are not step numbers, and a test pins the range lookahead

Implementer effort: medium. Reviewer: reviewer-code.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f05-03-write-how-to-book.m1-step-guards` round 1, 2026-12-31 (PASS), Lows 1-2, verbatim from the reviewer:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/writer/checks.ts:200 | The new dash branch `\p{Nd}+\s*[-–]\s+(?![\s\p{Nd}])` now counts a suspended-hyphen quantity as a step number, which the old regex did not. This is a new false refusal of the same kind as the one this card fixed. | "2- to 3-hour cure", "1- or 2-coat finish" and "2- and 4-stroke engines" are refused with "has a number" (they were accepted at base 2282d2b). Each costs one paid re-ask. |
| 2 | Low | test/writer-how-to.test.ts:307-320 | No test covers the `\s` in the lookahead `(?![\s\p{Nd}])`. The only titles it affects are ranges with two or more spaces after the dash. | A mutant that changes the lookahead to `(?!\p{Nd})` passes all 40 tests. In that build "5 -  10 minute rest" (two spaces) would be refused again, costing one re-ask. |

## Acceptance criteria

- [ ] AC1 — Suspended-hyphen quantities (`"2- to 3-hour cure"`, `"1- or 2-coat finish"`, `"2- and 4-stroke engines"`) are accepted as step
  titles with no re-ask, each tested on a step the chapter keeps; `"1- Turn the bike over"` is still refused as numbered.
- [ ] AC2 — A test kills the mutant that changes `numberedStep`'s lookahead `(?![\s\p{Nd}])` to `(?!\p{Nd})` (for example
  `"5 -  10 minute rest"`, two spaces after the dash, accepted with no re-ask).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/checks.ts` (`numberedStep`) | the guard |
| `ebook-app/test/writer-how-to.test.ts` | the how-to writer's tests (the step-title quantity test) |
| `board/done/p6-f05-03-write-how-to-book.m1-step-guards.md` | §Review round 1, the findings |

## Out of scope

- Any file but the two declared: a change elsewhere is a re-cut.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: filed from Lows 1-2 of `p6-f05-03-write-how-to-book.m1-step-guards` round 1 (coordinator instruction; rule 6 follow-up card).
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
