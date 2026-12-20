# Phase 0 Dry Run — Report

> Evidence for the Phase 0 gate (KICKOFF.md §7): "2 parallel sessions claim,
> finish, clean up without conflict". First run 2026-12-19 by session `phase-0-setup`:
> **PASS, after four defects were found and fixed.**
> Run again 2026-12-20 against the scripts at commit `beeb657`: **PASS, no unexpected step.**
> Every quote below is from that run.

## INDEX
1. [Result](#result) — read this alone if you only need the outcome
2. [Reproducing it](#reproducing-it) — one command
3. [Test log](#test-log) — what each step proved, and what the script said
4. [Defects found and fixed](#defects-found-and-fixed) — the first run, 2026-12-19
5. [Setup](#setup) — how the two sessions were simulated
6. [Not verified here](#not-verified-here) — honest gaps

## Result

| Gate requirement | Result |
|---|---|
| Two parallel sessions can claim work without conflict | **PASS** — both claim one card at the same moment: one exit 0, one exit 2 |
| The loser recovers cleanly and takes other work | **PASS** — nothing uncommitted, no commit ahead of origin, then claims a different card |
| Cards finish through the review loop | **PASS** — `todo → in-progress → review → in-progress (FAIL) → review → done` |
| Cleanup leaves no residue | **PASS** — worktree and branch gone, then `findings: 0` |
| Guards refuse the unsafe moves | **PASS** — each refusal below, with its exit code |

## Reproducing it

```sh
factory/scripts/tests/dry-run.sh      # the steps below, printing what each script says
factory/scripts/tests/board-scripts.sh && factory/scripts/tests/session-identity.sh
```

They run the real scripts on throwaway clones of a throwaway remote, so they need no setup
and touch nothing here. If a quote below no longer matches, the scripts have changed since
`beeb657`: re-run, then update this report.

## Test log

The card names are the dry run's own. `A` won the race, `B` lost it.

| # | Step | Exit | The script said |
|---|---|---|---|
| 1 | Both claim `dry-01` at the same moment | 0 and 2 | winner `OK   claimed dry-01 on branch card/dry-01`; loser `WARN origin moved while claiming 'dry-01' (attempt 1/4); re-checking the board`, then `LOST card 'dry-01' is in in-progress/, not todo/ — somebody else has it` |
| 2 | The loser's checkout afterwards | — | 0 files uncommitted, 0 commits ahead of origin: its attempt was rewound |
| 3 | The loser claims `dry-02` | 0 | `OK   claimed dry-02 on branch card/dry-02` |
| 4 | Claim a card whose dependency is open | 1 | `FAIL dependency 'dry-01' is in in-progress/, not done/` |
| 5 | Claim a card already taken | 2 | `LOST card 'dry-01' is in in-progress/, not todo/ — somebody else has it` |
| 6 | Claim a card whose module is in use | 3 | `HELD card 'dry-04' needs module 'dry/two', which card 'dry-02' is working on.` |
| 7 | Claim a card that does not exist | 1 | `FAIL no card 'dry-99' on the board` |
| 8 | Push to a remote that is not there | 1 | `FAIL could not push the release of 'dry-02'. git said:` and git's own words |
| 8a | Claim while another session pushes something else | 0 | `WARN origin moved while claiming 'dry-05' (attempt 1/4); re-checking the board`, then `OK   claimed dry-05`: rejected once, rewound, claimed at the second attempt |
| 9 | Two worktrees in the app repo, one per checkout's directory | 0 | Neither sees the other's file |
| 10 | Remove a worktree with uncommitted work | 1 | `... has uncommitted changes; commit or discard them first` |
| 11 | Release to `review/` with the work uncommitted | 1 | `FAIL card 'dry-01' has output that is not committed, so a reviewer would not see it:` and the file |
| 12 | `done/` straight from `in-progress/` | 1 | `FAIL card 'dry-01' must pass through review/ before done/ (it is in in-progress/)` |
| 13 | Release somebody else's card | 1 | `FAIL card 'dry-02' is claimed by '<B>', not you (<A>).` |
| 14 | `blocked/` without a reason; because of a review | 1, 1 | `FAIL blocked/ requires a reason: ...`; `FAIL that reason reads like a review outcome, which never parks a card.` |
| 15 | A column that does not exist | 1 | `FAIL destination must be todo\|in-progress\|review\|blocked\|done` |
| 16 | `done/` with no verdict on the card | 1 | `FAIL card 'dry-01' has no closing record. The verdict of this round: none.` |
| 17 | Round 1 FAIL, round 2 PASS, merge, done | 0 | `OK   released dry-01 -> done/` |
| 18 | `cleanup.sh`, report only | 0 | `orphan: ... — card is in done/`, `findings: 2`; the worktree is still there |
| 19 | `cleanup.sh --apply`, one pass | 0 | `OK   removed worktree ...`, `OK   deleted merged branch card/dry-01`; run again: `findings: 0` |
| 20 | Claim `dry-03`, now that `dry-01` is done | 0 | `OK   claimed dry-03 on branch card/dry-03` |
| 21 | Old claims: 3 days old; no date at all | 0 | `STALE dry-old (claimed_by sess-gone, at ...)`; `UNDATED dry-hand is in in-progress/ with no parseable claimed_at ('')` |
| 22 | Break a live claim; break a stale one | 1, 0 | `... is only 0 minute(s) old, not stale (>24h). Refusing to break a live claim.`; on the card, `STALE CLAIM BROKEN by <A> (was 'sess-gone'). session is gone` |

Checked outside the script:

| # | Check | Result |
|---|---|---|
| 23 | Claude Code finds the factory's agents and skills through the `.claude/` links | All 18 agents and 6 skills were listed by name in a knowledge-repo session (2026-12-19) |
| 24 | The same files can be read from the app repo | 18 agents and, since 2026-12-20 (`p0f-08`), 6 skills, through `ebook-app/.claude/`; and from a card's worktree (`p0f-30`) |

## Defects found and fixed

Found by the first run, 2026-12-19. The commits are the fixes as first made; later cards
changed some of them again.

| # | Defect | Why it mattered | Fix (commit) |
|---|---|---|---|
| 1 | `release.sh` accepted only `in-progress/` as a source, so a card in `review/` could never reach `done/` | The review loop was a dead end — **every** card would have stalled in `review/` | `ea4372d` — sources are `in-progress`/`review`; `done/` reachable only from `review/` with a recorded `VERDICT: PASS`; added `review → in-progress` for the round-1 fix step |
| 2 | `cleanup.sh` reported on the local clone without syncing | A session's cleanup report silently described a stale board, so it missed another session's stale claim | `1addebe` — syncs first; per-section `none` counters |
| 3 | Stale-claim detection used **file mtime** | `git checkout` rewrites mtimes, so in any fresh clone a claim made days ago looked fresh — stale claims would never have been detected | `99536df` — parses the card's `claimed_at` (BSD + GNU `date`); a card in `in-progress/` with no parseable `claimed_at` is flagged as hand-moved |
| 4 | `cleanup.sh` died on a dirty working tree, and `--apply` needed two passes | Cleanup is exactly what you run when the tree is messy; and merged branches cannot be deleted while their worktree still has them checked out | read-only `kr_sync_report` (never rebases, warns how far behind); worktree removal moved ahead of branch deletion |

## Setup

The two sessions are **two independent clones of one bare remote**, not two terminals on one
checkout. That is the stricter test: race safety comes from git rejecting a non-fast-forward
push, which only one clone can win. No session name is set, so each clone makes its own
identity, as a real session does. `factory/scripts/tests/sandbox.sh` builds it.

## Not verified here

Stated plainly, because a passing gate should not imply more than it tested:

1. ~~Claude Code's discovery of the symlinked agents and skills.~~
   **RESOLVED 2026-12-19.** Claude Code refreshed its registry during the authoring
   session and now lists all 18 factory agents and all 6 skills, read through the
   `.claude/agents` → `../factory/agents` and `.claude/skills` → `../factory/skills`
   symlinks. Symlinked discovery works; the fallback (real files in `.claude/`) is
   not needed. Flag A is closed.
2. **Two `claude` processes.** The dry run races the scripts, not two running sessions.
   Each session needs its own clone; `FACTORY_SESSION` names a session and isolates nothing.
3. **A network remote, under contention.** `origin` is on GitHub since 2026-12-19 and one
   session has claimed and released through it many times, but the race itself was only run
   against a local remote. What a rejection looks like could differ there.
4. **Agents and skills in an app-repo session.** Test 24 shows that the links resolve. No
   Claude Code session was started there to see them listed by name.
