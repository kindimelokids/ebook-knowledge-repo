---
id: p0f-66-github-test-runners.m1-gathered
title: "GitHub test runner follow-ups: failed tests readable without a login, test counts, actions pinned"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/.github]
depends_on: [p0f-66-github-test-runners]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-30T18:01:13+0530
branch: card/p0f-66-github-test-runners.m1-gathered
created: 2026-12-30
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

## Review

## Handoff log

- 2026-12-30 implementer of `p0f-66-github-test-runners`: filed at the coordinator's request from round 1's findings 2, 3 and 4.
- 2026-12-30 coordinator: added AC4 (pin Node 24 to match the Mac) after the p0f-66 merge run showed v26.15.0.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: claimed.
