---
id: p0f-64-closers-merge-in-own-worktree.f1-suite-leaves-tree-clean
title: Fix surviving finding — suite-leaves-tree-clean
phase: 0
agent: implementer
status: in-progress
modules: [factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh]
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-64-closers-merge-in-own-worktree
depth: 1
source: review of p0f-64-closers-merge-in-own-worktree round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T18:26:17+0530
branch: 
---

# p0f-64-closers-merge-in-own-worktree.f1-suite-leaves-tree-clean — fix surviving finding: suite-leaves-tree-clean

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p0f-64-closers-merge-in-own-worktree`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> Severity High. `factory/scripts/merge-card.sh:95,112-114`. After the suite passes, the script pushes `HEAD` as "the commit the suite passed on". It never checks that the suite left the worktree clean and `HEAD` where it was. The header says "pushes the exact commit the suite passed on", and the DoD says "pushes only a passed commit". Both are false when the suite edits or commits (invariant a). No test covers it.
>
> Concrete failure: (1) The card sets `c1.txt`=`bad`. Suite `sed -i "" s/bad/good/ c1.txt && grep -q good c1.txt`: exit 0, "merged and pushed", and origin `master:c1.txt` = `bad`. The suite fails on the tree that was pushed. This is what a suite that runs `eslint --fix`, `prettier --write` or `jest -u` does. (2) Suite `git commit -qm "made by suite"`: origin master's tip is the suite's own commit. (3) A hook declines the first push and origin has not moved. The second suite run sees the first run's edit (it printed `second-run-sees-edited-tree`), and the unedited `bad` commit is pushed.

## Reproduction

In a scratch app repo with a bare origin (/bin/bash 3.2): card branch sets `c1.txt` to `bad`; then run
`merge-card.sh c1 --suite 'sed -i "" s/bad/good/ c1.txt && grep -q good c1.txt'`. Also a suite of
`git commit -qm "made by suite"`, and a hook that declines the first push with origin unmoved.

Observed 2026-12-29 (reviewer): exit 0 "merged and pushed", origin `master:c1.txt` = `bad`; the suite's own
commit is pushed; the second suite run sees the first run's edit.

## Acceptance criteria

- [ ] AC1 — The three reproductions above: the suite edits a file, the suite commits, and a re-run after a
      declined push sees the old edit. Each exits 5 with a clear message and pushes nothing (the third: the re-run
      starts from a clean merge commit, so it does not see the edit).
- [ ] AC2 — After the suite passes, `git -C "$M" status --porcelain` is empty and HEAD equals the merge commit
      that was tested; if not, exit 5 and nothing pushed. Every suite run starts from a clean checkout of the
      merge commit (`reset --hard` and `clean -fdx`, keeping `node_modules` if the install is kept). The class:
      the install step is held to the same check; any other place the script trusts HEAD is named in the log.
- [ ] AC3 — Removing each check (the clean-status check, the HEAD check, the reset/clean) fails a test.
- [ ] AC4 — `tests/merge-card.sh` and `board-scripts.sh` run in full, once, and pass; the script header says what
      the checks are.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/merge-card.sh` | the defect |
| `factory/scripts/tests/merge-card.sh` | where the checks go |
| `projects/ebook-generator/board/done/p0f-64-closers-merge-in-own-worktree.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-64-closers-merge-in-own-worktree`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: created by split.sh from p0f-64-closers-merge-in-own-worktree round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
