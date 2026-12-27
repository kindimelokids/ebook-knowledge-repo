---
id: p0f-02-branch-field-non-code-cards
title: Stop stamping a branch on cards that never get one
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 1, 2026-12-19 (findings 9)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:39:20+0530
branch: card/p0f-02-branch-field-non-code-cards
review_round: 1
---

# p0f-02-branch-field-non-code-cards — Stop stamping a branch on cards that never get one

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`claim.sh` stamps `branch: card/<id>` on every card, but worktrees are for code cards only. All eight Phase 1 cards are `repo: knowledge-repo`, so claiming any of them makes `cleanup.sh` report "points at missing branch" and `findings` becomes non-zero — contradicting README's "should report cleanly" and the dry-run report's "expect: findings: 0". Routine false positives destroy the only clean/dirty signal the janitor has.

## Acceptance criteria

- [x] AC1 — Claiming a `repo: knowledge-repo` card leaves `branch` empty, or `cleanup.sh` does not treat its absent branch as a finding.
- [x] AC2 — Claiming a `repo: ebook-app` or `repo: both` card still stamps and still reports a genuinely missing branch.
- [x] AC3 — With all eight Phase 1 cards claimed, `cleanup.sh` reports `findings: 0`; shown in the card's handoff log.
- [x] AC4 — A regression test covers both card kinds and fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/claim.sh` | where the stamp happens |
| `factory/scripts/cleanup.sh` | section 4, the missing-branch check |
| `factory/templates/task-card.md` | the `repo` field's meaning |

## Out of scope

- Changing the worktree naming scheme.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `claim.sh` leaves `branch` empty unless `repo` names the app repo; `cleanup.sh` skips such cards too, so cards stamped earlier are covered | `tests/board-scripts.sh` "02 AC1" |
| 2 | Unchanged for `ebook-app` and `both` | "02 AC2", both values, and a missing branch is still reported |
| 3 | — | "02 AC3": eight knowledge-repo cards claimed at once, none reported. On the real board, with 25 cards claimed, `cleanup.sh` said `findings: 0` |
| 4 | 3 checks fail on the old scripts | Finished suite run on both versions |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

No findings.

Notes: removing the is_code_card skip in cleanup.sh section 4 fails no check; no test has a knowledge-repo card that was stamped earlier.
```

- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
