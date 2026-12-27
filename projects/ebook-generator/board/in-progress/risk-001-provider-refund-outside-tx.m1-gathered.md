---
id: risk-001-provider-refund-outside-tx.m1-gathered
title: "Refunds: state lists, restored pending, links, default answer row"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/provider-calls.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [risk-001-provider-refund-outside-tx.f1-failed-refund-bound]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-27T20:46:53+0530
branch: 
created: 2026-12-24
---

# risk-001-provider-refund-outside-tx.m1-gathered — Refunds: state lists, restored pending, links, default answer row

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Sources: `risk-001-provider-refund-outside-tx` round 1 findings 4-5 and round 2 findings 2-5 (quoted on its done card). Run after `risk-001-provider-refund-outside-tx.f1-failed-refund-bound`.

## Acceptance criteria

- [ ] AC1 — Round-1 finding 4: the answer table has a default row and outcomes for a dispute, an operation in progress, a duplicate receipt, a method not supported, an amount over the remainder (a dashboard partial refund) and a PayPal-balance refusal on USD. Round-1 finding 5: the map's Gaps lists ADR 0001 Decision 4's stale 'no refund queue' sentence for the next 0001 card.
- [ ] AC2 — Round-2 findings 2-5: refund-pending is in every 'already past it' list (deletion-payments.md:22-23, :74); a replayed refund-pending with no pending row gets a row or a read that settles it; the link to the removed section is fixed; provider-calls.md states the refund sweeps' scheduler as a requirement on p4-06.
- [ ] AC4 — From `risk-001…f1` round 1 (verbatim on its card): finding 2, the `UNVERIFIED` creation-vs-capture fallback reasons backwards (a capture-dated limit is later, so our age check stops a refund Razorpay would accept); finding 3, provider-calls.md "the sweep and the daily retry take only `owed` rows" contradicts the daily retry of `refused` rows; finding 4, "marks it done" has no resulting row/payment state and "by hand" conflicts with `refunded` only on `processed`; finding 5, the 500 "Merchant id not found in authentication" will not clear, yet the class row says a 5xx clears; finding 6 (Low), stale :75 "the sweep keeps issuing" and :169 "provider-set 6 months". Note: f1's round-1 fix added a default row (any 400 not named stops at once), which answers part of AC1 (method not supported, default row); check the rest.
- [ ] AC5 — From `risk-001…f1` round 2 (verbatim on its card): finding 1 (Medium), the default "any other 400 stops at once" row stops answers that clear with time or a config fix (operation in progress, invalid API key/secret 4xx, "Refund has already been processed." which can lead to a double refund by hand); finding 2 (Low), "Four ways in" lists three, :178 wording and the 6-month 400's source, deletion-payments.md:146 omits the stop on other 400s; finding 3 (Low), the in-file regression walk has no step for f1 round-1 High 1.
- [ ] AC3 — The suite passes (check_map_all re-anchored, check_m10, check_puts, check_m11, check_r1, check_map2, readonly); every file ≤300 lines; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/risk-001-provider-refund-outside-tx.md` | the findings |
| `projects/ebook-generator/architecture/provider-calls.md` | the refund design |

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

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `risk-001-provider-refund-outside-tx`'s round-2 split.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: added AC4, the Mediums and Low of `risk-001…f1` round 1 (speed-up (b): one gathered card per module).
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: added AC5, `risk-001…f1` round 2's Medium and Lows.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: claimed.
