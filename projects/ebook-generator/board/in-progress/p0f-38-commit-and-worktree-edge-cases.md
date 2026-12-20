---
id: p0f-38-commit-and-worktree-edge-cases
title: A split touches only its own files; every worktree is found
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-15 and p0f-30 round 2, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T14:32:53+0530
branch: 
created: 2026-12-20
---

# p0f-38 — A split touches only its own files; every worktree is found

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the round 2 reviews left over. The first criterion goes first: it is the only known case in which a script can delete a file for good.

## Acceptance criteria

- [ ] AC1 — `split.sh` commits and undoes only the cards it wrote, by name, also in a checkout whose path has a space. Another file in `todo/` is never deleted or committed.
- [ ] AC2 — What `claim-protocol.md` says about staged work is what happens to it: staged edits stay staged, or the text says they come back unstaged.
- [ ] AC3 — If a git command fails after the card has moved, the move is undone. A commit that lands while the script builds its own is not reverted by it.
- [ ] AC4 — A card's worktree is found during a rebase and with a detached HEAD, and in a list of any length. With no app repo to be found, the refusal says so.
- [ ] AC5 — `worktree.sh create` does not follow an old shared link, and a renamed checkout is either handled or described. Each behaviour of this card has a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `kr_commit_paths`, `kr_sync`, `card_worktree`, `require_committed_output` |
| `factory/scripts/split.sh` | what it commits |
| `factory/scripts/worktree.sh` | the link |
| `factory/standards/claim-protocol.md` | staged work; the worktree rule |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |

## Out of scope

- Sharing one checkout between sessions, which stays forbidden.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
