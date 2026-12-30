---
id: bug-worktree-stale-base
title: "worktree.sh create branches from the main app checkout's local HEAD, which goes stale"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
modules: [factory/scripts/worktree.sh, factory/scripts/tests/board-scripts.sh, factory/scripts/tests/worktree-base.sh]
depends_on: []
milestone: side
repo: knowledge-repo
severity: Medium
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T18:47:19+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
---

# bug-worktree-stale-base

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)

## Goal
`worktree.sh` line 36 takes `base` from `symbolic-ref HEAD` of `../ebook-app` (local `master`). Nobody pulls that checkout, so on 2026-12-30 three cards (f09-01.m1, f03-03.m2, f03-02.m2) were cut from `c969741`, up to 86 commits behind origin, and had to reset by hand. The coordinator fast-forwarded the checkout once (to `ed5970b`); it will go stale again.

## Acceptance criteria
- [x] AC1 — `worktree.sh create` fetches origin and cuts a non-chain card's branch from `origin/master` (a chain card keeps `chain.sh --tip`), never from the local HEAD. A test in `board-scripts.sh` (or a new test file added to modules) with a stale local master fails first.
- [x] AC2 — It prints the base sha it used.
- [x] AC3 — The suites pass.

## Files to load
- factory/scripts/worktree.sh
- factory/standards/split-code-cards.md §tip

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (one kind: factory script) on 2026-12-30, 0 items fixed.
- Test first: `92f9eba4` committed `factory/scripts/tests/worktree-base.sh` red (11 failures, 22 checks) before the fix `8d247505`; after it, 0 failures.
- Suites run (owner instruction: not the 50-minute `board-scripts.sh`): `worktree-base.sh` 0 failure(s); `any-tool.sh` exit 0 (137 ok); `dry-run.sh` (also calls `worktree create`) 0 unexpected step(s).
- Out of scope, not edited: `factory/standards/split-code-cards.md` §Starting a chain card (line 191-192) still says `worktree.sh create` "otherwise branches from the app checkout's current branch"; it now branches from origin's main. The chain procedure there is unchanged and still correct (the branch is made first at `--tip`, and is reused). Needs a one-line follow-up card.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: implemented (f8bf493a modules, 92f9eba4 failing tests, 8d247505 fix). New branches: fetch, then `chain_main` (FACTORY_APP_MAIN, origin/HEAD, origin/main, origin/master), `--no-track`. Existing branch reused untouched. No origin: local HEAD + WARN. Failed fetch: last-fetched origin main + WARN. New output line `base <sha> (<ref>)` between the OK line and the `cd` line. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1). fix 8d247505, tests 92f9eba4 (red first); worktree-base.sh, any-tool.sh, dry-run.sh green
