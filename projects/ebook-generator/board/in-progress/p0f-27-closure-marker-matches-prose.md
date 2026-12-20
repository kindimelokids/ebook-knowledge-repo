---
id: p0f-27-closure-marker-matches-prose
title: Stop release.sh accepting a closure marker that is only mentioned in prose
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: found while working p0f-19-universal-gate-vs-split, 2026-12-19
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:41:12+0530
branch: card/p0f-27-closure-marker-matches-prose
---

# p0f-27-closure-marker-matches-prose — Stop release.sh accepting a closure marker that is only mentioned in prose

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`release.sh` looks for the closure markers anywhere in the card. A card that merely
mentions one can be released to `done/` with no review at all. On 2026-12-19,
`p0f-11` and `p0f-19` both matched before any reviewer had seen them.

## Acceptance criteria

- [ ] AC1 — Given an unreviewed card in `review/` whose Goal mentions a marker, when
      it is released to `done/`, then it is refused.
- [ ] AC2 — Given a real pasted verdict block, or a marker written by `split.sh`, then
      the release is accepted. Every card already in `done/` still matches.
- [ ] AC3 — Both have a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/release.sh` | the marker check before `done/` |
| `factory/scripts/split.sh` | how the markers are written |
| `factory/standards/definition-of-done.md` | §The three closures |

## Out of scope

- How the card template records a verdict → `p0f-11`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed while working p0f-19.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
