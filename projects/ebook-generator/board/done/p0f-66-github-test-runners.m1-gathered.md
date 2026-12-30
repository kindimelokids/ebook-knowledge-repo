---
id: p0f-66-github-test-runners.m1-gathered
title: "GitHub test runner follow-ups: failed tests readable without a login, test counts, actions pinned"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/.github]
depends_on: [p0f-66-github-test-runners]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-30T18:01:13+0530
branch: card/p0f-66-github-test-runners.m1-gathered
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p0f-66-github-test-runners.m1-gathered — GitHub test runner follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p0f-66-github-test-runners` round 1 (PASS; the verdict is on its `## Review`): findings 2, 3 and 4, each row word for word. Findings 1, 5 and 6, and the README part of 2 and 3, were folded on that card by coordinator exception to rule 6 (2026-12-30) and are not here.

## Acceptance criteria

- [ ] AC1 — Round 1 finding 2 (Medium), word for word, below. Done when a failed test is readable without a login: for example a `node --test` reporter step that emits `::error` annotations with the test name and its first error, or a step summary the public API can read. A run with a deliberately failing test (on a scratch branch, never merged) shows the test's name and first error through `GET /check-runs/<job-id>/annotations` unauthenticated, and `.github/README-ci.md` says so.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | .github/README-ci.md:20-21 | Step 3 tells agents the annotations endpoint gives "the error lines GitHub kept". `node --test` with the default reporter writes no `::error::` annotations, so a failed Test step should leave only GitHub's generic exit-code annotation. I could not confirm this: the only run is green, with 0 annotations. | A card's Test step goes red on Linux. An agent following README-ci cannot tell which test failed or what its first error was, which is what AC5 asks for. The job logs return 403 to unauthenticated calls ("Must have admin rights"), so the owner's browser is the only way. The README says logs need a login (line 24) but suggests step 3 is enough. |

- [ ] AC2 — Round 1 finding 3 (Medium), word for word, below. Done when every run prints the test, skip and pass counts as an annotation or notice, readable unauthenticated through the annotations endpoint, and README-ci names it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | test/book-schema-copy.test.ts:10 (and the card's AC3/AC5 rows) | The card and README-ci do not say what a green CI run leaves out. On the runner there is no `../knowledge-repo`, so the schema-copy check skips. The real-Typst tests skip, as AC3 intends. All three `tests/` suites are in `tests/PENDING`, so 0 of 13 `tests/**` files run. No test or skip count is recorded, and the logs that would show one need a login. | The card's goal is to make a CI run link a card's evidence. A card that changes `src/modules/book-model/book-schema.json` without updating the knowledge-repo original gets a green run, because the check that catches the drift never ran. |

- [ ] AC3 — Round 1 finding 4 (Low), word for word, below. Done when `actions/checkout` and `actions/setup-node` are pinned to full commit SHAs, with the version tag in a comment, and a run is green.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | .github/workflows/test.yml:40,46 | `actions/checkout@v5` and `actions/setup-node@v5` are pinned to major tags, not commit SHAs. | I found no concrete exploit. Both are GitHub's own actions, the token is `contents: read`, and no secrets exist. A compromised or retagged v5 could still run code in CI. |

## Files to load

- `ebook-app/.github/workflows/test.yml`, `ebook-app/.github/README-ci.md`
- `ebook-app/package.json` (`scripts.test`)
- `factory/standards/definition-of-done.md`, `factory/agents/implementer.md`

- [ ] AC4 — coordinator 2026-12-30 (owner-delegated: recommended option). The first runs used Node v26.15.0 on GitHub while the Mac has v24.14.0, because `node-version-file: package.json` resolves `>=24` to the newest. Done when the workflow pins Node to the same major as the Mac (24), the `Node version` notice shows v24.x, and a run is green.

## Out of scope

- Running the schema-copy check on CI by checking out the knowledge repo (a separate card if wanted).
- Real Typst or fonts on the runner. Any repository secret.

## Pre-flight

- [x] Checked against factory/agents/reviewer-code.md (implementation checklist), 2026-12-30, 0 items fixed. Not applicable: no src/ change, so no tests/PENDING line and no regression test beyond `.github/ci-report.test.mjs`; no new dependency.

Branch head `4a1a75a9e884142112e9ee7f476dc31f4c1f0235` (card/p0f-66-github-test-runners.m1-gathered). Full-suite evidence: green run https://github.com/kindimelokids/ebook-app/actions/runs/52750713006 (tsc, report-script test, npm test, build all success). Recommended options taken, owner-delegated 2026-12-30.

| AC | Evidence | Met |
|---|---|---|
| AC1 | New `.github/ci-report.mjs` (tests first: `.github/ci-report.test.mjs`, committed failing, then passing) runs in an `if: always()` step after Test and emits one `::error` per failed test. Scratch branch `ci-scratch/p0f-66-m1-red` (added `ci-scratch/**` to the push triggers) held a deliberately failing test; run 52750723420, job 163266706604 failed at Test. Unauthenticated `GET /check-runs/163266706604/annotations` returned `Failed test: ci scratch deliberately failing test` with `AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:`. The scratch branch was never merged and is deleted from origin (`git ls-remote` shows none). README-ci says so. | yes |
| AC2 | Every run emits notice `Test counts`. Green run, job 163266673122: `tests 937, pass 833, fail 0, skipped 104; PENDING: tests/f02-quote/ tests/f02-pay/ tests/f03-generation/ tests/f08-download/ tests/f09-refund/`. README-ci names it. | yes |
| AC3 | `actions/checkout@93cb6efe18208431cddfb8368fd83d5badbf9bfd # v5.0.1` and `actions/setup-node@a0853c24544627f65ddf259abe73b1d18a591444 # v5.0.0`; SHAs from unauthenticated `GET /repos/<action>/commits/<tag>`. Run 52750713006 green. | yes |
| AC4 | `node-version: 24`; the `Node version` notice shows v24.24.0; run green. | yes |

pre-review.sh output: PASS (a) to (e); `OK pre-review ...: all checks passed`.

Residual risks: the unauthenticated API allows 60 calls an hour per IP, shared by all agents on one network; polling hit the limit once (about 25 minutes lost). GitHub shows at most 10 error annotations per step. A stack trace still needs the log.

## Review

- Round 1:

````
VERDICT: PASS

There are no Critical or High findings. AC1 to AC4 are met, and both runs back them up.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | .github/ci-report.test.mjs:19-34 | The red fixture is written by hand and has one failure at top level. Nothing tests several failures, failures in nested `describe` blocks, a failing `before` hook, cancelled tests, or the `,`/`%` escaping in titles. These all work today. I checked them by feeding real Node 24 spec output to the script. | Suppose a later edit stops after the first `✖` in the failing-tests section, or breaks escaping for names containing `,`. All 3 tests still pass. A red CI run then shows only the first failed test, or a broken title. |
| 2 | Low | .github/ci-report.mjs:17 | The `Test counts` notice leaves out `cancelled` and `todo`. | A suite whose `before` hook throws gives the log `fail 4, cancelled 1`, but 5 `Failed test` errors. The notice says `fail 4`, so an agent cannot reconcile it with the error annotations. |
| 3 | Low | .github/ci-report.mjs:30 | The script drops the `test at <file>:<line>:<col>` line that comes just before each failed test in the summary. The annotation has the name only, with no `file=`/`line=` and no suite path. | Two tests with the same name in different files fail. The annotations cannot say which file each one came from without the log, which needs a login. |

Notes:
- `node --test .github/ci-report.test.mjs` 3/3 on Node v24.14.0; tests first (82498eb fails with ERR_MODULE_NOT_FOUND).
- Parser checked against real Node 24 spec output (nested describes, subtests, thrown string, failing hook, `:` and `,` in names): one correctly escaped error per failure. TAP output or a missing summary gives an explicit error, never a silent pass.
- Red scratch run 52750723420: Test failed, Annotate succeeded, Build skipped; annotations readable without a login. Green run 52750713006: tests 937, pass 833, fail 0, skipped 104; Node v24.24.0. No `ci-scratch/*` branch left on origin.
- Security: `permissions: contents: read` unchanged, no `secrets.` read, the key and .env checks intact; messages escaped so a test name cannot inject a workflow command. Pins confirmed: checkout v5.0.1 = 93cb6efe…, setup-node v5.0.0 = a0853c24….
````

Coordinator exception to rule 6 (2026-12-30): Medium 1 and Lows 2 and 3 live only in `.github/`, so they were folded here, tests first (commit "tests for real Node 24 output..."). M1: `.github/ci-report.fixture.txt` holds real Node v24.14.0 output (3 failures, nested describe, failing before hook with a cancelled test, todo, a name with `,` and `%`); `ci-report.test.mjs` asserts each annotation and the escaping. L2: the notice now reads `tests, pass, fail, cancelled, skipped, todo`. L3: each error carries `file=` and `line=` from its `test at` line. One slip caught by CI: the fixture was first named `*.log`, which `.gitignore` hides, so run 52756579380 failed at the report-script test; renamed to `.txt`. Final run https://github.com/kindimelokids/ebook-app/actions/runs/52757481778 shows Success (branch head 93e80bdd9f444e133e9b2ae5b2c67376f9dfb7fc).

VERDICT: PASS (closure marker)

## Handoff log

- 2026-12-30 implementer of `p0f-66-github-test-runners`: filed at the coordinator's request from round 1's findings 2, 3 and 4.
- 2026-12-30 coordinator: added AC4 (pin Node 24 to match the Mac) after the p0f-66 merge run showed v26.15.0.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 1). ready for review; CI run 52750713006 green
- 2026-12-30 coordinator: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52757481778
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: released to done/. round 1 PASS; M1 L2 L3 folded
