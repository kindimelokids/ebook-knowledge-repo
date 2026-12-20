---
id: p0f-37-reviewer-inputs-and-handoff
title: Reviewers can load and run what their checklists ask for
phase: 0
agent: spec-writer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-34 and p0f-35 round 1, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T14:32:44+0530
branch: 
created: 2026-12-20
---

# p0f-37 — Reviewers can load and run what their checklists ask for

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the round 1 reviews left over in the documents.

## Acceptance criteria

- [ ] AC1 — On a card that delivers a script and something else, somebody with a shell runs the script tests before it closes, and `definition-of-done.md` says who.
- [ ] AC2 — `reviewer-architecture.md` may load the card and an investigation's results. The operations items in `reviewer-plan.md` can be checked with what it may load.
- [ ] AC3 — `bug-card.md` names the gate and the reviewer of an investigation card.
- [ ] AC4 — The kind table on `p0f-18` lists `p0f-31` to `p0f-37` by what they changed.
- [ ] AC5 — `HANDOFF.md` says what each card in `review/` needs, puts them before new work, and counts the templates right.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | §Which gate applies |
| `factory/agents/reviewer-architecture.md`, `reviewer-plan.md` | what they load |
| `factory/templates/bug-card.md` | rules and review lines |
| `board/done/p0f-18-no-gate-for-process-docs.md` | the kind table |
| `board/HANDOFF.md` | state and next action |

## Out of scope

- The scripts → `p0f-36`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
