---
id: p2-02-feature-01-accounts.m4-account-exists-disclosure
title: "Feature 01: whether sign-up reveals that an address has an account"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-02-feature-01-accounts]
repo: knowledge-repo
severity: Medium
source: review of p2-02-feature-01-accounts round 1, 2026-12-23 (finding 7, Medium)
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p2-02-feature-01-accounts.m4-account-exists-disclosure — Feature 01: whether sign-up reveals that an address has an account

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC10 (an assumption) tells a person signing up with a password that the address already has an account, while AC12 deliberately says only "email or password is wrong"; revealing that an account exists is a product and security choice.

## Acceptance criteria

- [ ] AC1 — The owner chooses (or delegates) whether sign-up and reset screens reveal that an address has an account; AC10 (and AC12, AC14 if they change) follow, traced to that answer.
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-01-accounts.md` | the file to change |
| `specs/SPEC.md` F1 | the flow and its sources |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-02-feature-01-accounts`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f01.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f01.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-44c3ef05: filed from `p2-02-feature-01-accounts` round 1 (finding 7). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f01.md. folded into known-issues-f01.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
