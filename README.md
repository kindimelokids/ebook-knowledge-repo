# Software Factory — 1-page guide

> How to run a session in this repo. Longer than one screen only because the
> commands are here too. If you read nothing else, read [The loop](#the-loop).

## INDEX
1. [The loop](#the-loop) — what every session does, in order
2. [Commands](#commands) — the five scripts
3. [Where things live](#where-things-live)
4. [Running two sessions at once](#running-two-sessions-at-once)
5. [The rules that are not negotiable](#the-rules-that-are-not-negotiable)
6. [First time setup](#first-time-setup)

## The loop

```
read board/HANDOFF.md  ->  pick a card from board/todo/
  ->  claim.sh <id>              (commit = claim; rejected push = you lost)
  ->  read factory/agents/<agent>.md + the card's "Files to load"
  ->  do the work
  ->  release.sh <id> review     ->  an independent reviewer grades it
  ->  on FAIL: release.sh <id> in-progress, fix ONLY Critical/High,
               release.sh <id> review again -> a FRESH reviewer grades round 2
  ->  release.sh <id> done       ->  cleanup.sh --card <id> --apply
  ->  update board/HANDOFF.md    ->  stop
```

Round 2 still failing → `release.sh <id> blocked -m "<surviving finding>"` and
tell Amit. There is no round 3.

## Commands

```sh
factory/scripts/claim.sh    <card-id>                 # todo -> in-progress, pushed
factory/scripts/release.sh  <card-id> <todo|in-progress|review|blocked|done> [-m "note"]
factory/scripts/worktree.sh create|remove|list <card-id>   # app repo only
factory/scripts/cleanup.sh  [--card <id>] [--apply]   # reports unless --apply
```

Exit codes from `claim.sh`: `0` claimed · `1` refused (dependency or wrong column)
· `2` **you lost the race — pick a different card, never retry this one.**

## Where things live

| Path | What |
|---|---|
| `CLAUDE.md` | the router — which files to load for your situation |
| `KICKOFF.md` | the original brief; §3 is the locked Decisions log |
| `factory/agents/` | one file per role; load yours and nothing else |
| `factory/skills/` | playbooks: research, spec interview, ADRs, planning, review, cleanup |
| `factory/standards/` | the non-negotiable rules |
| `factory/templates/` | copy the fenced block out of these |
| `factory/scripts/` | the four commands above, plus `lib.sh` |
| `projects/ebook-generator/board/` | `todo in-progress review blocked done` + `HANDOFF.md` |
| `../ebook-app` | all application code |

`factory/` is product-agnostic. Anything ebook-specific belongs under
`projects/ebook-generator/`.

## Running two sessions at once

```sh
# terminal 1 and terminal 2, each with its own session id
cd ~/projects/ebook/knowledge-repo
FACTORY_SESSION=sess-a claude --add-dir ../ebook-app
```

Both read the same board. Safety comes from one thing: a card is claimed by a
**pushed commit**, so exactly one session can win. Code cards additionally get
their own worktree and branch, and the planner never puts two cards touching the
same module in the same phase.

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
