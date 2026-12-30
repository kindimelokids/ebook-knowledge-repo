---
id: p6-f02-tsconfig-tests.m1-gathered
title: "tsconfig guard test: list every suite by glob and assert every .ts file under it is listed by tsc"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/tsconfig-include.test.ts]
depends_on: [p6-f02-tsconfig-tests]
milestone: side
repo: ebook-app
severity: Medium
source: review of p6-f02-tsconfig-tests round 1, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-30T15:31:14+0530
branch: card/p6-f02-tsconfig-tests.m1-gathered
---

# p6-f02-tsconfig-tests.m1-gathered — the guard checks every file of every suite

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: findings 1-3 of `p6-f02-tsconfig-tests` round 1 (PASS). Source: that card's §Review, verbatim below.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium): the guard lists `tests/` with a glob and asserts that every `.ts` file under each
  suite (test files and helpers included) appears in `tsc --listFilesOnly`. It fails for each of: `tests/**/*.test.ts`
  in `exclude`; include narrowed to `tests/*/support.ts`; include narrowed to `tests/f02-*/*.ts`.
- [ ] AC2 — Finding 2 (Low): no suite name is hardcoded, so a suite added later is checked too.
- [ ] AC3 — Finding 3 (Low): the card `p6-f02-tsconfig-tests` states AC4 in its criteria list (done by this card's
  handoff, a card-only edit).

Findings 1-3, verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app test/tsconfig-include.test.ts:12-14 | The guard is named "tsc checks every suite under tests/" but only checks that the two `support.ts` files are listed. It does not check that any `*.test.ts` file or `helpers/*.ts` file is listed. | I edited a scratch tsconfig three ways and the guard stayed green each time, although tsc no longer checked those files: (a) adding `"tests/**/*.test.ts"` to `exclude`; (b) changing the include to `tests/*/support.ts`; (c) changing the include to `tests/f02-*/*.ts`, which drops `tests/f02-pay/helpers/boot-entry.ts` and `worker-entry.ts`. Nothing imports those two helpers, they are only spawned, so no import pulls them back in. After any of these edits, a type error in a suite's test file gets past `tsc` and `next build` while the guard passes. This needs someone to narrow the config on purpose later, and the config as committed meets AC1, so this is Medium: a follow-up card. |
| 2 | Low | ebook-app test/tsconfig-include.test.ts:12 | The suite names are hardcoded, so a suite added later (for example `tests/f03-*`) is never checked by the guard. | Today the glob covers a new suite. If the include is later narrowed to the existing suites only, the guard does not notice that the new suite is uncovered. Can go into the same follow-up card as #1. |
| 3 | Low | card p6-f02-tsconfig-tests.md §Acceptance criteria | The handoff log says the coordinator added "AC4 (guard test)", but the AC list stops at AC3, and the box ticked for AC4 is only in the log. | A later reader cannot tell what AC4 required from the card's own criteria. That is the doubt behind #1: does "support.ts listed" meet AC4? |

## Files to load

| Path | Why |
|---|---|
| `ebook-app/test/tsconfig-include.test.ts` | the file to change |
| `ebook-app/tsconfig.json` | what it guards |

## Out of scope

- Any change to `tsconfig.json`, `tests/PENDING` or a suite.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: pending

## Handoff log

- 2026-12-29 coordinator: seeded from `p6-f02-tsconfig-tests` round 1. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed.
