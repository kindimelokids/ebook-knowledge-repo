# Standard: Split Code Cards

## INDEX
1. [The rule](#the-rule) — main never holds a known Critical or High, and what that costs
2. [The chain and its tip](#the-chain-and-its-tip) — which cards belong; `chain.sh` lists them
3. [Closing a chain card](#closing-a-chain-card) — push, never merge, until the last card passes
4. [Starting a chain card](#starting-a-chain-card) — from the tip, never from main or the parent
5. [The base check](#the-base-check) — what the reviewer of every chain card runs
6. [The held scope](#the-held-scope) — what `claim.sh` holds back, and the HANDOFF line

Applies to a code card (one with a `card/<id>` branch in the app repo) that closes by split or
accepted limitation ([definition-of-done.md](definition-of-done.md#the-three-closures)), and to every
card that follows from it. A document card has no branch, so none of this applies to it.

## The rule

**Main never holds a known Critical or High.** The owner, 2026-12-23 (HANDOFF §Decisions): a split
code card's branch never merges with its known defect; "it waits; the fix card branches from it, and
both merge together once the fix passes". With several cards in a chain, "it" is the chain's tip
([Starting](#starting-a-chain-card)). At the [depth guard](review-loop.md#depth-guard) the
same holds for the `risk-` card (owner-delegated 2026-12-29, `p0f-26`).

The cost, stated plainly: from the split until the chain's last card passes, the scope that passed
is **off main**. After an accepted limitation it waits on the `risk-` card, the one problem three
loops did not solve. No card waits on the board, but that scope reaches main only through the chain.

## The chain and its tip

The **chain** is the code card that split or was accepted (its **root**) and every card whose
`parent:` leads back to it, through any number of steps: its `.f<n>` fix cards, theirs, the `risk-`
cards, and a `risk-` card's own fix cards. Membership is by `parent:` alone, never by id prefix:
a `risk-` card's fix card (`risk-001-z.f1-a`) does not start with `<root>.`. The one exception is a
follow-up card (`.m<n>-<slug>`, e.g. `<root>.m1-x`): never a member, even with a `parent:`, and
nor are its own fix cards (`<root>.m1-x.f1-y`): a split follow-up is the root of a chain of its own.

A chain card in `done/` is **closed**; on any other column, **open**. The **tip** (`<last>`) is the
branch a new chain card starts from: the closed card whose branch holds every other closed card's
commits, which is the one that closed most recently. Never work either out by hand; ask
`factory/scripts/chain.sh`, naming any card of the chain. Run it from the knowledge-repo checkout,
except `--check-base`, which reads `HEAD` where you stand: run that from the card's app worktree.

| Question | Command | Answer |
|---|---|---|
| Which cards, closed or open? | `chain.sh <card-id>` | `root <id>`, `closed <id>`, `open <id> <column>` lines |
| Where does a new card start? | `chain.sh --tip <card-id>` | `origin/card/<id>` |
| Does this branch hold the chain? (app worktree) | `chain.sh --check-base <card-id>` | [The base check](#the-base-check) |
| Is any other chain card open? | `chain.sh --may-merge <card-id>` | [Closing](#closing-a-chain-card) |

Exit codes (the script's header is the reference):

- **0** answered, or yes. **2** the answer is no: `--check-base` found a fault, `--may-merge` an open card.
- **1** not answerable, so never a yes. Every option: no such card, a board it cannot read, a
  `parent:` naming a card on no column, or links that loop. `--tip` and `--check-base` also: no git
  checkout, a closed card with no branch on origin, closed branches that diverge
  ([rule 6](#closing-a-chain-card)); `--check-base` also: main not found (set `FACTORY_APP_MAIN`).
- **3** the card is in no split-code chain, or its chain's root is a document card.

`--tip` and `--check-base` fetch the app repo first. If they warn that the fetch failed, their answer
comes from stale refs and is **not** a safe answer: get the fetch working and ask again.

## Closing a chain card

Whether any other chain card is open is never judged by hand, nor from the HANDOFF line: ask
`factory/scripts/chain.sh --may-merge <id>`, from the knowledge-repo checkout, **right after
`git pull --rebase` there**: it reads the local board and pulls nothing. Exit 0: no other chain card
is open. Exit 2: it prints an `open <id> <column>` line for each one still open.

1. **A chain card that closes while `--may-merge` exits 2 never merges.** That covers the root, a
   fix card that splits again, the accepted card at the depth guard, and a fix card that passes
   while another chain card is open. Push `card/<id>` to origin and leave it unmerged. Leave the
   gate's merge item **unticked**, with the open cards `--may-merge` printed beside it, whatever the
   closure, PASS included ([definition-of-done.md](definition-of-done.md#the-three-closures)).
2. **Do [the held scope](#the-held-scope) steps** before `release.sh <id> done`.
3. **The chain card that passes last merges the chain**, and it is last only when `--may-merge`
   exits 0. Who checks: its code reviewer, before the PASS, and its author again right before
   [Closing order step 2](definition-of-done.md#closing-order), which then merges its branch alone
   (it holds the tip and its own work).
4. **Some closer always merges** (owner-delegated 2026-12-29: recommended option). Two chain cards
   can close at once, each seeing the other open. So a closer that closed unmerged under rule 1,
   once its release to `done/` is pushed, pulls again and re-runs `--may-merge <id>`. On exit 0 it
   runs `git -C <app> fetch --prune origin`, then: if `origin/card/<root>` is gone, a merger already
   merged and deleted the chain, so nothing is left to do; if it is in `origin/<main>`
   (`git -C <app> merge-base --is-ancestor origin/card/<root> origin/<main>` succeeds), likewise.
   Otherwise it merges the chain then: Closing order step 2, run after the release, on the branch
   `chain.sh --tip <id>` prints, and records it in its card's handoff log. Two closers racing on one
   tip is harmless: the second merge is "Already up to date". Two that diverged get exit 1 from
   `--tip`, and rule 6 applies.
5. **Any session that finds a chain closed and unmerged merges it first.** If `chain.sh <root>`
   lists no open card and the root's branch is not in main (`claim.sh` refuses a dependent with
   "… which has not merged"), that session merges the tip (`chain.sh --tip <root>`) into main
   before anything else, as in rule 4, and records it in HANDOFF. Three paths lead here: the
   HANDOFF chain line, the claim protocol's first step, and `claim.sh`'s "which has not merged".
6. **Diverged branches are reconciled by a card, never merged by hand.** When `--tip` says the
   closed cards diverge, file a reconcile card by hand in the shape of `factory/templates/fix-card.md`:
   a code card, `parent:` the first head `--tip` names, the chain's modules. Its author starts from
   that head, merges the other heads in and resolves the conflicts; it is reviewed like a fix card,
   base check included. When it passes it is the tip, and rule 3 merges the chain.

After a merge under rule 3, 4 or 5: delete every chain branch on origin (`git push origin --delete
card/<id>`), run `cleanup.sh --card <id> --apply` for every chain card, the merger's own included
(its earlier cleanup kept its branch, unmerged then), and remove the
chain's line from HANDOFF Known gaps. Rules 4 and 5 run the merge after the release, where
[Closing order](definition-of-done.md#closing-order) runs it before; for chain cards this section
governs.

## Starting a chain card

Every chain card, fix or `risk-`, starts from the tip that `chain.sh --tip <card-id>` prints. That is
never main, and it is the parent only when the parent closed last. At the depth guard it is the
accepted card itself, the deepest one (`<root>.f1-x.f1-y`, not `<root>.f1-x`).

`worktree.sh create` reuses `card/<id>` when that branch exists, and otherwise branches from the
app checkout's current branch. So make the branch first, then create the worktree:

```sh
tip="$(factory/scripts/chain.sh --tip <child>)" &&           # e.g. origin/card/<last>
  git -C <app> branch --no-track card/<child> "$tip" &&
  factory/scripts/worktree.sh create <child>
```

The `&&`s stop the block when `--tip` fails, so `worktree.sh` never branches from main; read why in
its message (exit codes above). A fetch warning is a failure too.

**One chain card at a time** (owner-delegated 2026-12-29: recommended option). Claim a chain card
only when `chain.sh <card-id>` shows no other chain card in `in-progress/` or `review/`. Two at once
start from the same tip and their branches diverge ([rule 6](#closing-a-chain-card)). Module
exclusivity already stops this when the cards hold modules; `claim.sh` does not when they hold
`modules: []`, so this is checked by hand by the claiming session until a script does.

`--no-track` matters: without it git makes the tip's branch the child's upstream. Push the child
under its own name (`git push origin card/<child>`).

## The base check

Who checks: the **code reviewer of every chain card**, before a PASS, and the author before asking
for review. Standing in the card's app worktree, on its branch:

```sh
<knowledge-repo>/factory/scripts/chain.sh --check-base <card-id>
```

Exit 2, with `missing origin/card/<id>` or `root already on main: …` lines, is a High finding: the
branch misses a closed chain card's commits (so its merge would leave that card's fix, or scope, off
main), or the root merged early. Exit 0 prints `ok: …`. Exit 1, or a fetch warning, means the
check has not run: it is still owed, and there is no PASS without an exit 0.

## The held scope

A chain card reaches `done/` unmerged, so `done/` alone does not mean its scope is on main.
`claim.sh` therefore refuses (exit 3, `HELD`) a card that holds a module of a chain with an open
card, or that depends on a closed card of a chain that has not merged. A card of the chain is never
refused by its own chain, on either count. Membership comes from `parent:` (as `chain.sh` reads it),
never from a list, so nothing here depends on the HANDOFF line being complete. A chain counts as
merged only when origin shows it; with no origin, or a failed fetch, the card is held. (Since
`p0f-61-claim-respects-open-chains`, 2026-12-29; this replaced the hand skip rule.)

One gap is left in the script: once every chain card is closed, `claim.sh` no longer holds the
chain's modules, though the chain is still off main. [Rule 5](#closing-a-chain-card) closes it: the
first session that sees such a chain merges it before claiming anything.

The session that closes a chain card under [Closing](#closing-a-chain-card) rule 1, before its
release:

1. **Lists the chain in `board/HANDOFF.md` under Known gaps**, one line, kept until it merges:
   `Open split-code chain <root>: chain.sh <root> lists its cards. Off main until it merges; when
   chain.sh lists no open card, merge it first (split-code-cards.md rule 5).`
2. **Re-points the dependents.** Every card not in `done/` whose `depends_on` names a closed chain
   card gets one of the chain's open cards (from `chain.sh <root>`) in its place, in one board
   commit. A planner depends on a chain's open card, never on a closed one.
3. **Claims an open card of the chain next** (from `chain.sh <root>`) if it goes on working, so its
   modules stay held.

An "open split-code chain" is this standard's chain; a Phase 5 plan's "open chain on `<module>`" is
an ordinary sequence of dependencies and is not one.
