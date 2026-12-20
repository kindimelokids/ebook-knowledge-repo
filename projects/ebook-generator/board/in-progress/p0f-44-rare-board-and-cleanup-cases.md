---
id: p0f-44-rare-board-and-cleanup-cases
title: Rare cases in the board scripts and the cleanup report
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-36, p0f-38, p0f-39, p0f-41 and p0f-45, 2026-12-20 (Medium and Low findings)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T19:22:47+0530
branch: 
created: 2026-12-20
---

# p0f-44 — Rare cases in the board scripts and the cleanup report

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What these reviews left over. Nearly all need two things to happen in the same moment, or a card edited by hand. None loses committed work.

## Acceptance criteria

- [ ] AC1 — After a conflict between commits on a board file, and after an edit conflict, the second run names what is left to do, with `git add` where it is needed; each message has a check.
- [ ] AC2 — A failed move says "nothing was moved" only when that is true, loses no edit that was saved to the card meanwhile, and leaves no second copy of it. The retries and the refusal to write over a card have a check.
- [ ] AC3 — `cleanup.sh` finds the worktree of a card on a detached HEAD, and reports no false drift or stray directory for the rows and the link named in the findings.
- [ ] AC4 — The advice printed for an ungraded card that goes to `blocked/` works as printed, and `claim-protocol.md` names the list of another card under exit code 1.
- [ ] AC5 — A round hidden by a fence that is closed again is refused, or the limit is described.
- [ ] AC6 — From `p0f-41`: the steps of `split.sh`, `review-loop.md` §The split and `fix-card.md` say that the reviewer was copied, and to change it in both places of the new card. The `risk-` card has a check. `definition-of-done.md` says whether "first in the table" means the reviewer or the row.
- [ ] AC7 — From `p0f-45`: the rules for calculations in `research-with-verification` also cover a statement in words, an input of which only a part is used, a number of ours that equals a sourced one, and a number that cancels out. `reviewer-research` takes its severities for the verification card from the table there.
- [ ] AC8 — From round 2 of `p0f-38`: an edit saved to the card while the push runs is kept, a commit of the user that lands meanwhile is never dropped, and the advice then printed works. `worktree.sh remove` and `cleanup.sh --apply` delete no untracked file and no autostash, whatever the git settings. Of two worktrees named after the card, a checkout takes its own; that has a check.
- [ ] AC9 — From round 2 of `p0f-33….f1`, `….f2` and `p0f-39`: a round line or verdict quoted in an unfenced review never replaces the real one; a card that was split stays split, whatever is written below. The texts say where a missing line and a late verdict go, and `templates/INDEX.md` names `review_lines`.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `kr_begin_move`, `kr_undo_move`, `kr_commit_paths`, `require_no_conflict`, `card_verdicts` |
| `factory/scripts/claim.sh`, `factory/scripts/release.sh`, `factory/scripts/split.sh`, `factory/scripts/cleanup.sh` | the callers |
| `factory/standards/claim-protocol.md` | §Exit codes |
| `factory/standards/review-loop.md`, `factory/standards/definition-of-done.md`, `factory/templates/fix-card.md` | the lines for AC6 |
| `factory/skills/research-with-verification/SKILL.md`, `factory/agents/reviewer-research.md` | the lines for AC7 |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |
| the cards `p0f-36`, `p0f-38`, `p0f-39`, `p0f-41`, `p0f-45` | the findings, with their steps |

## Out of scope

- The High findings of those reviews: fixed on their own cards.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-36`, `p0f-38` and `p0f-39`; AC6 added from `p0f-41`, AC7 from `p0f-45`, AC8 from round 2 of `p0f-38`, AC9 from round 2 of `p0f-33….f1`, `….f2` and `p0f-39`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
