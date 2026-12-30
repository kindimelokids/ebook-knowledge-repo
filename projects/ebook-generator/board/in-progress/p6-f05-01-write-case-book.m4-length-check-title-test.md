---
id: p6-f05-01-write-case-book.m4-length-check-title-test
title: "A test holds the case length check to the outline's title, not the answer's"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/writer-case.test.ts]
depends_on: [p6-f05-01-write-case-book.m2-case-titles-held]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f4b27b02
claimed_at: 2026-12-31T01:38:53+0530
branch: card/p6-f05-01-write-case-book.m4-length-check-title-test
created: 2026-12-31
milestone: B
---

# p6-f05-01-write-case-book.m4-length-check-title-test — A test holds the case length check to the outline's title, not the answer's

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

Source: review of `p6-f05-01-write-case-book.m2-case-titles-held` round 1, 2026-12-31, Low 2, verbatim from the reviewer:

| 2 | Low | ebook-app src/modules/writer/index.ts:192 | No test checks that the length check (`lengthVerdict`) uses the outline's title rather than the title in the model's answer. A mutant that passes the answer's title to the length check survives all 38 writer-case tests. | An existing case comes back right at the edge of its word target. With the mutant, the length check counts the answer's title while the returned `words` count the outline's title, so the verdict and the returned count disagree by the difference in title length. Small and only at the boundary. |

## Acceptance criteria

- [ ] AC1 — A test in `test/writer-case.test.ts` kills mutant M8 (the length check of an existing case given the answer's title instead of the outline's): an existing case whose answer title differs in length from its outline title, with a target where the two counts fall on opposite sides of the tolerance, is accepted or asked again by the outline title's count, and fails with the mutant applied (shown in the handoff log).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/index.ts` `writeCase`, `lengthVerdict` | the check the test holds |
| `ebook-app/test/writer-case.test.ts` | the case writer's tests, where this card's go |
| `board/done/p6-f05-01-write-case-book.m2-case-titles-held.md` | §Review round 1, the finding |

## Out of scope

- Any change to `src/`: the code is right; this card adds a test only. A failing test that needs a code change is a re-cut.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: filed from Low 2 of `p6-f05-01-write-case-book.m2-case-titles-held` round 1 (coordinator instruction; rule 6 follow-up card).
- 2026-12-31 s-Prashants-MacBook-Pro-f4b27b02: claimed.
