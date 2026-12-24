---
id: p4-18-adr-messages.m6-gathered
title: "Messages ADR: other-contact fallback vs AC14, threshold derivations"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0008-email-and-sms.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-18-adr-messages.m5-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:52:16+0530
branch: 
created: 2026-12-24
---

# p4-18-adr-messages.m6-gathered — Messages ADR: other-contact fallback vs AC14, threshold derivations

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-18-adr-messages.m5-gathered` round 1 (quoted on its done card).

## Acceptance criteria

- [ ] AC1 — Findings 1-2 of `p4-18-adr-messages.m5-gathered`'s round 1 are closed: the other-contact fallback is set against f09 AC14 ('by email and in the app') and OQ7 asks the owner whether a text alone may gate a debit; the threshold derivations (₹2,100 = 3 × ₹700, (d)'s rule, +91 to India as the author's choice) are restored.
- [ ] AC2 — OQ2 still equals ADR 0007's OQ1 word for word; ≤300 lines; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.m5-gathered.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |
| `projects/ebook-generator/adr/0007-sign-in.md` | §Limits |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | AC14 |

## Out of scope

- Owner answers.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m5-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
