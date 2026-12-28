# Software Factory — 1-page guide

> How to run a session in this repo. Longer than one screen only because the
> commands are here too. If you read nothing else, read [The loop](#the-loop).

## INDEX
1. [The loop](#the-loop) — what every session does, in order
2. [Commands](#commands) — the scripts
3. [Where things live](#where-things-live)
4. [Running two sessions at once](#running-two-sessions-at-once)
5. [The rules that are not negotiable](#the-rules-that-are-not-negotiable)
6. [First time setup](#first-time-setup) — and how to start a session in each tool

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
factory/scripts/release.sh  --folded <known-issues-list> -m "folded into <list-name>" <card-id>...
                            # todo -> done, for cards whose content is now in that list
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
| `AGENTS.md` | the router — which files to load for your situation; `CLAUDE.md` only imports it |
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
# session A — the main checkout (start your tool as First time setup says)
cd ~/projects/ebook/knowledge-repo
claude --add-dir ../ebook-app        # or: codex --add-dir ../ebook-app

# session B — its own clone, beside the first (the scripts find ../ebook-app from it)
# (same remote as the main checkout, and the same SSH key setting if it has one)
main=~/projects/ebook/knowledge-repo
git clone -c core.sshCommand="$(git -C "$main" config core.sshCommand || echo ssh)" \
  "$(git -C "$main" remote get-url origin)" ~/projects/ebook/kr-sess-b
cd ~/projects/ebook/kr-sess-b
claude --add-dir ../ebook-app        # or: codex --add-dir ../ebook-app
```

The two sessions may be different tools: the claim is a git push, whoever makes it.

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

### Starting a session, in any tool

Every tool needs the same four things: the router read first, read and write access to
**both** repos (the scripts in one move cards and worktrees in the other), a shell, and the
network for `git push`. Then tell it "resume the work".

| Tool | In `knowledge-repo` | In an `ebook-app` worktree | Reads the router by itself |
|---|---|---|---|
| Claude Code | `claude --add-dir ../ebook-app` | `claude`: `.claude/settings.json` already adds `../knowledge-repo` | `CLAUDE.md`, which imports `AGENTS.md` |
| Codex | `codex --add-dir ../ebook-app`, with `.git` writable (below) | `codex --add-dir ../knowledge-repo`, the same | `AGENTS.md` |
| any other | give it both directories, as its own docs say | the same | no: say "read AGENTS.md first, then resume the work" |

Inside a worktree, `../knowledge-repo` is a link to your own checkout (`worktree.sh` makes it).

Sources, read 2026-12-21:
- Claude Code: `--add-dir` adds "working directories for Claude to read and edit files", and
  `permissions.additionalDirectories` keeps them (https://code.claude.com/docs/en/cli-reference);
  a `CLAUDE.md` holding `@AGENTS.md` is the way to share one router
  (https://code.claude.com/docs/en/memory). Agents and skills are found under `.claude/agents` and
  `.claude/skills` (https://code.claude.com/docs/en/sub-agents, https://code.claude.com/docs/en/skills),
  which in both repos are links to `factory/`.
- Codex: "Codex reads `AGENTS.md` files before doing any work", from the Git root down to the
  working directory, up to 32 KiB in all (https://learn.chatgpt.com/docs/agent-configuration/agents-md);
  `--add-dir` grants "additional directories write access alongside the main workspace"
  (https://learn.chatgpt.com/docs/developer-commands?surface=cli). Both pages are where
  `developers.openai.com/codex/...` redirects, and were read as extracts.
- **Codex cannot claim in its `workspace-write` sandbox**, seen 2026-12-21 with codex-cli 0.179.0
  (`board/any-tool-dry-run-report.md`): it keeps `.git` read-only, so `claim.sh` exits 1 ("cannot
  store a session identity") and no commit can be made. A Codex session that runs the factory
  needs a sandbox mode that lets it write `.git`, such as `-s danger-full-access`. That removes
  Codex's sandbox, so it is the owner's choice per session, not a default here.
