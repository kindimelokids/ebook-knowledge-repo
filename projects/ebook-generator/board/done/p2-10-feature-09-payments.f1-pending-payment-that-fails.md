---
id: p2-10-feature-09-payments.f1-pending-payment-that-fails
title: "Feature 9: a pending payment that fails after another payment applied"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p2-10-feature-09-payments
depth: 1
source: review of p2-10-feature-09-payments round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-f2b0a3e7
claimed_at: 2026-12-22T11:08:20+0530
branch: 
review_round: 2
review_lines: 1
---

# p2-10-feature-09-payments.f1-pending-payment-that-fails — fix surviving finding: pending-payment-that-fails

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

Paste the reviewer's row and its concrete failure from `p2-10-feature-09-payments`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/specs/features/feature-09-payments.md:120-125 (with :116-119) | New defect from the round-1 fix for finding 1. AC21 now lets the user pay again while a payment is pending. It still says, with no exception, that when the pending payment "finally fails, AC20 applies and the user is told the same way". AC20's outcome is "no order is accepted and no credits or allowance are added", plus a message that the payment "did not go through" and an invitation to try again. AC21:124-125 and AC22 say the first payment confirmed applies. When that payment is the other one, these criteria contradict each other. | A UPI payment for an order is pending. The user pays by card; the card payment is confirmed, the order is accepted and generation starts. The UPI payment then fails. Read literally, AC21 → AC20 says no order is accepted, and emails the user that the payment failed and they may try again. A test written from AC20 contradicts AC21/AC22. A user who follows the message pays a third time and is refunded under AC22, after waiting the bank's refund time. |

## Reproduction

```text
1. Read specs/features/feature-09-payments.md AC21 (lines 120-125) and AC20 (lines 116-119).
2. Case: a payment for an order is pending; the user pays again by another method; that payment is
   confirmed first, so the order is accepted (AC21, AC22).
3. The pending payment then fails: apply AC21's "When it finally fails, AC20 applies".
```

Observed 2026-12-22: AC20 then says no order is accepted and tells the user the payment did not go through and to try again, while AC21 and AC22 have already accepted the order on the other payment.

## Acceptance criteria

- [x] AC1 — Given the case in the reproduction, when it is read against the changed file, then the defect
      is gone: the outcome of a pending payment that fails after another payment for the same purchase applied is stated once, without contradicting AC20, AC21 or AC22: what the user is told (if anything), and that the accepted order or added credits stand. Any choice with more than one real answer is asked of the owner
      (`spec-interview`) or, while the owner's delegation stands, recorded as "owner-delegated <date>", and
      listed on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.
- [x] AC2 — The **class** is addressed, not only this instance: every criterion that names a payment's outcome (AC5, AC7, AC10, AC13, AC20–AC26) is read for the case where another payment for the same purchase already applied, and what was found is stated.
- [x] AC3 — A regression check fails without the fix: a Given / when / then for the reproduction's case exists, and the case read against the old AC21 wording gives the contradiction.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` (F9, C7, F1 for R48) | what it must agree with |
| `projects/ebook-generator/research/payments-india.md` C4.1–C4.6, with `verification-payments-india.md` | the mandate rules |
| `projects/ebook-generator/board/done/p2-10-feature-09-payments.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 0 items fixed.

## Review

**What changed, per criterion** (`specs/features/feature-09-payments.md`, 263 lines)

| AC | Change | Checked by |
|---|---|---|
| 1 | AC21: "pending" only while no payment for the purchase is confirmed; when a pending payment fails, AC20 applies only if no payment for the purchase was confirmed; otherwise the purchase stands, the failed payment takes nothing, and the user is told this extra payment failed, took nothing and the purchase is already paid, with no offer to pay again (delegated Q14) | Replayed the finding's case (pending UPI, card confirmed, UPI fails) through AC20–AC22: the order stands, no "try again" |
| 2 | Class: every criterion that names a payment's outcome read for a purchase another payment already applied. AC5 and AC7 now apply to the first payment confirmed (AC22); AC22 says a later confirmed payment adds nothing (no second order, no credits or allowance again). AC10's "first payment" is already the first confirmed, by AC21 and AC22. AC13 and AC23–AC26 are renewals, not a purchase paid twice by the user; the paused-plan overlap (a retry against the user's own payment) is round-2 finding 3, card `.m9` | Read AC5, AC7, AC10, AC13, AC20–AC26 |
| 3 | Regression: AC21 is now a Given / when / then for the case; read with the old AC21 ("When it finally fails, AC20 applies"), the same case gives "no order accepted" after the order was accepted | Diff of AC21 against e038e83 |

No other feature file needs a change: none on `master` speaks of pending or repeated payments.

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, a fresh independent `reviewer-spec` agent, on a pinned copy at a90311e (an earlier reviewer stopped at the usage limit with no verdict)

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-09-payments.md:116-119 (with :125-129; card AC2, card :89) | The class is fixed only where AC21 sends a failure to AC20. AC20 still applies to "any pay screen" with no exception: when the payment fails or the user cancels it, "no order is accepted", the user is told it "did not go through" and "may try again from the same order". The new branch in AC21 covers only "a pending payment [that] finally fails". It does not cover a payment the user **cancels**, or a pay-screen attempt that fails after another payment for the same purchase was confirmed during it. Card AC2 names AC20 as a criterion to read for this case. The card's review row 2 reports nothing found for AC20. | A UPI payment for an order is pending. The user opens the pay screen again and starts a card payment (AC21 allows this). During the card's extra-authentication step the UPI payment is confirmed, so the order is accepted and generation starts. The user then cancels the card step, or the card is declined. AC20 alone governs a cancel: "no order is accepted", the payment "did not go through", "try again from the same order". That contradicts AC21/AC22, under which the order stands. AC21's new text says there is "no offer to pay again". A user who follows AC20's message pays a third time and is refunded under AC22 only after the bank's refund time. If the card is declined, it is pending by the glossary (:40), so AC20 ("may try again") and AC21 ("no offer to pay again") both apply to the same event, and tests written from each disagree. |

Notes: I read the AC21 rewrite (:120-129), AC5/AC7/AC22 ("first confirmed", "later adds nothing"), Q14 (:231), its trace (:257) and the Q14 record on the card. The finding's exact case, where a pending UPI payment fails after the card payment was confirmed, is now resolved within AC21. AC3's regression holds against the old AC21 wording.
Smaller point (Medium, no Critical/High failure on its own): the States table (:184) still lists every failed or cancelled payment with "try again", and there is no row for "extra payment failed, purchase already paid".
Not raised (other cards cover them): the paused-plan retry overlap (.m9) and the second mandate (.f2).
Not verified: the git diff against e038e83, because no shell was available. I worked from the current file and the card's change table.
```
**Fixes before round 2**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High | Yes: a card payment cancelled or declined on the pay screen after the pending UPI payment was confirmed fell under AC20 alone ("no order is accepted", "try again") | AC20 now has two cases: a purchase with no confirmed payment (as before, "try again"), and any payment that ends unconfirmed (fails, is declined, or is cancelled, on the pay screen or after pending) for a purchase already paid: the purchase stands, the payment takes nothing, the user is told it is already paid, no offer to pay again (Q14, widened to these cases). AC21 now sends every pending failure to AC20. States table: a row "extra payment ended". Q14's question and AC20's trace widened to match | Replayed the reviewer's case (UPI pending, card started, UPI confirmed, card cancelled / declined) and the card finding's case through AC20–AC22: one outcome each, the order stands |

- Round 2: 2026-12-22, a fresh independent `reviewer-spec` agent, on a pinned copy at f96b56f

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/specs/features/feature-09-payments.md:189 (with :188) | The States table's "error (fatal)" row still says "every failed payment may be tried again". The new "extra payment ended" row (:188) and AC20's second case say there is no offer to pay again. | A designer who builds the error states from the table puts "try again" on every failed payment, including an extra payment for a purchase that is already paid. That invites the user to pay a third time. AC20 itself is clear, so a reader who checks the AC sees which rule wins. |
| 2 | Low | projects/ebook-generator/specs/features/feature-09-payments.md:173 | Assumption A7 ("a failed or cancelled payment keeps the order or purchase for another try") is unchanged. It now matches only AC20's first case. | A reader who follows A7 to AC20 finds a second case where no other try is offered. The wording drifts, but the outcome is the same. |

Notes: Both findings are fixed. The parent's round-2 finding 1 is fixed: a pending UPI payment that fails after the card payment was confirmed goes from AC21 (:130-132) to AC20's second case (:119-124), so the order stands and the user gets no "try again". Round 1's finding 1 is fixed: a card payment cancelled or declined on the pay screen after the UPI payment is confirmed falls only under AC20's second case. Under the usual reading that a Given holds just before the When, the first case does not apply.
Card AC1–AC3 hold. Q14 is recorded as owner-delegated and listed on the card for p2-15. The class of outcomes is covered: a payment that is confirmed (AC22), ends without being confirmed (AC20), or stays pending (AC21); AC5, AC7 and AC10 now apply to the first payment confirmed. The new text has no TBD and does not conflict with SPEC F9's failure modes or KICKOFF.
Not raised because other cards cover them: .m9 (paused-plan retry overlap), .f2 (second mandate), and a pending payment that never resolves (an earlier m-card).
Not verified: I had no shell, so I did not run the git diff against e038e83 or confirm that SPEC.md and TRACEABILITY.md are unedited. TRACEABILITY.md has no feature-09 entries.
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: created by split.sh from p2-10-feature-09-payments round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: fixed; released to review.

  **Owner answers for p2-15:**
  14. Q14 (delegated) — A payment that ends unconfirmed (fails, is declined, or is cancelled by the user, on the
      pay screen or after pending) after another payment for the same purchase was confirmed takes nothing; the purchase stands; the user is told by email and in the app that this extra payment failed,
      took nothing and the purchase is already paid, with no offer to pay again. Weighed: (a) this; (b) tell the
      user nothing; (c) AC20's message as it was (did not go through, try again). Recommended (a): the user saw two
      payments in flight and should learn how the second ended; (c) invites a third payment, (b) leaves a payment
      shown pending in their bank app unexplained.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to review/ (round 1). AC1: AC21 fail-after-other-applied case (Q14 delegated); AC2: AC5, AC7, AC22 first-confirmed; AC3: old AC21 contradiction shown
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to in-progress/. round 1 FAIL: fixing finding 1 (High)
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: round 1 FAIL (1 High); fixed (AC20 widened, Q14 covers cancel and decline too); released to review for round 2.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to review/ (round 2). round-1 High fixed: AC20 two cases, AC21 to AC20, states row, Q14 widened
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: round 2 PASS; its Medium and Low filed as `p2-10-feature-09-payments.f1-pending-payment-that-fails.m1` and `.m2`.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to done/. round 2 PASS
