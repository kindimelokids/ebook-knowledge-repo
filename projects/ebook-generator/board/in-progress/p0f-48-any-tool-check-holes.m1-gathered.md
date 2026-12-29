---
id: p0f-48-any-tool-check-holes.m1-gathered
title: "any-tool.sh name check: more spellings, fewer false hits, and a true evidence record"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/tests/any-tool.sh]
depends_on: [p0f-48-any-tool-check-holes]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T13:01:32+0530
branch: 
created: 2026-12-29
---

# p0f-48-any-tool-check-holes.m1-gathered — any-tool.sh name check: more spellings, fewer false hits, and a true evidence record

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p0f-48-any-tool-check-holes` round 1 (PASS), findings 1-4, verbatim on its
done card. Implementer: Sonnet, high effort. Reviewer: `reviewer-code`, Opus, high effort.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium): the card gives `db308f23` and `47fb688b` as the tests-first and fix commits. Neither
  exists in the repo. The real commits are `8569360` and `2050239`; the hashes most likely changed when the push was
  rebased. (Corrected on `p0f-48-any-tool-check-holes` at its closure; verify, nothing more to do if it holds.)
- [ ] AC2 — Finding 2 (Medium): some spellings of the names the script says it checks are still missed: "Agent tool"
  with no "the" and no backticks, "sub-agent" with a hyphen, and the plural "the Agent tools". An agent file with
  "Use Agent tool to dispatch." or "Spawn a sub-agent." and no Claude Code on the line passes the check.
- [ ] AC3 — Finding 3 (Medium): the evidence says the first and third AC2 cases failed before the fix. On `8569360`
  the first, third and fourth failed ("Ask with askuserquestion." as well). Only "Dispatch a subagent." passed.
  Correct the Evidence row on `p0f-48-any-tool-check-holes`.
- [ ] AC4 — Finding 4 (Low): the case-insensitive `(the |`)agent`? tool([^[:alnum:]]|$)` matches lowercase everyday
  wording ("the agent tool") and treats a following hyphen as a word end. "Whatever the agent tool is, read
  AGENTS.md first." in a neutral rule would be flagged. Neither repo has such a line today.
- [ ] AC5 — Every file in `factory/scripts/tests/` passes under bash 3.2, and each of AC2 and AC4 has a self-test
  case that failed before the change.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/tests/any-tool.sh` | the script |
| `board/done/p0f-48-any-tool-check-holes.md` | §Review: the four findings |
| `factory/standards/definition-of-done.md` §Factory — a script card | the gate |

## Out of scope

- The router check (`p0f-51-router-check-other-claude-files`); it depends on this card because both edit `any-tool.sh`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: filed from `p0f-48-any-tool-check-holes` round 1 findings 1-4.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
