---
id: feature-09-payments
title: Pay per book, by credit pack or by the monthly plan
flow: F9
priority: must
status: draft
spec: ../SPEC.md
created: 2026-12-22
---

# feature-09 — Pay per book, by credit pack or by the monthly plan

## INDEX
1. [User story](#user-story)
2. [Acceptance criteria](#acceptance-criteria) — the contract; read first
3. [Assumptions](#assumptions) — points with one real answer, stated by this file, not by the owner
4. [States and edge cases](#states-and-edge-cases)
5. [Data in / data out](#data-in--data-out)
6. [Out of scope](#out-of-scope)
7. [Open questions](#open-questions) — Q1-Q16 answered by the owner on 2026-12-22; D1 owner-delegated, added 2026-12-29
8. [Traceability](#traceability)

## User story

As a user, I want to pay for one book, buy credits in a pack, or hold a monthly plan, in my own currency, so that
I get my books at the price I was shown and never lose money or credits to a payment that went wrong.

"Owner Qn" below is the owner's answer of 2026-12-22 to question n of the
[Open questions](#open-questions) table (Q1–Q11); "delegated Qn" is a choice the owner delegated on 2026-12-22:
the recommended option was taken (Q12–Q16). The payment provider is chosen in Phase 4 (SPEC §Left to Phase 4);
nothing here depends on which. Terms this file adds to SPEC's glossary:

| Term | Means exactly |
|---|---|
| Balance | All of a user's credits: the allowance plus the credits that never expire |
| Allowance | The credits the plan adds each month; what is left of it is removed when the month ends (R22) |
| Billing country | India or another country, picked by the user once (AC2); it sets rupees or US dollars (R8) |
| Mandate | A payment method's registration, with extra authentication, for the plan's recurring debits (C7); every plan has one, whatever the method or currency (delegated Q13), and keeps one: any other registered for it lives only until its payment ends (AC28) |
| Renewal | The plan's debit for its next month, on its renewal date |
| Pending | A payment whose result the app has not yet received |
| Active / ending / paused | A plan that renews on its date / one the user cancelled, running to its end date / one whose renewal failed, with no allowance until paid (R37) |

## Acceptance criteria

### Prices and currency

- **AC1** — Given a visitor, when they view the public prices, then every per-book price, every pack and the
  plan are shown both in rupees and in US dollars, each exactly as the admin set it, with no conversion.
- **AC2** — Given a signed-in user who has no billing country yet, when a price is about to be shown to them for
  the first time (the order screen, the pack page or the plan page), then they are first asked their billing
  country; after India, every price they see and every payment they make is in rupees; after any other
  country, in US dollars.
- **AC3** — Given a user with a billing country, when they look in their account for a way to change it, then
  there is none: only the admin can change it (F11). Every later payment of theirs, per-book, pack, plan or
  renewal, is in that country's currency.
- **AC4** — Given a pay screen showing an amount, when the user pays and the payment is confirmed, then the
  amount and currency charged are those the pay screen showed, even if the admin changed the price after it was
  shown. How long a shown price holds before the pay screen refreshes it is feature-02's (its AC16, AC17).

### Paying per book

- **AC5** — Given an order that passed F2's checks and a user who chose its per-book price, when the first
  payment for it is confirmed (AC22), then the order is accepted, generation starts (F3), and the user gets a receipt (AC6).
- **AC6** — Given any confirmed payment (per book, pack, plan or renewal), when it is confirmed, then the user
  sees a receipt on screen, or in the app if they left, and gets it by email, in the app's language; it names
  what was bought (the book's topic and tier, the pack, or the plan month with its start and end dates), the
  amount, the currency and the date.

### Credit packs

- **AC7** — Given a user on the pack page, when the first payment for a pack purchase is confirmed (AC22), then the pack's credits are added
  to their balance at once, with a receipt; no recurring registration is asked for and no later debit is ever
  taken for it.
- **AC8** — Given pack credits bought on any date, when any time passes, including plan renewals, a pause or a
  plan that ends, then they stay in the balance, and the app shows no expiry date for them.

### The monthly plan

- **AC9** — Given a user on the plan page, when it opens, then exactly one monthly plan is offered, with its
  price in the user's currency and its monthly allowance in credits.
- **AC10** — Given a user with no plan, when they subscribe, with any payment method and in either currency,
  then the method is registered for recurring payments with extra authentication before the first payment is
  taken (C7, delegated Q13). Once the first payment is confirmed the allowance is added at once, the plan is active, its
  month starts that day, and the next renewal date is shown (AC11's date rule).
- **AC11** — Given an active plan whose month started on day D, when the next renewal date is shown, then it is
  day D of the next month, or that month's last day when it has no day D.
- **AC12** — Given a user whose plan is active, cancelled but still running, or paused, when they open the plan
  page, then no second plan is offered; they see their plan's state (active and its renewal date; ending and its
  end date, with "undo cancel"; or paused, with "pay now").
- **AC13** — Given an active plan, when its renewal is confirmed, then the allowance left from the month that
  ends is removed, the new month's full allowance is added, the renewal date moves a month on (AC11), and the
  user gets a receipt; pack credits and returned allowance credits (AC15) are unchanged.
- **AC14** — Given an active plan, in either currency, when a renewal or a retry (AC24) comes due, then at least
  24 hours before the debit the user is told by email and in the app of its amount, currency and date and of
  how to cancel (AC17), and the debit is taken under the registered mandate no earlier than that (delegated
  Q13). A method issued in India also gets its issuer's own notice, with a way to opt out (C7).
- **AC15** — Given allowance credits spent on an order, a rewrite or a check with AI that then fails and returns
  its credits (F3, F7, F10), when they return, then they never expire: they stay in the balance after the
  month ends, a pause, or the plan ending, like pack credits.
- **AC16** — Given a user with A allowance credits and P other credits, when they spend C credits on a book, a
  rewrite or a check with AI, then the allowance is spent first: min(C, A) comes from the allowance and the rest
  from the other credits. The spend is refused as "too few credits" (F2, F7) only when C is more than A + P.
- **AC17** — Given an active plan, when the user asks to cancel it, then they are shown its end date, that the
  allowance stays usable until then, and that nothing is refunded, and they confirm. After confirming, no further
  debit is ever taken for it and every mandate registered for it is cancelled (AC28); the allowance is removed
  at the end date; pack credits, returned allowance credits and books are untouched.
- **AC18** — Given a cancelled plan before its end date, when the user chooses "undo cancel", then no payment is
  taken then; the plan renews on its renewal date, at the price and allowance it had. The method, whose mandate
  was cancelled, is first registered again with extra authentication (C7, delegated Q13).
- **AC19** — Given a user with an active, paused or ending plan, when the admin changes the plan's price or
  allowance (F11), then that user's renewals keep the price and allowance they subscribed at for as long as
  the plan does not end; a user who subscribes after the change gets the new terms.
- **AC28** — Given a mandate registered for a plan (subscribing, AC10; undoing a cancel, AC18; paying a paused
  plan, AC25), when the payment taken with it is confirmed or ends, then: if it ends unconfirmed (AC20, AC21), the
  mandate is cancelled at once; if it is the first payment confirmed for that purchase and the plan has not been
  cancelled meanwhile (else AC29), the mandate becomes the plan's kept mandate and any earlier kept mandate is
  cancelled at once; if it is confirmed after another for the same purchase applied, the payment is refunded
  (AC22) and the mandate cancelled at once; one registered with no payment (AC18) becomes the kept mandate when it
  is registered. Renewals and retries register no mandate and are debited only under the kept mandate (AC14,
  AC24). Once every payment made with a mandate has ended, the plan has at most that one live mandate, and the
  user sees that one payment method on it. When the user cancels the plan (AC17, AC26), when a subscription
  attempt ends with no payment confirmed, or when the account is deleted (F1, R48), no mandate registered for the
  plan or the attempt stays live (delegated Q15).
- **AC29** — Error path: Given a plan payment that was started before the user cancelled the plan (AC17, AC26) or
  deleted the account (F1, R48): a subscription's first payment (AC10, only an account deletion can come before
  it), the user's own payment for a paused plan (AC25), a retry (AC24) or a renewal (AC14), still pending at that
  moment, when it is confirmed after the cancellation or deletion, then it does not revive or extend the plan: no
  new month starts, no allowance is added, the renewal date does not move, its mandate is cancelled at once
  (AC28), and the payment is refunded in full at once, with no action from the user. After a cancellation the
  user is told by email and in the app, with how long their bank may take to show it, as the payment provider
  publishes it; after an account deletion nothing is sent, since no address is kept (feature-01 AC28): the
  deletion screen and final message said so in advance (feature-01 AC22a; owner 2026-12-23, SIGN-OFF.md X10).
  An ending plan keeps running to its end date with the allowance it had (AC17) (delegated Q16).

### When a payment fails

- **AC20** — Error path: Given a pay screen for a purchase for which no payment is confirmed, when the payment
  fails, is declined or the user cancels it, then nothing is charged, no order is accepted and no credits or
  allowance are added; the user sees that the payment did not go through, with the reason where the payment's
  answer gives one, and may try again from the same order or purchase without filling it in again. Given a
  payment for a purchase for which another payment is already confirmed, however it ends without being
  confirmed (it fails, is declined, or the user cancels it, on the pay screen or after being pending), then
  the purchase stands as it is, that payment takes nothing, and the user is told by email and in the app that
  this extra payment did not go through and took nothing and that the purchase is already paid, with no offer
  to pay again (delegated Q14).
- **AC21** — Error path: Given a payment whose result is not known yet, when the user waits or leaves the page,
  then, while no payment for that purchase is confirmed, the purchase shows as "pending" in the app, and no order
  is accepted and nothing is added. While it is pending the user may pay again for the same purchase, with the
  same or another method (delegated Q12). When the first payment for the purchase is confirmed, the order is
  accepted (or the credits or allowance added), and the user is told by email and in the app, with the receipt;
  any payment for it confirmed later is refunded (AC22). When a pending payment fails by the provider's own answer
  (the app sets no timer of its own, D1), AC20 applies, by whether another payment for the purchase is already
  confirmed, and the user is told by email and in the app.
- **AC22** — Error path: Given one purchase (one order, one pack bought from one pay screen, or one plan month)
  for which a payment is already confirmed, when another payment for that same purchase is confirmed, then the
  later one is refunded in full at once, with no action from the user, and the user is told by email and in
  the app, with how long their bank may take to show it, as the payment provider publishes it. The first
  payment confirmed is never refunded by this rule, and the later one adds nothing: no second order, and no
  credits or allowance added again. Buying a pack again from the pack page is a new purchase (A11).
- **AC23** — Error path: Given an active plan, when its renewal debit fails (declined, opted out after the
  issuer's notice, or its mandate withdrawn at the bank), then the plan is paused at once: the allowance left
  from the month that ended is removed as at any month end, and no new allowance is added. The user is told by
  email and in the app that the plan is paused, why where known, and that they may pay or change the payment
  method. Pack credits, returned allowance credits and books are untouched.
- **AC24** — Given a plan paused by a failed renewal, when the next three days pass, then the debit is tried
  again once a day, at most 3 times, each after the notice of AC14; once one succeeds no more are tried and
  the plan resumes (AC25); once the user's own payment resumes it, none is tried (A13); after a third failure
  no debit is tried again by itself.
- **AC25** — Given a paused plan, when the user pays (with the same or a new payment method), then that payment is
  taken with extra authentication and registers the method for the plan's renewals, as at subscription (AC10,
  A12); once it applies, that mandate replaces the plan's earlier one, which is cancelled (AC28). When that
  payment, or a retry (AC24), is confirmed while the plan is not cancelled (else AC29), a new month starts that
  day with the full allowance, the renewal date moves to that day (AC11), and the user gets a receipt.
- **AC26** — Error path: Given a paused plan whose retries are over, when any time passes with no payment,
  then it stays paused, with no allowance and no debit, until the user pays (AC25) or cancels; cancelling a
  paused plan ends it at once, with nothing refunded, and every mandate registered for it is cancelled (AC28).

### Card details

- **AC27** — Given a user who has paid by card, when they view their saved payment methods, then the app shows
  at most the card's last four digits and its issuer's name, never the full number; an option to save a card
  for later is never already ticked.

## Assumptions

Each is the one real answer to a point SPEC.md leaves open; this file states it, the owner did not choose it.

| # | Assumption | Why it has one answer |
|---|---|---|
| A1 | A plan's month runs from the day its payment is confirmed to the same day next month, or that month's last day (AC10, AC11) | Owner Q3 moves the renewal to the payment day; the short-month rule is the only one that keeps "monthly" |
| A2 | One plan per user (AC12) | Owner Q4: one plan exists |
| A3 | One spend may take part from the allowance and part from other credits (AC16) | Owner Q1 orders the balances; refusing a spend the whole balance covers would make "too few credits" untrue |
| A4 | A debit opted out of after the issuer's notice, or one whose mandate the user withdrew at their bank, is a failed renewal (AC23) | R37 and C7: the debit is not made, so the renewal failed |
| A5 | A paused or ending plan keeps its terms (AC19) | Owner Q7 keeps them "until they cancel"; a pause is not a cancellation, and an undone cancel never ended the plan |
| A6 | Cancelling a paused plan ends it at once with no refund (AC26) | Owner Q2 runs a plan to the end of its paid month; a paused plan has no paid month running |
| A7 | A failed or cancelled payment for a purchase with no confirmed payment keeps it for another try (AC20's first case) | SPEC F9: "the user may try again" |
| A8 | A receipt names what was bought, the amount, currency and date, in the app's language (AC6) | SPEC F9 "with a receipt"; R5 (screens and emails in the user's language) |
| A9 | A duplicate's refund tells the bank's time as F3's refund does (AC22) | R40 is the app's one rule for telling the user about a refund |
| A10 | A pending payment that finally fails is told like one that is confirmed (AC21) | Owner Q8 tells the user by email and in the app; nothing else would tell them it ended |
| A11 | "The same purchase" is one order, one pack bought from one pay screen, or one plan month (AC22) | Counting a later purchase of the same pack as a duplicate would stop anyone buying a pack twice |
| A12 | Paying a paused plan registers the payment method for its renewals with extra authentication (AC25) | C7: every plan renews under a mandate, and a mandate's first payment needs extra authentication (`payments-india` C4.3); a resumed plan renews too, and its old mandate may be withdrawn (AC23) |
| A13 | No retry is tried after the user's own payment resumes a paused plan (AC24) | Retries exist only to resume a paused plan (owner Q11); once it is active, a retry would charge for a month already paid |

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | No plan, a balance of 0, and the ways to buy: per book, packs, the plan | AC9 |
| loading | The pay screen, while the payment is in progress | AC5, AC7, AC10 |
| partial / in progress | "Pending" on the purchase; nothing accepted or added | AC21 |
| error (recoverable) | A payment that failed or was cancelled, with "try again"; a paused plan, with "pay now" | AC20, AC23–AC26 |
| extra payment ended | A payment that did not go through for a purchase already paid: "took nothing, already paid", no "try again" | AC20, AC21 |
| error (fatal) | None: a failed payment for an unpaid purchase may be tried again (AC20), and a paused plan resumes when paid | AC20, AC26 |
| success | A receipt; the order accepted, or the credits or allowance in the balance | AC5–AC7, AC13, AC25 |
| plan ending | The end date, the allowance usable until then, "undo cancel" | AC17, AC18 |

## Data in / data out

**In:** what is bought (one order, one pack, or the plan); the billing country, once (AC2); the payment method,
entered on the pay screen; a card's full details are never kept by the app (AC27).
**Out:** a receipt per confirmed payment (AC6); the balance, with the allowance and its end date shown apart
from the credits that never expire; the plan's state and its renewal or end date (AC12).
**Persisted:** the billing country; each payment with its state (pending, confirmed, failed, refunded) and its
receipt; the plan's terms at subscription, state and dates; the balance split into allowance and never-expiring
credits. Payment records the law requires survive account deletion (F1, R48).

## Out of scope

- Prices, pack sizes and the plan's allowance as numbers; changing a user's billing country → F11, Phase 4
- Free sign-up credits (F1, F11): 0 until a guard against the delete-and-sign-up loop exists (owner G6, 2026-12-29,
  `architecture/cost-model.md` §The sign-up credit loop); the guard → this feature's later credits slice
- The payment provider, and how foreign payments are taken → Phase 4 (SPEC §Left to Phase 4)
- How long a shown price holds; what the per-book price depends on → feature-02
- Refunds of a failed order or fix → feature-03, feature-10; admin refunds and grants → feature-11
- Cancelling the plan and its mandate at account deletion → feature-01 (R48)
- Tax invoices and GST; whether credits may expire or be forfeited → Phase 4, for an accountant and a lawyer
  (SPEC §Left to Phase 4)

## Open questions

**Kept by the owner, 2026-12-23:** at the Phase 2 sign-off the owner kept every answer marked "owner-delegated" below as their own ([SIGN-OFF.md](../SIGN-OFF.md) §1).

Q1–Q11 asked of the owner on 2026-12-22 by this card's session; Q12–Q16 and D1 were delegated, not asked (below); all answered.

Q1–Q11: the owner's own answers. D1: added 2026-12-29 by `p5-05-plan-f09-payments`. Q12–Q16: arose in the review (Q14 in fix card `.f1`, Q15 in `.f2`, Q16 in `.f2.f1`), after the owner delegated open choices
on 2026-12-22; each records the recommended option, for the owner to review at the Phase 2 sign-off.

| # | Question | Blocks | Answer |
|---|---|---|---|
| Q1 | A user holds allowance and other credits: which is spent first? | AC16 | The allowance first |
| Q2 | The user cancels the plan: what happens? | AC17 | No further debits, mandate cancelled; the allowance stays usable to the end of the paid month; no refund |
| Q3 | A paused plan: how long, and when does the next month start? | AC23, AC25, AC26 | Paused until paid or cancelled; when paid, a new month starts that day and the renewal date moves to it |
| Q4 | One monthly plan, or several? | AC9, AC12 | One plan |
| Q5 | How is a user's currency decided? | AC2, AC3 | By the billing country the user picks; India pays in rupees, elsewhere in dollars; only the admin can change it |
| Q6 | Where do dollar prices come from? | AC1 | The admin sets every price in rupees and in dollars separately |
| Q7 | The admin changes the plan's terms: what do current subscribers get? | AC19 | They keep their terms until they cancel; new subscribers get the new ones (asked twice, as two answers that day disagreed; this one stands) |
| Q8 | A payment is confirmed late, after the user left: what happens? | AC21, AC22 | Shown as pending; applied when confirmed, the user told by email and in the app; a second payment for the same thing is refunded in full |
| Q9 | Before a billing country is picked, which currency are prices shown in? | AC1, AC2 | Visitors see both; a signed-in user is asked the country the first time a price is shown to them |
| Q10 | A cancelled plan is still running: can the user subscribe again? | AC18 | They may undo the cancellation before the end date, with no payment then |
| Q11 | Does a failed renewal debit get tried again automatically? | AC24 | Once a day for up to 3 days; then the plan waits for the user |
| Q12 | While a payment is pending, may the user pay again for the same purchase, and which payment stands? | AC21, AC22 | owner 2026-12-23 (delegated 2026-12-22: recommended option, kept). Yes; the first payment confirmed applies, and any later one for the same purchase is refunded in full |
| Q13 | RBI's rules apply only to domestic cards, a vendor says (`payments-india` C4.6): how does C7 apply to a plan paid with another method? | AC10, AC14, AC18, AC24 | owner 2026-12-23 (delegated 2026-12-22: recommended option, kept). Every plan, in either currency, is registered with extra authentication, and the app itself tells every plan user at least 24 hours before each debit, with how to cancel; a method issued in India also gets its issuer's notice |
| Q14 | A payment fails, is declined or is cancelled after another payment for the same purchase was confirmed: what is the user told? | AC20, AC21 | owner 2026-12-23 (delegated 2026-12-22: recommended option, kept). That this extra payment failed and took nothing, and that the purchase is already paid; no offer to pay again |
| Q15 | A plan ends up with more than one mandate (a plan month paid twice, or a paused plan paid with a new method): which does it keep? | AC25, AC28 | owner 2026-12-23 (delegated 2026-12-22: recommended option, kept). Only the mandate registered with the payment that applied; every other is cancelled at once, including one whose payment ends unconfirmed or is refunded, so no failed or abandoned attempt leaves a live mandate |
| Q16 | A plan payment still pending when the user cancels the plan (or deletes the account) is confirmed afterwards: what happens? | AC25, AC28, AC29 | owner 2026-12-23 (delegated 2026-12-22: recommended option, kept). It is refunded in full at once and its mandate cancelled; the plan is not revived or extended |
| D1 | A pending payment with no answer: when does it end? (`known-issues-f09.md` m6) | AC21 | owner-delegated 2026-12-28: recommended option, weighed in `plans/feature-09-payments.md` Risk 3. By the provider's own answer (failed, captured); the app sets no timer, and a capture after a failure still applies (owner G10) |

## Traceability

| AC | Source |
|---|---|
| AC1 | R8; owner Q6, Q9 |
| AC2 | R8; owner Q5, Q9 |
| AC3 | R8; owner Q5 |
| AC4 | R7 (the price the user saw, SPEC F11 Success) |
| AC5 | SPEC F9 Success; R7 |
| AC6 | SPEC F9 Success ("with a receipt"); R5; assumption A8 |
| AC7 | R7; R22; `payments-india` C8.1 (PARTIAL, our reading: a one-time pack needs no mandate) |
| AC8 | R22 |
| AC9 | R7; owner Q4 |
| AC10 | R7; C7; `payments-india` C4.1, C4.3, C4.6 (CONFIRMED, a vendor's statement); delegated Q13; assumption A1 |
| AC11 | owner Q3; assumption A1 |
| AC12 | owner Q4, Q10; assumption A2 |
| AC13 | R22; R44 |
| AC14 | C7; delegated Q13; `payments-india` C4.2 (PARTIAL: its exception, FASTag and NCMC top-ups, does not touch this app) |
| AC15 | R44 |
| AC16 | owner Q1; SPEC F2, F7 failure modes; assumption A3 |
| AC17 | owner Q2; R22; `payments-india` C4.1 (the mandate can be withdrawn); AC28 |
| AC18 | owner Q10, Q7; C7; delegated Q13; `payments-india` C4.1 |
| AC19 | owner Q7; R7; assumption A5 |
| AC20 | SPEC F9 Failure modes; delegated Q14; assumption A7 |
| AC21 | owner Q8; delegated Q12, Q14; assumption A10; D1 |
| AC22 | owner Q8; delegated Q12; R40; assumptions A9, A11 |
| AC23 | R37; R22; C7; `payments-india` C4.2; assumption A4 |
| AC24 | owner Q11; C7; delegated Q13; assumption A13 |
| AC25 | R37; owner Q3; C7; `payments-india` C4.3; delegated Q15; assumption A12 |
| AC26 | R37; owner Q3, Q2; assumption A6; AC28 |
| AC27 | `payments-india` C4.4, C4.5 (both CONFIRMED) |
| AC28 | delegated Q15; C7; owner Q2; R48; `payments-india` C4.1 (a mandate can be withdrawn) |
| AC29 | delegated Q16; owner Q2 (a cancel takes no further debit); R48; R40 (telling the bank's time); feature-01 Q10, AC22a (owner 2026-12-23, X10) |
