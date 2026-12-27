---
id: p0f-11-verdict-string-mismatch
title: Make the card template's Review field satisfy the done gate it is checked against
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 2, 2026-12-19 (finding 3)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:40:06+0530
branch: card/p0f-11-verdict-string-mismatch
review_round: 1
---

# p0f-11-verdict-string-mismatch — Make the card template's Review field satisfy the done gate it is checked against

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`release.sh` greps a card for the literal string `VERDICT: PASS` before allowing `done/`, but `task-card.md`'s Review field shape is `Round 1: <verdict + date>`, which never produces it. No standard, skill or agent file tells anyone to paste the reviewer's verdict block onto the card. An author who fills the template exactly as directed writes `- Round 1: PASS 2026-12-19` and is then refused with "no recorded 'VERDICT: PASS'".

## Acceptance criteria

- [x] AC1 — Filling `task-card.md`'s Review field exactly as the template directs produces a card that `release.sh ... done` accepts.
- [x] AC2 — Exactly one place defines how a verdict is recorded on a card, and the template, the review skill and `release.sh` all agree with it.
- [x] AC3 — A card carrying only a round-1 `PASS` with no round 2 is accepted: one passing review is enough (owner's decision, 2026-12-19, replacing this criterion's original wording).
- [x] AC4 — A regression test covers an accepted verdict and a template-shaped one.

## Files to load

| Path | Why |
|---|---|
| `factory/templates/task-card.md` | the Review field shape |
| `factory/scripts/release.sh` | the grep |
| `factory/skills/review/SKILL.md` | where the verdict block is defined |

## Out of scope

- Changing the verdict vocabulary (PASS/FAIL/BLOCKED).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | The template has a place to paste the block, with the verdict on its own line | `tests/board-scripts.sh` "11 AC1" fills in the shipped template and releases it |
| 2 | `review-loop.md#the-verdict` defines it. The template, the review skill and the message of `release.sh` point there | Read |
| 3 | — | "27 AC2 a pasted PASS block": one round, accepted |
| 4 | Both cases | "11 AC1" and "27 AC2" |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

No findings.

Notes: a filled-in Review section from the bug-card and fix-card templates is accepted too.
```

- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-2 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. The bug-card template and the `risk-` card had no Review section at all; both have one now. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
