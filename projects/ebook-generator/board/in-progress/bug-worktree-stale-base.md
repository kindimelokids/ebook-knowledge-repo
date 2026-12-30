---
id: bug-worktree-stale-base
title: "worktree.sh create branches from the main app checkout's local HEAD, which goes stale"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/worktree.sh, factory/scripts/tests/board-scripts.sh, factory/scripts/tests/worktree-base.sh]
depends_on: []
milestone: side
repo: knowledge-repo
severity: Medium
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T18:47:19+0530
branch: 
created: 2026-12-30
---

# bug-worktree-stale-base

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)

## Goal
`worktree.sh` line 36 takes `base` from `symbolic-ref HEAD` of `../ebook-app` (local `master`). Nobody pulls that checkout, so on 2026-12-30 three cards (f09-01.m1, f03-03.m2, f03-02.m2) were cut from `c969741`, up to 86 commits behind origin, and had to reset by hand. The coordinator fast-forwarded the checkout once (to `ed5970b`); it will go stale again.

## Acceptance criteria
- [ ] AC1 — `worktree.sh create` fetches origin and cuts a non-chain card's branch from `origin/master` (a chain card keeps `chain.sh --tip`), never from the local HEAD. A test in `board-scripts.sh` (or a new test file added to modules) with a stale local master fails first.
- [ ] AC2 — It prints the base sha it used.
- [ ] AC3 — The suites pass.

## Files to load
- factory/scripts/worktree.sh
- factory/standards/split-code-cards.md §tip

## Handoff log
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
