# Known issues — feature 09, payments

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 16 open `p2-10-feature-09-payments.…` follow-up cards
> (`.f1-pending-payment-that-fails.m*` and `.f2-second-mandate.f1-payment-after-cancel.m*` included), under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal and
> acceptance criteria, copied word for word (a wrapped line joined). "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 09
2. [Medium](#medium) — 13 entries; mandates, retries, renewal day, pending payments, price hold
3. [Low](#low) — 3 entries; an assumption's wording, the empty state, a Given

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 09, beside
  [feature-09-payments.md](feature-09-payments.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card, citing its card id; one that no longer applies is
  dropped with a line why, on the planning card. No card is filed per entry.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F07-F12.md](../ANSWERS-F07-F12.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### f1.m1-fatal-row-try-again
`p2-10-feature-09-payments.f1-pending-payment-that-fails.m1-fatal-row-try-again` · Medium · p2-10-feature-09-payments.f1-pending-payment-that-fails review round 2, 2026-12-22 (finding 1)
**Feature 9: the error (fatal) row offers "try again" to every failed payment**

The States table's "error (fatal)" row still says every failed payment may be tried again, while the "extra payment ended" row and AC20's second case offer no new try for a purchase already paid.

- [ ] AC1 — The States table's rows agree with AC20's two cases.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### f2.f1.m1-deletion-in-ac28-ac10
`p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel.m1-deletion-in-ac28-ac10` · Medium · p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel review round 1, 2026-12-22 (finding 1)
**Feature 9: AC28 and AC10 point to AC29 for a cancel but not for a deletion**

AC28's branch 2 hands a payment to AC29 only when the plan was cancelled meanwhile, not when the account was deleted; AC10's "the plan is active" has no pointer to AC29. AC29 itself names the deletion case.

- [ ] AC1 — AC28's condition and AC10 name account deletion as AC29 does, so no criterion read alone activates a plan whose account was deleted.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### f2.f1.m2-ac21-ac6-pointer-to-ac29
`p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel.m2-ac21-ac6-pointer-to-ac29` · Medium · p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel review round 1, 2026-12-22 (finding 2)
**Feature 9: AC21 and AC6 lack the pointer to AC29**

AC21's "first payment confirmed … credits or allowance added … with the receipt" and AC6 have no "(else AC29)" pointer, though AC25 and AC28 have one.

- [ ] AC1 — AC21 and AC6 point to AC29 for a plan payment confirmed after a cancel or deletion.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### f2.f1.m3-late-registration-after-end
`p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel.m3-late-registration-after-end` · Medium · p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel review round 1, 2026-12-22 (finding 3)
**Feature 9: an undo-cancel registration that completes after the plan ended**

AC18's re-registration can complete after the plan's end date or the account's deletion, and AC28 makes a mandate registered with no payment the kept one with no condition.

- [ ] AC1 — AC18 and AC28 say what happens to a registration that completes after the plan ended or the account was deleted (close to `p2-10-feature-09-payments.m2`; settle them together if both are open).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m1-retry-withdrawn-mandate
`p2-10-feature-09-payments.m1-retry-withdrawn-mandate` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 5)
**Feature 9: automatic retries after a mandate is withdrawn**

AC24 retries a failed renewal up to 3 times even when it failed because the mandate was withdrawn at the bank (AC23, A4), when there is no mandate to debit under.

- [ ] AC1 — AC24 says whether retries happen after a withdrawn mandate, and what the user is told instead.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m2-undo-cancel-registration-fails
`p2-10-feature-09-payments.m2-undo-cancel-registration-fails` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 6)
**Feature 9: undo cancel when the new registration fails**

AC18 registers the method again when a cancellation is undone, but has no outcome when that registration (its extra authentication) fails or is abandoned.

- [ ] AC1 — AC18 says whether the plan stays ending or what else happens when the registration fails, and what the user sees.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m3-short-month-renewal-day
`p2-10-feature-09-payments.m3-short-month-renewal-day` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 7)
**Feature 9: renewal day after a short month**

A1 and AC11 move a plan begun on the 31st to the 28th for good (31 Jan, 28 Feb, 28 Mar); keeping day 31 where the month has it, or 30-day cycles, are also real answers, so it must be the owner's.

- [ ] AC1 — AC11's renewal-day rule is traced to an owner answer (asked, or delegated and so marked), and A1 is removed or rewritten to match.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m4-balance-never-expire-wording
`p2-10-feature-09-payments.m4-balance-never-expire-wording` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 8)
**Feature 9: which credits never expire**

The glossary's "Balance" calls every non-allowance credit (sign-up, admin-granted) one that never expires, while R22 says it only of pack credits and expiry is out of scope; AC8 and AC15 speak of pack and returned credits only.

- [ ] AC1 — The glossary row says only what R22, R44 and owner answers say about expiry, and agrees with AC8, AC15 and Out of scope.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m5-renewal-notice-observable
`p2-10-feature-09-payments.m5-renewal-notice-observable` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 9)
**Feature 9: what a test observes before a renewal debit**

AC14's observable was the issuer's notification, which the app cannot see. The round-1 fix (delegated Q13) added the app's own 24-hour notice; check that AC14 now names only what a test can observe, and that the issuer's notice is stated as C7's, not as the app's outcome.

- [ ] AC1 — Every outcome in AC14 is one a test can check in the app, by email or in the debit's timing.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m6-pending-without-end
`p2-10-feature-09-payments.m6-pending-without-end` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 10)
**Feature 9: a payment that stays pending**

AC21 has no end for a pending payment that never resolves ("when it finally fails").

- [ ] AC1 — AC21 says when, or on what event, a pending payment is treated as failed and the user told, traced to an owner answer or to the payment's own result.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m7-price-hold-handover
`p2-10-feature-09-payments.m7-price-hold-handover` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 11)
**Feature 9: how long a shown price holds**

AC4 hands how long a shown price holds to F2 step 3, which says nothing about it, and the card's hand-off to p2-15 does not list the gap.

- [ ] AC1 — AC4 points to where the hold is decided (feature-02's owner answer, once given), or the gap is on the hand-off for p2-15.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m9-paid-pause-stops-retries
`p2-10-feature-09-payments.m9-paid-pause-stops-retries` · Medium · p2-10-feature-09-payments review round 2, 2026-12-22 (finding 3)
**Feature 9: paying a paused plan and its pending retries**

AC25 registers a new method when a paused plan is paid, without saying the old mandate is replaced or that AC24's remaining retries stop; AC24 stops them only when a retry succeeds.

- [ ] AC1 — AC24 and AC25 say that paying a paused plan stops its remaining retries and what becomes of the old mandate (if `.f2-second-mandate` has not already settled it).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m10-c46-trace-on-ac10
`p2-10-feature-09-payments.m10-c46-trace-on-ac10` · Medium · p2-10-feature-09-payments review round 2, 2026-12-22 (finding 4)
**Feature 9: C4.6 cited as a source for AC10**

AC10's trace cites `payments-india` C4.6 (a vendor: the rules apply only to domestic cards) as a source, though it argues against AC10's all-methods rule; the rule rests on delegated Q13 and C4.1.

- [ ] AC1 — AC10's trace names only what supports it, and C4.6 appears where it belongs: as the reason Q13 was a choice.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Low

### f1.m2-a7-wording
`p2-10-feature-09-payments.f1-pending-payment-that-fails.m2-a7-wording` · Low · p2-10-feature-09-payments.f1-pending-payment-that-fails review round 2, 2026-12-22 (finding 2)
**Feature 9: assumption A7 names only AC20's first case**

Assumption A7 ("a failed or cancelled payment keeps the order or purchase for another try") now matches only AC20's first case.

- [ ] AC1 — A7 says it applies to a purchase with no confirmed payment, or names AC20's second case.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m8-empty-state-and-balance-display
`p2-10-feature-09-payments.m8-empty-state-and-balance-display` · Low · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 12)
**Feature 9: the empty state and the split balance**

The "empty" state shows a balance of 0 though F1 gives sign-up credits (R15), and the split display of allowance and other credits in "Out" has no criterion.

- [ ] AC1 — The empty state matches a new user's account, and the split balance display has an acceptance criterion or is removed from "Out".
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m11-retry-notice-given
`p2-10-feature-09-payments.m11-retry-notice-given` · Low · p2-10-feature-09-payments review round 2, 2026-12-22 (finding 5)
**Feature 9: AC14's Given and the retries**

AC14's Given is "an active plan", but the retries it now covers (AC24) run on a paused plan.

- [ ] AC1 — AC14's Given covers a paused plan's retries, or AC24 states the notice itself.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.
