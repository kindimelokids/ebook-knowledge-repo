# Phase 0 Dry Run — Report

> Evidence for the Phase 0 gate (KICKOFF.md §7): "2 parallel sessions claim,
> finish, clean up without conflict". Run 2026-12-19 by session `phase-0-setup`.
> **Result: PASS, after four defects were found and fixed.**

## INDEX
1. [Result](#result) — read this alone if you only need the outcome
2. [Defects found and fixed](#defects-found-and-fixed) — the point of the exercise
3. [Setup](#setup) — how the two sessions were simulated
4. [Test log](#test-log) — 16 tests, what each proved
5. [Not verified here](#not-verified-here) — honest gaps
6. [Reproducing it](#reproducing-it)

## Result

| Gate requirement | Result |
|---|---|
| Two parallel sessions can claim work without conflict | **PASS** — concurrent claims on one card: one exit 0, one exit 2 |
| The loser recovers cleanly and takes other work | **PASS** — local state reset to `origin/master`, claimed a different card |
| Cards finish through the review loop | **PASS** — `todo → in-progress → review → in-progress (FAIL) → review → done` |
| Cleanup leaves no residue | **PASS** — branches deleted, worktrees removed, no claims left, both trees clean |
| Guards refuse the unsafe moves | **PASS** — 9 refusal paths, each with the right exit code |

Four defects were found by the dry run and fixed before it passed. That is the
value of the exercise: all four were in the scripts the whole factory depends on,
and none would have been visible from reading the code.

## Defects found and fixed

| # | Defect | Why it mattered | Fix (commit) |
|---|---|---|---|
| 1 | `release.sh` accepted only `in-progress/` as a source, so a card in `review/` could never reach `done/` | The review loop was a dead end — **every** card would have stalled in `review/` | `ea4372d` — sources are `in-progress`/`review`; `done/` reachable only from `review/` with a recorded `VERDICT: PASS`; added `review → in-progress` for the round-1 fix step |
| 2 | `cleanup.sh` reported on the local clone without syncing | A session's cleanup report silently described a stale board, so it missed another session's stale claim | `1addebe` — syncs first; per-section `none` counters |
| 3 | Stale-claim detection used **file mtime** | `git checkout` rewrites mtimes, so in any fresh clone a claim made days ago looked fresh — stale claims would never have been detected | `99536df` — parses the card's `claimed_at` (BSD + GNU `date`); a card in `in-progress/` with no parseable `claimed_at` is flagged as hand-moved |
| 4 | `cleanup.sh` died on a dirty working tree, and `--apply` needed two passes | Cleanup is exactly what you run when the tree is messy; and merged branches cannot be deleted while their worktree still has them checked out | read-only `kr_sync_report` (never rebases, warns how far behind); worktree removal moved ahead of branch deletion |

## Setup

Two sessions were simulated as **two independent clones of the same bare remote**,
not two terminals on one checkout. That is a stricter test: race safety comes from
git rejecting a non-fast-forward push, which only one clone can win.

```sh
git init --bare ~/projects/ebook/knowledge-repo.git      # flag B, approved
git clone ~/projects/ebook/knowledge-repo.git <scratch>/sess-a
git clone ~/projects/ebook/knowledge-repo.git <scratch>/sess-b
# each invocation: FACTORY_SESSION=sess-a FACTORY_APP_ROOT=... <script>
```

Three dummy cards were used and then deleted: `dry-01-dummy`, `dry-02-dummy`
(independent, different modules), and `dry-03-dependent` (`depends_on: dry-01-dummy`,
sharing module `dry/module-01` with it, to exercise both guards).

## Test log

| # | Test | Expected | Observed |
|---|---|---|---|
| 1 | Both sessions claim `dry-01` **concurrently** | exactly one wins | `sess-a` exit 0; `sess-b` exit 2 "push rejected — pick a different card" |
| 2 | Loser's local state after losing | clean, matching the remote | no uncommitted changes; `HEAD == origin/master`; board shows the winner's claim |
| 3 | Loser claims a different card | succeeds | `sess-b` claimed `dry-02` |
| 4 | Claim a card whose dependency is not `done/` | refused | exit 1 "dependency 'dry-01-dummy' is in in-progress/, not done/" |
| 5 | Claim a card already in `in-progress/` | refused as lost | exit 2 "somebody else has it" |
| 6 | Claim a card id that does not exist | refused | exit 1 "no card on the board" |
| 7 | Two concurrent worktrees in the app repo | isolated | separate branches and directories; neither saw the other's file |
| 8 | Remove a worktree with uncommitted changes | refused | exit 1 "has uncommitted changes" |
| 9 | Four release guards | all refused | no `VERDICT: PASS` → refused; non-owner release → refused; `blocked` without `-m` → refused; invalid destination → refused |
| 10 | Full loop incl. a round-1 FAIL | completes | `review → in-progress → review → done` for `dry-01`; `review → done` for `dry-02`; `in-progress → done` shortcut refused |
| 11 | Stale claim: live / stale / undated | correct in all three | live at 24h → none; `claimed_at` 3 days old (with mtime = now) → STALE; no `claimed_at` → UNDATED/hand-moved |
| 12 | `cleanup.sh` report-only | changes nothing | both branches and worktrees still present afterwards |
| 13 | `cleanup.sh --apply`, one pass | removes everything | 2 worktrees removed, 2 merged branches deleted, `card/*` empty, `worktree list` clean |
| 14 | `INDEX.md` drift | detected | an unlisted file in `factory/standards/` was reported; clean afterwards |
| 15 | Symlinked `.claude/agents` and `.claude/skills` | readable | 18 agents readable through the links **from both repos**; 6 skills readable **from the knowledge repo only** — the app repo has no `skills` symlink (round-1 finding 15, carded as `p0f-08`). All 18 agents have well-formed `name`/`description`/`tools`/`model` with `name` matching the filename; all 6 reviewers carry no `Write`/`Edit` |
| 16 | Claude Code actually **discovers** them through the symlinks | all 18 + 6 registered | PASS — the host refreshed its agent registry and listed all 18 factory agents and all 6 skills by name; see "Not verified here" item 1 |

Also checked: breaking a stale claim with `--force-stale` records the break on the
card (`STALE CLAIM BROKEN by sess-a (was 'sess-b')`) and clears `claimed_by` /
`claimed_at` when a card returns to `todo/`.

## Not verified here

Stated plainly, because a passing gate should not imply more than it tested:

1. ~~Claude Code's discovery of the symlinked agents and skills.~~
   **RESOLVED 2026-12-19.** Claude Code refreshed its registry during the authoring
   session and now lists all 18 factory agents and all 6 skills, read through the
   `.claude/agents` → `../factory/agents` and `.claude/skills` → `../factory/skills`
   symlinks. Symlinked discovery works; the fallback (real files in `.claude/`) is
   not needed. Flag A is closed.
2. **Two real terminals.** Two clones racing on one remote is a stronger test of
   the claim protocol, but it does not exercise two `claude` processes sharing one
   checkout. Sessions must each use their own clone or their own `FACTORY_SESSION`.
3. **A network remote.** The bare remote is local (flag B). GitHub adds latency
   and auth, not different push-rejection semantics. Swap with
   `git remote set-url origin <url> && git push -u origin master`.
4. **Real review quality.** The verdicts in the dry run were hand-written
   placeholders. Whether the reviewer agents grade well is tested by Phase 1, not here.

## Reproducing it

```sh
cd ~/projects/ebook/knowledge-repo
factory/scripts/cleanup.sh          # expect: findings: 0
# then create two dummy cards, clone the remote twice, and race claim.sh
```
