---
id: p0f-48-any-tool-check-holes
title: Close the holes in any-tool.sh's Claude-name check
phase: 0
agent: implementer
status: in-progress
modules: [factory/scripts/tests/any-tool.sh]
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-47 round 1, 2026-12-21 (finding 2, Medium)
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T12:27:23+0530
branch: 
created: 2026-12-22
---

# p0f-48 — Close the holes in any-tool.sh's Claude-name check

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`factory/scripts/tests/any-tool.sh` checks that no rule names a Claude-only tool except as Claude Code's way to do it. It can pass without checking anything: it splits file paths on spaces and skips the pieces in silence, and its pattern is case-sensitive and needs backticks around `Agent`. Reproduced by the reviewer: a checkout at a path with a space, with ``Ask with `AskUserQuestion`.`` planted in an agent file, passes; so does "Dispatch a Subagent with the Agent tool." in an agent file.

## Acceptance criteria

- [ ] AC1 — In a checkout whose path holds a space, a Claude-only name planted off a Claude Code line makes the check fail. A self-test case shows it.
- [ ] AC2 — "Subagent", "subagent" and "the Agent tool" without backticks are found as well; ordinary words such as an "Agent" column heading are not. Self-test cases show both.
- [ ] AC3 — The check says how many files it read, and fails when it read none.
- [ ] AC4 — Every file in `factory/scripts/tests/` passes, under bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/tests/any-tool.sh` | the script |
| `factory/standards/definition-of-done.md` §Factory — a script card | the gate |

## Out of scope

- Anything else in `p0f-47`'s review; each finding has its own card.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-47` round 1. No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/scripts/tests/any-tool.sh`, because AC1-AC3 change any-tool.sh. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
