---
id: p0f-67-faster-card-cycle.m6-reach-through-source
title: "app_tests_reaching follows imports through app source files, so a test that reaches a module through another module is the card's"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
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
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-31, 0 items fixed.

Commits (knowledge-repo master): `a87ee9ce` failing self-tests first, `92905da0` the fix (`factory/scripts/lib.sh`
`app_tests_reaching`: the module's own files seed the import graph, and relative-import edges are read from every
code file at the rev, not only from test/ and tests/; the output stays the runnable tests under test/ and tests/).

| AC | Evidence | Met |
|---|---|---|
| AC1 | Command, on the app at origin/master `1f02336`: `bash -c 'source factory/scripts/lib.sh; app_tests_reaching ../ebook-app 1f02336 src/modules/orders'`. Before (lib.sh at `a87ee9ce`), 15: test/agents-md-untouched, conditionals, order-form-app, orders-draft, orders-form-complete, orders-form, orders-local-make, orders-not-offered-yet, orders-topic-refusal, rendered-words, server-helper, start-up-database-app, startup-refusal, tsx-modules, worker-entry (all `test/*.test.ts`). After, 24: those 15 plus test/instrumentation, **test/library-download-local**, test/start-up-database, test/worker-render, tests/f03-generation/startup, tests/f08-download/{address,invariants,link,who}. None dropped. | yes |
| AC2 | `factory/scripts/tests/pre-review.sh`, checks `m6 AC2 ...`: test -> src/x.ts -> src/mod/a.ts selected for src/mod; test -> src/deep (index.ts) -> src/deep/inner/z.ts -> `../../x` -> src/mod/a.ts selected for src/mod and for the file module src/mod/a.ts; a test importing only src/plain.ts (-> src/other) not selected for src/mod but selected for src/other; no source file listed; `m6 AC1` --tests runs the deep one. Red at `a87ee9ce`: 5 FAIL (the 2 negative checks pass on both), green at `92905da0`. | yes |
| AC3 | `app_tests_reaching` on the app at `1f02336` (87 runnable tests under test/ and tests/), two runs each, same both times, under a load of ~18-30: orders 15 files 0.32 s -> 24 files 0.40 s; content-policy 12 files 0.22 s -> 25 files 0.30 s; db 45 files 0.23 s -> 65 files 0.31 s. db now selects 65 of 87 (75%): nearly every test, because almost every module and the app's composition reach the database at runtime (e.g. test/ai-text.test.ts -> ai-text -> metering -> db). Chosen: keep it. Those tests do load db, so a db change can break them; cutting the reach at a composition root or at type-only imports would miss real ones. The cost is ~0.1 s per call, and a db card runs 65 files instead of the full 87 plus CI. | yes |
| AC4 | Every file in `factory/scripts/tests/` under /bin/bash 3.2.57 at `92905da0`, each exit 0: pre-review 571 ok / 0 failures; any-tool 158 ok; board-scripts 951 ok / 0; chain 230 ok / 0; dry-run 0 unexpected steps; fold-scope 34 ok / 0; gate-records exit 0; known-issues-rule 24 ok; merge-card 281 ok / 0; pending-rule 35 ok; sandbox exit 0; session-identity 67 ok / 0; worktree-base 26 ok / 0. | yes |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, at its round-2 split; owner-delegated 2026-12-30:
  recommended option): filed from the round 2 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: AC1-AC4 met (Pre-flight). Outside the card's modules, not edited: the header
  of `factory/scripts/pre-review.sh` (check (t), lines 32-34) still lists the reach as "by its path ...; through helpers and
  support.ts; or through the running app": it now also goes through app source files (Low, for the reviewer to file).
  claim.sh's WARN of tests outside a card's modules reads the same function, so it now names more tests. Released to review/.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). 
