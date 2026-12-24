---
id: p4-01-module-map.m6-gathered.f1-restore-outcome-states
title: Fix surviving finding — restore-outcome-states
phase: 4
agent: architect
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/architecture/deletion-payments.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-01-module-map.m6-gathered
depth: 1
source: review of p4-01-module-map.m6-gathered round 2, 2026-12-25
created: 2026-12-25
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T02:03:13+0530
branch: 
---

# p4-01-module-map.m6-gathered.f1-restore-outcome-states — fix surviving finding: restore-outcome-states

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p4-01-module-map.m6-gathered`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | deletion-payments.md:72-80 (module-map.md:46 `outcomes`, `restoreOutcomes`; account-deletion.md:118) | The H1 fix assumes every payment of the user has one of two outcomes, `delivered` or `refunded`, and says "Step 3 left none `unclaimed`, so each has one". Step 3 does not wait for pending payments ("not a pending payment", :118). So these payments have neither outcome: one still pending at step 4 (exactly f01 AC22a's case), a failed or declined attempt, and a same-order duplicate that Razorpay auto-refunded and never captured. `restoreOutcomes` then marks "every other" payment `refunded`, issues a refund, and retries a refusal "until it succeeds", with the owner alerted and no limit on retries. Razorpay accepts a refund only on a payment in the `captured` state; anything else gets a 400 error (https://razorpay.com/docs/api/refunds/create-normal.md). | A user had one declined card attempt and then deleted the account. The database is restored from a backup and the `done` replay runs. `billing` writes a refund that never happened into the payment records the law requires (SPEC F1). It then retries a refund Razorpay can never accept, alerting the owner on every retry, forever. The same happens to an auto-refunded duplicate if the provider lists no refund for it. |

## Reproduction

```sh
Walk, at fb8c4f0 (pin-p4-01-module-map.m6-gathered-r2):
1. A user makes one declined card attempt (payment row failed), then closes the account.
2. Steps 1-8 run; step 4 stores billing.outcomes(userId) in the done record.
3. The database is restored from a backup older than step 4; the done replay runs restoreOutcomes.
4. Read deletion-payments.md:72-80 for what happens to the declined payment.
```

Observed 2026-12-25 (round-2 reviewer): the declined payment is neither delivered nor refunded in the record, so it is marked refunded and a refund is issued and retried for ever; Razorpay refuses refunds on non-captured payments.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing: every payment state billing can hold (pending, failed or declined, authorized, captured, auto-refunded duplicate, refunded, delivered) gets a stated restore outcome; only a captured, undelivered payment is refunded; no false refund is written to the kept records; any retry has a bound and an owner alert.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/architecture/deletion-payments.md` | the defect |
| `projects/ebook-generator/architecture/account-deletion.md` | step 3, step 4, the done replay |
| `projects/ebook-generator/adr/0001-payment-provider.md` | payment states, E18, Decision 4 |
| `projects/ebook-generator/board/done/p4-01-module-map.m6-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending — **not** a reviewer who graded either round of `p4-01-module-map.m6-gathered`
- Round 2: pending — fresh

## Handoff log

- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-01-module-map.m6-gathered round 2 (depth 1).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
