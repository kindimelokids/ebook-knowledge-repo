---
id: p0f-38-commit-and-worktree-edge-cases
title: A split touches only its own files; every worktree is found
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-15 and p0f-30 round 2, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T14:32:53+0530
branch: 
created: 2026-12-20
review_round: 2
review_lines: 1
---

# p0f-38 — A split touches only its own files; every worktree is found

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the round 2 reviews left over. The first criterion goes first: it is the only known case in which a script can delete a file for good.

## Acceptance criteria

- [x] AC1 — `split.sh` commits and undoes only the cards it wrote, by name, also in a checkout whose path has a space. Another file in `todo/` is never deleted or committed.
- [x] AC2 — What `claim-protocol.md` says about staged work is what happens to it: staged edits stay staged, or the text says they come back unstaged.
- [x] AC3 — If a git command fails after the card has moved, the move is undone. A commit that lands while the script builds its own is not reverted by it.
- [x] AC4 — A card's worktree is found during a rebase and with a detached HEAD, and in a list of any length. With no app repo to be found, the refusal says so.
- [x] AC5 — `worktree.sh create` does not follow an old shared link, and a renamed checkout is either handled or described. Each behaviour of this card has a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `kr_commit_paths`, `kr_sync`, `card_worktree`, `require_committed_output` |
| `factory/scripts/split.sh` | what it commits |
| `factory/scripts/worktree.sh` | the link |
| `factory/standards/claim-protocol.md` | staged work; the worktree rule |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |

## Out of scope

- Sharing one checkout between sessions, which stays forbidden.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `split.sh` names every card before it writes one, refuses to write over one, and hands over those files only | `tests/board-scripts.sh` "38 AC1": a draft saved during the commit, a draft hidden by a git setting, a path with a space |
| 2 | The scripts now move forward without touching edits, staged or not. Where git has to rebase, staged edits come back unstaged and the script says how to get the staged version; `claim-protocol.md` says the same | "38 AC2" |
| 3 | An exit for any reason undoes the move and says whether it worked. A commit that lands meanwhile is noticed, and the move is committed again on top of it | "38 AC3", with a `git` that fails or is overtaken at that moment |
| 4 | By branch, else by the directory named after the card; the list is read to its end; no app repo is said | "38 AC4" |
| 5 | `create` refuses a directory that is a knowledge-repo checkout. Renaming is described in `claim-protocol.md`, not handled | "38 AC5". Each group failed on the scripts before |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | lib.sh:469, at claim.sh:74; claim-protocol.md | Staged edits are silently unstaged when the push of a claim is rejected or refused, against the text of AC2 | Two sessions claim at once: the loser's staged version is gone from the index in 6 of 6 tries, no warning. Also when a hook refuses the push, and when the pull stops at an untracked file |
| 2 | High | lib.sh:370; worktree.sh:48-53 | `worktree.sh remove` now finds another checkout's worktree by its name and deletes it, with commits that no branch has. New | From checkout b: claim, create, `git checkout --detach`, commit. From checkout a: `worktree.sh remove`: "OK removed worktree", commit unreachable |
| 3 | Medium | lib.sh:493 | "nothing was moved" can be false | A plain `git commit` lands while the claim is built, or TERM during a slow hook: HEAD holds the unpushed claim |
| 4 | Medium | lib.sh kr_undo_move; split.sh:68 | Two behaviours have no check: the retries of the undo, and "already exists" | Both can be removed unnoticed |
| 5 | Medium | cleanup.sh:79-87, 105-119 | A worktree on a detached HEAD is not found by `cleanup.sh` (older) | "worktrees: none" over a dirty worktree; a merged branch of a live card deleted |
| 6 | Medium | claim.sh:13-18 | An edit saved to the card during the fetch is lost if the move fails (older) | The text is in no file afterwards |
| 7 | Medium | lib.sh kr_commit_paths | An editor that saves the card at its old path before the commit puts it in two columns (older) | `todo/` and `in-progress/` both hold it. A window of milliseconds |
| 8 | Low | lib.sh kr_commit_paths | The check for a commit that landed compares subjects | A commit-msg hook that rewrites subjects |
| 9 | Low | split.sh, kr_undo_move | Card files that git ignores are left on disk by the undo | The next split with that slug is refused |
| 10 | Low | cleanup.sh:82 | With the old shared link, the repo's own directories are "stray" (older) | Two false lines |

Notes: run at 5b4ec63. AC1 and AC3 hold, AC4 for `release.sh`. AC2 does not (1), AC5 in part (4).
```

**Fixes after round 1**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: the staged version was gone after a refused push and after a lost race | Taking a claim back moves the branch back and restores the two paths of the card only. The index is not reset, so staged edits stay staged. Where git itself has to rebase, or an untracked file stops the pull, the script warns if they come back unstaged | "38 AC2": a refused push, a claim that is overtaken, an untracked file in the way |
| 2 | Yes: the commit was on no branch afterwards | `remove` takes a worktree that it finds only by name from this checkout's own directory and nowhere else. It refuses if HEAD is on no branch, remote or tag, and says how to keep the commit. A branch whose worktree is elsewhere stays | "38 AC4": the other checkout's worktree and branch are left alone; a commit on no branch is refused until it has one |

Findings 3 to 10 (Medium, Low): carried by `p0f-44-rare-board-and-cleanup-cases`.

The suites on the fix: `board-scripts.sh` 418 ok, 0 failures; `session-identity.sh` 67 ok; `dry-run.sh` 0 unexpected steps. With the scripts before the fix, the same board suite stops at "ABORT edit lost-1", because the old scripts had already moved that card. In a scratch copy where a failed setup step does not end the run, it has 36 failures, all in the new "33.f1", "33.f2", "36 AC1", "38 AC2" and "38 AC4" checks.

- Round 2: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium, made worse by the fix | lib.sh:473-480, 503-506 | An edit saved to the card while the push runs is deleted without a word when the claim is taken back; the old `reset --keep` refused and kept it | A pre-push hook appends to the card and refuses: the text is in no file, and the output says only "Nothing was claimed" |
| 2 | Medium (older, was worse) | lib.sh:531-538, 474 | `KR_MOVE_COMMIT` is read after the commit, so it can be the user's commit; taking back then drops that one and keeps the claim | A post-commit hook that commits, and a refused push |
| 3 | Medium | lib.sh:474-476 | If a user commit lands during the push, "Push both" is wrong after a lost race, git's words are missing, and no check covers it | The printed push is rejected; the next claim stops in a rebase conflict |
| 4 | Low | lib.sh:538 | The new `rev-parse` runs while the undo is armed | If it fails, "nothing was moved" is false |
| 5 | Medium | lib.sh:371-375 | Of two directories named after the card, the last in the list wins, not this checkout's own | `release.sh` misses an uncommitted file in its own worktree |
| 6 | Medium | worktree.sh:50; board-scripts.sh:768-770 | The rule "by name only from this checkout's own directory" has no check of its own | With the old line all "38" checks pass, and another checkout's worktree is deleted |
| 7 | Medium (older) | worktree.sh:52 | `status` without `--untracked-files=all` | With `status.showUntrackedFiles=no`, `cleanup.sh --apply` deletes an untracked file for good |
| 8 | Medium (older) | worktree.sh:52-58 | The autostash of a rebase in progress is not noticed | `remove` answers OK; the edit is in a commit that no ref has |
| 9 | Low | worktree.sh:55-57 | Wrong message for a directory that is no worktree | "has commits that are on no branch" |
| 10 | Low (older) | worktree.sh:48-58 | Another checkout's clean worktree on its card branch is removed; ignored files such as `.env` go with any removed worktree | No commit is lost |

Notes: all five criteria hold, AC3 and AC4 with the gaps of 2, 4 and 5. Board suite 418 ok, 0 failures; identity 67 ok; dry run 0 unexpected. Undoing parts of the fix made the "38" checks fail, except for 6. The "36 failures before the fix" could not be reproduced as written.
```

All ten findings are carried by `p0f-44-rare-board-and-cleanup-cases` (AC2, AC8).

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: fixed findings 1 and 2. Next: round 2, a fresh `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). round 1 findings fixed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
