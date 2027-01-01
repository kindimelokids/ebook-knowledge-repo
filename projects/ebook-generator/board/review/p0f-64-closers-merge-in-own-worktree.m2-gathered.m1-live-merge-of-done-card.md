---
id: p0f-64-closers-merge-in-own-worktree.m2-gathered.m1-live-merge-of-done-card
title: "cleanup.sh must not remove a live merge of a done card; merge-card.sh double-run window; exit 7 row in split-code-cards.md"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
severity: Medium
modules: [factory/scripts/cleanup.sh, factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh, factory/standards/split-code-cards.md]
depends_on: [p0f-64-closers-merge-in-own-worktree.m2-gathered]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2027-01-02T01:27:41+0530
branch: 
created: 2027-01-02
review_round: 1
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

| AC | Evidence | Met |
|----|----------|-----|
| AC1 | `tests/merge-card.sh` "m2.m1 AC1": merge with a waiting suite and its card in done/; `cleanup.sh --apply` and `--card c1 --apply` leave the worktree and say `live merge:`; the merge ends 0 and origin has the card; a merge that stops drops its lock; a stale lock (dead PID) does not protect and goes with the worktree | yes |
| AC2 | "m2.m1 AC2": a fake `mkdir` makes `$M` with a file first (the other closer): exit 1, "already exists", file untouched, suite never ran; a second merge of the same card while one runs: exit 1 "already running", the first keeps its worktree and merges 0 | yes |
| AC3 | "m2.m1 AC3": the exit 7 row of `split-code-cards.md` names 130 and 143 | yes |
| AC4 | `tests/merge-card.sh`: 467 ok, 0 failures; `tests/board-scripts.sh`: 1046 ok, 0 failures; each run to completion under /bin/bash 3.2, one at a time | yes |

- Mutant: cleanup.sh live check replaced by `false`: killed by "AC1 cleanup --apply leaves the worktree of a running merge" (6 checks)
- Mutant: cleanup.sh live check without `kill -0` (any lock protects): killed by "AC1 a stale lock (dead pid) does not protect"
- Mutant: merge-card.sh `mkdir "$M"` claim replaced by `false`: killed by "AC2 the directory was made by another closer" (4 checks)
- Mutant: merge-card.sh running-lock check replaced by `false`: killed by "AC2 ... it names the running merge" and "the first one's worktree stays"
- Mutant: `unlock` dropped from the exit trap: killed by "AC1 a merge that stops keeps the worktree, and drops its lock" (added after it survived)
- Mutant: `unlock` dropped from done_merged: killed by "AC1 the worktree, its lock and merge/ are gone"
- Residual: a merge killed with SIGKILL leaves a stale lock; the next merge of the card replaces it and cleanup removes it with the worktree.

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-02, 1 item fixed (a surviving mutant got its test).

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-7bb55926: filed from round 1 of `p0f-64-closers-merge-in-own-worktree.m2-gathered` (PASS): findings 1, 3, 4.
- 2027-01-02 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
