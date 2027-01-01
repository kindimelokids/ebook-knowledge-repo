# Standard: Split Code Cards

## INDEX
1. [The rule](#the-rule) — main never holds a known Critical or High, and what that costs
2. [The chain and its tip](#the-chain-and-its-tip) — which cards belong; `chain.sh` lists them
3. [Closing a chain card](#closing-a-chain-card) — push, never merge, until the last card passes
4. [Starting a chain card](#starting-a-chain-card) — from the tip, never from main or the parent
5. [The base check](#the-base-check) — what the reviewer of every chain card runs
6. [The held scope](#the-held-scope) — what `claim.sh` holds back, and the HANDOFF line
7. [Known gaps](#known-gaps) — rare failure paths this standard does not settle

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
| Has the chain merged? (open cards count only if the root's branch is gone) | `chain.sh --merged <card-id>` | exit 0 merged, 2 not merged, 1 no answer; [rules 4-5](#closing-a-chain-card) |

Exit codes. This list governs. The header comment of `chain.sh` is a summary: where it differs from
this list (it once put a closed card with no branch on origin and diverging branches under exit 1 for
every option, which is wrong for `--check-base`), follow this list:

- **0** answered, or yes. **2** the answer is no: `--check-base` found a fault, `--may-merge` an open card,
  `--merged` a chain not merged.
- **1** not answerable, so never a yes. Every option: no such card, a board it cannot read, a
  `parent:` naming a card on no column, or links that loop. More, by option:
  - `--tip`: the chain has no closed card yet; no git checkout; no origin, or a failed fetch (no
    stale answer); a closed card with no branch on origin; closed branches that diverge
    ([rule 6](#closing-a-chain-card)).
  - `--check-base`: no git checkout where you stand; no origin, or a failed fetch; main not found
    when the root's branch is on origin (set `FACTORY_APP_MAIN`). A closed card with no branch on origin is **not** exit 1 here:
    it prints `missing origin/card/<id>` and exits 2, a finding. Divergence is not examined: it
    shows only as a closed card's commits missing from `HEAD`, again exit 2.
  - `--merged`: no git checkout; no origin, or a failed fetch; main not found (set
    `FACTORY_APP_MAIN`).
  - For every option that reads main (`--check-base`, `--merged`), a `FACTORY_APP_MAIN` that names no
    branch on origin (a typo) is this exit 1, never "not on main". Main is read only while the root's
    branch is on origin. Once it is gone from origin after a fetch that worked, `--merged` exits 0
    without looking for main, **if no chain card is open**. With one open, the branch never reached
    origin or went for another reason, so `--merged` exits 2, `not merged`, naming the open card.
- **3** the card is in no split-code chain, or its chain's root is a document card.

`--tip`, `--check-base` and `--merged` fetch the app repo first, every branch of origin whatever the
clone's own refspec (a `--single-branch` clone's missing card branch is no "branch gone"). If the fetch
fails they stop with exit 1 and name it, so there is no stale answer: get the fetch working and ask again.

## Closing a chain card

Whether any other chain card is open is never judged by hand, nor from the HANDOFF line: ask
`factory/scripts/chain.sh --may-merge <id>`, from the knowledge-repo checkout, **right after
`git pull --rebase` there**: it reads the local board and pulls nothing. Exit 0: no other chain card
is open. Exit 2: it prints an `open <id> <column>` line for each one still open.

1. **A chain card that closes while `--may-merge` exits 2 or 1 never merges.** That covers the root, a
   fix card that splits again, the accepted card at the depth guard, and a fix card that passes
   while another chain card is open (exit 2), and a board `--may-merge` cannot read (exit 1: a
   `parent:` naming a card on no column, links that loop; never a yes). Push `card/<id>` to origin
   and leave it unmerged. Leave the gate's merge item **unticked**, with the open cards `--may-merge`
   printed beside it (exit 2) or its message (exit 1), whatever the closure, PASS included
   ([definition-of-done.md](definition-of-done.md#the-three-closures)). On exit 1 also file a bug
   card for its cause; the re-check of rule 4 asks again after the release. (A board fault that
   is already there at review stops the base check as well, and then
   [The base check](#the-base-check) governs: no PASS, so the card does not reach this rule.)
2. **Do [the held scope](#the-held-scope) steps** before `release.sh <id> done`. After an exit 1
   run `chain.sh <id>` too: it reads the board the same way, so a broken `parent:` fails it as
   well and it can name no open card. Then do step 1 only, and put `re-point and claim pending:
   chain.sh exits 1, bug card <id>` on the HANDOFF line. Never guess a re-point: the session that
   closes the bug card does steps 2-3 once `chain.sh <root>` answers, and edits the line. Meanwhile
   `claim.sh` exits 1 for every card that declares a module or a dependency (it reads every
   `parent:` link), so no dependent of the closed card is claimed unseen. **Who checks** that no
   re-point was guessed (owner-delegated 2026-12-30: recommended option): nobody can at review (the HANDOFF line and the re-point do not exist yet),
   so the closer records in its handoff log the `chain.sh` output and that it did step 1 only, and
   the session that closes the bug card, before steps 2-3, reads the line and the `depends_on` of
   every card naming a closed chain card, and undoes any re-point it finds that
   `chain.sh <root>` does not support. The HANDOFF line carries both this phrase and rule 4's
   (`merge waits on bug card <id>`): whichever rule writes first, the other appends its phrase to
   the same line, so the bug card's closer finds each instruction on it, does what each says, and
   deletes the phrase it has done.
3. **The chain card that passes last merges the chain**, and it is last only when `--may-merge`
   exits 0. Who checks: its code reviewer, before the PASS, and its author again right before
   [Closing order step 2](definition-of-done.md#closing-order), which then merges **its own
   branch**, `card/<id>`, alone (owner-delegated 2026-12-30: recommended option). Not the branch
   `chain.sh --tip <id>` prints: while this card is still open, `--tip` names the card that closed
   before it, and merging that would leave this card's work off main (seen at the first chain
   merge, `p6-f02-01`, 2026-12-29). Before merging, check that the branch holds the tip:
   `git -C <app> merge-base --is-ancestor "$(factory/scripts/chain.sh --tip <id>)" card/<id>`
   must succeed (after the push, so `origin/card/<id>` is the same commit). If it fails, or `--tip`
   exits 1, do not merge. Only divergence ("the closed cards ... diverge") or a branch that does not
   hold the tip means it was not started from the tip: that is [rule 6](#closing-a-chain-card). For
   the other `--tip` exit 1 causes ([the list](#the-chain-and-its-tip)), file no divergence card: no
   git checkout, or no origin, or a failed fetch (exit 1 naming it): fix it and ask again;
   an unreadable board: the bug card of rule 1, and nothing merges until `chain.sh` answers; a closed
   card with no branch on origin (owner-delegated 2026-12-30: recommended option): if
   `card/<that id>` still exists in the app repo, `git push origin card/<that id>` restores it, then
   ask again; if it exists nowhere, merge nothing, file a bug card and tell the owner, since that
   card's scope is lost.
4. **Some closer always merges** (owner-delegated 2026-12-29: recommended option). Two chain cards
   can close at once, each seeing the other open. So a closer that closed unmerged under rule 1,
   once its release to `done/` is pushed, pulls again and re-runs `--may-merge <id>`. On exit 0
   (no chain card is open) it asks `chain.sh --merged <id>`, which fetches with `--prune` itself:
   exit 0, the root's branch is in main or gone from origin, so a merger already merged the chain
   and nothing is left to do; exit 2, it has not merged, so the closer merges the chain then:
   Closing order step 2, run after the release, on the branch `chain.sh --tip <id>` prints (the
   card is closed now, so that is its own branch), and records it in its card's handoff log (if the merge stops, rule 5's table says what to do). Exit
   1 is no answer (the `--merged` causes in [the list](#the-chain-and-its-tip)): fix it and ask
   again, never merge on a guess. `--merged` looks at open cards only when the root's branch is gone, so it is asked only after `--may-merge` exits 0, never
   alone. A re-check that exits 2 leaves the merge to the closer of the card still open: rules 3
   and 4 bind that card, so there is nothing more to do. One that exits 1 is the board fault of
   rule 1: merge nothing. The closing card filed a bug card only for its own exit 1, so if none
   exists for this fault, file it now. Make sure the HANDOFF line says `merge waits on bug card
   <id>` (added to the line of rule 2 if one exists, else its own); the session that closes the bug
   card re-runs this re-check and, on exit 0 and `--merged` exit 2, merges. Two closers racing on one tip is harmless: the second merge is "Already up to date".
   Two that diverged get exit 1 from `--tip`, and rule 6 applies.
5. **Any session that finds a chain closed and unmerged merges it first.** If `chain.sh <root>`
   lists no open card and `chain.sh --merged <root>` exits 2 (`claim.sh` refuses a card with
   "… has not merged"), that session merges the tip (`chain.sh --tip <root>`) into main before
   anything else, as in rule 4, and records it in HANDOFF. `--merged` exit 0 means it already
   merged; exit 1 is no answer ([the list](#the-chain-and-its-tip)): fix it and ask again, never
   merge on a guess. Never `--merged` alone: with a card open the chain is not ready, and `--merged` looks at
   open cards only when the root's branch is gone. Three paths lead here: the HANDOFF chain line, the claim protocol's first step, and
   `claim.sh`'s "has not merged" refusal (a module the chain holds, or a dependency on a closed
   card of it).
   **If the session cannot finish the merge** (owner-delegated 2026-12-30: recommended option), it
   merges nothing more, leaves the chain held (`claim.sh` keeps refusing its modules), picks a card
   off the chain's modules, and the HANDOFF chain line stays. Which card to file, if any, follows
   what `merge-card.sh` stopped on (its exit code and message; its header lists them):

   | `merge-card.sh` | Cause | File | Resolved by |
   |---|---|---|---|
   | exit 4, "merge conflict" | the chain conflicts with main and the conflict needs review | a reconcile card (rule 6) | the session that claims it |
   | exit 5 | tests fail on the merged tree, in the pre-check or in the merge commit's CI run ("ended in failure", the run named), that pass on the chain's tip alone and on main alone; the module does not matter (the chain's modules, the union of the `modules:` of the cards `chain.sh <root>` lists, or another's: the chain changed what it relies on) | a reconcile card (rule 6), naming the failing tests | the session that claims it |
   | exit 5 | the install failed, the pre-check rewrote files or moved `HEAD`, or a failing test also fails on main alone (read main's own CI run) | a bug card for that failure; main or the install is at fault, not the chain | whoever claims the bug card; the chain stays held until it passes, then this rule runs again |
   | exit 4, "git could not make the merge commit" | signing, a hook: the machine, not the card | nothing: append `merge waits: git cannot make the merge commit` to the HANDOFF chain line and tell the owner | a person who fixes the git setup, then a session runs this rule |
   | exit 6 | origin declined the push 3 times (a hook, protection on main): no right to push main | nothing: append `merge waits for someone who may push main` to the HANDOFF chain line and tell the owner. A card cannot grant the right, and a reconcile card would stop at the same wall | a session or person with the right runs this rule |
   | exit 5, the merge commit's CI run timed out or ended `cancelled` (or another conclusion but failure) | not the chain's fault: GitHub was slow, a runner hung, or the API's rate limit outlasted `FACTORY_CI_TIMEOUT` | nothing: read the run it names, then run it again; if it stops the same way twice, append `merge waits: merge-card.sh CI run` to the HANDOFF chain line and tell the owner | the next session runs this rule |
   | exit 7 | not the card's fault: origin moved on every try, a fetch kept failing, origin refused the `ci-scratch/merge-<id>` branch, the Actions API did not answer 3 times in a row, git failed unexpectedly, the install or the suite was interrupted (it stopped with 130 or 143) | nothing: run it again (clear the kept worktree as the message says). If it stops the same way twice, append `merge waits: merge-card.sh exit 7` to the HANDOFF chain line and tell the owner | the next session runs this rule |
   | exit 1 | nothing done: another run of the same card is still running ("already running (pid N)"), no app repo, no local branch `card/<id>`, no origin, no usable main (set `FACTORY_APP_MAIN`), the first fetch failed, no worktree could be made, or a directory is in the way (refused, left alone) | nothing: the message names the cause; fix it and run it again. For "no such branch" it names no remedy: `git -C <app> fetch origin card/<id>:card/<id>` makes the local branch, and if origin has none either, rule 3's lost-branch case. If it stops the same way twice, append `merge waits: merge-card.sh exit 1, <the cause>` to the HANDOFF chain line and tell the owner | the next session runs this rule |

   When both kinds of test fail on one merge, file both cards, the reconcile card depending on the
   bug card. Exits 4 to 7 keep the merge worktree; the message says how to clear it. Nothing was pushed, so
   the next session starts from main as it stands. Rule 4's closer meets the same table when its
   merge stops.
6. **Diverged branches, and a chain that conflicts with main, are reconciled by a card, never
   merged by hand.** When `--tip` says the closed cards diverge, rule 3's ancestry check fails (the
   branch was not started from the tip), or rule 5 meets a conflict with main or tests that fail
   only on the merge ([the table](#closing-a-chain-card)), file a reconcile card by hand in the shape of `factory/templates/fix-card.md`: a code
   card, `parent:` the first head `--tip` names (the tip, when the chain does not diverge), the
   chain's modules. Its author starts from that head and resolves the conflicts: for divergence,
   by merging the other heads in; for a conflict with main, by merging main in, in a worktree of
   its own. It is reviewed like a fix card, base check included. When it passes it is the tip,
   and rule 3 merges the chain.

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

`worktree.sh create` reuses `card/<id>` when that branch exists, and otherwise branches from
origin's main after a fetch (not the app checkout's current branch; with no origin, at the local
HEAD, and after a failed fetch, at origin's main as last fetched, each with a warning). So make the branch first, then create the worktree:

```sh
git -C <app> fetch -q origin &&                              # a failed fetch stops the block
  tip="$(factory/scripts/chain.sh --tip <child>)" &&         # e.g. origin/card/<last>
  git -C <app> branch --no-track card/<child> "$tip" &&
  factory/scripts/worktree.sh create <child>
```

The `&&`s stop the block when the fetch or `--tip` fails, so `worktree.sh` never branches from
main or from a stale tip; read why in the message (exit codes above). `--tip` fetches too and
stops with exit 1 on a failure, so the snippet's own fetch is no longer the only guard.

**One chain card at a time** (owner-delegated 2026-12-29: recommended option). Two at once start
from the same tip and their branches diverge ([rule 6](#closing-a-chain-card)). `claim.sh` refuses
a chain card (exit 3, naming the card in flight) while another card of its chain is in
`in-progress/` or `review/`, whatever their modules: `[]`, narrowed, or disjoint. Module exclusivity
alone does not stop it, since narrowed cards share no module, so the guard is the script's
(`p0f-62`) and nothing is checked by hand. The [claim protocol](claim-protocol.md#claiming-a-card)
names it before the claim. **Found already broken** (two chain cards in flight): claim no third; the
second to close fails its base check or gets `--tip` exit 1, and rule 6 reconciles it. Record it in
HANDOFF Known gaps.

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
main), or the root merged early. Exit 0 prints `ok: …`. Exit 1 (a failed fetch included) means the
check has not run: it is still owed, and there is no PASS without an exit 0.

**A board fault** (a `parent:` naming a card on no column, or links that loop) makes `--check-base`
and `--may-merge` exit 1 together, since both read the board first. Then the base check governs
(owner-delegated 2026-12-30: recommended option): the reviewer records `VERDICT: BLOCKED`
([review-loop.md](review-loop.md#the-verdict): it cannot grade, and BLOCKED gives the round back),
with the exit and message in Notes, which name the fault and say a bug card is needed. The reviewer
files nothing: the card's author, or the coordinator if the author has stopped, files the bug card
if none exists. No PASS and no finding. The session that closes the bug card clears the fault by
fixing the `parent:` line; the card is then reviewed again, as the same round number, and the base
check re-run.
Rule 1's exit 1 is therefore a fault that came after the base check passed, found by the author's
`--may-merge` at close: not a finding, and the author closes unmerged as rule 1 says.

## The held scope

A chain card reaches `done/` unmerged, so `done/` alone does not mean its scope is on main.
`claim.sh` therefore refuses (exit 3, `HELD`) a card that holds a module of a chain with an open
card, or that depends on a closed card of a chain that has not merged. A card of the chain is never
refused by its own chain, on either count. Membership comes from `parent:` (as `chain.sh` reads it),
never from a list, so nothing here depends on the HANDOFF line being complete. A chain counts as
merged only when origin shows it; with no origin, or a failed fetch, the card is held. (Since
`p0f-61-claim-respects-open-chains`, 2026-12-29; this replaced the hand skip rule.)

Since `p0f-62` the script holds the chain's modules also once every chain card is closed, until the
chain merges. So the first session that sees such a chain merges it ([rule 5](#closing-a-chain-card));
when it cannot, the chain stays held and rule 5 says what to do.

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

If `chain.sh <root>` exits 1 (a broken `parent:`), steps 2-3 wait, as rule 2 says (it also names
who checks that no re-point was guessed).

An "open split-code chain" is this standard's chain; a Phase 5 plan's "open chain on `<module>`" is
an ordinary sequence of dependencies and is not one.

## Known gaps

Each round of review on this standard found fresh edge cases in rare failure paths, and the returns
fell. So the review of `p0f-26-merge-policy-for-split-code-cards.m6-gathered` records its Medium and
Low findings here, one line each (finding numbers are those of that card's round 1), in place of a further card; a High is a card as usual. A session
that meets a case the rules do not cover stops, notes it on the HANDOFF chain line (finding 10 below), and tells the owner.

- 1. Medium: a failing test of a module outside the chain goes to a reconcile card whose `modules:` are the chain's, so a fix in that module is an undeclared-module diff; the card is re-cut by the planner.
- 2. Medium: the bug-card row blames main or the install for every cause, but a chain-added test that rewrites files or moves `HEAD`, or an install that fails only on the merged tree, is the chain's fault; no card owns that.
- 3. Medium: on a board fault the bug card must declare no `modules:` and no `depends_on`, or `claim.sh` refuses it with exit 1; the text does not say so, nor that the `parent:` line may be fixed directly.
- 4. Low: `.m4` AC5 named `.m6` without depending on it. Fixed at closing: `depends_on` now lists it.
- 5. Low: rules 4 and 5 say to merge the branch `--tip` prints, but `merge-card.sh` takes a card id (the local `card/<id>`, no `origin/` prefix), and `--tip` may name a later card than the closer's own.
- 6. Low: nobody is named to check held-scope steps 1-3 on the normal exit-2 path; `claim.sh` still holds the scope, so only the re-point bookkeeping is at risk.
- 7. Low: this card's `modules:` omitted HANDOFF.md and the `.m4` card, and its Pre-flight named no citer search. Fixed at closing.
- 8. Low: `review-loop.md` (follow-up cards), `definition-of-done.md` and `reviewer-spec.md` still say a factory document card's Mediums and Lows become cards; this section is the one exception.
- 9. Low: the `.m4` log did not say what AC5 said before the correction. Fixed at closing: the log line now says.
- 10. Low: a case the rules do not cover is to be noted on the HANDOFF chain line, which exists only while a chain is open; with none open, tell the owner and note it in HANDOFF Known gaps.
