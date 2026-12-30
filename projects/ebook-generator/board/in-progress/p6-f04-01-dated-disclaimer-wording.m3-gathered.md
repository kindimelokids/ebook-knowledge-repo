---
id: p6-f04-01-dated-disclaimer-wording.m3-gathered
title: "A register test that refuses a non-local mode with a draft in force"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/instrumentation.test.ts]
depends_on: [p6-f04-01-dated-disclaimer-wording.m2-gathered]
milestone: side
repo: ebook-app
severity: Medium
source: review of p6-f04-01-dated-disclaimer-wording.m2-gathered round 1, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-30T15:22:00+0530
branch: card/p6-f04-01-dated-disclaimer-wording.m3-gathered
---

# p6-f04-01-dated-disclaimer-wording.m3-gathered — `register` refuses a non-local mode while a draft wording is in force

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: finding 1 of `p6-f04-01-dated-disclaimer-wording.m2-gathered` round 1 (PASS, 2026-12-29). Source: that card's §Review, verbatim below. Models: implementer Sonnet 5.5 at `high`, reviewer `reviewer-code` Opus 5.5 at `high`.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium), word for word, in the table below. Done when `test/instrumentation.test.ts` has a test that makes `register()` read a non-local `APP_MODE` at its guard and see it refuse with a draft wording in force, and the two mutants named in the finding (`mode: 'local'` hard-coded in `register`, and `.catch(() => {})` on the guard) each make it fail. The finding's probe is one way: set `APP_MODE=local` and `DATABASE_URL` to a `startTestPg` URL, call `register()`, then set `APP_MODE=production` before its first `await` resumes. The test may use any way that reaches the guard. Only the test file changes. This card merges before `p6-f01-06`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/instrumentation.test.ts (AC1, AC6 (m2) test); card Pre-flight line 90 and mutant row "`register` passes `'local'` as the mode always" | AC1 asks that `register` refuse to start when the mode is not local, but no test covers that refusal. The card says no `register` test can see it. That is wrong: a test can be written today. A probe set `APP_MODE=local` and `DATABASE_URL` to a `startTestPg` URL, called `register()`, then set `APP_MODE=production` before the first `await` resumed. It rejects with /draft/ on the current code. It also kills both `register` mutants that survive the shipped suite: `mode: 'local'` hard-coded, and `.catch(() => {})` on the guard. | `p6-f02-11` AC5 edits this `register` next: it adds `billing.setup()` and a `jobs` instance. If that edit hard-codes the mode or catches the guard's throw, every test still passes. Once `p6-f01-06` AC5 stops refusing the stand-in outside local mode, the web process then starts in production with all six draft wordings in force. Follow-up card on `test/instrumentation.test.ts`, to merge before `p6-f01-06`. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/instrumentation.ts` | `register`, where the guard is called |
| `ebook-app/test/instrumentation.test.ts` | the file to change |
| `ebook-app/test/helpers/pg.ts` | `startTestPg` |

## Out of scope

- Any file but `test/instrumentation.test.ts`. A change to `register` or to `guardDraftsAtStart`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9 (implementer): seeded from `p6-f04-01-dated-disclaimer-wording.m2-gathered` round 1, finding 1. Not claimed. Coordinator decision 2026-12-29 (owner-delegated): added to `p6-f01-06`'s `depends_on`, so it merges before f01-06.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
