# Standard: Claim Protocol

## INDEX
1. [Why](#why) — the race condition this prevents
2. [Claiming a card](#claiming-a-card) — the only safe sequence, then reading tight
3. [Exit codes](#exit-codes) — what `claim.sh` told you, and what to do about it
4. [Losing the race](#losing-the-race) — what to do when push is rejected
5. [Kept copies](#kept-copies) — the `.git/factory-kept.*` files an undone move leaves
6. [Releasing a card](#releasing-a-card) — every legal move
7. [Stale claims](#stale-claims) — reclaiming abandoned work
8. [Session identity](#session-identity) — who holds a claim, and releasing one made under an old name
9. [One checkout per session](#one-checkout-per-session) — never share a working tree
10. [Worktree rule](#worktree-rule) — one session, one worktree, one branch
11. [Module exclusivity](#module-exclusivity) — the planner's job, checked again at claim time

## Why

Several sessions run at once against one board. Nothing coordinates them except
git's refusal to accept a non-fast-forward push. The board directory
(`board/todo|in-progress|review|blocked|done`) is the lock table, and a commit
that moves a card file is the lock acquisition.

**The commit is the claim. An unpushed claim is not a claim.**

## Claiming a card

**First, merge any split-code chain that waits for it:** if HANDOFF Known gaps lists an open split-code chain, `chain.sh <root>` shows no open card, and `chain.sh --merged <root>` exits 2 (not merged; exit 1 is no answer, so merge nothing until it is fixed), merge it before claiming ([split-code-cards.md](split-code-cards.md#closing-a-chain-card) rule 5). If you cannot finish that merge, do not merge by guesswork and do not claim a card on the chain's modules: leave the chain held and pick a card off those modules. What to file follows what `merge-card.sh` stopped on, and rule 5's table has each cause: a reconcile card (rule 6) for a conflict with main that needs review, or tests that fail only on the merge, whichever module they are of; a bug card for an install failure, a suite that rewrites files, or a test that fails on main alone; no card, only a note on the HANDOFF chain line and a word to the owner, for a merge commit git cannot make or an origin that declines the push (no right to push main), and for exit 7 or exit 1 after the same stop twice (run it again first).

**One chain card at a time.** A card of a split-code chain is claimed only when no other card of its chain is in `in-progress/` or `review/` ([split-code-cards.md](split-code-cards.md#starting-a-chain-card)). `claim.sh` refuses it (exit 3, naming the card in flight), whatever the modules of the two cards; nothing is checked by hand. If you find two chain cards in flight anyway, claim no third, and record it in HANDOFF Known gaps: the second to close is reconciled by a card (rule 6).

Use `factory/scripts/claim.sh <card-id>`. It performs, in this order:

1. `git pull --rebase` — get the current board.
2. Verify the card is still in `todo/`. If not, **abort: somebody else has it** (exit 2).
3. Verify the card's `depends_on` cards are all in `done/`. If not, abort (exit 1).
4. Verify no card in `in-progress/` or `review/` holds one of its `modules`, a path under
   it or a folder over it ([Module exclusivity](#module-exclusivity)). If one does, abort (exit 3).
5. Verify no split-code chain holds the card back (the paragraphs above): exit 3 if one does,
   exit 1 if the chains cannot be read.
6. Record the current HEAD, so the attempt can be undone precisely.
7. `git mv` the card to `in-progress/`.
8. Stamp the frontmatter: `status`, `claimed_by`, `claimed_at`, and `branch` if the card
   changes the app repo.
9. Commit **only this card's two paths**, as `claim(<card-id>): <session-id>`.
10. `git push`. Success means the claim is yours. A rejection means only that origin
   moved; see below.

Never hand-move a card. The script exists so the sequence cannot be reordered.

**After the claim, read tight.** Load only the card's `Files to load`, and of each only the section it
names (`file.md §Heading`). Keep command output short: `head`, `grep -n` or `sed -n` ranges, never a
whole-file dump of a file over 100 lines. Re-reading context is most of what a card costs.

## Exit codes

| Code | Printed as | Means | Do |
|---|---|---|---|
| 0 | `OK` | Claimed and pushed. The card is yours. (In a checkout with no `origin` it is only committed: the script warns, and no other session can see the claim). A code card's claim may print a `WARN` naming paths outside its `modules:` (app paths in backticks in its Files to load, test files in its acceptance criteria, or tests on main that import a module it declares); the claim stands | Work on it; on a `WARN`, widen `modules:` before work starts, or release for a re-cut |
| 1 | `FAIL` | Refused, and nothing was claimed: no such card, an unmet dependency, uncommitted board changes, a list that cannot be read on this card or on one in flight, an unreadable split-code chain (a `parent:` naming a card on no column, or links that loop: a board fault that stops every card declaring a module or a dependency, and does not clear by itself), an unusable setting or session name (a `FACTORY_APP_MAIN` that names no branch of the app's origin included), or git could not fetch, combine your edits with origin's, commit or push | Read the message, which names the cause. Retrying without fixing it gives the same answer; for a chain fault, fix the `parent:` line or file a bug card for it, then claim again |
| 2 | `LOST` | The card is not in `todo/`, so somebody else has it. Or origin moved at every attempt | Pick a different card; never retry this one at once |
| 3 | `HELD` | Nobody has this card, but a card in flight holds one of its modules, or a split-code chain holds it back (a module of a chain that has not merged, whether a card of it is open or all its cards are closed; a dependency on a closed card of a chain that has not merged; a chain whose merge cannot be seen (no `origin`, or a failed fetch) counts as not merged; or the card is itself a chain card while another card of its chain is in `in-progress/` or `review/`) | Wait for the card it names, or pick a different one. If it says the chain "has not merged", `chain.sh <root>` shows no open card and `chain.sh --merged <root>` exits 2, merge the chain first ([split-code-cards.md](split-code-cards.md#closing-a-chain-card) rule 5); if you cannot finish the merge, leave the chain held and pick a card off its modules; the card to file, if any, depends on the cause (a reconcile card, a bug card, or none: the first step above and rule 5's table) |

## Losing the race

A rejected push means **origin advanced**, which happens whenever any session
claims, releases, or commits anything. It does **not** by itself mean you lost
this card.

So `claim.sh` does not guess. On a rejected push it:

1. rewinds to the HEAD it recorded in step 6 — undoing only its own claim commit,
   never any other local commit this session was carrying;
2. re-syncs and looks at the board again;
3. if the card is **still in `todo/`**, nobody took it, and it retries
   (up to `FACTORY_CLAIM_ATTEMPTS`, default 4);
4. if the card has **left `todo/`**, you genuinely lost: exit 2.

A push can also fail for a reason that is no race: no access, a refusing hook, no network.
Then nothing is retried. The script undoes the claim, prints git's own words, and exits 1.

What you do about exit 2:

- Do **not** retry that card. Do **not** force-push. Ever.
- Pick a different card from `todo/` and claim that one.
- If `todo/` is empty, write what you observed to `board/HANDOFF.md` and stop.

## Kept copies

A script that moves a card and then has to undo the move (a refused push, a git that failed)
puts the card back as `HEAD` has it. If somebody saved or staged an edit of one of its files
meanwhile, that edit is not the script's own work: before the file is replaced, the script
copies it to `.git/factory-kept.<pid>.<n>.<column>.<card>.md` in this checkout and prints the
path (`kept: ...`). If the copy cannot be made, the file is **not** replaced, and the message
says so. Nothing the script wrote itself is copied.

These files hold somebody's work, so no script deletes them. `cleanup.sh` lists them in its
"kept copies of edits" section; compare each with the card, keep what you need, and delete the file.

## Releasing a card

Use `factory/scripts/release.sh <card-id> <destination>`. A card may be released
from `in-progress/`, `review/`, or `blocked/`. From the first two, only its claim
holder may release it (or a session breaking a provably stale claim); a `blocked/`
card may be unblocked by anyone, since the original session is long gone.

| From | To | Meaning | Precondition |
|---|---|---|---|
| `in-progress` | `review` | Author work complete, awaiting an independent reviewer | Pre-flight done. Output committed: the script checks the repo the card changes. Not a third round |
| `review` | `in-progress` | Round-1 FAIL: author fixes Critical/High only. Or BLOCKED: author supplies what was missing | Verdict recorded on the card. Refused once both rounds are graded: split instead |
| `review` | `done` | Review passed | `VERDICT: PASS` [recorded on the card](review-loop.md#the-verdict) **and** the whole of [definition-of-done.md](definition-of-done.md) satisfied |
| `in-progress` or `review` | `blocked` | **An external dependency only** — never a review outcome | `--external` **and** a reason naming the dependency |
| `review` | `done` | Round 2 failed and the card **split**, or the finding was accepted at the depth limit | `round 2 outcome: SPLIT` or `round 2 outcome: ACCEPTED LIMITATION` written on the card by `split.sh`, **and** the whole of [definition-of-done.md](definition-of-done.md) satisfied, including [its closure](definition-of-done.md#the-three-closures) |
| `in-progress` or `review` | `todo` | Abandoning cleanly: not started, or out of context. Works with uncommitted edits around | Handoff log updated; claim dropped. Refused once both rounds are graded |
| `blocked` | `todo` | The external dependency cleared; the card returns to the pool | Resolution required (`-m`); no ownership needed, since the original session is long gone |
| `todo` | `done` | **Folded**: a product document card's Medium/Low follow-up whose content is now in a `known-issues-*.md` list. A different form: `release.sh --folded <list> -m 'folded into <list-name>' <card-id>...` | The card is unclaimed and in `todo/`; the script refuses a code card, a factory card (phase 0, or a module in `factory/`, `.claude/`, `AGENTS.md` or `CLAUDE.md`) and any card whose `phase:` is missing, empty or not 1-5 (6-8, or `<0-8>` as the template has it); each id is named once; the list exists inside this checkout, is named `known-issues-*.md`, and holds each id; the note names the list. One commit and one push for all ids; one bad id moves none. Writes `## Review — outcome: FOLDED into <list>` and a handoff line: the [fourth closure](definition-of-done.md#the-three-closures) |

`done/` is reachable only through `review/`; the script refuses the shortcut. The one exception is the `--folded` form above, which never takes a claimed card or a card in any other column. A card leaves
`review/` for any column only with a verdict for its round, or with `--ungraded -m '<why>'` if
nobody graded it: see [review-loop.md](review-loop.md#the-loop).

**A review outcome never sends a card to `blocked/`.** A Critical/High surviving
round 2 splits into its own card ([review-loop.md](review-loop.md#the-split)); at
the decomposition limit it is accepted and recorded. `release.sh` requires
`--external` for `blocked/` and refuses a reason that reads like a review result.

`blocked/` is for a dependency outside the factory's reach — credentials that do
not exist yet, a vendor decision, an owner choice with no sane default. Even then,
prefer proceeding under a stated assumption. A blocked card returns to `todo/`
with the resolution recorded, keeping its id and handoff log.

Release always appends to the card's **Handoff log** (`done X, next Y`), commits,
and pushes. If origin moved, it pulls --rebase and pushes again: releases do not race,
because only the claim holder can release. Any other push failure is printed in git's words.

The order of closing a card, with merge and cleanup, is in
[definition-of-done.md](definition-of-done.md#closing-order).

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

An old name that `FACTORY_SESSION` would not accept, such as one with a space, is given
with `--claimed-as '<claimed_by value>'` instead. `release.sh` prints the right command,
with your own flags in it, whenever it refuses on ownership. `--claimed-as` is for your own
card, so it cannot be combined with `--force-stale`.

The identity is a label, not a credential, so nothing but this rule stops you
using it on another session's card: **never do that.** For an abandoned claim use
[`--force-stale`](#stale-claims).

**A copied or moved checkout** is refused, because a copy would share the
original's identity. The message names the file to delete. Reaching one checkout by
another spelling of its path, or through a symlink, is fine. **One copy is not noticed:** a
checkout synced or restored to the same path on another machine keeps the identity. Delete
`.git/factory-session` in the copy before using it.

## One checkout per session

**Two parallel sessions must never share one knowledge-repo working tree.** The
claim guarantee is git's rejection of a non-fast-forward push; two processes in
one checkout share one index and one HEAD, so one session's staged board move can
be swept into the other's commit and nothing is ever rejected.

Each parallel session gets its own clone of the knowledge repo, placed beside the
code repo so the scripts resolve `../<app>` correctly. Separate checkouts are also
what makes session identities distinct. Setting `FACTORY_SESSION` names a session;
it does not isolate one.

(The scripts commit only the card they move. Anything else that is staged stays out of the
commit, and stays staged. One exception: when this checkout has commits of its own and origin
moved, or origin changed a file you are editing or added one you have untracked, git puts staged edits back unstaged; the script
then says how to get the staged version. None of this makes a shared checkout safe.)

Every commit a script makes for a move ends with a line `Factory-Move: <pid>-<try>-<random>`, made up
for that one commit. The script finds its own commit by that line, as a whole line, in the whole reflog of
HEAD (the oldest entry that holds it; an amend keeps the line and comes later), so a hook, a
`git commit -C HEAD` or an amend cannot be taken for it, and a reflog that is short, trimmed or
expiring does not matter. The commit runs with `core.logAllRefUpdates=always`, so the entry is there
even where the setting is off. If no entry holds the line (a hook wiped the reflog), nothing proves which
commit is ours: the script refuses, names what to look at, and drops nothing. It drops only a commit it can
prove is its own and still the newest; when that is not so (yours amended or covered it), it refuses, names
the commit, and drops nothing. Leave the line in if you amend that commit.

A refused commit that was built without a commit that landed before it takes that commit's files back, and
`git push` would publish the deletion. The script first repairs it: if every file that landed is, staged and on
disk, exactly as it landed (yours, not edited since), it puts them back in HEAD with one commit of its own
on top ("restore what landed before ..."), so nothing of yours is left only staged. This run still pushes
nothing; the next `claim.sh`, `release.sh` or `split.sh` of the checkout pushes it all. If any file differs
(you edited it since), nothing is touched, and the refusal says which file and why. Then it writes
`.git/factory-no-push` (the git dir of this checkout): the paths that landed, and the state the refused commit
leaves them in. Every later `claim.sh`, `release.sh` and `split.sh` in that checkout stops at its first step while
HEAD still has one of those states, naming the files, and nothing is pushed. It lets go by itself once HEAD has
none of them, whichever way you got there (put the files back and commit; rebase; drop the commit). To publish
anyway, delete the file. A plain `git push` by hand is not stopped.

When a push is refused because origin moved, the way to keep the commit is `git pull --rebase --autostash`
and then `git push`; a bare `git push` is refused again.

## Worktree rule

One session = one git worktree = one branch, in the **code repo**, never in the
knowledge repo.

- Create: `factory/scripts/worktree.sh create <card-id>` →
  branch `card/<card-id>`, worktree `../<app>-wt/<your checkout>/<card-id>`. It prints the path.
- Inside it, `../knowledge-repo` is a link to the checkout that made it, so the scripts, the
  agents and the skills you reach from there are your own session's.
- Do not rename or move a checkout that has worktrees: their link would lead nowhere, or to
  whatever takes the old name. Remove the worktrees first (the branches stay), then create
  them again.
- Closing: `factory/scripts/merge-card.sh <card-id>` merges in a throwaway worktree of its own, never in the shared
  `../ebook-app` checkout ([definition-of-done.md](definition-of-done.md#merging-in-your-own-worktree)).
- Only cards whose `repo` names the app repo have a branch. Others leave `branch` empty.
- Remove: `cleanup.sh` does it, as the last step of
  [closing a card](definition-of-done.md#closing-order). Files that git ignores, such as
  `.env`, go with the worktree; everything else has to be committed first.
- The knowledge repo is edited on `master` directly: it is the shared board, and
  board moves must be visible to every session immediately.

## Module exclusivity

Every card declares `Modules touched:`. The planner must never place two cards
that touch the same module in a position where they can be claimed concurrently.
If two cards overlap, they belong in sequential phases of the plan table, with
the later one declaring `Depends on:` the earlier.

`claim.sh` checks it again (exit 3), because a bug card goes straight to `todo/` without
meeting the planner. A card in `review/` still holds its modules: a FAIL sends it back to
its author without a new claim.

A module entry is a path, and a folder entry holds every path under it. `claim.sh` compares
entries on whole path segments: `a/b` and `a/b/c.ts` are one module, so two cards declaring
them cannot be in flight together; `a/b` and `a/bc.ts` are two, and so are `a/b/c.ts` and
`a/b/d.ts`. A trailing `/` changes nothing. The same holds for the modules of a split-code
chain ([split-code-cards.md](split-code-cards.md)). A card therefore names the narrowest
paths it edits: a file, not its folder, unless it edits the folder's files broadly.

A session that discovers it needs to edit a module its card did not declare must
stop, release the card to `todo/` with the discovery in the handoff log, and let
the planner re-cut it.
