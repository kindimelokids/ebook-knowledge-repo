---
id: p0f-64-closers-merge-in-own-worktree.m2-gathered.m1-live-merge-of-done-card
title: "cleanup.sh must not remove a live merge of a done card; merge-card.sh double-run window; exit 7 row in split-code-cards.md"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
severity: Medium
modules: [factory/scripts/cleanup.sh, factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh, factory/standards/split-code-cards.md]
depends_on: [p0f-64-closers-merge-in-own-worktree.m2-gathered]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2027-01-02T01:27:41+0530
branch: 
created: 2027-01-02
review_round: 2
review_lines: 1
---

# p0f-64-closers-merge-in-own-worktree.m2-gathered.m1-live-merge-of-done-card — a live merge of a done card

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: round 1 of `p0f-64-closers-merge-in-own-worktree.m2-gathered` (PASS), findings 1, 3 and 4, each row word for word; follow-up cards by `review-loop.md` §Follow-up cards.
Cleanup must not remove another checkout's in-flight merge worktree. For example, `merge-card.sh` writes a lock file with its PID into the merge worktree, and `cleanup.sh` skips any worktree whose PID is alive (and says so). It must also close the double-run window of finding 3, and add the exit 7 cause to the table of `split-code-cards.md`.
Effort: implementer Sonnet at `high`; reviewer `reviewer-code`, Opus at `high`. A fix needs a check that fails without it.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/cleanup.sh:65-93 (is_merge_wt, orphan branch) | cleanup.sh cannot tell another checkout's in-flight merge worktree from a leftover. A merge worktree of a card already in done/ is removed by `--apply`, with or without `--card`. A chain-tip merge runs after its card is in done/ (split-code-cards.md rule 5), so it is a live merge of a done card. | Checkout B runs `merge-card.sh <tip>` on a done chain card and waits on the CI gate, up to 30 min. Checkout A runs `cleanup.sh --apply`. It sees `B/merge/<tip>` as clean and orphan, and `git worktree remove`s it. B's next `wt` call fails. By my reading of the push loop it counts as a lost race, `reset --hard` fails under `set -e`, and B exits 7 "git failed unexpectedly". Nothing is lost and a rerun works. The normal `release.sh --merge` path is safe, because the card moves to done/ only after the merge. The same class existed for the own `WT_ROOT/merge`. Not run; I reasoned it from the code. |

  Done when `cleanup.sh --apply` (with and without `--card`) leaves a merge worktree whose `merge-card.sh` is still running (its PID alive), in its own or another checkout, and says so; a stale lock (dead PID) does not protect it. A test runs a merge that waits, runs cleanup meanwhile, and shows the worktree survives and the merge ends 0.
- [ ] AC2 — Finding 3 (Low), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Low | factory/scripts/merge-card.sh:211-216 | The comment says "this script just made the directory". That is false if `worktree add` failed because a second closer of the same card, in the same checkout, made `$M` in the window between the `-e` check and the add. Then `worktree remove --force` and `rm -rf "$M"` delete that other closer's live worktree. | A double-run of `merge-card.sh c1` within milliseconds. The window is tiny and the result is a failed merge that can be rerun. |

  Done when a `worktree add` that fails never removes a directory this run did not make (for example, make `$M` with `mkdir` itself, not by the add's side effect, or check who made it), and a test with a second closer's directory appearing in that window leaves it alone.
- [ ] AC3 — Finding 4 (Low), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | factory/standards/split-code-cards.md:168 | The exit 7 row of the rule 5 table omits the new cause (install or suite stopped with 130 or 143). The file is not in this card's modules, so this is only a note. | A session reading only this table gets exit 7 from an interrupted suite and finds no matching cause. The advice "run it again" is still right. |

  Done when the exit 7 row of the rule 5 table names the interrupted install or suite (130, 143) as a cause.
- [ ] AC4 — `tests/merge-card.sh` and `board-scripts.sh` pass, run to completion, each with its real count in the Pre-flight.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/cleanup.sh`, `factory/scripts/merge-card.sh`, `factory/scripts/tests/merge-card.sh` | the scripts and their checks |
| `factory/standards/split-code-cards.md` | rule 5, the exit table |
| `projects/ebook-generator/board/done/p0f-64-closers-merge-in-own-worktree.m2-gathered.md` | §Review: the findings |

## Out of scope

- Findings 2 and 5 of the source round (folded there).

## Pre-flight

Round 2 work (round 1 FAIL: one High, one Medium, two Lows; the Medium and both Lows folded by the coordinator exception to rule 6, 2027-01-02).

| AC | Evidence | Met |
|----|----------|-----|
| AC1 | `tests/merge-card.sh` "m2.m1 AC1": a merge with a waiting suite and its card in done/ survives `cleanup.sh --apply` and `--card c1 --apply` ("live merge"), ends 0, leaves no lock; a stopped merge keeps the worktree and drops its lock; a dead-PID lock does not protect the worktree in cleanup | yes |
| AC2 | "m2.m1 AC2": a second closer's directory (fake `mkdir`) is never removed; a second merge while one runs exits 1 "already running" | yes |
| AC3 | "m2.m1 AC3": exit 7 row names 130 and 143 | yes |
| AC4 | `tests/merge-card.sh`: 489 ok, 0 failures; `tests/board-scripts.sh`: 1056 ok, 0 failures (counted with `grep -c '^ok'`); each run to completion under /bin/bash 3.2, one at a time | yes |
| H1 | "m2.m1 H1": a dead-PID lock planted, then merge-card.sh: takes it over, exit 0, card on origin, lock and merge/ gone | yes |
| M2 | "m2.m1 M2": empty lock waits for a pid file (exit 1 "already running (pid N)"); a run that takes the lock over meanwhile is not overwritten; a takeover in progress stops this run; 3 rounds of a double start on a stale lock: exactly one run stays and holds a lock that survives | yes |
| L4 | "m2.m1 L4": a lock holding another pid is left by unlock | yes |
| L3 | "m2.m1 L3": "already running" in merge-card.sh's exit 1 header and the rule 5 exit 1 row | yes |

The lock is now a directory `$M.lock` with a `pid` file (mkdir is atomic; the pid file is written aside and renamed); a stale lock is taken over under the guard directory `$M.lock.take`, one taker at a time, re-reading the pid under the guard; cleanup.sh reads `$d.lock/pid` and does not list `*.lock` in merge/ as stray.

- Mutant: merge-card.sh `kill -0 "$other"` dropped (any pid counts as alive) (the round 1 High): killed by "H1 a stale lock (dead pid) is taken over" and the 3 double-start rounds
- Mutant: the takeover removes the lock without re-reading the pid (`[ "$now" = "$other" ]` -> true): killed by "M2 a run took the lock over meanwhile" (3 checks)
- Mutant: the takeover guard `mkdir "$LOCK.take" || die` -> `true`: killed by "M2 a takeover in progress by another run" (3 checks)
- Mutant: the 2 s wait for a pid file set to 0: killed by "M2 an empty lock ... is live" (2 checks)
- Mutant: `unlock` without the own-pid check: killed by "L4 ... leaves that lock alone"
- Mutant (first round, still valid): `unlock` dropped from the exit trap and from done_merged, cleanup live check `false` / without `kill -0`, `mkdir "$M"` claim `false`: killed by the AC1 and AC2 checks. The `now` and guard mutants first survived the double-start rounds (the race is too narrow to hit reliably), so the two deterministic tests with a fake `mkdir` were added.
- Residual: a merge killed with SIGKILL leaves a stale lock; the next merge of the card replaces it and cleanup removes it with the worktree. PID reuse can make a dead run look alive until that process ends.

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-02, round 2: 4 findings fixed, 2 surviving mutants got their tests.

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: 2027-01-02 (reviewer-code)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/merge-card.sh:213-218 (stale-lock replacement), factory/scripts/tests/merge-card.sh:965-970 | The branch this card added, where a lock with a dead PID is replaced, has no test that fails without it. The only "stale lock" test (m2.m1 AC1) plants a dead PID and then runs `cleanup.sh`. No test plants a stale lock and then runs `merge-card.sh`. `grep '\.lock'` over the tests finds no such case. The card's Residual line says "the next merge of the card replaces it", and nothing checks that. | MUTANT SURVIVES. I replaced `kill -0 "$other" 2>/dev/null` with `true` (any non-empty lock counts as running). The full `tests/merge-card.sh` under /bin/bash 3.2 ended `0 failure(s)`. Effect of that mutant: after a SIGKILL or reboot, every later merge of that card exits 1 "already running (pid N)" until someone deletes the `.lock` by hand. The printed advice (`worktree remove --force`) does not delete the lock. This is the reviewer-code "missing test for the behaviour the card added" case, and the card's own rule is "a fix needs a check that fails without it". |
| 2 | Medium | factory/scripts/merge-card.sh:211-218 | The stale-lock replacement is not atomic. A second run that read the stale PID runs `rm -f "$LOCK"` after a first run has already taken a new lock, and deletes the first run's lock. The loser then calls `unlock` on its own "already exists" path and deletes the lock file again. | Two merge-card.sh runs of the same card start at once on a stale lock. The `mkdir "$M"` claim still gives exactly one winner, but the winner runs with no lock file. Measured with a replica of the lock code: 24 of 25 rounds ended with no lock while a merge was running. `cleanup.sh --apply` can then remove the worktree of a chain-tip merge whose card is in done/, which is the AC1 failure. It needs a stale lock plus a simultaneous double start, and is recoverable by rerun. Second window: a run that reads the lock between its `set -C` create and the PID write sees an empty file, treats it as stale, and takes over. Fresh-lock races were fine: 8 rounds of 6 contenders gave one winner each, and the lock survived. |
| 3 | Low | factory/scripts/merge-card.sh header (line ~82), factory/standards/split-code-cards.md:169 | The new exit 1 cause "already running" is named in neither the exit 1 header text nor the rule 5 exit 1 row. This is the same class as AC3. | A session reading the table after exit 1 "already running (pid N)" finds no matching cause. The message itself says to wait, so the harm is small. |
| 4 | Low | factory/scripts/merge-card.sh:211-218 | The lock is a bare PID, so PID reuse after a crash or reboot makes a dead run look alive. `unlock` removes the file without checking it is this run's own. | A stale lock whose PID is reused by an unrelated process makes the next merge refuse "already running" and makes cleanup skip the worktree until that process ends. It clears itself. |

Lessons: 1 → class 1

Notes:
- The lock is removed on every exit path except SIGKILL (the card's own residual); a signal before the trap leaves a harmless stale lock.
- cleanup.sh spares live locks and removes dead or missing ones; no path loses a live merge's worktree except finding 2's window.
- release.sh calls merge-card.sh as a child, so `$$` is the right PID.
- noclobber on macOS /bin/bash 3.2.57 is atomic for fresh locks.
- tests/merge-card.sh 467 ok, board-scripts.sh 1046 ok, 0 failures.
- Tests committed before the implementation; the diff touches only the declared modules.
````
- Round 2: 2027-01-02 (reviewer-code, fresh)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/merge-card.sh:234-239 (the `$LOCK.take` guard) | The takeover guard is a bare directory with no pid and no recovery. It is removed only by the `rmdir "$LOCK.take"` at line 239. The INT/TERM traps are set at lines 280-281, after `take_lock`, and `unlock` does not touch the guard. If a taker dies inside the guard (SIGKILL, Ctrl-C, TERM, reboot) while the stale lock is still there, the guard and the stale lock both stay. No test covers this. | Measured. I planted a stale lock and made `mkdir "$LOCK.take"` SIGKILL its parent. Run 1 exited 137 and left `c1.lock` and `c1.lock.take`. Run 2 and run 3 each exited 1 with "another merge-card.sh c1 is taking over a stale lock just now; nothing touched. Run this again." `cleanup.sh --apply` only lists `c1.lock.take` as "stray ... look at it by hand" and never removes it. Run 4 also exited 1. Every later merge of that card is refused until someone runs `rmdir` by hand, and the message advice ("Run this again") never helps. The window is a few milliseconds, and it needs a stale lock first. Nothing is lost and nothing is pushed. This is the round 1 consequence at a far lower probability, so Medium, not High. It needs a follow-up card, not a fix in this loop. |
| 2 | Low | factory/scripts/merge-card.sh:244-275, factory/scripts/cleanup.sh:125 | A lock directory with no worktree beside it is never removed and never reported. It appears when a run is killed between `take_lock` and `trap on_exit EXIT` (for example Ctrl-C during `git worktree add`, or SIGKILL). `cleanup.sh` skips `*.lock` in its stray scan, and the lock is removed only together with a worktree. It stays until the next merge of that card takes it over, and until then `merge/` cannot be `rmdir`ed. | A card that is never merged again keeps `merge/<id>.lock/pid` forever. There is no wrong behaviour; it is debris only. The card's Residual names SIGKILL but not this. |

Notes:
- Round 1 High fixed: a planted dead-pid lock is taken over, exit 0; the `kill -0`→`true` mutant fails 12 checks.
- 9 mutants, all killed.
- The fake-`mkdir` race tests are deterministic and real.
- No two-runs-through path found on bash 3.2; the 2 s grace is not a finding.
- tests/merge-card.sh 489 ok, board-scripts.sh 1062 ok, 0 failures.
````

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-7bb55926: filed from round 1 of `p0f-64-closers-merge-in-own-worktree.m2-gathered` (PASS): findings 1, 3, 4.
- 2027-01-02 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
- 2027-01-02 s-Prashants-MacBook-Pro-7bb55926: released to in-progress/. 
- 2027-01-02 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 2). 
- 2027-01-02 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 2 PASS; 1 follow-up
