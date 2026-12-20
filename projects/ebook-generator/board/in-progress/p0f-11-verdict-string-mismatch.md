---
id: p0f-11-verdict-string-mismatch
title: Make the card template's Review field satisfy the done gate it is checked against
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 2, 2026-12-19 (finding 3)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:40:06+0530
branch: card/p0f-11-verdict-string-mismatch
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

- [ ] AC1 — Filling `task-card.md`'s Review field exactly as the template directs produces a card that `release.sh ... done` accepts.
- [ ] AC2 — Exactly one place defines how a verdict is recorded on a card, and the template, the review skill and `release.sh` all agree with it.
- [ ] AC3 — A card carrying only a round-1 `PASS` with no round 2 is accepted: one passing review is enough (owner's decision, 2026-12-19, replacing this criterion's original wording).
- [ ] AC4 — A regression test covers an accepted verdict and a template-shaped one.

## Files to load

| Path | Why |
|---|---|
| `factory/templates/task-card.md` | the Review field shape |
| `factory/scripts/release.sh` | the grep |
| `factory/skills/review/SKILL.md` | where the verdict block is defined |

## Out of scope

- Changing the verdict vocabulary (PASS/FAIL/BLOCKED).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-2 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
