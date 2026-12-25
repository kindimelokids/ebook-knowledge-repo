---
id: risk-001-provider-refund-outside-tx
title: Accepted limitation — provider-refund-outside-tx
phase: 4
agent: architect
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/architecture/deletion-payments.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race
source: review of p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race round 2, 2026-12-24 — accepted at the decomposition limit
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T14:02:22+0530
branch: 
---

# risk-001-provider-refund-outside-tx — accepted limitation: provider-refund-outside-tx

## INDEX
1. [What was accepted](#what-was-accepted)
2. [Why it was accepted](#why-it-was-accepted)
3. [Acceptance criteria](#acceptance-criteria)
4. [Pre-flight](#pre-flight)
5. [Review](#review)
6. [Handoff log](#handoff-log)

## What was accepted

A Critical/High finding on `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race` survived three bounded review loops on
progressively narrower cards. From `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race`'s round-2 verdict:

> | 1 | High | account-deletion.md:103-106, :112-122 (the claim is at :119-120); module-map.md:46 | Round 1's High is closed for database state only. The claim/refundUnclaimed compare-and-set means "the first run that commits decides". But the money moves through a provider refund call, and that call cannot join a `db.tx`. Neither file says whether the call happens before or after the commit, or how it is retried. Lines :103-106 and :112-115 put the refund "at once", inside the deciding tx. ADR 0001 F5 says "A refund can fail". `billing` owns no queue that could retry a refund: it owns only `billing.renewals` and `billing.events`. So the doc's claims "never delivered and refunded" and "exactly once" do not hold for money. | Call inside the tx: a per-book payment is `unclaimed` and the user confirms deletion. The `orders` handler sees closing, `refundUnclaimed` returns true, and Razorpay makes the refund. Then the call times out, or the worker dies, before the commit. The tx rolls back and the payment is still `unclaimed`. The user cancels the deletion (AC27). On redelivery the account is not closing, `claim` returns true and the order is accepted. The book is delivered and the payment is refunded, which breaks f03 AC17 ("never both") and f09 AC21. `handleProviderEvent`'s refund for a closing account has the same window (refund made, commit lost, cancel, redelivery publishes `PaymentConfirmed`). Call after the commit: the payment is marked out of `unclaimed`, the refund fails (F5), nothing retries it, step 3 goes on, and the payment ends neither delivered nor refunded. |

```sh
# paper walk against architecture/account-deletion.md and module-map.md (no code yet)
# 1. per-book payment unclaimed; user confirms deletion
# 2. orders handler: isClosing true -> refundUnclaimed true -> provider refund made
# 3. worker dies before commit; tx rolls back; payment still unclaimed
# 4. user cancels (f01 AC27); PaymentConfirmed redelivered; claim true -> order accepted
# result: delivered and refunded. Variant: refund after commit fails, nothing retries -> neither
```

## Why it was accepted

Decomposition reached depth 2. Further splitting was judged not to help.
Work proceeded deliberately with this defect known and recorded — it was not
dismissed, and it keeps its original severity.

- Cost of living with it: a narrow window (a provider refund made, then the deciding tx lost, then a cancel and a redelivery; or a refund failing after commit with no retry). The owner can lose one book's price and generation cost, or a user can be left with a payment neither delivered nor refunded until noticed. It needs a crash or a provider failure at a precise moment, around a deletion. The fix is a standard pattern (a refund intent row written in the tx, an idempotent provider call keyed by it, a retry queue) best settled with p4-06 (job runner) and ADR 0001's refund handling.
- What would change the decision: p4-06 choosing a job runner with transactional enqueue, or ADR 0001 defining refund retries; either lets this card add a `billing.refunds` intent queue and close the finding. Must be closed before Phase 6 builds F1 deletion or F9 refunds.

## Acceptance criteria

- [ ] AC1 — The finding is reproduced, and either fixed or shown not to be real.
- [ ] AC2 — If fixed, the class is addressed, not only this instance.
- [ ] AC3 — `board/HANDOFF.md` no longer lists it under Known gaps.
- [ ] AC4 — From `p4-01-module-map.m7-gathered`: billing's refund queue owns the retry schedule and stop for a refused refund (the map now leaves it refund-owed with the owner alerted at once), set against ADR 0001 Decision 4's 'issued again once payments come in'.
- [ ] AC5 — From `p4-01-module-map.m7-gathered` round-1 finding 5: load architecture/deletion-payments.md (its refund step) and ADR 0001 Decision 4 ('issued again once payments come in') before closing; the schedule the queue sets is consistent with both.

This card is claimable by anyone, at any time. It gates nothing.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed by split.sh --accept from p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race at depth 2.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
