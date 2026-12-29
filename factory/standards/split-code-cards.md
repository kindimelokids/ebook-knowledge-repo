# Standard: Split Code Cards

## INDEX
1. [The rule](#the-rule) — main never holds a known Critical or High, and what that costs
2. [The chain and its tip](#the-chain-and-its-tip) — which cards belong, and how to list them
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
`parent:` leads back to it: its `.f<n>` fix cards, theirs, and the `risk-` cards. A fix card's id
starts with its parent's id, so every fix card of the chain starts with `<root>.`; a `risk-` card
names its parent only in `parent:`.

List the **closed** chain cards, in the knowledge-repo checkout (`B` is `projects/<project>/board`):

```sh
closed="<root> $(ls $B/done | sed -n 's/^\(<root>\..*\)\.md$/\1/p')"
for r in $(grep -lE '^parent: <root>(\.|$)' $B/done/risk-*.md 2>/dev/null); do
  closed="$closed $(basename "$r" .md)"; done
```

A chain card that is not in `done/` is **open**. The **tip** (`<last>`) is the closed chain card
that closed most recently. Its branch holds every other closed chain card's commits, because each
chain card started from the tip of its own time ([Starting](#starting-a-chain-card)). To find it,
take the one closed card whose branch contains all the others:

```sh
for c in $closed; do ok=1
  for o in $closed; do git merge-base --is-ancestor origin/card/$o origin/card/$c || ok=0; done
  [ $ok = 1 ] && echo "$c"; done
```

It prints exactly one id. Two ids, or none, mean the chain was started wrongly: stop, and file a
card naming the branches.

## Closing a chain card

1. **A chain card that closes while the chain still has an open card never merges.** That covers
   the root, a fix card that splits again, the accepted card at the depth guard, and a fix card that
   passes while a sibling is not in `done/`. Push `card/<id>` to origin and leave it unmerged.
   Leave the gate's merge item unticked, with the id of the chain's open card beside it.
2. **Do [the held scope](#the-held-scope) steps** before `release.sh <id> done`.
3. **The chain card that passes last merges the chain.** Its branch holds the tip and its own work,
   so [Closing order step 2](definition-of-done.md#closing-order) merges it alone. Then delete every
   chain branch on origin (`git push origin --delete card/<id>`), run `cleanup.sh --card <id> --apply`
   for every earlier chain card, and remove the chain's line from HANDOFF Known gaps.

## Starting a chain card

Every chain card, fix or `risk-`, starts from `origin/card/<last>`: the tip, the chain card that
closed last. That is never main, and it is the parent only when the parent closed last. At the
depth guard it is the accepted card itself, the deepest one (`<root>.f1-x.f1-y`, not `<root>.f1-x`).

`worktree.sh create` reuses `card/<id>` when that branch exists, and otherwise branches from the
app checkout's current branch. So make the branch first, then create the worktree:

```sh
git -C <app> fetch origin
git -C <app> branch --no-track card/<child> origin/card/<last>
factory/scripts/worktree.sh create <child>
```

`--no-track` matters: without it git makes the tip's branch the child's upstream. Push the child
under its own name (`git push origin card/<child>`).

## The base check

Who checks: the **code reviewer of every chain card**, before a PASS, and the author before asking
for review. List the closed chain cards ([above](#the-chain-and-its-tip)), then on the card's branch:

```sh
for c in $closed; do git merge-base --is-ancestor origin/card/$c HEAD || echo "missing $c"; done
git merge-base --is-ancestor origin/card/<root> origin/<main> && echo "root already on main"
```

Any output is a High finding: the branch misses a closed chain card's commits (so its merge would
leave that card's fix, or scope, off main), or the root merged early.

## The held scope

`claim.sh` cannot see a chain yet: a card in `done/` satisfies `depends_on` and frees its modules,
and chain cards reach `done/` unmerged. Two things follow: a card that depends on a chain card would
build from main without its scope, and a card on the chain's modules would build from main and
conflict with the chain when it merges.

**Now — the interim rule** (owner-delegated 2026-12-29, `p0f-26`). The session that closes a chain
card under [Closing](#closing-a-chain-card) rule 1, before its release:

1. **Lists the chain in `board/HANDOFF.md` under Known gaps**, one line, updated at each close:
   `Open split-code chain <root>: open cards <ids>, modules <list>. Off main until it merges: do
   not claim a card on these modules, or one that depends on a closed card of this chain, unless
   the card is one of the chain's own open cards named on that line; claim those first.`
2. **Re-points the dependents.** Every card not in `done/` whose `depends_on` names a closed chain
   card gets the chain's open card in its place, in one board commit. A planner depends on a chain's
   open card, never on a closed one.
3. **Claims the chain's open card next** if it goes on working, so its modules stay held.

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
