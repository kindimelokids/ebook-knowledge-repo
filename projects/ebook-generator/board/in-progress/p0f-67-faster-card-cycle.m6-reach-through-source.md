---
id: p0f-67-faster-card-cycle.m6-reach-through-source
title: "app_tests_reaching follows imports through app source files, so a test that reaches a module through another module is the card's"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/lib.sh, factory/scripts/tests/pre-review.sh]
depends_on: [p0f-67-faster-card-cycle]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-67-faster-card-cycle round 2, finding 4, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-31T04:27:10+0530
branch: 
---

# p0f-67-faster-card-cycle.m6-reach-through-source — app_tests_reaching follows imports through app source files, so a test that reaches a module through another module is the card's

## INDEX
1. [Finding](#finding)
2. [Goal](#goal)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Finding

Source: review of `p0f-67-faster-card-cycle` round 2, finding 4 (Medium), word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | factory/scripts/lib.sh:343-403 (`app_tests_reaching`) | Imports are followed only through files under `test/` and `tests/`. A test that reaches the module through another source file is not found. | For `src/modules/orders`, `test/library-download-local.test.ts` imports `src/app/composition.ts`, which imports `../modules/orders/index.ts`. It is not selected. The branch's CI run before review would catch it, hence Medium. |

## Goal

`app_tests_reaching` follows relative imports only through files under `test/` and `tests/`. Follow them through app source files too, so a test that imports `src/app/composition.ts`, which imports the module, is selected. Factory script card; reviewer `reviewer-code`.

## Acceptance criteria

- [ ] AC1 — On the real app at origin/master, `app_tests_reaching` for `src/modules/orders` selects
  `test/library-download-local.test.ts` (it imports `src/app/composition.ts`, which imports `../modules/orders/index.ts`);
  the card records the command and the before and after lists.
- [ ] AC2 — The reach follows relative imports through any non-test source file, however deep, with a sandbox self-test
  (test -> `src/x.ts` -> `src/mod/a.ts` is selected for `src/mod`; a test importing only an unrelated source file is not).
- [ ] AC3 — The cost is measured: the time of `app_tests_reaching` on the real app for three modules before and after, and
  the number of files selected; if a module now selects nearly every test, the card says so and what it chose.
- [ ] AC4 — Every file in `factory/scripts/tests/` exits 0 under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` §app_tests_reaching | the defect |
| `factory/scripts/tests/pre-review.sh` §p0f-67 AC1 (t) | the reach tests |

## Out of scope

- The tier rule (`p0f-67-faster-card-cycle.f1-money-words`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, at its round-2 split; owner-delegated 2026-12-30:
  recommended option): filed from the round 2 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: claimed.
