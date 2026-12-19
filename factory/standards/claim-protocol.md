# Standard: Claim Protocol

## INDEX
1. [Why](#why) — the race condition this prevents
2. [Claiming a card](#claiming-a-card) — the only safe sequence
3. [Losing the race](#losing-the-race) — what to do when push is rejected
4. [Releasing a card](#releasing-a-card) — the five exits
5. [Stale claims](#stale-claims) — reclaiming abandoned work
6. [Session identity](#session-identity) — who holds a claim, and releasing one made under an old name
7. [One checkout per session](#one-checkout-per-session) — never share a working tree
8. [Worktree rule](#worktree-rule) — one session, one worktree, one branch
9. [Module exclusivity](#module-exclusivity) — the planner's job

## Why

Several sessions run at once against one board. Nothing coordinates them except
git's refusal to accept a non-fast-forward push. The board directory
(`board/todo|in-progress|review|blocked|done`) is the lock table, and a commit
that moves a card file is the lock acquisition.

**The commit is the claim. An unpushed claim is not a claim.**

## Claiming a card

Use `factory/scripts/claim.sh <card-id>`. It performs, in this order:

1. `git pull --rebase` — get the current board.
2. Verify the card is still in `todo/`. If not, **abort: somebody else has it** (exit 2).
3. Verify the card's `depends_on` cards are all in `done/`. If not, abort (exit 1).
4. Record the current HEAD, so the attempt can be undone precisely.
5. `git mv` the card to `in-progress/`.
6. Stamp the frontmatter: `status`, `claimed_by`, `claimed_at`, `branch`.
7. Commit **only this card's two paths**, as `claim(<card-id>): <session-id>`.
8. `git push`. Success means the claim is yours. Rejection means only that origin
   moved — see below.

Never hand-move a card. The script exists so the sequence cannot be reordered.

## Losing the race

A rejected push means **origin advanced**, which happens whenever any session
claims, releases, or commits anything. It does **not** by itself mean you lost
this card.

So `claim.sh` does not guess. On a rejected push it:

1. rewinds to the HEAD it recorded in step 4 — undoing only its own claim commit,
   never any other local commit this session was carrying;
2. re-syncs and looks at the board again;
3. if the card is **still in `todo/`**, nobody took it, and it retries
   (up to `FACTORY_CLAIM_ATTEMPTS`, default 4);
4. if the card has **left `todo/`**, you genuinely lost: exit 2.

What you do about exit 2:

- Do **not** retry that card. Do **not** force-push. Ever.
- Pick a different card from `todo/` and claim that one.
- If `todo/` is empty, write what you observed to `board/HANDOFF.md` and stop.

Exit 1 is different: the card exists but the claim was *refused* (wrong column,
or an unmet dependency). Read the message; it names the reason.

## Releasing a card

Use `factory/scripts/release.sh <card-id> <destination>`. A card may be released
from `in-progress/`, `review/`, or `blocked/`. From the first two, only its claim
holder may release it (or a session breaking a provably stale claim); a `blocked/`
card may be unblocked by anyone, since the original session is long gone.

| From | To | Meaning | Precondition |
|---|---|---|---|
| `in-progress` | `review` | Author work complete, awaiting an independent reviewer | Output committed |
| `review` | `in-progress` | Round-1 FAIL: author fixes Critical/High only | Findings recorded on the card |
| `review` | `done` | Review passed | `VERDICT: PASS` recorded on the card **and** `definition-of-done.md` satisfied |
| `in-progress` or `review` | `blocked` | **An external dependency only** — never a review outcome | `--external` **and** a reason naming the dependency |
| `review` | `done` | Round 2 failed and the card **split**, or the finding was accepted at the depth limit | `round 2 outcome: SPLIT` or `round 2 outcome: ACCEPTED LIMITATION` written on the card by `split.sh`, **and** [its closure](definition-of-done.md#the-three-closures) satisfied |
| `in-progress` or `review` | `todo` | Abandoning cleanly — not started, or out of context | Handoff log updated; claim dropped |
| `blocked` | `todo` | The external dependency cleared; the card returns to the pool | Resolution required (`-m`); no ownership needed, since the original session is long gone |

`done/` is reachable only through `review/`; the script refuses the shortcut.

**A review outcome never sends a card to `blocked/`.** A Critical/High surviving
round 2 splits into its own card ([review-loop.md](review-loop.md#the-split)); at
the decomposition limit it is accepted and recorded. `release.sh` requires
`--external` for `blocked/` and refuses a reason that reads like a review result.

`blocked/` is for a dependency outside the factory's reach — credentials that do
not exist yet, a vendor decision, an owner choice with no sane default. Even then,
prefer proceeding under a stated assumption. A blocked card returns to `todo/`
with the resolution recorded, keeping its id and handoff log.
Release always appends to the card's **Handoff log** (`done X, next Y`), commits,
and pushes. If that push is rejected, it pulls --rebase and pushes again —
releases do not race, because only the claim holder can release.

## Stale claims

A card in `in-progress/` whose `claimed_at` is older than **24h** is stale
(`FACTORY_STALE_HOURS` overrides the threshold). `factory/scripts/cleanup.sh`
lists them; it never breaks one.

Any session may reclaim a stale card with
`release.sh <card-id> todo --force-stale -m "<why>"`. The script **re-checks
`claimed_at` itself** and refuses if the claim is not actually stale, so a live
claim cannot be evicted by passing the flag. Breaking a claim is recorded on the
card (`STALE CLAIM BROKEN by <session> (was '<owner>')`).

A card in `in-progress/` with no parseable `claimed_at` was hand-moved. Treat it
as stale and say so in the reason.

## Session identity

`claimed_by` holds the session identity, and only that identity may release the
card. The scripts resolve it in this order:

1. `FACTORY_SESSION`, if set. Optional: use it for a more readable name. Set it
   for the **whole** session, or for none of it.
2. Otherwise an identity created once per checkout, `s-<host>-<random>`, kept in
   the checkout's git directory as `factory-session`. It is never committed.

With neither available the script stops and names the fix; it never invents a name.
The identity belongs to the checkout, so a later session in the same checkout can
release what an earlier one claimed there. That is how interrupted work resumes.

**A card claimed under another name.** If *your own* session made the claim under
an earlier name (a PID-shaped `host-12345`, or `FACTORY_SESSION` set for only one
of the two commands), release it under the name in `claimed_by`. No 24h wait:

```sh
FACTORY_SESSION='<claimed_by value>' factory/scripts/release.sh <card-id> <column>
```

The identity is a label, not a credential, so nothing but this rule stops you
using it on another session's card: **never do that.** For an abandoned claim use
[`--force-stale`](#stale-claims).

**A copied or moved checkout** is refused, because a copy would share the
original's identity. The message names the file to delete.

## One checkout per session

**Two parallel sessions must never share one knowledge-repo working tree.** The
claim guarantee is git's rejection of a non-fast-forward push; two processes in
one checkout share one index and one HEAD, so one session's staged board move can
be swept into the other's commit and nothing is ever rejected.

Each parallel session gets its own clone of the knowledge repo, placed beside the
code repo so the scripts resolve `../<app>` correctly. Separate checkouts are also
what makes session identities distinct. Setting `FACTORY_SESSION` names a session;
it does not isolate one.

(`claim.sh` and `release.sh` commit only the card paths they touched, rather than
the whole board, which limits the damage — but it does not make a shared checkout
safe.)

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
