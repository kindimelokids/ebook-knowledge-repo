---
id: p4-18-adr-messages.m3-gathered
title: "ADR 0008: gathered findings"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: todo
modules: [projects/ebook-generator/adr/0008-email-and-sms.md]
depends_on: [p4-18-adr-messages.m2-gathered]
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-24
---

# p4-18-adr-messages.m3-gathered — ADR 0008: gathered findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b): run near the Phase 4 gate. Source: `p4-18-adr-messages.m2-gathered` round 1 (quoted on its card).

## Acceptance criteria

- [ ] AC1 — Findings 3-6 of `p4-18-adr-messages.m2-gathered`'s round 1 are closed: what a dropped renewal notice does to the plan is stated or filed as an owner question with 0001/f09; the estimated balance states its unit per route, counts delivered-after-timeout texts, and defines the alert under 0007 OQ3 (c); messaging.events is marked the author's choice; the balance-API claim names the WhatsApp/RCS APIs and MQ6 asks about SMS.
- [ ] AC2 — ≤300 lines; adr/INDEX.md exact.
- [ ] AC3 — Round-2 findings of `p4-18-adr-messages.m2-gathered` (quoted on its done card): the renewal text's pool is supplied on the debit path (billing or notifications from accounts); what Sent means against delivery (suppression list, DLT scrub) and whether the debit should wait for it; a held notice's stated debit date follows the moved debit (f09 AC14).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.m2-gathered.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |
| `projects/ebook-generator/adr/0001-payment-provider.md` | renewal |

## Out of scope

- Accepting the ADR (the Phase 4 gate does).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m2-gathered`'s round-1 FAIL (its Highs are fixed on that card).
