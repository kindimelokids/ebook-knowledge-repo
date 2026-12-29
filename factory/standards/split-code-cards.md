# Standard: Split Code Cards

## INDEX
1. [The rule](#the-rule) — main never holds a known Critical or High, and what that costs
2. [The chain and its tip](#the-chain-and-its-tip) — which cards belong; `chain.sh` lists them
3. [Closing a chain card](#closing-a-chain-card) — push, never merge, until the last card passes
4. [Starting a chain card](#starting-a-chain-card) — from the tip, never from main or the parent
5. [The base check](#the-base-check) — what the reviewer of every chain card runs
6. [The held scope](#the-held-scope) — dependents and modules: the rule now, and the script later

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
follow-up card (`.m<n>-<slug>`, e.g. `<root>.m1-x`): never a member, even with a `parent:`.

A chain card in `done/` is **closed**; on any other column, **open**. The **tip** (`<last>`) is the
branch a new chain card starts from: the closed card whose branch holds every other closed card's
commits, which is the one that closed most recently. Never work either out by hand; ask
`factory/scripts/chain.sh`, from the knowledge-repo checkout, naming any card of the chain:

| Question | Command | Answer |
|---|---|---|
| Which cards, closed or open? | `chain.sh <card-id>` | `root <id>`, `closed <id>`, `open <id> <column>` lines |
| Where does a new card start? | `chain.sh --tip <card-id>` | `origin/card/<id>` |
| Does this branch hold the chain? | `chain.sh --check-base <card-id>` | [The base check](#the-base-check) |
| Is any other chain card open? | `chain.sh --may-merge <card-id>` | [Closing](#closing-a-chain-card) |

Exit codes: 0 answered; 1 not answerable (no such card, no branch on origin for a closed card,
closed branches that diverge: stop and file a card naming them); 2 the answer is no; 3 the card is
in no split-code chain. The script's header is the reference.

## Closing a chain card

Whether any other chain card is open is never judged by hand, nor from the HANDOFF line: ask
`factory/scripts/chain.sh --may-merge <id>`, from the knowledge-repo checkout, **right after
`git pull --rebase` there**: it reads the local board and pulls nothing. Exit 0: no other chain card
is open. Exit 2: it prints an `open <id> <column>` line for each one still open.

1. **A chain card that closes while `--may-merge` exits 2 never merges.** That covers the root, a
   fix card that splits again, the accepted card at the depth guard, and a fix card that passes
   while another chain card is open. Push `card/<id>` to origin and leave it unmerged. Leave the
   gate's merge item unticked, with the open cards `--may-merge` printed beside it.
2. **Do [the held scope](#the-held-scope) steps** before `release.sh <id> done`.
3. **The chain card that passes last merges the chain**, and it is last only when `--may-merge`
   exits 0. Who checks: its code reviewer, before the PASS, and its author again right before
   [Closing order step 2](definition-of-done.md#closing-order), which then merges its branch alone
   (it holds the tip and its own work).
4. **Some closer always merges** (owner-delegated 2026-12-29: recommended option). Two chain cards
   can close at once, each seeing the other open. So a closer that closed unmerged under rule 1,
   once its release to `done/` is pushed, pulls again and re-runs `--may-merge <id>`. If that exits 0
   and the root's branch is not yet in main (`git -C <app> merge-base --is-ancestor
   origin/card/<root> origin/<main>` fails), it merges the chain then: Closing order step 2, run
   after the release, on the branch `chain.sh --tip <id>` prints. It records the merge in its card's
   handoff log. Two closers racing here is harmless: the second finds the tip already in main, so
   its merge is a no-op.
5. **Any session that finds a chain closed and unmerged merges it first.** If `chain.sh <root>`
   lists no open card and the root's branch is not in main (`claim.sh` refuses a dependent with
   "… which has not merged"), that session merges the tip (`chain.sh --tip <root>`) into main
   before anything else, as in rule 4, and records it in HANDOFF.

After a merge under rule 3, 4 or 5: delete every chain branch on origin (`git push origin --delete
card/<id>`), run `cleanup.sh --card <id> --apply` for every earlier chain card, and remove the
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
tip="$(factory/scripts/chain.sh --tip <child>)"      # e.g. origin/card/<last>
git -C <app> branch --no-track card/<child> "$tip"
factory/scripts/worktree.sh create <child>
```

If `--tip` exits non-zero, stop: it names why (see the exit codes above).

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
main), or the root merged early. Exit 0 prints `ok: …`.

## The held scope

`claim.sh` cannot see a chain yet: a card in `done/` satisfies `depends_on` and frees its modules,
and chain cards reach `done/` unmerged. Two things follow: a card that depends on a chain card would
build from main without its scope, and a card on the chain's modules would build from main and
conflict with the chain when it merges.

**Now — the interim rule** (owner-delegated 2026-12-29, `p0f-26`). The session that closes a chain
card under [Closing](#closing-a-chain-card) rule 1, before its release:

1. **Lists the chain in `board/HANDOFF.md` under Known gaps**, one line, updated at each close:
   `Open split-code chain <root>: open cards <every open card that chain.sh <root> lists>,
   modules <list>. Off main until it merges; if every card of it is in done/ and it has not
   merged, merge it first (rule 5). Until then do
   not claim a card on these modules, or one that depends on a closed card of this chain, unless
   the card is one of the chain's own open cards named on that line; claim those first.`
2. **Re-points the dependents.** Every card not in `done/` whose `depends_on` names a closed chain
   card gets one of the chain's open cards (from `chain.sh <root>`) in its place, in one board
   commit. A planner depends on a chain's open card, never on a closed one.
3. **Claims an open card of the chain next** (from `chain.sh <root>`) if it goes on working, so its
   modules stay held.

And every session, before claiming a card (it reads HANDOFF first): if the card holds a module of an
open split-code chain, or depends on a closed card of one, it picks another card, unless the card
is one of the chain's own open cards named on that line; claim those first. This is the
[claim protocol](claim-protocol.md#claiming-a-card)'s first line and the AGENTS.md "Taking work" row.
An "open split-code chain" is this standard's chain; a Phase 5 plan's "open chain on `<module>`" is
an ordinary sequence of dependencies and is not one.

**Later — in the script.** `p0f-61-claim-respects-open-chains` (factory script card) makes `claim.sh`
refuse a card whose `depends_on` names a closed but unmerged chain card, and counts an open chain's
modules as held; it also rewrites the text `split.sh` writes ("It gates nothing", "Nothing waits on
this") to say the chain waits. Until it lands this section is the only guard, and it is required.
When it lands, `claim.sh` refuses those claims itself and the skip by hand retires (claim-protocol
and AGENTS.md lose their line); steps 1-3 stay.
