---
name: cleanup
description: Leave the repos clean after a card, and sweep weekly. Use right after releasing a card to done, and for the scheduled janitor sweep. Covers branches, worktrees, temp files, stale claims, dead code, and stale docs.
---

# Skill: Cleanup

## INDEX
1. [After every card](#after-every-card) — the mandatory checklist
2. [The script](#the-script)
3. [Weekly sweep](#weekly-sweep) — janitor only
4. [What cleanup may never do](#what-cleanup-may-never-do)
5. [Report](#report)

## After every card

When it runs, relative to the review, the merge and `done/`:
[definition-of-done.md](../../standards/definition-of-done.md#closing-order).

**Before `release.sh <id> done`, by hand:**

- [ ] Code card: branch merged into the app repo's main branch and pushed, or only pushed after a
      split ([split-code-cards.md](../../standards/split-code-cards.md#closing-a-chain-card)).
- [ ] Temp files, scratch scripts and generated files not meant to be committed: deleted. No
      script does this; `cleanup.sh` only lists untracked files.
- [ ] Debug logging, commented-out code and dead branches of code: removed.
- [ ] No `TODO` left without a card id next to it.
- [ ] Card handoff log says what was done and what is next.

**Right after, by script:** `factory/scripts/cleanup.sh --card <id> --apply`

- [ ] Run again without `--apply`, it ends with `findings: 0`. (The run that removes things
      counts them as findings.)

## The script

```sh
factory/scripts/cleanup.sh            # report only; changes nothing
factory/scripts/cleanup.sh --apply    # performs the safe removals
factory/scripts/cleanup.sh --card <id> --apply
```

It reports stale claims (>24h), worktrees whose card is done, merged card branches, code
cards whose branch is missing, untracked files in both repos, and indexes that no longer
match their directory (only without `--card`). Read the report before applying.

With `--apply` it removes three things: a clean worktree whose card is in `done/` or no
longer exists, git's record of a worktree that is already gone, and a **local** `card/*`
branch that is merged. It also brings a clean board up to date first. It never touches a
remote branch. Nothing here pushes card branches, so there is one only if you pushed it;
then delete it yourself, after the merge; after a split, every branch of the chain.

A plain report fetches from origin and changes nothing else. If the board is behind, it
says by how many commits.

## Weekly sweep

Run by the `janitor` agent, producing one report card, never silent edits.

1. **Dead code** — exported symbols with no importer; files no module map entry
   mentions. Report; deletion needs a card.
2. **Stale docs** — docs referencing paths that no longer exist, decisions
   superseded by a later ADR, handoffs older than the current phase.
3. **Stale claims** — cards in `in-progress/` older than 24h, with the owning
   session id and the last commit on their branch.
4. **Orphans** — worktrees with no card, branches with no card, cards pointing at
   deleted branches.
5. **Index drift** — what `cleanup.sh` lists: a file or directory an `INDEX.md` does not name,
   a wrong line count, a setting missing from `factory/INDEX.md`.

The janitor **files cards**; it does not delete code. It removes only what
`cleanup.sh --apply` removes, and temp files it made itself.

## What cleanup may never do

- Delete anything untracked that it did not create.
- Force-push, rewrite history, or delete an unmerged branch.
- Break a live claim (see [claim-protocol](../../standards/claim-protocol.md#stale-claims)).
- Delete an ADR, a card, or a handoff — superseded records stay, with pointers.
- "Tidy" code as a side effect. Code changes need their own card and review.

## Report

Append the sweep result to `board/HANDOFF.md` under Known gaps, and file one card
per actionable finding. Name every branch, worktree and temp file that was removed: none of
them leaves a commit behind. A sweep that finds nothing still records that it ran, with
the date — otherwise nobody can tell the difference between clean and unswept.
