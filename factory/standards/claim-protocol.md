# Standard: Claim Protocol

## INDEX
1. [Why](#why) — the race condition this prevents
2. [Claiming a card](#claiming-a-card) — the only safe sequence
3. [Losing the race](#losing-the-race) — what to do when push is rejected
4. [Releasing a card](#releasing-a-card) — the four exits
5. [Stale claims](#stale-claims) — reclaiming abandoned work
6. [Worktree rule](#worktree-rule) — one session, one worktree, one branch
7. [Module exclusivity](#module-exclusivity) — the planner's job

## Why

Several sessions run at once against one board. Nothing coordinates them except
git's refusal to accept a non-fast-forward push. The board directory
(`board/todo|in-progress|review|blocked|done`) is the lock table, and a commit
that moves a card file is the lock acquisition.

**The commit is the claim. An unpushed claim is not a claim.**

## Claiming a card

Use `factory/scripts/claim.sh <card-id>`. It performs, in this order:

1. `git pull --rebase` — get the current board.
2. Verify the card is still in `todo/`. If not, abort: somebody else has it.
3. Verify the card's `Depends on:` cards are all in `done/`. If not, abort.
4. `git mv` the card to `in-progress/`.
5. Stamp the card's frontmatter: `claimed_by`, `claimed_at`, `branch`.
6. Commit with message `claim(<card-id>): <session-id>`.
7. `git push`. **If the push is rejected, you lost.** See below.

Never hand-move a card. The script exists so the sequence cannot be reordered.

## Losing the race

A rejected push means another session claimed the same card microseconds earlier.

- `claim.sh` resets your local state (`git reset --hard @{u}` after a fresh fetch).
- Do **not** retry the same card. Do **not** force-push. Ever.
- Pick a different card from `todo/` and claim that one.
- If `todo/` is empty, write what you observed to `board/HANDOFF.md` and stop.

## Releasing a card

Use `factory/scripts/release.sh <card-id> <destination>`. A card may only be
released from `in-progress/` or `review/`, and only by its claim holder.

| From | To | Meaning | Precondition |
|---|---|---|---|
| `in-progress` | `review` | Author work complete, awaiting an independent reviewer | Output committed |
| `review` | `in-progress` | Round-1 FAIL: author fixes Critical/High only | Findings recorded on the card |
| `review` | `done` | Review passed | `VERDICT: PASS` recorded on the card **and** `definition-of-done.md` satisfied |
| either | `blocked` | Critical/High survived round 2, or an external blocker | Reason required (`-m`) |
| either | `todo` | Abandoning cleanly — not started, or out of context | Handoff log updated; claim dropped |

`done/` is reachable only through `review/`; the script refuses the shortcut.
Release always appends to the card's **Handoff log** (`done X, next Y`), commits,
and pushes. If that push is rejected, it pulls --rebase and pushes again —
releases do not race, because only the claim holder can release.

## Stale claims

A card in `in-progress/` whose `claimed_at` is older than **24h** is stale.
`factory/scripts/cleanup.sh` lists them. Any session may reclaim a stale card by
running `release.sh <card-id> todo --force-stale`, which records who broke the
claim and why. Never silently steal a live claim.

## Worktree rule

One session = one git worktree = one branch, in the **code repo**, never in the
knowledge repo.

- Create: `factory/scripts/worktree.sh create <card-id>` →
  branch `card/<card-id>`, worktree `../<app>-wt/<card-id>`.
- Remove: `factory/scripts/worktree.sh remove <card-id>` — after merge, as part of cleanup.
- The knowledge repo is edited on `master` directly: it is the shared board, and
  board moves must be visible to every session immediately.

## Module exclusivity

Every card declares `Modules touched:`. The planner must never place two cards
that touch the same module in a position where they can be claimed concurrently.
If two cards overlap, they belong in sequential phases of the plan table, with
the later one declaring `Depends on:` the earlier.

A session that discovers it needs to edit a module its card did not declare must
stop, release the card to `todo/` with the discovery in the handoff log, and let
the planner re-cut it.
