---
id: p4-05-payment-provider.m2-gathered
title: "Payment ADR: gathered findings (F6 worst cases, eMandate notice, duplicates)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0001-payment-provider.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-05-payment-provider.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:46:24+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-05-payment-provider.m2-gathered — Payment ADR: gathered findings (F6 worst cases, eMandate notice, duplicates)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-05-payment-provider.m1-round-1-mediums` round 1 (quoted on its done card).

## Acceptance criteria

- [x] AC1 — Findings 1-5 of `p4-05-payment-provider.m1-round-1-mediums`'s round 1 are closed: F6's worst cases include a late notice (D′ = send + 4 days) and (a)'s stated date carries its slack; the f09 AC14 row states the issuer-notice requirement per method (eMandate without one is a Gap or an owner question beside F3); the AC22 row gives Razorpay's same-order refund timing honestly and asks the module map to match; 'payment.failed after a cancel' is scoped to UPI; the refund re-issue fallback names what re-issues it, or defers to risk-001 explicitly.
- [x] AC2 — ≤300 lines; INDEX exact; no TBD; the F6 check on p4-05.m1 still passes.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-05-payment-provider.m1-round-1-mediums.md` | the findings |
| `projects/ebook-generator/adr/0001-payment-provider.md` | the ADR |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | Decision 7 |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | AC14, AC22, AC23 |

## Out of scope

- Owner answers (F2, F3, F5, F6, OQ2 stay questions).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card; module-map, schema, cost-model and prototype items n/a: none produced, no prototype) on 2026-12-25, 2 items fixed (F6's on-time worst cases marked "about", 121 h a cycle; F2 still said 4 days with no late notice, now about 10 as 0008 Decision 7 has it).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-05-payment-provider.m1-round-1-mediums`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0001-payment-provider.md` stays 300 lines, INDEX exact, no TBD; m1's F6 check passes (and still fails on its edits). F6: notice states D = result + 25 h (1 h slack, author's choice); a late notice gives D′ = send + 4 d, up to 7 d after the result: (a) about 2.5/5.1/7.6 d best, about 5/10/15 d worst on time, 11/22/33 d if all late; (b) one retry, two if RQ7 (f) allows, none if its notice is late. AC14 row: cards and UPI meet the issuer notice (E22, E23); eMandate is a gap under F3 (b), new RQ7 (g). AC22: Razorpay's same-order auto-refund is "Immediately", "normal speed", never captured (auto-refunds page, E18); map change carded on p4-01…m6 AC4. AC23: payment.failed after a cancel scoped to UPI. Decision 4: what re-issues a refused refund is deferred to risk-001 (no refund queue in the map).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. F6 worst cases with late notices (25 h slack, author; +6 days per late notice); F2 about 10 days; AC14 per method (eMandate a gap under F3 (b)); AC22 Razorpay auto-refund 'Immediately' (E18); payment.failed after cancel scoped to UPI; re-issue of refused refunds deferred to risk-001; RQ7 (g).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
