---
id: p2-17-spec-leftovers-3
title: "SPEC.md: the Medium and Low findings of p2-16 round 1, before any feature file"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-16-spec-leftovers-2]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T02:10:33+0530
branch: 
severity: Medium
source: review of p2-16-spec-leftovers-2 rounds 1 and 2, 2026-12-22
created: 2026-12-22
---

# p2-17-spec-leftovers-3 — SPEC.md: the Medium and Low findings of p2-16 round 1, before any feature file

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Close the Medium and Low findings of `p2-16`'s round 1 before any feature card is claimed.

## Acceptance criteria

- [ ] AC1 (2; partly done by `p2-16`'s fix: grade the current R40) — R40 agrees with F3 and N4 on when a refund is issued (at once when an order or fix finally
      fails, and always within 24 hours of the order or fix request).
- [ ] AC2 (3) — N2's rewrite and check target is for a first attempt; N4's 5-minute notice covers checks too;
      N4's forced failures include a check with AI.
- [ ] AC3 (4) — F11's admin view lists overdue fixes as well as orders, as N4's verification needs.
- [ ] AC4 (5) — R43 says where chapters scored 2 or less come from (for example, written on purpose for a
      harder level), so the "90% fail" bound cannot be empty (ask the owner if it is a choice).
- [ ] AC5 (6) — F10 says what a failed fix returns when the book's and a rewrite's windows overlap, and what a
      fix through a rewrite's window may regenerate; the glossary's "Fix" agrees (ask).
- [ ] AC6 (8) — `factory/agents/spec-writer.md`, `factory/skills/spec-interview/SKILL.md` and
      `factory/templates/spec.md` allow the traceability table in its own file, as `specs/TRACEABILITY.md` is.
- [ ] AC7 (9) — HANDOFF's Phase 2 gate cell matches the board.
- [ ] AC8 (p2-16 round 2: 1) — The refund-time message does not promise one provider's figure: it tells the
      user the time the chosen provider publishes, with Razorpay's (C6.1) as the researched case, and Phase 4
      confirms it for each provider chosen.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md`, `specs/TRACEABILITY.md` | the findings' lines |
| `board/done/p2-16-spec-leftovers-2.md` | the findings |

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

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed from round 1 of `p2-16` (findings 2 to 6, 8, 9; finding 7 was fixed with 1).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC8 added from round 2 of `p2-16`; AC1 noted as partly done.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
