---
id: p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race
title: Fix surviving finding — payment-confirm-race
phase: 4
agent: architect
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound
depth: 2
source: review of p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound round 2, 2026-12-24
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T20:15:08+0530
branch: 
---

# p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race — fix surviving finding: payment-confirm-race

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

Paste the reviewer's row and its concrete failure from `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | account-deletion.md:77-80, :101-108; module-map.md:46, :52, :86 | Round-1 High 1 is only half closed. `billing.handleProviderEvent` now makes its decision under the row lock. But the order is accepted later, by `orders`, when it handles `PaymentConfirmed` from the `billing.events` queue, and that happens outside the lock. A `close` can commit in between. The doc never says whether `orders` accepts or refuses a `PaymentConfirmed` while closing: line 60 refuses `accept` "(a per-book payment)", and line 67 exempts only "running work ending". Step 3 does not wait for it either: `orders.running` counts accepted orders only, and step 3 says "not a pending payment". | A user pays per book and the payment is pending. The provider confirms at 12:00:00.000. `billing` checks `isClosing`, gets false, records the payment and enqueues `PaymentConfirmed`. The user confirms deletion at 12:00:00.200, after the row lock is released. `closure.steps` runs steps 1-3; `orders.running` is false because the order is not accepted yet, so steps 4-6 erase the order. Then the `PaymentConfirmed` handler finds no order, or refuses because the account is closing. Either way the payment is kept and never refunded, and no book is made. This breaks f09 AC5/AC21 and f03 AC19/AC17 ("delivered or refunded"). If the handler runs after the step-3 check but before `orders.eraseUser`, an order is accepted and its generation is erased while running. Then attempt writes land after `eraseUser`, which breaks check (2). |

## Reproduction

```sh
Walk on paper against account-deletion.md and module-map.md:
1. A per-book payment is confirmed at 12:00:00.000; billing sees isClosing false and enqueues PaymentConfirmed.
2. The user confirms deletion at 12:00:00.200.
3. Steps 1-6 run before orders handles PaymentConfirmed; read whether the payment is refunded or delivered.
```

Observed 2026-12-24 at 7d4af63: the payment is neither refunded nor delivered, or an order is accepted after step 3 and writes after eraseUser.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing every confirmed payment ending delivered or refunded, never neither, whatever the order of close and PaymentConfirmed, with no write after its module's eraseUser.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/architecture/account-deletion.md` | the defect |
| `projects/ebook-generator/architecture/module-map.md` | billing, orders, accounts rows |
| `factory/agents/architect.md` | role |
| `factory/agents/reviewer-architecture.md` | the module-map checklist |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC21-AC27 |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | AC5, AC21, AC29 |
| `projects/ebook-generator/specs/features/feature-03-ordering.md` | AC17, AC19 |
| `projects/ebook-generator/board/done/p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending — **not** a reviewer who graded either round of `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound`
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound round 2 (depth 2).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
