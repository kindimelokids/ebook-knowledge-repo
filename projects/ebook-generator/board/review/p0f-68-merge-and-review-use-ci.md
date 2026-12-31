---
id: p0f-68-merge-and-review-use-ci
title: "Merges and reviews use the GitHub test run instead of the Mac's full suite"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
severity: High
modules: [factory/INDEX.md, factory/standards/split-code-cards.md, factory/scripts/merge-card.sh, factory/scripts/release.sh, factory/scripts/tests/merge-card.sh, factory/standards/review-loop.md, factory/standards/definition-of-done.md, factory/agents/implementer.md, factory/agents/reviewer-code.md]
depends_on: [p0f-66-github-test-runners, p0f-67-faster-card-cycle]
milestone: side
repo: knowledge-repo
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T05:37:20+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-68-merge-and-review-use-ci — merges and reviews use the GitHub test run

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p0f-66-github-test-runners` added `.github/workflows/test.yml` to ebook-app. Every push to `card/**` and `master` now runs `tsc`, the full `npm test` and the build on GitHub's runners, in about 7 minutes. The owner asked for this because the full suite on the 12-core Mac took 1-2 hours under load and often failed for load reasons only. Shared memory ran out, Postgres timed out and Chrome hung.

The factory still tells implementers, reviewers and `merge-card.sh` to run the full suite on the Mac. Today coordinators narrow the merge suite by hand ("narrow merge suite under host load"). Make the GitHub run the standard full-suite evidence instead.

## Acceptance criteria

- [x] AC1 — `merge-card.sh` gains a CI gate, test first in `factory/scripts/tests/merge-card.sh`.
  - After the trial merge, and before the push, it pushes the trial merge commit to a throwaway branch, `ci-scratch/merge-<card-id>` (test.yml runs on `ci-scratch/**`; coordinator re-cut 2026-12-31). It waits for that commit's workflow run through the public API (`curl`, no token). It refuses to push master unless the run's conclusion is `success`. Afterwards it deletes the throwaway branch.
  - The local `--suite` stays as a fast pre-check, and it defaults to `npx tsc --noEmit`.
  - The run URL is printed and written to the card's handoff log line.
  - A test stubs the API: `success` merges; `failure`, `cancelled` or a timeout refuses with exit 5 and names the run URL.
- [x] AC2 — the wait is bounded, 30 minutes by default and set by `FACTORY_CI_TIMEOUT`.
  - The poll interval is 60 s or more.
  - If the API is unreachable, the script refuses; it never falls back to pushing untested.
- [x] AC3 — `definition-of-done.md`, `review-loop.md`, `implementer.md` and `reviewer-code.md` say:
  - the full-suite evidence for an app card is the GitHub run URL of its pushed branch head (green, or red only on failures the card shows are not its own);
  - reviewers read that run, and run locally only the card's own test files, `tsc` and their mutants;
  - nobody runs the full `npm test` on the Mac unless GitHub is down. Then say so on the card.
- [x] AC4 — the reading recipe in `ebook-app/.github/README-ci.md` is linked from `implementer.md` and `reviewer-code.md`, not copied.
- [x] AC5 — `bash factory/scripts/tests/merge-card.sh` and `any-tool.sh` pass. The Pre-flight lists every `.sh` file under `factory/scripts/tests/` by name, with its result.

- [x] AC6 — the unauthenticated GitHub API allows 60 calls an hour per IP, shared by every agent on the Mac. A reviewer already hit "API rate limit exceeded" on 2026-12-30. The CI gate and the documented recipe must stay within that budget: poll at most every 3 minutes, read `X-RateLimit-Remaining`, and on exhaustion wait until `X-RateLimit-Reset` instead of failing. A test stubs a 403 rate-limit answer and shows the wait.

## Files to load

- `factory/scripts/merge-card.sh`, `factory/scripts/tests/merge-card.sh`
- `factory/standards/definition-of-done.md`, `factory/standards/review-loop.md`
- `factory/agents/implementer.md`, `factory/agents/reviewer-code.md`
- `board/done/p0f-66-github-test-runners.md` (its Review section and handoff log)

## Out of scope

- Changing the workflow itself; that belongs to `p0f-66-github-test-runners.m1-gathered`.
- Any token, secret or `gh` install. The repo is public and the API is read without auth. Pushing uses the existing SSH remote.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-31: every script in `factory/scripts/tests/` run; each changed behaviour has a check that fails without it (two mutants below); refusals change nothing and name the way out; flags, exit codes and settings match the header, the DoD, `factory/INDEX.md` and split-code-cards.md rule 5. 3 items fixed on the way: tests/pre-review.sh phrase checks (`f426decd`), `FACTORY_CI_TIMEOUT` and the merge-card.sh row in `factory/INDEX.md`, rule 5's exit table (`3dad26b1`).

Every suite ran under /bin/bash 3.2. Commits: tests first `6398c53f`, gate and docs `90663492`, doc phrases `f426decd`, INDEX and rule 5 `3dad26b1`.

| AC | Evidence | Met |
|----|----------|-----|
| AC1 | `merge-card.sh` `ci_gate`: after the pre-check it pushes the merge commit to `ci-scratch/merge-<id>`. It reads `GET /repos/<o>/<r>/actions/workflows/test.yml/runs?head_sha=<merge>&per_page=1` with curl and no login, pushes main only when the conclusion is `success`, and deletes the branch afterwards. A leftover branch is deleted before the push. The default `--suite` is `npx tsc --noEmit`, and the `--suite`-needs-`--ci` refusal is gone from both scripts. `--result` holds the run URL, and `release.sh` writes it into the closure line and the handoff line. Tests in `tests/merge-card.sh`, p0f-68 block: success merges (branch pushed and gone, API asked about that very commit, URL printed and in `--result`); `failure`, `cancelled` and `timed_out` exit 5 and name the URL; `release.sh --merge` closure and handoff lines carry the URL. Mutant "accept any completed conclusion": 13 checks fail | yes |
| AC2 | `FACTORY_CI_TIMEOUT` minutes (default 30, a whole number of at least 1). Tests: a run that never ends gives exit 5 after 10 calls, 1800 s; `=9` gives 3 calls, 540 s; `=0` and `=abc` are refused with exit 1. `CI_POLL=180`. An unreachable API, or a 404, 3 times in a row gives exit 7 and nothing pushed; down twice then success merges | yes |
| AC3 | `definition-of-done.md` (Merging section; implementation gate), `review-loop.md` (Review depth), `implementer.md` (steps 4 and 7, Done), `reviewer-code.md` (Implementation card): the evidence is the run URL of the pushed head (green, or red only on failures the card shows are not its own); reviewers run only the card's tests, `tsc` and their mutants; the full `npm test` runs on the Mac only if GitHub is down, said on the card | yes |
| AC4 | `implementer.md` step 7 and `reviewer-code.md` link https://github.com/kindimelokids/ebook-app/blob/master/.github/README-ci.md; nothing is copied | yes |
| AC5 | At `3dad26b1`: merge-card.sh 365 ok, 0 failures (before the change: 183 ok, 182 failures, tests committed first in `6398c53f`); board-scripts.sh 957 ok, 0 failures (check 16, index drift, green); chain.sh 230 ok, 0 failures; any-tool.sh 158 ok. At `f426decd`: pre-review.sh 564 ok, 0 failures. At `90663492` (nothing they read changed after): dry-run.sh 0 unexpected steps; fold-scope.sh 34 ok, 0 failures; gate-records.sh ok (802 files agree); known-issues-rule.sh 24 ok; pending-rule.sh 35 ok; session-identity.sh 67 ok, 0 failures; worktree-base.sh 26 ok, 0 failures. `sandbox.sh` is sourced, never run. Mutants of merge-card.sh: "accept any completed conclusion" fails 13 checks; "ignore the rate limit" fails 5 | yes |
| AC6 | One call per 180 s, the first 180 s after the push. A 403 or 429 with `X-RateLimit-Remaining: 0` waits until `X-RateLimit-Reset` (at least 180 s), and so does a 200 that says remaining 0. That wait counts toward `FACTORY_CI_TIMEOUT`. Tests: a stubbed 403 is followed by a wait of 590-610 s, then a merge; a reset past the timeout gives exit 5 after 1 call; a 200 with remaining 0 waits about 400 s. Mutant "ignore the rate limit": 5 checks fail. The docs say to read the run page first and the API at most every 3 minutes | yes |

## Review

- Round 1: pending

## Handoff log

- 2026-12-30 coordinator: filed after p0f-66 merged and the merge-commit run (https://github.com/kindimelokids/ebook-app/actions/runs/52748864239) passed in 7 min 02 s. It depends on p0f-67 because both edit merge-card.sh and the same standards. The owner's direction: "set up GitHub test runners for the tests"; this card makes the factory use them.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926 (implementer): STOPPED before any code (implementer.md §Scope discipline). The ACs need an undeclared module, `factory/scripts/release.sh`. Nothing is committed and no tests are written. To re-cut:
  1. AC1, "the run URL is ... written to the card's handoff log line": on the `release.sh --merge` path only release.sh can write it. release.sh runs `require_clean_board` before the merge and `kr_begin_move` after it, and refuses a card file that changed between the two, so merge-card.sh cannot write to the card. release.sh must read the URL from `merge-card.sh --result` (for example a 4th field, `<commit> <main> merged <run-url>`) and put it in its handoff line and closure line.
  2. AC1, "--suite ... defaults to `npx tsc --noEmit`": release.sh's closure line says "`merge-card.sh` ran the full suite (`npm test`) on the merge result" when no `--suite` is given. With the new default that statement is false: the full suite now runs in CI on the merge commit. release.sh line 169 also refuses `--suite` without `--ci`, and merge-card.sh's NARROW rule does the same. Both conflict with "the local --suite stays as a fast pre-check", because the gate runs the full suite on the merge commit itself. Drop both refusals together.
  3. AC1, branch `ci/merge-<card-id>`: ebook-app's `.github/workflows/test.yml` runs on pushes to `master`, `card/**` and `ci-scratch/**` only, so a push to `ci/merge-<id>` starts no run and the gate would always time out. Changing the workflow is out of scope here. Either name the branch `ci-scratch/merge-<id>` (README-ci.md: those branches are never merged and are deleted after) or add `ci/**` in p0f-66-github-test-runners.m1-gathered first.
  4. Design notes for the next implementer: query `GET /repos/<o>/<r>/actions/workflows/test.yml/runs?head_sha=<merge-commit>&per_page=1`, which finds this commit's run of the test workflow only. Get `<o>/<r>` from the raw `remote.origin.url`. The tests can give a local origin a GitHub-looking raw URL with `url.<path>.insteadOf`, so no new FACTORY_ variable is needed. With no jq, grep the run's first `"status"`, `"conclusion"` and `https://github.com/.../actions/runs/<id>`. Count both the 180 s polls and any wait until `X-RateLimit-Reset` (after a 403 or 429 with remaining 0) against `FACTORY_CI_TIMEOUT`, using the fake-`sleep` total rather than the wall clock, so the tests stay instant. Delete the throwaway branch before each push and after each gate, with no force-push. A lost race means a new merge commit and a new gate run.
  Proposed modules: those above, plus `factory/scripts/release.sh`. Its release.sh tests already live in `tests/merge-card.sh`.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to todo/. stopped by scope discipline: the ACs need factory/scripts/release.sh, which the card does not declare; re-cut notes are in the handoff log
- coordinator 2026-12-31: re-cut per the implementer's stop. Added `factory/scripts/release.sh` to modules (findings 1-2: release.sh writes the run URL and its closure line). The throwaway branch is now `ci-scratch/merge-<card-id>`, so the existing workflow runs on it. Removing the `--suite`-needs-`--ci` refusal in both scripts is in scope.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926 (implementer): STOPPED a second time (implementer.md §Scope discipline), with the work done and committed but not reviewed. Commits on master: `6398c53f` (tests first; red, 183 ok and 182 failures), `90663492` (merge-card.sh gate, release.sh, the 4 docs), `f426decd` (keeps the doc phrases tests/pre-review.sh checks). The Pre-flight holds a draft AC table.
  1. Undeclared module needed: `factory/INDEX.md`. cleanup.sh:274-276 ("Every setting a script reads is documented in one place") requires every `FACTORY_*` a script reads to be listed there. AC2's `FACTORY_CI_TIMEOUT` is not listed, so `tests/board-scripts.sh` check "16 the shipped indexes have no drift" fails (950 ok, 1 failure) until one line is added beside `FACTORY_MERGE_RACES` (INDEX.md:107-108). The same file's merge-card.sh row (:88) still says `--suite` defaults to `npm test` and that `--tested` stands a narrower suite in for the full one.
  2. Recommended in the same re-cut: `factory/standards/split-code-cards.md`. Rule 5's exit table does not list exit 5 for a merge commit whose CI run failed or timed out, or exit 7 for an origin that refuses the `ci-scratch/` branch or an Actions API that does not answer.
  3. For the next session: add those lines; rerun `tests/board-scripts.sh`, `chain.sh`, `merge-card.sh` and `any-tool.sh`; tick the Pre-flight; release to review.
  4. Notes. `ebook-app/.github/README-ci.md` still says "poll every 2 minutes or more". `implementer.md` and `reviewer-code.md` now say 3 minutes. The README is in the app repo, so its line belongs to an app card (p0f-66-github-test-runners.m1-gathered owns the README). Findings 2-3 of `p0f-67-faster-card-cycle.m9-tested-and-refetch` concern the `--suite`-without-`--ci` path this card removed, so they are moot. Until this card is reviewed, every `release.sh --merge` from a checkout at `90663492` or later goes through the CI gate (about 7-10 min per merge).
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to todo/. stopped by scope discipline: the work is done and committed, but board-scripts.sh check 16 needs FACTORY_CI_TIMEOUT listed in factory/INDEX.md, which the card does not declare; re-cut notes are in the handoff log
- coordinator 2026-12-31: second re-cut per the implementer's stop — added `factory/INDEX.md` (FACTORY_CI_TIMEOUT line, merge-card.sh row) and `factory/standards/split-code-cards.md` (rule 5 exit table) to modules.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). CI gate on the merge commit; every factory/scripts/tests suite green under /bin/bash 3.2
