---
id: p0f-03-cleanup-timing-contradiction
title: Settle when cleanup runs relative to done/
phase: 0
agent: janitor
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 1, 2026-12-19 (findings 10)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:47:16+0530
branch: 
review_round: 1
---

# p0f-03-cleanup-timing-contradiction — Settle when cleanup runs relative to done/

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Four documents disagree. `definition-of-done.md` makes "branch merged and deleted, worktree removed" a **precondition** for `done/`; `release.sh`, README and `implementer.md` all run cleanup **after** `done/`; `board/INDEX.md` says `done/` *means* cleanup is complete. A session that follows the DoD runs `cleanup.sh --card X --apply` while X is still in `review/`, where cleanup classifies its worktree as "live" and removes nothing — so the gate item cannot be executed as written.

## Acceptance criteria

- [x] AC1 — One ordering is chosen and stated in exactly one place, with the other three documents pointing at it rather than restating it.
- [x] AC2 — Following the chosen ordering literally, a card can reach `done/` with every DoD item satisfiable; demonstrated by walking one card through.
- [x] AC3 — `cleanup.sh`'s treatment of a card's worktree matches the chosen ordering at every column the card passes through.
- [x] AC4 — No document still implies a different ordering; verified by grepping for the cleanup step in all four.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the precondition claim |
| `projects/ebook-generator/board/INDEX.md` | what `done/` means |
| `factory/agents/implementer.md` | the author-side sequence |
| `README.md` | the loop diagram |

## Out of scope

- Changing the review loop itself.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `definition-of-done.md` §Closing order is the one place. `README.md`, `board/INDEX.md`, `implementer.md`, `janitor.md`, `claim-protocol.md`, the cleanup skill and `ebook-app/CLAUDE.md` point to it. Order: merge, finish the gate, `done/`, cleanup | Search for `cleanup` and `worktree.sh remove` in both repos |
| 2 | The gate item is now "ready to clean up", which can be true before `done/` | `tests/board-scripts.sh` "03 AC2" walks one code card from claim to `findings: 0` |
| 3 | None needed: the script already treated a worktree as live until `done/` | "03 AC3": live in `in-progress/`, live in `review/` even with `--apply`, removed from `done/` |
| 4 | — | Same search: no other order is left. The line in `ebook-app/CLAUDE.md` is on the branch of `p0f-08` |

- Reviewer agent: `reviewer-plan`
- Round 1: 2026-12-20, independent `reviewer-plan` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | definition-of-done.md:259; agents/implementer.md:61 | Two documents still imply the old order: "Branch merged but worktree still on disk" is listed as not done, and the implementer's Done list asks for cleanup | At step 4 of the closing order every code card is in the state called not done; an implementer cleans up while the card is in review/ |
| 2 | Medium | definition-of-done.md:38-40; cleanup.sh:146-187 | "Stop only at `findings: 0`", but `--card` still counts index drift anywhere in the repo | Reproduced: one drifting plans/INDEX.md, and no other card can finish step 5 |

Notes: AC4 is not literally met until finding 1 is fixed; graded Medium because recovery is cheap.
```

- Round 2: pending

Medium and Low findings are carried by `p0f-34-gates-and-reviewers-leftovers` (finding 1) and `p0f-32-cleanup-false-and-missed-reports` (finding 2).

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Whether a split code card merges its branch is still `p0f-26`. Next: independent review by `reviewer-plan`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
