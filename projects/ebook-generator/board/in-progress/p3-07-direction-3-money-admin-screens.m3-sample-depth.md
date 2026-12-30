---
id: p3-07-direction-3-money-admin-screens.m3-sample-depth
title: "Direction 3: the sample sheet covers topics, versions, attempts, the overdue list and the full ledger"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: in-progress
modules: [projects/ebook-generator/design/app/direction-3]
depends_on: []
milestone: E
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-71328593
claimed_at: 2026-12-30T15:17:51+0530
branch: 
created: 2026-12-23
---

# p3-07-direction-3-money-admin-screens.m3-sample-depth — Direction 3: the sample sheet covers topics, versions, attempts, the overdue list and the full ledger

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The card `p3-07-direction-3-money-admin-screens.m2-sample-agreement` passed with 6 Medium and 4 Low findings (quoted on its done card, Round 1): its sample sheet and agreement script did not cover topics, version and attempt numbers, the overdue file or the B16 ledger. Rule 6 makes each one a card. Run it only if direction 3 is the owner's pick at the Phase 3 gate (author's sequencing, see HANDOFF).

## Acceptance criteria

- [ ] AC1 — Each of the ten findings of `p3-07-direction-3-money-admin-screens.m2-sample-agreement`'s round-1 verdict is closed on the screen it names, checked by rendering it.
- [ ] AC2 — The sheet and the agreement script also cover each book's topic, versions and their kinds, fix attempts, the overdue list and every credit added or spent (B16 lists them all), and the script passes.
- [ ] AC3 — Tokens clean; INDEX line counts exact; verify.py 184/184.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p3-07-direction-3-money-admin-screens.m2-sample-agreement.md` | the findings, verbatim |
| `projects/ebook-generator/design/app/direction-3/sample.md` | the sheet |
| `projects/ebook-generator/specs/features/feature-11-admin.md` | AC15 |

## Out of scope

- Other directions' screens.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-design.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-07-direction-3-money-admin-screens.m2-sample-agreement`'s round-1 PASS (6 Medium, 4 Low).
- 2026-12-30 s-Prashants-MacBook-Pro-71328593: claimed.
