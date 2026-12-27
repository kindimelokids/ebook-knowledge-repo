---
id: risk-001-provider-refund-outside-tx.f1-failed-refund-bound
title: Fix surviving finding — failed-refund-bound
phase: 4
agent: architect
status: review
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/provider-calls.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: risk-001-provider-refund-outside-tx
depth: 1
source: review of risk-001-provider-refund-outside-tx round 2, 2026-12-25
created: 2026-12-25
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-27T20:28:04+0530
branch: 
review_round: 1
review_lines: 1
---

# risk-001-provider-refund-outside-tx.f1-failed-refund-bound — fix surviving finding: failed-refund-bound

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

Paste the reviewer's row and its concrete failure from `risk-001-provider-refund-outside-tx`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | provider-calls.md:115, :120, :61-64, :122-124 | **New in the H2 fix: a failed refund always gets a new attempt, with no bound.** The 6-month stop fires only on the 400 message from errors.md. The design cites create-normal.md at :56, and that page (re-fetched today) puts the 6-month rule under the refund's `failed` status: "`failed`: A refund can attain the failed state in the following scenarios: Normal refund is not possible for a payment which is more than 6 months old." fetch-multiple-refund-payment.md says the same. Row :115 sends any `failed` refund to `owed`, next attempt, with an owner alert and the sweep. Nothing caps failed attempts, so a failure that will not clear ("it will not resolve itself") never reaches `stopped`. AC4's stop does not hold on the path the provider documents. | A refund is refused for low balance. It waits in `refused` past 6 months, which :124 allows ("never ended"). Then a capture nudges it, and Razorpay returns or later sends a `failed` refund. The row goes back to `owed` with attempt n+1 and the owner is alerted. Within 10 minutes the sweep sends attempt n+1, which fails the same way, and so on forever: about 144 failed refunds at Razorpay and 144 owner alerts a day. The row never goes to `stopped`, and the admin screen never shows it as the owner's call. An admin refund of an old payment does the same. |

## Reproduction

```sh
Paper walk at 8bbb7ae (pin-risk-001-provider-refund-outside-tx-r2), architecture/provider-calls.md:
1. A refund is refused for low balance and waits in `refused` past the payment's 6-month mark (:124).
2. A capture nudges it; Razorpay creates the refund and it turns `failed` (create-normal.md, `failed` status, 6-month scenario).
3. Follow row :115 and the sweep (:120) for the next attempts.
```

Observed 2026-12-25 (round-2 reviewer): each failed attempt returns the row to owed with a new attempt and an alert; the sweep resends within 10 minutes; the row never reaches stopped.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing: the row reaching `stopped` (shown on the admin screen as the owner's call, one alert) when a refund fails for a reason that will not clear, the 6-month case included whether it arrives as a 400 or as a failed refund, and a stated bound on consecutive failed attempts for any other failure.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.
- [ ] AC4 — Moved from `risk-001-provider-refund-outside-tx` AC3: `board/HANDOFF.md` no longer lists risk-001 under Known gaps (the bullet beginning '**Accepted limitation `risk-001-provider-refund-outside-tx` (High, 2026-12-24):**'), once this card passes.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/architecture/provider-calls.md` | the defect |
| `projects/ebook-generator/architecture/deletion-payments.md` | the refund step |
| `projects/ebook-generator/adr/0001-payment-provider.md` | Decision 4, E6 |
| `projects/ebook-generator/board/done/risk-001-provider-refund-outside-tx.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-27, 1 item fixed (a dead link in `deletion-payments.md` to `#a-refused-refund-retry-and-stop`).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `architecture/provider-calls.md:54` age check before any attempt; `:119` `failed` row → stop on age or bound; `:126` §The stop and the failure bound (one alert, admin screen, owner's call); `:138` bound of 3 | yes |
| AC2 | `architecture/provider-calls.md:173` the class row: refund, mandate cancel, debit, timeout/5xx; `deletion-payments.md:135`, `:146` aligned | yes |
| AC3 | `architecture/provider-calls.md:150` regression walk, fails on 8bbb7ae, passes here | yes |
| AC4 | HANDOFF Known gaps bullet removed only after a PASS | after PASS |

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending — **not** a reviewer who graded either round of `risk-001-provider-refund-outside-tx`
- Round 2: pending — fresh

## Handoff log

- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from risk-001-provider-refund-outside-tx round 2 (depth 1).
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-27 s-bench-deepseek: claimed and fixed. A refund stops (`stopped`, one alert, admin screen) at the 6-month
  limit however it arrives (400, `failed` refund, or an age check before every attempt, which also ends a `refused`
  row past the limit), and after 3 failed refunds counted from the provider's own list (author's bound). The class:
  every retried provider failure has a stop; timeouts/5xx retry on purpose (no money moves, alert at 24 h). AC4 waits
  for the PASS.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). 
