---
id: p0f-64-closers-merge-in-own-worktree.f1-suite-leaves-tree-clean
title: Fix surviving finding — suite-leaves-tree-clean
phase: 0
agent: implementer
status: review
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
review_round: 1
review_lines: 1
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

- [x] AC1 — The three reproductions above: the suite edits a file, the suite commits, and a re-run after a
      declined push sees the old edit. Each exits 5 with a clear message and pushes nothing (the third: the re-run
      starts from a clean merge commit, so it does not see the edit).
- [x] AC2 — After the suite passes, `git -C "$M" status --porcelain` is empty and HEAD equals the merge commit
      that was tested; if not, exit 5 and nothing pushed. Every suite run starts from a clean checkout of the
      merge commit (`reset --hard` and `clean -fdx`, keeping `node_modules` if the install is kept). The class:
      the install step is held to the same check; any other place the script trusts HEAD is named in the log.
- [x] AC3 — Removing each check (the clean-status check, the HEAD check, the reset/clean) fails a test.
- [x] AC4 — `tests/merge-card.sh` and `board-scripts.sh` run in full, once, and pass; the script header says what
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 0 items fixed.
  - Test-first: the three scenarios were committed failing alone ("failing tests for a suite that leaves the tree
    changed", 9 checks red) before the script changed.
  - Only the two declared files changed. No dead code, TODO or dependency. The pushed commit is the recorded merge
    commit (`$mc`), not `HEAD`.
  - Class (AC2): the install is inside the same check (a tracked or untracked file it leaves counts); the one
    existing install test now writes to an ignored `node_modules`, as `npm ci` does. No other place trusts HEAD:
    the re-merge path records a new `mc` before the next run.

| AC | Evidence |
|---|---|
| AC1 | `tests/merge-card.sh` "suite edits a tracked file", "suite adds an untracked file", "suite commits" (all exit 5, nothing pushed), "first push declined ... the re-run did not see the first run's ignored file" |
| AC2 | `test_head()` in `merge-card.sh`: reset --hard, clean -fdx -e node_modules, install, suite, HEAD and status checks; "node_modules was kept for the re-run" |
| AC3 | mutants, run on scratch copies: no status check 5 checks fail; no HEAD check 3 fail; no reset/clean 1 fails |
| AC4 | `tests/merge-card.sh` 0 failures; `board-scripts.sh` in full once: see the handoff log |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-64-closers-merge-in-own-worktree`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: created by split.sh from p0f-64-closers-merge-in-own-worktree round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: done. merge-card.sh tests 0 failures; board-scripts.sh in full once: 0 failures. Mutants: 5, 3 and 1 checks fail. Closers still merge by hand until this passes review; NOTE: definition-of-done.md step 2 and claim-protocol.md already point at the script (merged in round 2); the coordinator decides whether to hold that pointer until this passes.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). tree-clean checks, clean start per run, mutants killed
