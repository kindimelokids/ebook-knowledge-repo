---
name: cleanup
description: Leave the repos clean after a card, and sweep weekly. Use at the end of every card before releasing it to done, and for the scheduled janitor sweep. Covers branches, worktrees, temp files, stale claims, dead code, and stale docs.
---

# Skill: Cleanup

## INDEX
1. [After every card](#after-every-card) — the mandatory checklist
2. [The script](#the-script)
3. [Weekly sweep](#weekly-sweep) — janitor only
4. [What cleanup may never do](#what-cleanup-may-never-do)
5. [Report](#report)

## After every card

Cleanup is part of the [definition of done](../../standards/definition-of-done.md).
A card with a merged branch and a worktree still on disk is not done.

- [ ] Branch merged into the app repo's main branch, then **deleted** (local and remote).
- [ ] Worktree removed: `factory/scripts/worktree.sh remove <card-id>`.
- [ ] Temp files, scratch scripts, and generated artifacts not meant to be committed: deleted.
- [ ] Claim released: card moved out of `in-progress/` via `release.sh`.
- [ ] Card handoff log updated with what was done and what is next.
- [ ] No `TODO` left without a card id next to it.
- [ ] Debug logging, commented-out code, and dead branches of code: removed.

## The script

```sh
factory/scripts/cleanup.sh            # report only; changes nothing
factory/scripts/cleanup.sh --apply    # performs the safe removals
factory/scripts/cleanup.sh --card <id> --apply
```

It reports: merged branches, orphaned worktrees, stale claims (>24h),
untracked scratch files, and cards in `in-progress/` whose branch is gone.
Without `--apply` it only prints. Read the report before applying.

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
5. **Index drift** — directories whose `INDEX.md` does not list every file present.

The janitor **files cards**; it does not delete code. The only things it removes
directly are merged branches, orphaned worktrees, and untracked temp files.

## What cleanup may never do

- Delete anything untracked that it did not create, outside known scratch paths.
- Force-push, rewrite history, or delete an unmerged branch.
- Break a live claim (see [claim-protocol](../../standards/claim-protocol.md#stale-claims)).
- Delete an ADR, a card, or a handoff — superseded records stay, with pointers.
- "Tidy" code as a side effect. Code changes need their own card and review.

## Report

Append the sweep result to `board/HANDOFF.md` under Known gaps, and file one card
per actionable finding. A sweep that finds nothing still records that it ran, with
the date — otherwise nobody can tell the difference between clean and unswept.
