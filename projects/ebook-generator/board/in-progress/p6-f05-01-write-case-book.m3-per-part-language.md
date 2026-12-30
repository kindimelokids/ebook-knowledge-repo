---
id: p6-f05-01-write-case-book.m3-per-part-language
title: "A case's seven parts are language-checked as one group, so one part wholly in English passes"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-case.test.ts]
depends_on: [p6-f05-01-write-case-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-31T05:00:28+0530
branch: card/p6-f05-01-write-case-book.m3-per-part-language
created: 2026-12-30
milestone: B
---

# p6-f05-01-write-case-book.m3-per-part-language — A case's seven parts are language-checked as one group, so one part wholly in English passes

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus high.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f05-01-write-case-book` round 1, 2026-12-30, Medium 3, verbatim from the reviewer:

| 3 | Medium | src/modules/writer/checks.ts:195-198 | All seven parts of a case are judged as one 'running text' group at ≥50% Devanagari. This is the same rule as Course's running text, so one part written fully in English passes. | Hindi medical case, Treatment part an English dose table of about 40 of 150 words (27% Latin): accepted, and a whole part prints in English in a Hindi book. |

## Acceptance criteria

- [ ] AC1 — Given a case of a Devanagari book, when its answer is checked, then each of its seven parts is judged on its own (named by its slot in the re-ask), as well as its title.
- [ ] AC2 — The reviewer's case is refused and asked again: a Hindi medical case whose Treatment part is an English dose table of about 40 of its 150 words (27% Latin); a test in `test/writer-case.test.ts`. A Hindi part with a dose table whose drug names are Latin among Hindi text stays accepted (the rule for code-like tokens and short bracketed Latin, as Course's).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/checks.ts` `caseGroups`, `languageProblem` | the groups and the rule |
| `ebook-app/src/modules/writer/index.ts` `writeCase` | where the check runs |
| `ebook-app/test/writer-case.test.ts` | the case writer's tests, where this card's go |
| `board/done/p6-f05-01-write-case-book.md` | §Review round 1, the finding; §Handoff log, the choices |

## Out of scope

- Course's running text rule (one group) is unchanged.
- Any module but `writer`: a change there is a re-cut.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: filed from Medium 3 of `p6-f05-01-write-case-book` round 1 (coordinator instruction; rule 6 follow-up card).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: claimed.
