---
id: p1-06-research-payments-india
title: Research payment providers for India plus international
phase: 1
agent: researcher
status: review
modules: []
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T23:04:00+0530
branch: card/p1-06-research-payments-india
created: 2026-12-19
---

# p1-06-research-payments-india — Research payment providers for India plus international

## INDEX
1. [Goal](#goal)
2. [Questions to answer](#questions-to-answer)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

KICKOFF §9 risk 5: find out, with sources, which provider can take money from Indian and international customers for a digital product sold by an Indian seller, and what each one requires.

## Questions to answer

1. Razorpay and Stripe: availability for an Indian entity, supported currencies, settlement, and documented fees per transaction type.
2. What does each require for onboarding (entity type, GST, website/policy pages)?
3. What are the compliance requirements for recurring billing and for stored cards in India? Cite the regulator or the provider's doc.
4. How are refunds, chargebacks, and failed renewals handled, and what does each cost?
5. What is required for international cards specifically (3DS, export documentation, currency conversion fees)?
6. What is the documented path for a credits/tier model rather than subscriptions?

## Acceptance criteria

- [x] AC1 — `projects/ebook-generator/research/payments-india.md` exists, opens with a priority-sorted INDEX, and is ≤300 lines (split by question if longer).
- [x] AC2 — Every claim carries a source URL **and** a retrieval date, or a visible `UNVERIFIED` tag with a note on how it could be verified.
- [x] AC3 — Claims are grouped into clusters of 3–7 with stable ids (`C1.1`…), so one verifier can check one cluster independently.
- [x] AC4 — Each question above is answered, or explicitly listed under "Open questions / needs measurement" with the prototype that would settle it.
- [x] AC5 — Vendor promises are labelled separately from observed behaviour, and the file contains **no recommendations** — facts only.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | method |
| `factory/standards/index-first.md` | document shape |
| `projects/ebook-generator/research/INDEX.md` | what already exists; do not duplicate |
| `KICKOFF.md` §9, §10 | the open risks and the reference links |

## Out of scope

- Choosing the provider → Phase 4 ADR.
- Our tier prices → Phase 4 cost model.
- Tax advice. Record requirements as stated by sources; flag anything needing a professional as `UNVERIFIED`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-19, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: card created.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: wrote research/payments-india.md (50 claims, C1–C8) and its INDEX rows. Next: round 1 by `reviewer-research`. Next: independent review by `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. ready for round 1
