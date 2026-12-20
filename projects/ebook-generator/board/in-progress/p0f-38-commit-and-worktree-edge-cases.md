---
id: p0f-38-commit-and-worktree-edge-cases
title: A split touches only its own files; every worktree is found
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-15 and p0f-30 round 2, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T14:32:53+0530
branch: 
created: 2026-12-20
review_round: 1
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

- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL
