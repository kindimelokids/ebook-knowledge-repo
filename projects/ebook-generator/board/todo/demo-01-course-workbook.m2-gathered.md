---
id: demo-01-course-workbook.m2-gathered
title: "Demo: no way for a test to reach the real fillOrder by leaving deps out"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/demo]
depends_on: []
milestone: side
repo: ebook-app
severity: Low
source: review of demo-01-course-workbook.m1-gathered round 2, 2026-12-30 (finding 1)
claimed_by: 
claimed_at: 
branch: card/demo-01-course-workbook.m2-gathered
created: 2026-12-30
---

# demo-01-course-workbook.m2-gathered — Demo: no way for a test to reach the real fillOrder by leaving deps out

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the one Low finding of `demo-01-course-workbook.m1-gathered` round 2. Run only if the demo is used past
31 Dec and more tests are added to it; nothing else waits for it.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Low), verbatim: `demo/src/order.js` `fillOrder` (`const given = deps !== undefined`, default `live`).
  Calling `fillOrder(order, { id, progress })` with no `deps` still runs the real path, as the production caller and `cli.js` do.
  A helper that forwards `deps: opts.deps` when `opts.deps` is undefined also lands there. The card's wording is "give every piece,
  or none", so this is by design, and no committed test does it. Concrete failure: a future test that forgets `deps` entirely, or
  passes an undefined one, reads the key from `.env.local` and makes paid calls. This is not a path today. Closing it would need
  the real path split out of `fillOrder`. Done when the real path is a separate function that only the production callers
  (`server.js` entry, `cli.js`) import, and `fillOrder` (the one tests reach) has no real path, with a test that calling it
  without `deps` throws and never calls `loadAiConfig` or `makeClient`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/demo-01-course-workbook.m1-gathered.md` | §Review: round 2 verdict |
| `ebook-app/demo/src/order.js`, `ebook-app/demo/test/order.test.js` | the code and its tests |

## Out of scope

- A different seam for `createApp`: it already throws without an explicit `fill`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: filed from `demo-01-course-workbook.m1-gathered` round 2 finding 1.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to todo/. not run: only if the demo is used past 31 Dec
