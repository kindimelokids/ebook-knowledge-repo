---
id: p0f-15-review-release-artifact-check
title: Check the artifact is committed before a card can enter review/
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 2, 2026-12-19 (finding 7)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:40:25+0530
branch: card/p0f-15-review-release-artifact-check
review_round: 2
---

# p0f-15-review-release-artifact-check — Check the artifact is committed before a card can enter review/

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`in-progress -> review` carries the precondition "Output committed", but `require_clean_board` inspects only the board directory, so nothing checks the artifact. An author who writes `research/competitors.md` and forgets to commit it releases to `review/` successfully; the reviewer, working in its own clone, pulls and finds no file, returns BLOCKED, and a whole review round is spent on nothing.

## Acceptance criteria

- [x] AC1 — Releasing to `review/` is refused while the repo has uncommitted or untracked changes outside the board, naming the paths.
- [x] AC2 — The refusal does not fire for a card whose output legitimately lives in the app repo; that case is handled or explicitly excluded with a reason.
- [x] AC3 — The other transitions (`todo`, `blocked`, `in-progress`) are unaffected, since abandoning a card must stay possible with a messy tree.
- [x] AC4 — A regression test releases with an uncommitted artifact and asserts the refusal.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/release.sh` | the transition |
| `factory/scripts/lib.sh` (`require_clean_board`) | the narrow check |
| `factory/standards/claim-protocol.md` | the stated precondition |

## Out of scope

- Auto-committing the author's work.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `release.sh` lists the uncommitted and untracked paths and refuses | `tests/board-scripts.sh` "15 AC1" |
| 2 | For a card that changes the app repo, its worktree is checked instead; for `both`, both. Another repo's mess does not stop it | "15 AC2" |
| 3 | Abandoning failed with an edited file around, because the pull refused. It now keeps the edits | "15 AC3" |
| 4 | 9 checks fail on the old scripts | "15 AC1" |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | lib.sh:249; release.sh:167/186; claim.sh:47/58 | AC3 does not hold when a new file is staged: the commit is refused after the card has moved. A regression; the old script refused at the pull and changed nothing | Reproduced: exit 1, the card staged in todo/ here and still in in-progress/ on origin; every later claim or release refuses; discarding with a hard reset would delete the staged file |
| 2 | High | lib.sh:308; tests/board-scripts.sh | No check covers that a lost claim's undo keeps uncommitted edits | With `--keep` put back to `--hard` the suite still passes, and an edit is erased |
| 3 | Medium | lib.sh:249-250 | When autostash cannot reapply the edits, git pull still succeeds and the script stops half-way as in 1 | Reproduced with a conflicting edit; it survives in git stash |
```

**Fixes after round 1**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: new file staged, then `claim` and `release`; both stopped half-way | `kr_commit_paths` builds the commit from HEAD and the card's own paths, in an index of its own. Other staged files stay staged and stay out. If git refuses the commit, the move is undone | Five checks "15 AC3" with a staged file, and five with a commit hook that refuses; they fail on the round 1 scripts |
| 2 | Yes: with `--hard` the suite passed | None to the script. Two checks added | With `--hard` put back, both checks fail |

- Round 2: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | lib.sh:297, 364; claim-protocol.md:176-177 | Staged edits to tracked files do not stay staged, although the standard says so: autostash puts them back without the index | v2 staged and v3 in the working tree: after a claim the index holds HEAD's version. Working-tree content is never lost |
| 2 | Medium | lib.sh:378-393; split.sh:160, 272 | `split.sh` hands over all of `todo/`; a refused commit then cleans all of it | An untracked draft in `todo/` is deleted for good, if the commit is refused and either `status.showUntrackedFiles=no` is set or the draft was saved in that moment. Not High: unlikely, and neither the setting nor a hook exists here |
| 3 | Medium | split.sh:160 | An unquoted path breaks `split.sh --accept` in a checkout whose path has a space; the undo fails too | Exit 1, "nothing was moved", and a risk card stays staged |
| 4 | Low | claim.sh:48-58; release.sh:171-189 | The undo does not cover a failure between the move and the commit (older) | `index.lock` held in that moment: the card is half moved |
| 5 | Low | lib.sh:377-379 | A commit landing between reading HEAD and committing is reverted by the script's commit | Reproduced by injection only; 12 pairs of real claims never hit it |

Round 1: both High findings are gone, checked by reproduction and by undoing each fix. AC1 to AC4 met. All three suites pass at 494f7d1.
```

Medium and Low findings are carried by `p0f-33-claim-release-split-leftovers` (finding 3, if the fix of finding 1 does not cover it).

Round 2: all five findings are carried by `p0f-38-commit-and-worktree-edge-cases`.

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-2 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. The undo of a lost claim now keeps edits in progress (`--keep`, was `--hard`). Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL, fixing
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: fixed both High findings. Finding 3 is fixed under `p0f-33`. Next: round 2, a fresh `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
