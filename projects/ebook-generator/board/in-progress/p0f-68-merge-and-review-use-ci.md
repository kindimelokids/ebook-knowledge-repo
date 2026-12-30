---
id: p0f-68-merge-and-review-use-ci
title: "Merges and reviews use the GitHub test run instead of the Mac's full suite"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: High
modules: [factory/scripts/merge-card.sh, factory/scripts/release.sh, factory/scripts/tests/merge-card.sh, factory/standards/review-loop.md, factory/standards/definition-of-done.md, factory/agents/implementer.md, factory/agents/reviewer-code.md]
depends_on: [p0f-66-github-test-runners, p0f-67-faster-card-cycle]
milestone: side
repo: knowledge-repo
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T04:21:32+0530
branch: 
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

- [ ] AC1 — `merge-card.sh` gains a CI gate, test first in `factory/scripts/tests/merge-card.sh`.
  - After the trial merge, and before the push, it pushes the trial merge commit to a throwaway branch, `ci-scratch/merge-<card-id>` (test.yml runs on `ci-scratch/**`; coordinator re-cut 2026-12-31). It waits for that commit's workflow run through the public API (`curl`, no token). It refuses to push master unless the run's conclusion is `success`. Afterwards it deletes the throwaway branch.
  - The local `--suite` stays as a fast pre-check, and it defaults to `npx tsc --noEmit`.
  - The run URL is printed and written to the card's handoff log line.
  - A test stubs the API: `success` merges; `failure`, `cancelled` or a timeout refuses with exit 5 and names the run URL.
- [ ] AC2 — the wait is bounded, 30 minutes by default and set by `FACTORY_CI_TIMEOUT`.
  - The poll interval is 60 s or more.
  - If the API is unreachable, the script refuses; it never falls back to pushing untested.
- [ ] AC3 — `definition-of-done.md`, `review-loop.md`, `implementer.md` and `reviewer-code.md` say:
  - the full-suite evidence for an app card is the GitHub run URL of its pushed branch head (green, or red only on failures the card shows are not its own);
  - reviewers read that run, and run locally only the card's own test files, `tsc` and their mutants;
  - nobody runs the full `npm test` on the Mac unless GitHub is down. Then say so on the card.
- [ ] AC4 — the reading recipe in `ebook-app/.github/README-ci.md` is linked from `implementer.md` and `reviewer-code.md`, not copied.
- [ ] AC5 — `bash factory/scripts/tests/merge-card.sh` and `any-tool.sh` pass. The Pre-flight lists every `.sh` file under `factory/scripts/tests/` by name, with its result.

- [ ] AC6 — the unauthenticated GitHub API allows 60 calls an hour per IP, shared by every agent on the Mac. A reviewer already hit "API rate limit exceeded" on 2026-12-30. The CI gate and the documented recipe must stay within that budget: poll at most every 3 minutes, read `X-RateLimit-Remaining`, and on exhaustion wait until `X-RateLimit-Reset` instead of failing. A test stubs a 403 rate-limit answer and shows the wait.

## Files to load

- `factory/scripts/merge-card.sh`, `factory/scripts/tests/merge-card.sh`
- `factory/standards/definition-of-done.md`, `factory/standards/review-loop.md`
- `factory/agents/implementer.md`, `factory/agents/reviewer-code.md`
- `board/done/p0f-66-github-test-runners.md` (its Review section and handoff log)

## Out of scope

- Changing the workflow itself; that belongs to `p0f-66-github-test-runners.m1-gathered`.
- Any token, secret or `gh` install. The repo is public and the API is read without auth. Pushing uses the existing SSH remote.

## Pre-flight

(implementer fills in)

## Review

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
