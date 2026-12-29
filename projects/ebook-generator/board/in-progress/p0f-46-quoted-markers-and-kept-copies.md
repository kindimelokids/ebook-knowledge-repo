---
id: p0f-46-quoted-markers-and-kept-copies
title: Quoted markers, hooks and kept copies in the board scripts
phase: 0
agent: implementer
status: in-progress
modules: [factory/scripts/lib.sh, factory/scripts/split.sh, factory/scripts/release.sh, factory/scripts/worktree.sh, factory/scripts/cleanup.sh, factory/scripts/tests/board-scripts.sh, factory/standards/claim-protocol.md]
depends_on: [p0f-61-claim-respects-open-chains, p0f-62-chain-guard-script-gaps]
repo: knowledge-repo
severity: Medium
source: review of p0f-44 round 1, 2026-12-20 (five Medium, four Low)
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T13:01:22+0530
branch: 
created: 2026-12-20
---

# p0f-46 — Quoted markers, hooks and kept copies in the board scripts

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the review of `p0f-44` left over; its table on that card has the numbers used here. **No card waits for this one.** Until it is done: paste every review in a fence (finding 1), and do not add a git hook that changes files in this repo (finding 2).

## Acceptance criteria

- [ ] AC1 — Findings 1 and 2, both made worse by `p0f-44`: a quoted SPLIT or ACCEPTED heading closes no card and stops no split, while a card that was really split stays split. No commit of the user is undone when a hook changes files.
- [ ] AC2 — Findings 3 and 5: an edit made during a move is kept whether or not it was staged. If the copy cannot be made, the file is not replaced, and the message says so.
- [ ] AC3 — Finding 4: after two commits on top of ours, the printed command gives up the move and keeps both commits.
- [ ] AC4 — Findings 6 to 8: a conflict from a merge gets its own message. `worktree.sh remove` refuses a worktree with a merge autostash. A `FACTORY_WT_ROOT` through a symlink gives the same results as the real path.
- [ ] AC5 — Finding 9: no copy is made of what the script wrote itself; `cleanup.sh` lists the kept copies, and `claim-protocol.md` says what they are.
- [ ] AC6 — Each behaviour has a check that fails without its fix. If a fix makes the move code in `lib.sh` longer again, look first for a simpler way to move a card, such as a temporary worktree.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `card_closure`, `kr_put_back`, `kr_commit_paths`, `kr_take_back`, `require_no_conflict` |
| `factory/scripts/split.sh`, `release.sh`, `worktree.sh`, `cleanup.sh` | the callers |
| `factory/standards/claim-protocol.md`, `review-loop.md` | what they promise |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |
| the card `p0f-44` | the findings |

## Out of scope

- The merge policy for split code cards → `p0f-26`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from round 1 of `p0f-44`.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/scripts/lib.sh`, `factory/scripts/split.sh`, `factory/scripts/release.sh`, `factory/scripts/worktree.sh`, `factory/scripts/cleanup.sh`, `factory/scripts/tests/board-scripts.sh`, `factory/standards/claim-protocol.md`, because its ACs change lib.sh and its callers split.sh, release.sh, worktree.sh, cleanup.sh, extend board-scripts.sh (AC6) and edit claim-protocol.md (AC5); `depends_on` gains `p0f-61-claim-respects-open-chains` (they share a module). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: `depends_on` gains `p0f-62-chain-guard-script-gaps` (both hold `factory/scripts/lib.sh`; coordinator's ordering, the smaller card first).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
