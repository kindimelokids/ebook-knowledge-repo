---
id: p6-f02-05b-refused-topics-read.m1-gathered
title: "refused-topics test: check the whole list after a row is added"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/content-policy-refused-topics.test.ts]
depends_on: [p6-f02-05b-refused-topics-read]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-6b44c40a
claimed_at: 2026-12-30T15:20:43+0530
branch: card/p6-f02-05b-refused-topics-read.m1-gathered
created: 2026-12-29
milestone: side
---

# p6-f02-05b-refused-topics-read.m1-gathered — refused-topics test: check the whole list after a row is added

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f02-05b-refused-topics-read` round 1 (PASS), finding 1 (Low), verbatim on its done card.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Low): in the AC3 "row added" test, after the insert, the whole list in each language equals the
  table's rows (all categories, in order, each reason), not only the first entry. A mutant that caps the list at the seeded
  row count, `(await categories()).slice(0,4)`, must fail it. Test only; no `src/` change.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/test/content-policy-refused-topics.test.ts` | the test (lines 87-100) |
| `board/done/p6-f02-05b-refused-topics-read.md` | §Review finding 1 |

## Out of scope

- Any change to `content-policy` or another test file.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-29 implementer: filed from `p6-f02-05b-refused-topics-read` round 1 finding 1.
- 2026-12-30 s-Prashants-MacBook-Pro-6b44c40a: claimed.
