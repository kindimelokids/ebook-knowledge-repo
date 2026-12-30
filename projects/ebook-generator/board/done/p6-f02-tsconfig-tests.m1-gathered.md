---
id: p6-f02-tsconfig-tests.m1-gathered
title: "tsconfig guard test: list every suite by glob and assert every .ts file under it is listed by tsc"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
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
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed. Branch `card/p6-f02-tsconfig-tests.m1-gathered`, head `acd4720`, two commits: failing tests first, then the guard.
- `pre-review.sh`: PASS (a) to (e); `OK ... all checks passed`.
- `tsc --noEmit` exit 0; `npm run build` exit 0.
- Tests: `test/tsconfig-include.test.ts` 3 pass, 0 fail. Failing first: with the old two-`support.ts` check, the mutation test failed ("*.test.ts excluded: the guard did not notice"). Full run, in two parts because the machine was loaded by about 12 agents: `test/` files before and after `explore.test.ts` 883 tests (145 + 738), 0 fail, 103 skipped; `tests/` suites are skipped by `tests/PENDING`. `test/explore.test.ts` (headless Chrome) hung twice under load and did not complete; it is unrelated to this diff. A first whole-suite run showed 55 failures in DB and browser tests that timed out under load; the files that failed (`ai-text-metering`, `billing`, `agents-md-untouched`) pass when run again.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | The guard lists every `.ts` file under `tests/` with `readdirSync` (18 files, helpers included) and asserts each is in `tsc --listFilesOnly`. A mutation test writes three scratch configs that extend `tsconfig.json`: `*.test.ts` excluded (13 files missing), include narrowed to `tests/*/support.ts` (15 missing), include narrowed to `tests/f02-*/*.ts` (8 missing). It asserts the guard sees a gap in each. The real config reports none. | Yes |
| AC2 | No suite name in the file. A test asserts the glob finds files, test files and helpers. A new `tests/f03-*` suite is picked up (`tests/f03-generation` is already counted). | Yes |
| AC3 | `p6-f02-tsconfig-tests.md` already lists AC4 in its criteria (line 49, "AC4 - (coordinator) a test in `test/` fails if ..."); nothing left to edit. | Yes |

Residual risk: the guard now runs `tsc --listFilesOnly` four times in parallel (about 80 s under load, 3 s on an idle machine in the parent card).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| - | - | - | No Critical, High or Medium findings. | - |
| 1 | Low | ebook-app test/tsconfig-include.test.ts:30-34 | `suiteFiles()` only collects `*.ts`, so a `.tsx` file under `tests/` is never checked. The `tests/**/*.ts` include does not list `.tsx` files either, so the guard and the config have the same blind spot. | A `tests/f0x/view.test.tsx` with a type error passes `tsc`, and the guard stays green. No `.tsx` file exists under `tests/` today, and the card's ACs speak of `.ts` files, so this is not a defect against the card. |

Notes:
- At head (acd4720): `tsc --noEmit` exits 0; the guard passes 3/3. At the tests-first commit (2326652) the mutation test fails on the behaviour itself, not an import error.
- Four of the reviewer's own narrowings of `tsconfig.json` were each caught.
- AC2 met; AC3 not re-verified (test-only diff).
- Temp configs are removed on both paths; 0 leftovers.
- Parallel tsc is acceptable: at most 3 at once, with `incremental:false`. Full suite not run.
````


## Handoff log

- 2026-12-29 coordinator: seeded from `p6-f02-tsconfig-tests` round 1. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). guard lists tests/ by glob, checks every .ts file; three narrowed configs caught; AC3 already in the parent card
- 2026-12-30 implementer: round 1 PASS; the Low folded as a coordinator exception to rule 6: `suiteFiles()` now collects `.tsx` too (head after fold below). `tsconfig.json` is not in this card's modules, so its include (`tests/**/*.ts`) has the same `.tsx` blind spot; left for a later card.
- 2026-12-30 coordinator 2026-12-30: narrow merge suite under host load (`npx tsc --noEmit` plus `test/tsconfig-include.test.ts`, install `npm ci --offline`, AI keys emptied). Merged to ebook-app master `0b5dd1d`.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to done/. round 1 PASS; Low folded
- 2026-12-30 implementer: closed. Passed round 1 (Low folded); merged `0b5dd1d`, remote branch deleted, worktree removed. The include's `.tsx` blind spot in `tsconfig.json` is left for a later card.
