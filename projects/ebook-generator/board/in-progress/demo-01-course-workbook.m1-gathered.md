---
id: demo-01-course-workbook.m1-gathered
title: "Demo: tokens of in-flight calls, fillOrder and download tests, README and naming leftovers"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/demo]
depends_on: []
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-30T14:59:52+0530
branch: card/demo-01-course-workbook.m1-gathered
created: 2026-12-28
---

# demo-01-course-workbook.m1-gathered — Demo: tokens of in-flight calls, fillOrder and download tests, README and naming leftovers

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `demo-01-course-workbook` round 1 (PASS), findings 1-7, verbatim on its done card.
Run only if the demo is used past 31 Dec; nothing else waits for it.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium): when one parallel chapter call fails, the book waits for (or aborts) the calls in flight
  before the record is written and the server frees itself, so every billed call's tokens are in the failed book's record.
  A test shows it with a writer whose first chapter fails while others are still running.
- [ ] AC2 — Finding 2 (Medium): tests cover `fillOrder` (tokens summed, cost, provider and model, record kept on failure)
  and the server's ready state and PDF download.
- [ ] AC3 — Findings 3, 4 (Low): the README's stale "How far Claude really misses is unknown" line is corrected;
  `ClaudeWriter` and the test fixtures are named for any provider.
- [ ] AC4 — Findings 5-7 (Low): a reload during a job finds the job again (or the page says where the PDF is);
  `parseEnv` drops an inline ` # comment`; growing a chapter does not repeat its own section topics (or the README
  states that it may).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/demo-01-course-workbook.md` | §Review: the seven findings |
| `ebook-app/demo/README.md` | what the demo does |

## Out of scope

- The 120-page overshoot itself: the owner kept it as is on 2026-12-28.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: filed from `demo-01-course-workbook` round 1 findings 1-7.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: claimed.
