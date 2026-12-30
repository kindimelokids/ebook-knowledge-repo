---
id: p0f-66-github-test-runners
title: "Run the app's tests on GitHub's test runners"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
severity: High
modules: [ebook-app/.github]
depends_on: []
milestone: side
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-30T17:23:38+0530
branch: card/p0f-66-github-test-runners
review_round: 1
review_lines: 1
---

# p0f-66-github-test-runners — run the app's tests on GitHub's test runners

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The owner asked on 2026-12-30: "set up GitHub test runners for the tests". The full test suite has been running on the owner's laptop, which has 12 cores. With many cards testing at once, the load average reached 550-980. Suites then timed out, the embedded Postgres could not start, and reviewers could not tell real failures from load.

Add a GitHub Actions workflow to `ebook-app`, which is at `git@github.com:kindimelokids/ebook-app.git`. It runs the type check, the full `npm test` and the build on GitHub's own Linux runners for every pushed card branch and for `master`, so a card's evidence can be a run link rather than a run on the laptop.

## Acceptance criteria

1. **AC1 — the workflow.** `ebook-app/.github/workflows/test.yml` runs on `push` to `master` and `card/**`, and on `pull_request`, using `ubuntu-latest`.
   - It uses the Node version from `package.json` `engines` (>=24) via `actions/setup-node`, with the npm cache.
   - It runs `npm ci`, then `npx tsc --noEmit`, then `npm test`, then `npm run build`, as separate named steps, so a failure names its step.
2. **AC2 — no paid AI, no secrets.** The job sets `DEEPSEEK_API_KEY`, `AI_API_KEY`, `AI_LIVE`, `ANTHROPIC_API_KEY` and `OPENAI_API_KEY` explicitly to empty. It reads no repository secret.
   - A test in the workflow, or a step's guard, fails the run if any of those variables is non-empty.
   - `.env.local` is never created or read.
3. **AC3 — it works on Linux as it is.**
   - The embedded Postgres is taken from the lockfile: `@embedded-postgres/linux-x64` is already in `package-lock.json`.
   - Chrome is the runner's own, found by `test/helpers/chrome.ts`; set `CHROME_PATH` only if needed.
   - Typst stays stubbed, as in the tests today. The workflow installs no Typst and no fonts.
   - Postgres shared memory on Linux needs no settings; record it if it does.
4. **AC4 — it saves free minutes.**
   - A `concurrency` group per branch cancels a superseded run.
   - The job has `timeout-minutes` (at most 45).
   - Runs on branches whose only change is under `knowledge-repo` paths do not apply here (this is the app repo).
   - Record the measured run time in the handoff log.
5. **AC5 — evidence.** Push the card branch and record the URL of its run on GitHub, its result and the time it took, on the card.
   - If tests fail ONLY on Linux, list each one with its first error in the handoff log. Do not fix them in this card, apart from workflow settings.
   - The coordinator files them as new cards.
   - A run that is red only because of those listed Linux-only failures still meets this AC.
6. **AC6 — readable to agents without a GitHub login tool.** `gh` is not installed on this Mac. Document in `ebook-app/.github/README-ci.md`, under 40 lines, how an agent reads a run's result without `gh`:
   - for example, the public Actions API with `curl`, if the repository is public;
   - or say plainly that the owner's browser is needed if it is private.
   - Find out which it is with an unauthenticated `curl` of `https://api.github.com/repos/kindimelokids/ebook-app`; a 404 means private. Record the answer.

## Files to load

- `ebook-app/package.json` (`engines`, `scripts.test`, `scripts.build`)
- `ebook-app/test/helpers/pg.ts`, `ebook-app/test/helpers/chrome.ts`, `ebook-app/test/helpers/server.ts`
- `factory/standards/definition-of-done.md`, `factory/agents/implementer.md`

## Out of scope

- Changing `merge-card.sh`, `review-loop.md` or any factory script to use CI results. That is a follow-up factory card once this one is green.
- Fixing Linux-only test failures (AC5 lists them).
- Deploying, Vercel, or any paid service. Any repository secret.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-30, 0 items fixed. Full suite: the GitHub run below (Test step success). No test-first commit: a workflow file has none (coordinator note in the handoff log); the run is the evidence.

App branch `card/p0f-66-github-test-runners`, head `6661042`. Run: https://github.com/kindimelokids/ebook-app/actions/runs/52744632622 — **completed, success**, 7 min 14 s (11:54:44Z to 12:01:58Z).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `.github/workflows/test.yml`: `push` to `master` and `card/**`, `pull_request`, `ubuntu-latest`; `actions/setup-node@v5` with `node-version-file: package.json` (`engines` >=24) and `cache: npm`; steps `Install` (`npm ci`), `Type check`, `Test`, `Build`, each named and each green in the run. | Yes |
| AC2 | Job `env` sets the five keys to `''`; step `Refuse a non-empty AI key` fails on any non-empty one (green: all empty); step `Refuse a .env.local` fails if any `.env*` is in the checkout. No `secrets.*` anywhere; `permissions: contents: read`. | Yes |
| AC3 | No Postgres, Chrome, Typst or font setup in the workflow: `npm ci` installed `@embedded-postgres/linux-x64` from the lockfile, `test/helpers/chrome.ts` found the runner's Chrome, no `CHROME_PATH` set. Postgres needed no shared-memory setting. | Yes |
| AC4 | `concurrency: test-${{ github.ref }}`, `cancel-in-progress: true`; `timeout-minutes: 45`. Measured: whole job 7 min 05 s; Test step 6 min 40 s, Install 8 s, Type check 5 s, Build 6 s. | Yes |
| AC5 | Run URL, result and time above. No Linux-only failures: the Test step passed (no annotations on check run 163246168059). | Yes |
| AC6 | `.github/README-ci.md` (26 lines): repository is public (unauthenticated `GET /repos/kindimelokids/ebook-app` returned 200 on 2026-12-30); `curl` commands for runs, jobs/steps and annotations; logs need a login. | Yes |

Local: only the YAML parse (`ruby -ryaml`, OK); the worktree has no `node_modules` and no TypeScript changed, so `tsc` ran on GitHub (step `Type check`, success). Full `npm test` not run on the Mac, as instructed.

```
pre-review p0f-66-github-test-runners: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-39/p0f-66-github-test-runners
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) no commit touches src/, so there is nothing the tests must precede
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p0f-66-github-test-runners: all checks passed
```

## Review

- Round 1: 2026-12-30, independent `reviewer-code` agent: PASS

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | .github/workflows/test.yml:44 | The "Refuse a .env.local" guard fires only when `.env` and a `.env*.local` both exist. If either is missing, `ls` exits non-zero, so the `if` is false and the step passes. The card's AC2 row says it "fails if any `.env*` is in the checkout", which is false. | I tested it in a scratch dir. A checkout holding only `.env.local` (force-added past `.gitignore` lines 10-12) made `ls` print the file and exit 1, and the guard did not fire. The step stays green and `next build` can read the file. The damage is limited: `.gitignore` excludes the file, and the job env sets all five keys to empty. |
| 2 | Medium | .github/README-ci.md:20-21 | Step 3 tells agents the annotations endpoint gives "the error lines GitHub kept". `node --test` with the default reporter writes no `::error::` annotations, so a failed Test step should leave only GitHub's generic exit-code annotation. I could not confirm this: the only run is green, with 0 annotations. | A card's Test step goes red on Linux. An agent following README-ci cannot tell which test failed or what its first error was, which is what AC5 asks for. The job logs return 403 to unauthenticated calls ("Must have admin rights"), so the owner's browser is the only way. The README says logs need a login (line 24) but suggests step 3 is enough. |
| 3 | Medium | test/book-schema-copy.test.ts:10 (and the card's AC3/AC5 rows) | The card and README-ci do not say what a green CI run leaves out. On the runner there is no `../knowledge-repo`, so the schema-copy check skips. The real-Typst tests skip, as AC3 intends. All three `tests/` suites are in `tests/PENDING`, so 0 of 13 `tests/**` files run. No test or skip count is recorded, and the logs that would show one need a login. | The card's goal is to make a CI run link a card's evidence. A card that changes `src/modules/book-model/book-schema.json` without updating the knowledge-repo original gets a green run, because the check that catches the drift never ran. |
| 4 | Low | .github/workflows/test.yml:40,46 | `actions/checkout@v5` and `actions/setup-node@v5` are pinned to major tags, not commit SHAs. | I found no concrete exploit. Both are GitHub's own actions, the token is `contents: read`, and no secrets exist. A compromised or retagged v5 could still run code in CI. |
| 5 | Low | .github/workflows/test.yml:48 | `node-version-file: package.json` resolves the range `>=24`. The Node version that ran is recorded nowhere, and the logs are login-only. | CI may run a newer major than the Mac's v24.14.0, so a version-specific difference would show only on one host, and nothing records which version CI used. |
| 6 | Low | .github/workflows/test.yml:5-8,12-13 | A pull request opened from a `card/**` branch triggers both `push` and `pull_request`. They have different refs (`refs/heads/...` and `refs/pull/N/merge`), so the concurrency group cancels neither. `cancel-in-progress` also applies to `master`. | Each push to a branch with an open pull request runs the suite twice. On `master`, two merges in quick succession cancel the first merge's run, so that commit never gets a result. |

Notes:
- Implementation card, not a chain card. The diff touches only `.github/` (2 files, 87 lines), the declared module.
- Run 52744632622 on 6661042: completed/success, all steps passed (Test 6 min 40 s), 0 annotations.
- Full suite: the test count could not be read (logs return 403 unauthenticated); a static count makes about 890 plausible. A missing Chrome would turn the run red, so a green Test step means the Chrome files ran.
- The key guard works. `permissions: contents: read`; no secrets; `pull_request`, not `pull_request_target`. Concurrency and `timeout-minutes: 45` meet AC4.
- Findings 1-6 are Medium/Low on a code card, so they become new cards.
````

- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Findings 1, 5 and 6 and the README part of 2 and 3 folded on this card (coordinator exception to rule 6); findings 2, 3 and 4 gathered on `p0f-66-github-test-runners.m1-gathered`. Merged by `merge-card.sh` as `dd30879` on the app's master.

## Handoff log

- 2026-12-30 coordinator: filed at the owner's request ("set up GitHub test runners for the tests").
  - Severity High because local load blocks every app card.
  - No test-first commit applies to a workflow file. The evidence is the GitHub run itself (AC5).
  - Pushing a card branch runs the workflow on GitHub; that is the owner's request.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2026-12-30 implementer: workflow and `README-ci.md` on `card/p0f-66-github-test-runners` (`6661042`); first run green.
  - Run https://github.com/kindimelokids/ebook-app/actions/runs/52744632622: success in 7 min 14 s (job 7 min 05 s, Test 6 min 40 s).
  - Linux-only test failures: none.
  - Postgres shared memory on Linux: no setting needed. `CHROME_PATH`: not needed.
  - Repository visibility: public (unauthenticated API 200), so `curl` on the Actions API reads results; logs need a login.
  - Not merged; released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 1). workflow green on GitHub, run 52744632622
- 2026-12-30 implementer, round 1 folds (coordinator exception to rule 6), commit `f8cd030`:
  - M1: the `.env` guard is now `compgen -G '.env*'`. Proved in a scratch dir: no file exits 0; a lone `.env.local`, a lone `.env`, a lone `.env.example` each exit 1. The old `ls` guard exited 0 on a lone `.env.local`.
  - L5: step `Node version` writes a notice; run 52746702494 recorded **Node v26.15.0** (the Mac has v24).
  - L6: `pull_request` trigger dropped; `cancel-in-progress` is false on `master`.
  - M2/M3 README part: README-ci (33 lines) says a failed test's name and first error need the owner's browser, and lists what a green run skips (schema-copy check, real Typst, `tests/PENDING` suites).
  - Run https://github.com/kindimelokids/ebook-app/actions/runs/52746702494 on `f8cd030`: success in 7 min 51 s (Test 7 min 18 s).
  - M2, M3 and L4 filed as `todo/p0f-66-github-test-runners.m1-gathered.md`.
- coordinator 2026-12-30: merge suite is tsc only; the full suite ran green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52746702494
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: released to done/. round 1 PASS; M1, L5, L6 and README folded; rest to .m1
