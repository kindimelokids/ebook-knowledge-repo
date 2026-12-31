---
id: p0f-67-faster-card-cycle.m6-reach-through-source
title: "app_tests_reaching follows imports through app source files, so a test that reaches a module through another module is the card's"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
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

Commits (knowledge-repo master): `3aed8b87` failing self-tests first, `747f72fe` the fix (`factory/scripts/lib.sh`
`app_tests_reaching`: the module's own files seed the import graph, and relative-import edges are read from every
code file at the rev, not only from test/ and tests/; the output stays the runnable tests under test/ and tests/).

| AC | Evidence | Met |
|---|---|---|
| AC1 | Command, on the app at origin/master `1f02336`: `bash -c 'source factory/scripts/lib.sh; app_tests_reaching ../ebook-app 1f02336 src/modules/orders'`. Before (lib.sh at `3aed8b87`), 15: test/agents-md-untouched, conditionals, order-form-app, orders-draft, orders-form-complete, orders-form, orders-local-make, orders-not-offered-yet, orders-topic-refusal, rendered-words, server-helper, start-up-database-app, startup-refusal, tsx-modules, worker-entry (all `test/*.test.ts`). After, 24: those 15 plus test/instrumentation, **test/library-download-local**, test/start-up-database, test/worker-render, tests/f03-generation/startup, tests/f08-download/{address,invariants,link,who}. None dropped. | yes |
| AC2 | `factory/scripts/tests/pre-review.sh`, checks `m6 AC2 ...`: test -> src/x.ts -> src/mod/a.ts selected for src/mod; test -> src/deep (index.ts) -> src/deep/inner/z.ts -> `../../x` -> src/mod/a.ts selected for src/mod and for the file module src/mod/a.ts; a test importing only src/plain.ts (-> src/other) not selected for src/mod but selected for src/other; no source file listed; `m6 AC1` --tests runs the deep one. Red at `3aed8b87`: 5 FAIL (the 2 negative checks pass on both), green at `747f72fe`. | yes |
| AC3 | `app_tests_reaching` on the app at `1f02336` (87 runnable tests under test/ and tests/), two runs each, same both times, under a load of ~18-30: orders 15 files 0.32 s -> 24 files 0.40 s; content-policy 12 files 0.22 s -> 25 files 0.30 s; db 45 files 0.23 s -> 65 files 0.31 s. db now selects 65 of 87 (75%): nearly every test, because almost every module and the app's composition reach the database at runtime (e.g. test/ai-text.test.ts -> ai-text -> metering -> db). Chosen: keep it. Those tests do load db, so a db change can break them; cutting the reach at a composition root or at type-only imports would miss real ones. The cost is ~0.1 s per call, and a db card runs 65 files instead of the full 87 plus CI. | yes |
| AC4 | Every file in `factory/scripts/tests/` under /bin/bash 3.2.57 at `747f72fe`, each exit 0: pre-review 571 ok / 0 failures; any-tool 158 ok; board-scripts 951 ok / 0; chain 230 ok / 0; dry-run 0 unexpected steps; fold-scope 34 ok / 0; gate-records exit 0; known-issues-rule 24 ok; merge-card 281 ok / 0; pending-rule 35 ok; sandbox exit 0; session-identity 67 ok / 0; worktree-base 26 ok / 0. | yes |

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/pre-review.sh:32-34 | The header of check (t) still says the reach goes "by its path ...; through helpers and support.ts; or through the running app". It now also goes through any app source file. | A reader of the header will not know that a test importing src/app/composition.ts is selected for src/modules/orders. This is outside the card's modules, as you said, so Low. |
| 2 | Low | factory/agents/reviewer-code.md:108 and factory/agents/implementer.md:44 | Both describe the reach as "through helpers or the running app". That is stale in the same way as finding 1. | An implementer or reviewer reads that a db card's tests are only those reached through helpers or the app. The tests reached through source files are not named. Both files are outside the card's modules. |
| 3 | Low | factory/scripts/claim.sh:48-58 | The WARN "test file(s) ... reach a module it declares and lie outside its modules" now counts tests reached only through source files. For db that is about 65 files. The WARN is capped at 15 names, never blocks a claim, and exits 0. | The warning gets noisier on widely imported modules, and "may need changing" carries less meaning. This is a nuisance, not a wrong result. |
| 4 | Low | factory/scripts/lib.sh:379-382 | The import regex reads one line at a time. An `import(` whose string literal sits on the next line is missed. So is `import(/* c */ 'x')` with a comment before the string. | `export const m = import(\n './mod/a.ts'\n)` is not followed, so a test that reaches the module only that way is not selected. In the real app at 1f02336, `src/instrumentation.ts` has the comment form only for node:*, pg and embedded-postgres, which are not relative. Its relative dynamic imports sit on one line and are matched. This already applied to test files. It is not a regression, and the CI run before review would catch it. |

Notes:
- Traversal correct on a throwaway app: multi-hop, index.ts, extensionless, .js->.ts, re-exports, import(), require, multi-line import, import type, cycles terminate, ../.. paths clamped; unrelated tests not selected; source files never listed.
- Independent Python resolver on the real app at 1f02336 matches for db (65) and content-policy (25); orders 18 vs 24, the extra 6 from the pre-existing .tsx running-app rule. library-download-local selected (AC1).
- Mutants: test-files-only, one hop, source files listed - all caught; old lib.sh selects nothing on the fixtures.
- Cost 0.35-0.44 s per module. db at 75% acceptable (real reverse closure; recorded under AC3).
- tests/pre-review.sh at f02f6072: 0 failures.
````

- Round 2: not needed (round 1 PASS).
- Folded under a coordinator exception to rule 6 (2026-12-31), tests first (`0a7e4320`), then the script (`63b9aa22`): **L4**,
  `app_tests_reaching` now reads each line of a code file that names from, import or require and the 4 lines after it
  (`git grep -z -A4`), joins them per file, and matches the import over the joined text. A call split across lines is one
  match, and a `/* comment */` (one or more, over lines too) may stand before the path. New fixtures in `tests/pre-review.sh`:
  `src/dyn.ts` (`import(` with its path on the next line) and `src/dyn-comment.ts` (`import(/* the module */ './mod/a.ts')`),
  each reached by a test that is selected for `src/mod` (checks `m6 L4 ...`). Red before the script change, on a scratch copy of
  the same fixture: the lib.sh of `747f72fe` selected neither test; after, both are selected. On the real app at `1f02336`
  the output is byte-identical to `747f72fe`'s for each of the 22 modules (the 20 under src/modules, src/app and src/worker). Cost
  (orders / content-policy / db): 0.48 / 0.42 / 0.42 s before, 0.60 / 0.50 / 0.55 s after, at a load of ~28. Self-tests
  after: `tests/pre-review.sh` at `63b9aa22`, 573 ok, 0 failures, exit 0 (/bin/bash 3.2.57).
- L1-L3 filed verbatim as one follow-up card: `board/todo/p0f-67-faster-card-cycle.m13-reach-docs-and-warn.md`.
- Closure: Passed (round 1 `VERDICT: PASS`, 4 Lows), 2026-12-31. L4 folded (coordinator exception to rule 6); L1-L3 in
  follow-up `p0f-67-faster-card-cycle.m13-reach-docs-and-warn`. Factory script card, knowledge-repo: no app merge.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, at its round-2 split; owner-delegated 2026-12-30:
  recommended option): filed from the round 2 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: AC1-AC4 met (Pre-flight). Outside the card's modules, not edited: the header
  of `factory/scripts/pre-review.sh` (check (t), lines 32-34) still lists the reach as "by its path ...; through helpers and
  support.ts; or through the running app": it now also goes through app source files (Low, for the reviewer to file).
  claim.sh's WARN of tests outside a card's modules reads the same function, so it now names more tests. Released to review/.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: round 1 PASS recorded; L4 folded tests first (`0a7e4320`, `63b9aa22`);
  L1-L3 filed as `p0f-67-faster-card-cycle.m13-reach-docs-and-warn`; closing to done/.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: released to done/. round 1 PASS; L4 folded; 1 follow-up
