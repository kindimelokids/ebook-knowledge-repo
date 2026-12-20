# Software Factory — 1-page guide

> How to run a session in this repo. Longer than one screen only because the
> commands are here too. If you read nothing else, read [The loop](#the-loop).

## INDEX
1. [The loop](#the-loop) — what every session does, in order
2. [Commands](#commands) — the scripts
3. [Where things live](#where-things-live)
4. [Running two sessions at once](#running-two-sessions-at-once)
5. [The rules that are not negotiable](#the-rules-that-are-not-negotiable)
6. [First time setup](#first-time-setup)

## The loop

```
read board/HANDOFF.md  ->  pick a card from board/todo/
  ->  claim.sh <id>              (commit = claim; exit 2 = pick another card)
  ->  read factory/agents/<agent>.md + the card's "Files to load"
  ->  do the work
  ->  pre-flight: walk the reviewer's own checklist, tick it on the card
  ->  release.sh <id> review     ->  an independent reviewer grades it
  ->  on FAIL: release.sh <id> in-progress, fix ONLY Critical/High (record
               reproduced / changed / verified per finding),
               release.sh <id> review again -> a FRESH reviewer grades round 2
  ->  round 2 PASS   ->  release.sh <id> done
     round 2 FAIL    ->  split.sh <id> <slug>   # one new card per surviving finding.
                         Do the steps it prints; the last is release.sh <id> done
  ->  cleanup.sh --card <id> --apply
  ->  update board/HANDOFF.md    ->  stop
```

Where merging a code card fits in, and why cleanup comes after `done`:
`factory/standards/definition-of-done.md#closing-order`.

**A review never parks work.** Round 2 still failing → `split.sh` moves each
surviving Critical/High onto its own narrower card with a fresh pair of rounds.
You then close this card with the scope that passed; `split.sh` prints the steps. At the
decomposition limit (depth 2) `split.sh --accept` records the finding as an accepted limitation and a
`risk-` card, and work proceeds. There is no round 3 on a card, and nothing waits
on a human because a review failed.

`blocked/` is only for a dependency outside the factory's reach. `release.sh`
requires `--external` for it and refuses a reason that reads like a review outcome.

## Commands

```sh
factory/scripts/claim.sh    <card-id>                 # todo -> in-progress, pushed
factory/scripts/release.sh  <card-id> <todo|in-progress|review|blocked|done> [-m "note"]
                            [--external] [--ungraded] [--force-stale] [--claimed-as <name>]
factory/scripts/split.sh    <card-id> <slug> [<slug> ...]  # round-2 FAIL -> fix cards
factory/scripts/split.sh    --accept <card-id> <slug>      # at the depth limit
factory/scripts/worktree.sh create|remove|list <card-id>   # app repo only
factory/scripts/cleanup.sh  [--card <id>] [--apply]   # reports unless --apply
```

`claim.sh` exits `0` when the card is yours. What `1`, `2` and `3` mean, and what to do
about each, is in `factory/standards/claim-protocol.md#exit-codes`. The short version: on `2`,
somebody else has the card or the board is too busy; either way, pick a different one.

A rejected push alone is not a loss: origin moves whenever any session commits.
`claim.sh` rewinds its own attempt, re-reads the board, and retries while the card is
still in `todo/` (up to `FACTORY_CLAIM_ATTEMPTS` times, default 4).

After changing a script, run every file in `factory/scripts/tests/` except `sandbox.sh`,
which they share.

## Where things live

| Path | What |
|---|---|
| `CLAUDE.md` | the router — which files to load for your situation |
| `KICKOFF.md` | the original brief; §3 is the locked Decisions log |
| `factory/agents/` | one file per role; load yours and nothing else |
| `factory/skills/` | playbooks: research, spec interview, ADRs, planning, review, cleanup |
| `factory/standards/` | the non-negotiable rules |
| `factory/templates/` | copy the fenced block out of these |
| `factory/scripts/` | the commands above, plus `lib.sh` and `tests/` |
| `projects/ebook-generator/board/` | `todo in-progress review blocked done` + `HANDOFF.md` |
| `../ebook-app` | all application code |

`factory/` is product-agnostic. Anything ebook-specific belongs under
`projects/ebook-generator/`.

## Running two sessions at once

**Each parallel session needs its own checkout of the knowledge repo.** Two
sessions must never share one working tree: the claim guarantee is git's
rejection of a non-fast-forward push, and two processes in one checkout share one
index and one HEAD, so neither ever pushes against the other.

```sh
# session A — the main checkout
cd ~/projects/ebook/knowledge-repo
claude --add-dir ../ebook-app

# session B — its own clone, beside the first (the scripts find ../ebook-app from it)
# (same remote as the main checkout, and the same SSH key setting if it has one)
main=~/projects/ebook/knowledge-repo
git clone -c core.sshCommand="$(git -C "$main" config core.sshCommand || echo ssh)" \
  "$(git -C "$main" remote get-url origin)" ~/projects/ebook/kr-sess-b
cd ~/projects/ebook/kr-sess-b
claude --add-dir ../ebook-app
```

Both read the same board through the same remote. Safety comes from one thing: a
card is claimed by a **pushed commit**, so exactly one session can win. Code cards
additionally get their own worktree and branch in the app repo, and the planner
never puts two cards touching the same module in the same phase.

Each checkout gets its own session identity on first use, so there is nothing to
export. Setting `FACTORY_SESSION=<name>` is optional and only makes `claimed_by`
easier to read; set it for the whole session or not at all. It is a label, not a
lock — setting it does **not** make a shared checkout safe. If a card is held under
an old name of yours, see `factory/standards/claim-protocol.md#session-identity`.

## The rules that are not negotiable

1. State lives in files. The board is the truth; a session's memory is not.
2. The commit is the claim. Never hand-move a card. Never force-push.
3. Load only your card's `Files to load`.
4. Every document opens with a priority-sorted INDEX and stays ≤300 lines.
5. Every research claim has a source URL, or is tagged `UNVERIFIED`.
6. Max 2 review rounds; only Critical/High are fixed inside the loop.
7. Clean up before you stop: branch, worktree, claim, temp files, handoff log.

## First time setup

```sh
# the board's race-safety needs a remote; any remote works
git -C ~/projects/ebook/knowledge-repo remote -v     # expect 'origin'
~/projects/ebook/knowledge-repo/factory/scripts/cleanup.sh   # should report cleanly
```

Swapping the local bare remote for GitHub later: `git remote set-url origin <url>`
then `git push -u origin master`. Nothing else changes.
