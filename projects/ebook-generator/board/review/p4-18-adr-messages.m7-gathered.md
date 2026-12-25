---
id: p4-18-adr-messages.m7-gathered
title: "Messages ADR: notice keys under F4 (b), (b)'s cost to a user, trims"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0008-email-and-sms.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-18-adr-messages.m6-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T02:04:01+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-18-adr-messages.m7-gathered — Messages ADR: notice keys under F4 (b), (b)'s cost to a user, trims

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-18-adr-messages.m6-gathered` round 2 (quoted on its done card).

## Acceptance criteria

- [x] AC1 — Findings 1-5 of `p4-18-adr-messages.m6-gathered`'s round 2 are closed: one renewal notice has one outcome (say which send billing keys and reads when F4 (b) adds a text; case 3 covers every non-gating channel); F4 (b) tells the owner what it means for a user whose email never gates (no allowance, no pay-now, the way out named, e.g. changing the email); re-sends are stated as every 4 days; the test card's 'one text per language through MSG91 on the DLT route' and 'variable parts only after the ?' are restored.
- [x] AC2 — OQ2 still equals ADR 0007's OQ1; ≤300 lines; INDEX exact; the m6 inline check still passes.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.m6-gathered.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | AC14, AC25 |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-25, 2 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m6-gathered`'s round-2 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0008-email-and-sms.md` 300 lines, INDEX exact, OQ2 = 0007 OQ1, m6 inline check PASS. AC1: a notice has one key and one keyed send, whose event `billing` reads; F4 (b)'s extra text goes unkeyed, so one outcome per notice; case 3 covers any keyed send by a channel that cannot stand for AC14's email; F4 (b) re-sends every 4 days and tells the owner a never-delivering email leaves the plan pending with no allowance and no "pay now" (AC25 is for paused plans), ended only by the user cancelling or the owner removing the address from SES's suppression list (E31 quote added), changing the address being a spec change; test card's "one text per language through MSG91 on the DLT route" and "variable parts only after the ?" restored. Pre-flight: trimmed 304 -> 300 (Decisions 3, 5, 6, template count), fixed three over-wide lines.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. one key and one keyed send per notice (extra F4 (b) text unkeyed); case 3 any non-gating channel; (b)'s cost to a user stated, ways out (cancel, owner removes SES suppression, E31); re-sends every 4 days; two trimmed phrases restored.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
