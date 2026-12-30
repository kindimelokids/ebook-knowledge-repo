---
id: p3-06-direction-2-money-admin-screens.m5-gathered
title: "Direction 2: gathered dated-frame findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: in-progress
modules: [projects/ebook-generator/design/app/direction-2/]
depends_on: [p3-06-direction-2-money-admin-screens.m4-allowance-split]
milestone: E
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-30T15:23:44+0530
branch: 
created: 2026-12-24
---

# p3-06-direction-2-money-admin-screens.m5-gathered — Direction 2: gathered dated-frame findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b), picked direction only: run near the Phase 4 gate. Source: `p3-06-direction-2-money-admin-screens.m4-allowance-split` round 1 (quoted on its done card).

## Acceptance criteria

- [ ] AC1 — Findings 1-4 of `p3-06-direction-2-money-admin-screens.m4-allowance-split`'s round 1 are closed: every A10/A16 frame is dated to a moment the sheet has (or labelled an alternative), phone-only frames are tagged and replayed as their own account, A11's language views list the same items at one moment, and B04's paused frames carry a date when a failed renewal can exist.
- [ ] AC2 — check_sample.py replays every user frame against its own account and compares listed items (not only books) across states at one moment; mutate.py gains one mutation per finding and catches all.
- [ ] AC3 — INDEX exact; tokens only; no spec ids in UI text.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `projects/ebook-generator/board/done/p3-06-direction-2-money-admin-screens.m4-allowance-split.md` | the findings |
| `projects/ebook-generator/design/app/direction-2/sample-sheet.md` | the ledger |
| `projects/ebook-generator/design/app/direction-2/INDEX.md` | files |
| `projects/ebook-generator/design/app/direction-2/checks/` | the checks |

## Out of scope

- New screens or states.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-design.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-06-direction-2-money-admin-screens.m4-allowance-split`'s round-1 PASS.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
