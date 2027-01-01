---
id: p0f-64-closers-merge-in-own-worktree.m2-gathered.m1-live-merge-of-done-card.m1-stale-guard-and-lock-debris
title: "merge-card.sh: a taker killed inside the takeover guard blocks the card for good; a lock directory with no worktree is never cleaned"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
severity: Medium
modules: [factory/scripts/cleanup.sh, factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh, factory/standards/split-code-cards.md]
depends_on: [p0f-64-closers-merge-in-own-worktree.m2-gathered.m1-live-merge-of-done-card]
milestone: side
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2027-01-02
---

# p0f-64-closers-merge-in-own-worktree.m2-gathered.m1-live-merge-of-done-card.m1-stale-guard-and-lock-debris — takeover guard and lock debris

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: round 2 of `p0f-64-closers-merge-in-own-worktree.m2-gathered.m1-live-merge-of-done-card` (PASS), findings 1 and 2, each row word for word; follow-up cards by `review-loop.md` §Follow-up cards.
Effort: implementer Sonnet at `high`; reviewer `reviewer-code`, Opus at `high`. A fix needs a check that fails without it.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/merge-card.sh:234-239 (the `$LOCK.take` guard) | The takeover guard is a bare directory with no pid and no recovery. It is removed only by the `rmdir "$LOCK.take"` at line 239. The INT/TERM traps are set at lines 280-281, after `take_lock`, and `unlock` does not touch the guard. If a taker dies inside the guard (SIGKILL, Ctrl-C, TERM, reboot) while the stale lock is still there, the guard and the stale lock both stay. No test covers this. | Measured. I planted a stale lock and made `mkdir "$LOCK.take"` SIGKILL its parent. Run 1 exited 137 and left `c1.lock` and `c1.lock.take`. Run 2 and run 3 each exited 1 with "another merge-card.sh c1 is taking over a stale lock just now; nothing touched. Run this again." `cleanup.sh --apply` only lists `c1.lock.take` as "stray ... look at it by hand" and never removes it. Run 4 also exited 1. Every later merge of that card is refused until someone runs `rmdir` by hand, and the message advice ("Run this again") never helps. The window is a few milliseconds, and it needs a stale lock first. Nothing is lost and nothing is pushed. This is the round 1 consequence at a far lower probability, so Medium, not High. It needs a follow-up card, not a fix in this loop. |

  Done when a taker killed inside the `$LOCK.take` guard does not block later merges of the card: for example the guard holds the taker's pid and a dead pid makes it stale, or `cleanup.sh` removes a guard whose owner is dead. A test kills a taker inside the guard (stale lock planted), then a later run merges with exit 0.
- [ ] AC2 — Finding 2 (Low), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Low | factory/scripts/merge-card.sh:244-275, factory/scripts/cleanup.sh:125 | A lock directory with no worktree beside it is never removed and never reported. It appears when a run is killed between `take_lock` and `trap on_exit EXIT` (for example Ctrl-C during `git worktree add`, or SIGKILL). `cleanup.sh` skips `*.lock` in its stray scan, and the lock is removed only together with a worktree. It stays until the next merge of that card takes it over, and until then `merge/` cannot be `rmdir`ed. | A card that is never merged again keeps `merge/<id>.lock/pid` forever. There is no wrong behaviour; it is debris only. The card's Residual names SIGKILL but not this. |

  Done when `cleanup.sh` reports a lock directory with no worktree beside it and `--apply` removes it when its pid is dead (it leaves one whose pid is alive), or the run removes it on a signal; a test plants such a lock.
- [ ] AC3 — `tests/merge-card.sh` and `board-scripts.sh` pass, run to completion, each with its real count in the Pre-flight.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/cleanup.sh`, `factory/scripts/merge-card.sh`, `factory/scripts/tests/merge-card.sh` | the scripts and their checks |
| `projects/ebook-generator/board/done/p0f-64-closers-merge-in-own-worktree.m2-gathered.m1-live-merge-of-done-card.md` | §Review: the findings |

## Out of scope

- Anything else in the lock code.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-7bb55926: filed from round 2 of `p0f-64-closers-merge-in-own-worktree.m2-gathered.m1-live-merge-of-done-card` (PASS): findings 1 and 2.
