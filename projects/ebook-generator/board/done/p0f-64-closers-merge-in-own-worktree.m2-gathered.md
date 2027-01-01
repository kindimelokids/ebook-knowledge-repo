---
id: p0f-64-closers-merge-in-own-worktree.m2-gathered
title: "merge-card.sh and cleanup.sh: other checkouts' merge worktrees, git errors in the tree check, a worktree left after exit 1, missing mutant checks, exit 7 in the DoD, an interrupted suite"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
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

Tests first: `d10b7d7b` (19 checks fail on the old scripts; the other new checks are mutant killers that pass on old code by design). Fix: `2b53f0b7`.
Full run on `2b53f0b7`, each `factory/scripts/tests/*.sh` under /bin/bash 3.2, in the background with `wait`: merge-card 444 ok / 0 fail (was 425 ok + 19 FAIL red), board-scripts 1035 (full run to completion, 0 fail, run alone at closure), pre-review 573, chain 230, any-tool 158, fold-scope 69, session-identity 67, pending-rule 35, worktree-base 26, known-issues-rule 24, gate-records 1, dry-run 0 unexpected: all 0 failures. Logs were in the scratchpad and are deleted.

| AC | Evidence | Met |
|---|---|---|
| AC1 | `cleanup.sh` `is_merge_wt`: a detached worktree at `<dirname WT_ROOT>/*/merge/<id>` is a merge worktree, report advice is `git worktree remove --force`, `--apply` removes it and its `merge/`. Test "m2 AC1": another checkout's worktree live (no finding), orphan when done (+1 finding, advice, no `worktree.sh`), `--card c1 --apply` removes it with no "no worktree at" warning, registration and `b/merge` gone, finding back to base | yes |
| AC2 | `test_head`: `st=$(git status)` and `ls-files -v` failures return 5 ("git failed"). Test "m2 AC2": the finding's hostile suite (corrupts the index): exit 5, not "and pushed", nothing pushed | yes |
| AC3 | `worktree add` failure: `worktree remove --force`, `rm -rf` of the directory just made, `prune`, `rmdir merge/`, then exit 1; header updated. Test "m2 AC3": a failing `post-checkout` hook: exit 1, no directory, no registered worktree, no `merge/`, suite not run; rerun after removing the hook merges | yes |
| AC4 | tests for X10 (8 waits from `FACTORY_MERGE_JITTER=3` are within 0.1-3.1 s and not all alike), X11 (3 declined pushes: exactly 2 waits per run), a lost race waits (1 wait of 0.100), X32 (clean cannot remove a read-only ignored dir: exit 5, suite ran once; index locked so reset fails: exit 5, suite ran once) | yes |
| AC5 | `definition-of-done.md` exit 7 now lists the interrupted install or suite and "git failed unexpectedly after the worktree was made"; header exit 7 matches | yes |
| AC6 | `step()`: install or suite exit 130 or 143 returns 9, `keep 7 elsewhere` "interrupted", no "fix card/c1"; any other status stays exit 5. Tests: suite 130, suite 143, install 130 (exit 7), suite 2 (exit 5, "fix card/c1") | yes |
| AC7 | merge-card 444/0, board-scripts 1035/0; X10, X11, X32 mutants each fail checks (below) | yes |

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

Round 1 L2 fold: test "m2 L2" (commit after `ebe8cd28`), merge-card checks now 447 (mini run of the new section: 0 fail; mutant `is_merge_wt` = `true` fails 3 checks).

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-01, 6 items fixed (AC1-AC6).

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: 2027-01-02 (reviewer-code, fresh)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/cleanup.sh:65-93 (is_merge_wt, orphan branch) | cleanup.sh cannot tell another checkout's in-flight merge worktree from a leftover. A merge worktree of a card already in done/ is removed by `--apply`, with or without `--card`. A chain-tip merge runs after its card is in done/ (split-code-cards.md rule 5), so it is a live merge of a done card. | Checkout B runs `merge-card.sh <tip>` on a done chain card and waits on the CI gate, up to 30 min. Checkout A runs `cleanup.sh --apply`. It sees `B/merge/<tip>` as clean and orphan, and `git worktree remove`s it. B's next `wt` call fails. By my reading of the push loop it counts as a lost race, `reset --hard` fails under `set -e`, and B exits 7 "git failed unexpectedly". Nothing is lost and a rerun works. The normal `release.sh --merge` path is safe, because the card moves to done/ only after the merge. The same class existed for the own `WT_ROOT/merge`. Not run; I reasoned it from the code. |
| 2 | Low | factory/scripts/tests/merge-card.sh (m2 AC1); cleanup.sh:63 | Mutant A survives. Replacing `is_merge_wt`'s "parent of merge/ is a direct child of dirname WT_ROOT" test with `true` passes all 55 checks in the m2 section and the cleanup AC4 section. No check shows that a detached worktree at some unrelated `*/merge/<x>` is left alone. | A user's detached worktree of the app repo at `~/x/merge/foo` would be shown as "orphan: card is in none/" and removed by an unscoped `--apply`. Without the guard the old code skipped it, because `card_column` finds no such card. |
| 3 | Low | factory/scripts/merge-card.sh:211-216 | The comment says "this script just made the directory". That is false if `worktree add` failed because a second closer of the same card, in the same checkout, made `$M` in the window between the `-e` check and the add. Then `worktree remove --force` and `rm -rf "$M"` delete that other closer's live worktree. | A double-run of `merge-card.sh c1` within milliseconds. The window is tiny and the result is a failed merge that can be rerun. |
| 4 | Low | factory/standards/split-code-cards.md:168 | The exit 7 row of the rule 5 table omits the new cause (install or suite stopped with 130 or 143). The file is not in this card's modules, so this is only a note. | A session reading only this table gets exit 7 from an interrupted suite and finds no matching cause. The advice "run it again" is still right. |
| 5 | Low | card Pre-flight and AC7 row | "board-scripts 391" is a truncated run, not the full count. AC7 is ticked on it. | A later reader trusts 391 as the size of the suite. |

Notes:
- The full board-scripts run has about 1024 checks; 391 was a partial run. 8 FAIL lines in the reviewer's factory-only copy are unverified environment failures; every cleanup and merge check passed.
- merge-card.sh 444 ok, 0 fail; each AC1-AC7 has a test asserting its outcome.
- Exit codes 5 vs 7 consistent across header, DoD and release.sh (finding 4 only).
- Mutants: X10, X11, X32, 143, dirty guard killed; the is_merge_wt parent check survives (finding 2).
````
- Round 2: not needed (round 1 PASS)

Closure: Passed. Round 1 PASS (1 Medium, 4 Lows). Folded at closure (coordinator exception to rule 6, 2027-01-02): L2 (check that a detached worktree at an unrelated `<dir>/merge/<x>` is left alone; with `is_merge_wt` replaced by `true` it fails 3 checks) and L5 (real board-scripts count, stale shas). M1, L3 and L4 to `p0f-64-closers-merge-in-own-worktree.m2-gathered.m1-live-merge-of-done-card`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-5f62ec3d: gathered from round 1 of `p0f-64-closers-merge-in-own-worktree.m1-gathered` (PASS): findings 1-6(a).
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2027-01-01 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
- 2027-01-02 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS; L2 L5 folded; 1 follow-up
