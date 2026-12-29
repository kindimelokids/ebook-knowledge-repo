---
id: p0f-64-closers-merge-in-own-worktree.f1-suite-leaves-tree-clean
title: Fix surviving finding — suite-leaves-tree-clean
phase: 0
agent: implementer
status: done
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
review_round: 2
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
| AC2 | `tests/merge-card.sh` "install edits a tracked file", "install writes a non-ignored file (a lockfile)", "install commits" (each exit 5, nothing pushed); "node_modules was kept for the re-run"; the code is `test_head()` in `merge-card.sh` |
| AC3 | mutants, run on scratch copies: no status check 5 checks fail; no HEAD check 3 fail; no reset/clean 1 fails; round 1's m14 (status recorded after the install, compared after the suite) 4 fail |
| AC4 | `tests/merge-card.sh` 0 failures; `board-scripts.sh` in full once: see the handoff log |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-29 (reviewer-code, fresh)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/tests/merge-card.sh:90-93 (merge-card.sh:101) | AC2 says "the install step is held to the same check". No test covers that. The card's AC2 evidence points at the code in `test_head()`, not at a test. The only install test writes to an ignored `node_modules`, which the check is meant to allow. The script is right today: install `echo x >> shared.txt`, `touch lock.json` and `git commit` each exit 5 with nothing pushed. But nothing pins this behaviour. | Mutant m14: record `git status --porcelain` after the install and fail only if the suite changes it. It passes all 64 checks. With m14, `FACTORY_MERGE_INSTALL='npm install'` rewrites `package-lock.json` (or a postinstall step regenerates a tracked file), the suite passes on that edited tree, and the merge commit is pushed with the old lockfile. This is the parent's finding 1, reached through the install step. |
| 2 | Medium | factory/scripts/merge-card.sh:107 | `git status --porcelain` obeys the `status.showUntrackedFiles` setting. When it is `no`, the untracked-file check is silently off, though the header says "the tree must be clean". | Set `status.showUntrackedFiles=no` in the app repo (or in `~/.gitconfig`; it is not set on this machine) and use the suite `touch new.txt`. The run exits 0, says "merged and pushed", and origin moves. A suite that writes a generated, non-ignored file and then reads it passes, but the pushed tree does not contain that file. |
| 3 | Medium | factory/scripts/merge-card.sh:100 | `clean -fdx` with a single `-f` skips nested git repos, even inside ignored directories. So "each suite run starts from a clean checkout of the merge commit" is not always true. | The first push is declined and origin has not moved. On run 1 the suite runs `git -C dist/fx init` (dist/ is ignored), touches `dist/fx/marker` and exits 0. On run 2 it passes only if the marker exists. Result: exit 0, pushed. Run 2 passed only because of what run 1 left behind. |
| 4 | Low | factory/scripts/merge-card.sh:100,107 | A file the suite marks skip-worktree is hidden from the status check and survives `reset --hard`. | Run 1: `git update-index --skip-worktree c1.txt; echo good > c1.txt`, exit 0. After a declined push, run 2 sees `good`; exit 0, and origin gets `c1.txt=bad`. This needs a deliberately hostile suite. (With assume-unchanged instead, `reset --hard` does restore the file; I checked.) |

Notes: Held: tracked edit, untracked file, git add, git rm --cached, chmod, delete tracked, remove .git -> exit 5; commit, empty commit, amend, reset --soft/--hard, checkout another commit -> exit 5 "moved HEAD"; ignored file, commit then reset back, checkout -b same commit, stash -> exit 0, only merge commit pushed. node_modules edits cannot change what is pushed. Submodule cases -> exit 5. Declined push, origin unmoved: run 2 does not see run 1's ignored file. Origin moved: rival's commit and card both pushed. reset --hard and clean -fdx run only in the merge worktree; app checkout and caller untouched. Install test change not weaker. Mutation 14: killed m1, m2, m3, m5, m6, m8, m9, m10, m13; survived m4, m7 (equivalent), m12 (harmless), m14 (finding 1). Tests written first (98c142a7: 9 failures). All 9 tests exit 0 (board-scripts 752, merge-card 64). Not checked: whether the app's real npm ci && npm test leaves non-ignored files (coverage, *.tsbuildinfo, next-env.d.ts); if so every merge exits 5. Outside: relative origin URL makes every push fail (exit 6).
````

- Round 2: 2026-12-29 (reviewer-code, fresh)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|

Notes: Scope 9ffbd25b (tests/merge-card.sh +14, card, .m1-gathered AC9-AC12); merge-card.sh unchanged; round 1 findings 2-4 not re-graded (in .m1-gathered AC9-AC11). Mutants on scratch copies under /bin/bash 3.2: unmutated 0 failures; m14 4 fail; status only before install 9 fail; install outside worktree 8 fail; install exit ignored 2 fail; all killed. Invariant spot-checks: suite edit exit 5 origin unmoved; suite commit exit 5 origin unmoved; declined first push then run 2 does not see run 1's ignored file and the tested merge commit is pushed; declined push after suite edit exit 5 nothing pushed; push uses recorded $mc. All 9 factory/scripts/tests/*.sh on 412f0f76 exit 0 (board-scripts 752, merge-card 70, chain 151, session-identity 67). Not verified: real app npm ci/npm test (author's AC12 note).
````

Closure: Passed; no findings

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: created by split.sh from p0f-64-closers-merge-in-own-worktree round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: done. merge-card.sh tests 0 failures; board-scripts.sh in full once: 0 failures. Mutants: 5, 3 and 1 checks fail. Closers still merge by hand until this passes review; NOTE: definition-of-done.md step 2 and claim-protocol.md already point at the script (merged in round 2); the coordinator decides whether to hold that pointer until this passes.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). tree-clean checks, clean start per run, mutants killed
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to in-progress/. round 1 FAIL: install tests
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: round 1 High fixed: three install tests added; m14 now fails 4 checks. Findings 2-4 and the real-app check moved to `.m1-gathered` (AC9-AC12). Real app at origin/master 7e3901b: `npm ci` and `npm test` exit 0 and leave `git status --porcelain` empty (ignored: .next/, next-env.d.ts, node_modules/).
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: tests/merge-card.sh 0 failures (70 checks); board-scripts.sh in full once: 0 failures (752 ok).
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 2). round 1 High fixed: install tests; m14 killed
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: round 2 PASS, closed. A knowledge-repo card with no app branch: nothing to merge; the parent `p0f-64-closers-merge-in-own-worktree` closed earlier as SPLIT and its other findings are in `.m1-gathered` (todo/).
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to done/. Passed: round 2 VERDICT: PASS
