---
id: p0f-21-no-gate-for-e2e-cards
title: End-to-end test cards have a gate they can satisfy
phase: 0
agent: spec-writer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0h-02 round 2, 2026-12-19 (finding 3)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:48:31+0530
branch: 
---

# p0f-21 — End-to-end test cards have a gate they can satisfy

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Neither Code gate fits a Phase 7 e2e card (KICKOFF §7: `e2e/` tests, validator reports, 10 sample books). Such a card's tests are written **after** the code and are expected to **pass**: the test-first gate requires a failing suite, and the implementation gate requires "tests were written before the code and failed first", which an e2e card can never make true and must erase via rule 2. A Phase 7 reviewer either picks a gate whose central item is unsatisfiable, or reads "the code" as an artifact the card did not produce in order to mark it n/a.

## Acceptance criteria

- [ ] AC1 — A Phase 7 e2e card has an applicable gate whose items it can satisfy, named in the standard.
- [ ] AC2 — The gate covers what actually matters for e2e work: evidence committed per criterion, error paths walked deliberately, persistence checked after reload, and generated artifacts inspected by content rather than by first page.
- [ ] AC3 — `e2e-tester.md` and the standard agree on it; neither relies on the other.
- [ ] AC4 — **The class:** every phase in KICKOFF §7 is checked for a card kind with no applicable gate, and the result is listed phase by phase.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the Code gates |
| `factory/agents/e2e-tester.md` | what an e2e card produces |
| `KICKOFF.md` §7 | the Phase 7 outputs |

## Out of scope

- The combined test-then-implement ambiguity → `p0f-20`.
- The process-document gate → `p0f-18`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 sess-p0h02: filed from a review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: repaired the card. Each field had been written one place too late, so the title held the agent and the Goal held the criteria. No wording changed except the title.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
