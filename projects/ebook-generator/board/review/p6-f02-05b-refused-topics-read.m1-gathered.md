---
id: p6-f02-05b-refused-topics-read.m1-gathered
title: "refused-topics test: check the whole list after a row is added"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/test/content-policy-refused-topics.test.ts]
depends_on: [p6-f02-05b-refused-topics-read]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-6b44c40a
claimed_at: 2026-12-30T15:20:43+0530
branch: card/p6-f02-05b-refused-topics-read.m1-gathered
created: 2026-12-29
milestone: side
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `test/content-policy-refused-topics.test.ts` "AC3: a row added..." now reads the table (`select ... order by category`) and asserts `en` and `hi` each `deepEqual` every row (all categories, in order, each reason), not only `[0]`. Mutant `(await categories()).slice(0, 4).map(...)` in `src/modules/content-policy/index.ts:43` (temporary, reverted, `git status` clean): 5 of 6 pass, 1 fails with "en: the whole list equals the table, not only the first entry". Without the mutant, 6/6 pass. `git diff origin/master...HEAD --stat`: one file, test only, no `src/` change. | Yes |

Pre-review (`factory/scripts/pre-review.sh`): PASS (a)-(e); OK, all checks passed.

Full `npm test` (head 3a6dbae): 889 tests, 716 pass, 69 fail, 103 skipped, 1 cancelled. All 69 failures are outside this card's file and
are environmental: 64 print `FATAL: could not create shared memory segment: No space left on device` (the host's `kern.sysv.shmmni` is 32,
shared by about 12 parallel agents' Postgres starts) and the rest are tests that need that Postgres (billing, catalog, order form, ai-text-metering).
`content-policy-refused-topics.test.ts` passes 6/6 in the full run and alone. `npx tsc --noEmit` exit 0. `npm run build` not run: the card changes one test file.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-29 implementer: filed from `p6-f02-05b-refused-topics-read` round 1 finding 1.
- 2026-12-30 s-Prashants-MacBook-Pro-6b44c40a: claimed.
- 2026-12-30 implementer: test-only change on `card/p6-f02-05b-refused-topics-read.m1-gathered` (3a6dbae, one commit; the failing-first proof is the slice(0, 4) mutant, which the old test passed per round 1). Two earlier full runs hung on Chrome-driven tests (explore, order-form-app) under host load; I stopped those test processes with SIGTERM.
- 2026-12-30 s-Prashants-MacBook-Pro-6b44c40a: released to review/ (round 1). built; test only, mutant slice(0,4) fails it; tsc clean; full suite failures are shm exhaustion
