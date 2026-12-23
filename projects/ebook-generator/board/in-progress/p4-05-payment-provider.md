---
id: p4-05-payment-provider
title: "ADR: the payment provider for an individual seller in India and abroad"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0001-payment-provider.md, projects/ebook-generator/adr/INDEX.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T22:30:44+0530
branch: 
created: 2026-12-23
---

# p4-05-payment-provider — ADR: the payment provider for an individual seller in India and abroad

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

R5 and research rows 31-38. The owner sells as an individual (2026-12-23). This decides the provider for one-time payments, credit packs and the monthly plan, in India and abroad.

## Acceptance criteria

- [ ] AC1 — `adr/0001-payment-provider.md` (template `factory/templates/adr.md`) states one implementable decision for Indian payments (UPI, cards, recurring) and one for foreign cards, for an individual seller.
- [ ] AC2 — Rejected alternatives each have a concrete reason and a change-our-mind trigger (a registered company, a Stripe invitation).
- [ ] AC3 — Every fee and rule is sourced (URL, date) or tagged UNVERIFIED with a Revisit-when; the rows that need Razorpay, PayPal, a lawyer or an accountant are listed as open questions for the owner, worded so they can be sent.
- [ ] AC4 — What the spec's flows need from the provider (feature-09, feature-10) is checked against it, criterion by criterion; a gap is a finding, not a silent change.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/research/payments-india.md` | the claims |
| `projects/ebook-generator/specs/features/feature-09-credits-payments.md` | what payments must do |
| `projects/ebook-generator/specs/features/feature-10-fixes-refunds.md` | refunds |

## Out of scope

- Opening any account; any payment.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
