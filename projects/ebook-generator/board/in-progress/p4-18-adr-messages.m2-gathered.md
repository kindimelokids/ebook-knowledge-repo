---
id: p4-18-adr-messages.m2-gathered
title: "ADR 0008: gathered Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0008-email-and-sms.md]
depends_on: [p4-18-adr-messages.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:49:39+0530
branch: 
created: 2026-12-24
---

# p4-18-adr-messages.m2-gathered — ADR 0008: gathered Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b): run near the Phase 4 gate. Source: `p4-18-adr-messages.m1-round-1-mediums` round 1 (quoted on its done card).

## Acceptance criteria

- [ ] AC1 — Findings 3-5 of `p4-18-adr-messages.m1-round-1-mediums`'s round 1 are closed: Decision 6 excepts sign-in kinds; priceOf's 'unknown' gives callers a defined fallback (e.g. a dearest-price value from messaging); the abroad credit rule is tagged with MQ2 and 'longest wording' includes the longest variable values.
- [ ] AC2 — ≤300 lines; adr/INDEX.md exact.
- [ ] AC3 — From ADR 0007's fix (p4-17…f1): `messaging` emails the owner when the MSG91 balance falls below three days of caps plus notices; the ADR says how it reads the balance (or tags it UNVERIFIED with a question to MSG91); 0007 OQ3 and 0008 OQ3 are asked together; SES's daily quota size is stated.
- [ ] AC4 — From ADR 0007's final-text fix (p4-17…f1.f1): `messaging.send(…, pool)` returns sent | refused | queued; a `messaging_pools` table (daily spend per pool, no contacts); `priceOf` internal to messaging; queued notices drop after 3 days; the C7 renewal notice may be queued and the debit waits for it (ADR 0001).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.m1-round-1-mediums.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |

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

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m1-round-1-mediums`'s round-1 PASS (finding 1 is on p4-01-module-map.m4-gathered AC4; finding 2 on the job-runner card).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
