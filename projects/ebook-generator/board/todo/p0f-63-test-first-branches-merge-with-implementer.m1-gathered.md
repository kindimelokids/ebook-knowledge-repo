---
id: p0f-63-test-first-branches-merge-with-implementer.m1-gathered
title: "A script check for the tests/PENDING rule, and reviewer-code.md's two checklists"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
severity: Medium
modules: [factory/scripts/tests/pending-rule.sh, factory/agents/reviewer-code.md]
depends_on: [p0f-26-merge-policy-for-split-code-cards.m2-gathered]
milestone: side
repo: knowledge-repo
created: 2026-12-30
---

# p0f-63-test-first-branches-merge-with-implementer.m1-gathered — the tests/PENDING check and reviewer-code.md

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p0f-63-test-first-branches-merge-with-implementer` (findings 3 and 4, Medium) left two gaps in the `tests/PENDING` rule it wrote
into `definition-of-done.md`, `test-writer.md` and `implementer.md`. No script checks it, and `reviewer-code.md`, which cites the two code
gates, does not ask for it. This card closes both. `reviewer-code.md` is held by `p0f-26-merge-policy-for-split-code-cards.m2-gathered`, hence the dependency.

## Acceptance criteria

- [ ] AC1 — A check in `factory/scripts/tests/` (bash 3.2) fails, with a message naming the card and the line, when (a) a test-first card's diff adds a
  suite under `ebook-app/tests/` with no line for its directory in `ebook-app/tests/PENDING`, or (b) a `tests/PENDING` line still names an implementer
  card that is in `done/`. It has self-tests with a fixture for each failure and one for a passing board, and runs in the script suite.
- [ ] AC2 — `reviewer-code.md` §Test-first card asks whether the suite has its `tests/PENDING` line (directory spelled as on disk, implementer
  card(s) named) and whether the handoff log holds the hand-run command and expected failures.
- [ ] AC3 — `reviewer-code.md` §Implementation card asks, for a card whose criteria say "the tests of `<test card>` pass unchanged", that the card's id
  is gone from the line in its diff, that the line is gone if no id is left, and that the last card's suite passes by hand (an earlier card logs
  pass and fail counts). The wording agrees with `definition-of-done.md` §Per-card-kind gates.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` §Per-card-kind gates (the two code gates) | the rule to check |
| `factory/agents/reviewer-code.md` §Test-first card, §Implementation card | AC2, AC3 |
| `factory/scripts/tests/known-issues-rule.sh` | the style of a check with self-tests |
| `ebook-app/tests/PENDING` | the format |

## Out of scope

- The header text of `ebook-app/tests/PENDING` (an app card); `claim.sh`, `cleanup.sh`, `chain.sh`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (and `reviewer-spec.md` for the agent file) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: seeded from round 1 findings 3 and 4 of `p0f-63-test-first-branches-merge-with-implementer` (the script check AC5 asked for, and the reviewer-code.md checklists). Not claimed.
