---
id: p0f-31-verdict-reading-edge-cases
title: Quoted verdicts never close a card, and pasted ones are understood
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-27 round 1, 2026-12-20 (findings 1 to 3)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T10:30:13+0530
branch: 
created: 2026-12-20
---

# p0f-31 — Quoted verdicts never close a card, and pasted ones are understood

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The scripts read the verdict from the card text. Some ways of quoting a card still count as a verdict, and one honest way of pasting a verdict does not.

## Acceptance criteria

- [ ] AC1 — A Review section quoted in a `~~~` fence, an indented fence or a fence of four backticks does not count.
- [ ] AC2 — A verdict line quoted as evidence inside a pasted review does not count; the reviewer's own verdict does.
- [ ] AC3 — A verdict block indented under its bullet is either accepted, or refused with a message that names the indentation.
- [ ] AC4 — Every card now in `done/` still reads as closed. Each case above has a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `card_verdicts` |
| `factory/scripts/release.sh` | the refusal |
| `factory/standards/review-loop.md` | §The verdict |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |

## Out of scope

- The wording of the verdict itself.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the round 1 reviews of the factory cards.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
