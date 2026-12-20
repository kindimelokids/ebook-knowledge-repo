---
id: p0f-36-fences-counts-and-severity
title: Broken fences, line counts and a lost severity
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-31, p0f-32, p0f-33 and p0f-35 round 1, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T14:32:34+0530
branch: 
created: 2026-12-20
---

# p0f-36 — Broken fences, line counts and a lost severity

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the round 1 reviews left over in the scripts. None of it is wrong on the board as it is; each gives a wrong or puzzling answer on an input that can occur.

## Acceptance criteria

- [ ] AC1 — A card whose Review section has a fence that hides a later round or marker is refused by `split.sh` before it writes anything, and by `release.sh`, with a message that names the fence. A verdict line above the first `- Round N:` line closes nothing on a card that has such lines.
- [ ] AC2 — In an index, `cleanup.sh` ties a count to the document the row lists, and reports a count it cannot read or tie to a document. A link to a file of the same name elsewhere does not list the local one. `~08` is the number eight.
- [ ] AC3 — A fix card asks for the severity of its finding, as a `risk-` card does.
- [ ] AC4 — After an edit conflict, running the command again names the author's files, not the board.
- [ ] AC5 — `gate-records.sh` reads "End-to-end" whole. Each behaviour of this card has a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `card_verdicts`, `kr_sync` |
| `factory/scripts/release.sh`, `split.sh` | the refusals; the fix card |
| `factory/scripts/cleanup.sh` | the index section |
| `factory/scripts/tests/gate-records.sh` | the names |
| `factory/standards/review-loop.md`, `index-first.md` | what they promise |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |

## Out of scope

- The two-round count → `p0f-33`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
