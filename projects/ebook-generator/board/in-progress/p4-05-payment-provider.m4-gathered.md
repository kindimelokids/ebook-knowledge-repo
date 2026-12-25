---
id: p4-05-payment-provider.m4-gathered
title: "Payment ADR: margin on the 14 h email slack"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0001-payment-provider.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-05-payment-provider.m3-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T12:59:41+0530
branch: 
created: 2026-12-24
---

# p4-05-payment-provider.m4-gathered — Payment ADR: margin on the 14 h email slack

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-05-payment-provider.m3-gathered` round 1 (quoted on its done card).

## Acceptance criteria

- [ ] AC1 — Finding 1 of `p4-05-payment-provider.m3-gathered`'s round 1 is closed: F6 states the email bound as 'within 14 h of SES accepting the message' (or UNVERIFIED), names the lags before acceptance (0008 Decision 6 retries, the call after a result) and either adds a stated margin to the slack (author's choice, F6 recomputed) or counts the late path for them; E35 cites the API page's 50400 s cap too.
- [ ] AC2 — The card's F6 check still passes and still fails when (a)'s on-time worst case is deleted; ≤300 lines; INDEX exact; no TBD.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-05-payment-provider.m3-gathered.md` | the finding |
| `projects/ebook-generator/adr/0001-payment-provider.md` | the ADR |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | Decisions 6 and 7 |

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

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-05-payment-provider.m3-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
