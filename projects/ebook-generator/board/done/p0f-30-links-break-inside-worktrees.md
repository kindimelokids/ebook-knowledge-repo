---
id: p0f-30-links-break-inside-worktrees
title: Agents, skills and the knowledge repo resolve inside a card's worktree
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: both
severity: Medium
source: found while working on p0f-08, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:55:43+0530
branch: card/p0f-30-links-break-inside-worktrees
created: 2026-12-20
review_round: 2
---

# p0f-30 — Agents, skills and the knowledge repo resolve inside a card's worktree

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`ebook-app/.claude/agents` points at `../../knowledge-repo/...`, and its `settings.json` allows
`../knowledge-repo`. Both are right in `ebook-app`. In a card's worktree,
`../ebook-app-wt/<card-id>`, the same paths lead to `ebook-app-wt/knowledge-repo`, which does not
exist. Every Phase 6 session works in a worktree, so none of them would find the factory agents.

## Acceptance criteria

- [x] AC1 — Given a worktree made by `worktree.sh create`, then `.claude/agents`, `.claude/skills`
      and `../knowledge-repo` resolve from inside it.
- [x] AC2 — `cleanup.sh` does not report or remove whatever makes that work.
- [x] AC3 — Both have a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/worktree.sh` | where worktrees are made |
| `factory/scripts/cleanup.sh` | section 2, worktrees |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |

## Out of scope

- The missing `skills` link itself → `p0f-08`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `worktree.sh create` puts a link to the knowledge repo beside the worktrees | `tests/board-scripts.sh` "30 AC1"; and in the real worktree of `p0f-08`, 18 agents and 6 skills can be read |
| 2 | `cleanup.sh` skips links there | "30 AC2" |
| 3 | 2 checks fail on the old scripts; AC2 cannot fail there, because the old script made no link | Finished suite run on both versions |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | worktree.sh:22; lib.sh:8-12 | Scripts run through the new link keep the link's path, so they look for the app repo at `ebook-app-wt/ebook-app` | Reproduced: `release.sh <id> review` with uncommitted work exits 0; `cleanup.sh --card <id> --apply` says `findings: 0` and removes nothing; `worktree.sh create` fails |
| 2 | High | worktree.sh:22 | All worktrees share one link, and every `create` points it at the checkout that ran it | Reproduced with two checkouts: A's worktree switches to B's; A's release is refused, A's claim is stamped and committed as B, B's HEAD and staged edits move |

Notes: the suite misses both; it checks only that paths exist.
```

**Fixes after round 1**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: through the link, uncommitted work was not seen and cleanup found nothing | `lib.sh` works from the real path of the repo, not from the link | The walk "03 / 30" now calls the scripts through the link; with the logical path put back, 8 checks fail |
| 2 | Yes: with two clones, the second `create` moved the link of the first | Each checkout has its own directory, `<app>-wt/<checkout>/`, with its own link. An existing link is never pointed elsewhere; a directory that belongs to another checkout is refused. `cleanup.sh`, `worktree.sh remove` and `release.sh` find a worktree by its branch, wherever it stands | Checks "30 A's worktree still leads to A" and after; with relinking put back, 3 checks fail. The app repo change of this card was made in a real worktree of the new kind |

- Round 2: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | lib.sh:284-287, 409 | A worktree is found only by its checked-out branch; during a rebase or with a detached HEAD the check looks at the main app checkout instead | `release review` exits 0 with uncommitted work in that worktree |
| 2 | Medium | lib.sh:285, 409 | With no app repo to be found, releasing a code card ends without a word | Exit 128, empty output, nothing moved |
| 3 | Low | lib.sh:286 | A long worktree list ends the script silently | From about 100 worktrees: exit 141 |
| 4 | Low | worktree.sh:23-31 | `create` follows the old shared link that round 1's version made | The worktree lands inside the knowledge repo. The old link is gone on this machine |
| 5 | Low | lib.sh:15; worktree.sh:24 | The directory is tied to the checkout's name | After a rename, `../knowledge-repo` in older worktrees leads nowhere |

Round 1: both High findings are gone, checked by reproduction and by undoing each fix. AC1 to AC3 met. The app branch is right and not merged yet.
```

Round 2: all five findings are carried by `p0f-38-commit-and-worktree-edge-cases`.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed while working on p0f-08.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 3 criteria. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL, fixing
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: fixed both High findings. The card now also changes `ebook-app/CLAUDE.md`, which named the old path (branch `card/p0f-30-links-break-inside-worktrees`). Next: round 2, a fresh `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
