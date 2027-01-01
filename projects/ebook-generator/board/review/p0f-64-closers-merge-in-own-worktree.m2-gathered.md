---
id: p0f-64-closers-merge-in-own-worktree.m2-gathered
title: "merge-card.sh and cleanup.sh: other checkouts' merge worktrees, git errors in the tree check, a worktree left after exit 1, missing mutant checks, exit 7 in the DoD, an interrupted suite"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
modules: [factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh, factory/scripts/cleanup.sh, factory/standards/definition-of-done.md]
depends_on: [p0f-64-closers-merge-in-own-worktree.m1-gathered]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T11:24:54+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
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

Tests first: `9ee00336` (19 checks fail on the old scripts; the other new checks are mutant killers that pass on old code by design). Fix: `ce1e514b`.
Full run on `ce1e514b`, each `factory/scripts/tests/*.sh` under /bin/bash 3.2, in the background with `wait`: merge-card 444 ok / 0 fail (was 425 ok + 19 FAIL red), board-scripts 391, pre-review 573, chain 230, any-tool 158, fold-scope 69, session-identity 67, pending-rule 35, worktree-base 26, known-issues-rule 24, gate-records 1, dry-run 0 unexpected: all 0 failures. Logs `scratchpad/p0f-64-m2-g-*.log`.

| AC | Evidence | Met |
|---|---|---|
| AC1 | `cleanup.sh` `is_merge_wt`: a detached worktree at `<dirname WT_ROOT>/*/merge/<id>` is a merge worktree, report advice is `git worktree remove --force`, `--apply` removes it and its `merge/`. Test "m2 AC1": another checkout's worktree live (no finding), orphan when done (+1 finding, advice, no `worktree.sh`), `--card c1 --apply` removes it with no "no worktree at" warning, registration and `b/merge` gone, finding back to base | yes |
| AC2 | `test_head`: `st=$(git status)` and `ls-files -v` failures return 5 ("git failed"). Test "m2 AC2": the finding's hostile suite (corrupts the index): exit 5, not "and pushed", nothing pushed | yes |
| AC3 | `worktree add` failure: `worktree remove --force`, `rm -rf` of the directory just made, `prune`, `rmdir merge/`, then exit 1; header updated. Test "m2 AC3": a failing `post-checkout` hook: exit 1, no directory, no registered worktree, no `merge/`, suite not run; rerun after removing the hook merges | yes |
| AC4 | tests for X10 (8 waits from `FACTORY_MERGE_JITTER=3` are within 0.1-3.1 s and not all alike), X11 (3 declined pushes: exactly 2 waits per run), a lost race waits (1 wait of 0.100), X32 (clean cannot remove a read-only ignored dir: exit 5, suite ran once; index locked so reset fails: exit 5, suite ran once) | yes |
| AC5 | `definition-of-done.md` exit 7 now lists the interrupted install or suite and "git failed unexpectedly after the worktree was made"; header exit 7 matches | yes |
| AC6 | `step()`: install or suite exit 130 or 143 returns 9, `keep 7 elsewhere` "interrupted", no "fix card/c1"; any other status stays exit 5. Tests: suite 130, suite 143, install 130 (exit 7), suite 2 (exit 5, "fix card/c1") | yes |
| AC7 | merge-card 444/0, board-scripts 391/0; X10, X11, X32 mutants each fail checks (below) | yes |

Self-review mutants (mini run: setup plus the m2 section only), each one line of src changed, then restored:

| Mutant | Killed by |
|---|---|
| X10 jitter `ms=100` | "the random part is there" |
| X11 no wait after a declined push | "3 declined pushes wait between tries" |
| no wait before the re-merge of a lost race | "a lost race waits before it merges again" |
| X32 `clean ... \|\| true` (also ignores a reset failure) | "clean cannot remove ...", "reset --hard fails" and "the suite ran once" |
| X32 reset failure ignored (`reset; clean`) | "reset --hard fails (index locked)" |
| 130 no longer a signal status | the three 130 checks |
| 143 no longer a signal status | "the suite exits 143" |
| both git-failure guards removed | the AC2 checks (exit 5, not merged, nothing pushed) |
| one of the two guards removed (status, or ls-files) | survives: the other guard catches the same corrupt index (both read it). Redundant, not a gap |
| `rm -rf "$M"` dropped, or `worktree remove` dropped | survives alone (each is a backup of the other); both dropped: "nothing is left" and the rerun fail |
| `rmdir merge/` dropped after a failed add | "nothing is left" |
| `is_merge_wt` limited to own `WT_ROOT/merge` | all AC1 orphan, apply and remove checks |
| `--apply` removes only own `WT_ROOT/merge` parent | "the other checkout's merge/ goes with it" |

Checks of SELF-REVIEW 2-7: each new test asserts what its name says (counts of waits, exit codes, registration and paths); the figures come from this run; no layout, Hindi or counted-field work; later cards: `factory/INDEX.md` needs no edit (no new `FACTORY_` setting), cleanup output lines keep their words.

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-01, 6 items fixed (AC1-AC6).

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-5f62ec3d: gathered from round 1 of `p0f-64-closers-merge-in-own-worktree.m1-gathered` (PASS): findings 1-6(a).
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2027-01-01 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
