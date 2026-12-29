---
id: p0f-46-quoted-markers-and-kept-copies.m1-gathered
title: "p0f-46 leftovers: a check for the symlink half of finding 8, and where the SPLIT marker gate starts"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
modules: [factory/scripts/lib.sh, factory/scripts/tests/board-scripts.sh]
depends_on: [p0f-46-quoted-markers-and-kept-copies, p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit]
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p0f-46-quoted-markers-and-kept-copies.m1-gathered — p0f-46 leftovers

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p0f-46-quoted-markers-and-kept-copies` round 1, findings 3 and 4 (Low), verbatim on that card.

## Acceptance criteria

- [ ] AC1 — Finding 3 (Low): the check "46 AC4 ... its uncommitted file is found" passes on `b6ef4224` and with the `pwd -P` resolution of `WT_ROOT` removed. Make it reproduce the missed-file half of finding 8 (two worktrees named after the card, one under a `FACTORY_WT_ROOT` that runs through a link), so that it fails without the resolution.
- [ ] AC2 — Finding 4 (Low): the SPLIT / ACCEPTED marker gate in `card_verdicts` is any `## Handoff log` line above the marker, not where the log really starts. An unfenced review that quotes a `## Handoff log` line and then `## Review — round 2 outcome: SPLIT` still closes the card. Decide: make the gate the last such heading before the marker, or record that an unfenced paste is already forbidden (`review-loop.md`) and close with the reason. Either way a check shows the outcome.
- [ ] AC3 — Every `factory/scripts/tests/*.sh` passes under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `card_verdicts`, `WT_ROOT` |
| `factory/scripts/tests/board-scripts.sh` | the p0f-46 section |
| `projects/ebook-generator/board/done/p0f-46-quoted-markers-and-kept-copies.md` | the round 1 verdict |

## Out of scope

- The `kr_move_commit` regression: `p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: filed from round 1 of `p0f-46-quoted-markers-and-kept-copies` (Low 3, Low 4); seeded after its round 2 split.
