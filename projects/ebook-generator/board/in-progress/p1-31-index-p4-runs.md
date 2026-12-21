---
id: p1-31-index-p4-runs
title: Separate runs in P4-c, and generated rival books in P4-d
phase: 1
agent: researcher
status: in-progress
modules: []
depends_on: [p1-30-index-card-scope]
repo: knowledge-repo
severity: Medium
source: review of p1-30-index-card-scope round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T05:46:06+0530
branch: 
created: 2026-12-21
---

# p1-31-index-p4-runs — Separate runs in P4-c, and generated rival books in P4-d

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The suggested cards in `research/INDEX.md` describe each measurement as its source row gives it, and no more.

Source: review of p1-30-index-card-scope round 1.

## Acceptance criteria

- [ ] AC1 (Medium) — P4-c no longer says "from the same runs": rows 9, 11 and 12 are their own runs, as
      `ai-cost.md` and `image-consistency.md` give them (5 chapters per candidate model at its lowest and default
      effort; the judge on 30 generated chapters; one GPT-Image-2.6 picture at each quality and size).
- [ ] AC2 (Low) — P4-d's row 18 part says to generate one book in each rival tool and compare the images side
      by side, as `competitors.md` gives it, without "ours".

- [ ] AC3 (Low, round 2 of `p1-30`) — P4-e prints one page at JPEG quality 60, 75, 85 and 95 and compares them,
      as `image-consistency.md` gives it.
- [ ] AC4 — Every suggested card's "What it does" is checked part by part against the "How to settle" of each row
      given to it, and says no more than those rows (so no further wording card is needed).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `research/INDEX.md` | §What still needs a measurement or an answer, P4-c and P4-d |
| `research/ai-cost.md`, `research/image-consistency.md`, `research/competitors.md` | their "Open questions" rows |

## Out of scope

- Any claim or verdict.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-research.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: filed from round 1 of `p1-30` (one Medium, one Low).
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: AC3 added from round 2 of `p1-30` (one Low); AC4, a full pass over every card, so the wording is settled once.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
