---
id: p0f-64-closers-merge-in-own-worktree.m2-gathered
title: "merge-card.sh and cleanup.sh: other checkouts' merge worktrees, git errors in the tree check, a worktree left after exit 1, missing mutant checks, exit 7 in the DoD, an interrupted suite"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh, factory/scripts/cleanup.sh, factory/standards/definition-of-done.md]
depends_on: [p0f-64-closers-merge-in-own-worktree.m1-gathered]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T11:24:54+0530
branch: 
created: 2026-12-29
---

# p0f-64-closers-merge-in-own-worktree.m2-gathered — Findings gathered from round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p0f-64-closers-merge-in-own-worktree.m1-gathered` round 1 (PASS), findings 1-6(a), verbatim from its `## Review`.
Finding 6(b) (stale commit ids and counts in that card's Pre-flight) was fixed at its closure.
Implementer: Sonnet, high effort. Reviewer: `reviewer-code`, Opus, high effort. Runs after `p0f-64-closers-merge-in-own-worktree.m1-gathered`,
which edits the same files. Where a finding names a hostile suite or hook, the fix needs a check that fails without it.
`factory/INDEX.md` is not a module of this card: if a fix needs a line there, say so in the handoff log and release to `todo/`.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium), verbatim. `factory/scripts/cleanup.sh:65,75-93`: AC4 is fixed only for merge worktrees under this checkout's own `WT_ROOT/merge/`. A merge worktree made from another knowledge-repo checkout is at `ebook-app-wt/<other>/merge/<id>`, and it still gets the old wrong treatment. Each parallel session has its own checkout, and about 45 exist.
  Concrete failure: Checkout B runs merge-card.sh and it exits 5, keeping `wt/b/merge/c1`. The card later goes to done/ and checkout A runs cleanup. Report mode says `orphan: .../b/merge/c1` with `-> worktree.sh remove c1`. `--card c1 --apply` prints `WARN no worktree at .../wt/a/c1` and `branch card/c1 left in place: .../b/merge/c1 is still there`. The result is `findings: 1` in both modes, and it never clears. This is finding 5's failure, reached from a second checkout.
- [ ] AC2 — Finding 2 (Low), verbatim. `factory/scripts/merge-card.sh:180,186`: The tree-clean check passes when git itself fails. An error from `git status` or `ls-files` gives empty output, and empty output passes the check.
  Concrete failure: The suite is `echo good > c1.txt && grep -q good c1.txt && printf garbage > "$(git rev-parse --git-dir)/index"`. Git prints `fatal: ... index file smaller than expected` twice, then the script says "merged ... and pushed" and exits 0. Origin gets `c1.txt=c1`, but the suite passed on `good`. It needs a hostile suite, the same class as AC11.
- [ ] AC3 — Finding 3 (Low), verbatim. `merge-card.sh:117, header lines 39-41, definition-of-done.md:55`: Exit 1 promises "nothing done and nothing left behind". That is false when `worktree add` makes the worktree and then fails.
  Concrete failure: A `post-checkout` hook in the app repo exits 1 (for example git-lfs's hook with no git-lfs on PATH). The script prints `FAIL cannot make the merge worktree` and exits 1, but `git worktree list` shows `merge/c1` detached. A rerun refuses with "already exists", though it does print the remove command.
- [ ] AC4 — Finding 4 (Low), verbatim. `factory/scripts/tests/merge-card.sh`: Some behaviours have no check. Of my 7 mutants, 5 pass all 154 checks; 2 of the 5 are unimportant (below).
  Concrete failure: X10: the jitter is always exactly 0.1 s with no random part. Closers that collide would retry in step, which is the reason AC2 asked for jitter. X11: no wait between declined pushes. X32: a failed `reset --hard` or `clean -ffdx` before a suite run is ignored, so the run can start from a tree that was not cleaned (AC10's concern). The other 2 matter little: X8 (a signal's exit status becomes 7) and X41 (`-e /node_modules`, close to equivalent).
- [ ] AC5 — Finding 5 (Low), verbatim. `merge-card.sh:47-49 vs definition-of-done.md:58`: The script header and the DoD do not describe exit 7 the same way. The header includes "git failed unexpectedly after the worktree was made"; the DoD leaves it out.
  Concrete failure: A closer reading only the DoD gets exit 7 from the `chmod a-w` case and finds none of the DoD's listed reasons (origin moved, fetch failed) in the output.
- [ ] AC6 — Finding 6(a) (Low), verbatim. `merge-card.sh:174; card Pre-flight`: (a) A suite that catches Ctrl-C and exits 130, as test runners do, is reported as a failure of the card.
  Concrete failure: (a) The run ends with exit 5 "install or suite failed" and the advice "fix card/c1".
- [ ] AC7 — `tests/merge-card.sh` and `board-scripts.sh` pass, and each mutant of finding 4 (X10, X11, X32) now fails a check.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/merge-card.sh`, `factory/scripts/tests/merge-card.sh` | the script and its checks |
| `factory/scripts/cleanup.sh` | finding 1 |
| `factory/standards/definition-of-done.md` | §Merging in your own worktree: findings 3 and 5 |
| `projects/ebook-generator/board/done/p0f-64-closers-merge-in-own-worktree.m1-gathered.md` | §Review: the findings; §Pre-flight: the mutant list |

## Out of scope

- Findings that the reviewer named as unimportant: X8 (a signal's exit status becomes 7) and X41.
- `lib.sh`. The real-app check of AC12 (done on the m1 card).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-5f62ec3d: gathered from round 1 of `p0f-64-closers-merge-in-own-worktree.m1-gathered` (PASS): findings 1-6(a).
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
