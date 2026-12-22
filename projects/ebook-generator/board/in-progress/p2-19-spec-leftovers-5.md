---
id: p2-19-spec-leftovers-5
title: "SPEC.md: the last gaps before the feature files (p2-18 round 1)"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-18-spec-leftovers-4]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T09:19:44+0530
branch: 
severity: Medium
source: review of p2-18-spec-leftovers-4 round 1, 2026-12-22
created: 2026-12-22
---

# p2-19-spec-leftovers-5 — SPEC.md: the last gaps before the feature files (p2-18 round 1)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Settle, with the owner, the gaps a feature writer would otherwise guess, before `p2-02` to `p2-13` start. This
is the last spec card before them: Medium and Low findings of its own review that concern one flow go onto that
flow's feature card as a criterion, not onto another spec card.

## Acceptance criteria

- [ ] AC1 (1) — F3, F9 and F10 say what happens to returned credits that came from a plan's allowance (ask).
- [ ] AC2 (2) — F2 and R15 say whether the paid book keeps the free preview, and how many free previews a user
      gets (ask).
- [ ] AC3 (3) — The "how much did you learn" check is defined (ask).
- [ ] AC4 (4) — F7 says what one "rewrite with AI" acts on (ask); F10 and R41 agree.
- [ ] AC5 (5) — F1 says what account deletion does to an active plan and to a running order, fix or refund (ask).
- [ ] AC6 (6) — F4 says how many times a part may be regenerated within one attempt, and how that relates to the
      3 retries (ask).
- [ ] AC7 (7) — F7's failed attempt matches the glossary's "Attempt".
- [ ] AC8 (8) — R43 says what happens when fewer than 5 at-level chapters score 4 or more.
- [ ] AC9 (9) — F10 and R41 say whether a rewrite whose own window has ended counts in a failed fix's refund (ask).
- [ ] AC10 — HANDOFF records the rule above: this card's own review findings that concern one flow go to that
      flow's feature card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md`, `factory/skills/spec-interview/SKILL.md` | role, how to ask |
| `specs/SPEC.md`, `specs/TRACEABILITY.md` | the findings' lines |
| `board/done/p2-18-spec-leftovers-4.md` | the findings |

## Out of scope

- The feature files themselves.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed from round 1 of `p2-18` (5 Medium, 4 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
