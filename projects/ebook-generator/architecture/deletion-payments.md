# Payments while an account closes

> How `billing` and `orders` settle money around F1's deletion: a payment confirmed while a deletion waits, during
> erasure or after it; the handoff to `orders`; payments after a restore; mandates at the provider. The steps
> they refer to are [account-deletion.md](account-deletion.md#the-steps)'s. Split out of it by
> `p4-01-module-map.m6-gathered`, 2026-12-25, to keep both ≤300 lines. Choices not traced to the spec, an owner
> decision or an ADR are the author's and say so.

## INDEX
1. [A payment confirmed while closing](#a-payment-confirmed-while-closing) — when building `billing.handleProviderEvent`
2. [The handoff to orders](#the-handoff-to-orders) — when building `orders`' `PaymentConfirmed` handler
3. [Payments after a restore](#payments-after-a-restore) — when building `billing`'s restore path, or the runbook
4. [Mandates at the provider](#mandates-at-the-provider) — when building `billing.mandates`
5. [Every refusal in its write's transaction](#every-refusal-in-its-writes-transaction) — when adding a refusal or a handler

## A payment confirmed while closing

`billing.handleProviderEvent` acts on a provider event once, by its event id (`x-razorpay-event-id`, ADR 0001 E33),
and only if it moves its payment's state forward (so `payment.captured` after `payment.authorized` still counts; a
payment id alone would drop it). It decides a confirmed payment in the `db.tx` that records it, reading
`accounts.isClosing(userId)`, which locks the user's row, so a cancel commits wholly before or after.

- **A second payment on the same provider order** is never captured: Razorpay auto-refunds it "Immediately", and
  "Auto-refunds are always processed at normal speed", no fee kept (ADR 0001 E18, its AC22 row). `billing` records
  it, refunds nothing (a second refund would be wrong), publishes no `PaymentConfirmed`, and **still tells the user**
  by email and in the app (f09 AC22, AC20's second clause) that it is refunded in full, with the bank's time of a
  normal refund as the provider publishes it: the auto-refund reaches the user no sooner than that.
- **Closing or erased:** the payment is refunded in full at once and no `PaymentConfirmed` is published. For a plan
  payment that is f01 AC22a and f09 AC29; for a per-book payment pending at confirmation it is the author's choice
  (the read-only account, Q4, can no longer take an order, as AC24 reasons for a preview); for a pack payment it is
  **open** ([OQ-D1](account-deletion.md#open-questions)), refunded until the owner answers (author's provisional
  choice).
- **Otherwise** the usual rules apply: a plan payment for a cancelled plan is refunded (f09 AC29: the plan stays
  cancelled after a cancel, AC27); a pack or plan month already paid by a payment on **another** provider order
  refunds the later one and tells the user (f09 AC22; ADR 0001 makes one provider order per attempt); a pack's credits or a plan's
  allowance are added through `ledger` in that same `db.tx`; a per-book payment is recorded `unclaimed` and
  `PaymentConfirmed` published.

**Every refunded duplicate is told** (f09 AC22): the same-order one above, the other-order pack or plan month, and
the other-order per-book one through the [handoff](#the-handoff-to-orders). A refund while closing is told to the
user as F3 and F9 tell it; **once erasure begins (step 4) no receipt or notice
goes out**: `notifications.notify` reads `accounts.isErasing` in its own `db.tx` and writes and sends nothing, so a
provider event during step 6, between `notifications.eraseUser` and `accounts.eraseUser`, leaves no notice row and
sends no email (f01 AC22a, AC30); the refund lives only in the kept payment record (f01 AC28), and the final message
said it in advance.

## The handoff to orders

Author's choice of three; option (a) of `…f1-payment-confirm-race`. The handler runs one `db.tx` that reads
`accounts.isClosing(userId)` under the same row lock and then moves the payment out of `unclaimed`: if the account is
not closing and the order is not yet accepted, `billing.claim(paymentId)` and, only if it returns true, accepts the
order (f09 AC21) and, for a paid order, calls `accounts.markPaid`; if closing or erased, or the order is already
accepted by another payment on another provider order (f09 Q12, AC22: the later one refunded in full, the user
told), `billing.refundUnclaimed(paymentId)`. Both are compare-and-sets from `unclaimed` under the payment's row lock,
so **the first run that commits decides, once**: a close that commits before it gets a refund, one that commits
after it finds an accepted order that `orders.running` holds in step 3 (AC24). Events come at least once, so a
redelivery (after a crash before the ack, and a close or cancel since) finds the payment claimed or refunded and does
nothing, whatever the flag now says: never delivered and refunded, never claimed after a refund. No payment confirmed
after the close commits is ever `unclaimed`, so step 3's wait is fixed at the commit and ends once the handler has
run: every confirmed payment ends delivered or refunded in the database, never neither (f09 AC5, AC21; f03); the
provider call after it is `risk-001`'s. Beat: (b) `billing` accepting the order itself, which needs an upward call
(rank 4 to 7); (c) `close` refusing while a payment is unclaimed, which turns a queue delay into a refused
confirmation.

## Payments after a restore

A restore can bring back a user's payment in a state the live database had left: `unclaimed` when it was claimed or
refunded; claimed when its order failed and was refunded; refunded in the database while the provider refused it
(ADR 0001 F5) or the refund was lost. **The outcome comes from a record that survives, never from the absence of a
refund at the provider.**

- **What survives.** In step 4, `beginErasure` reads `billing.outcomes(userId)`: each of the user's payment ids with
  `delivered` (a claimed per-book payment not refunded; a pack's credits or a plan's allowance added) or `refunded`
  (a refund recorded, made at the provider or still owed). Step 3 left none `unclaimed`, so each has one. The `done`
  record stores them beside the book ids: ids and states only, as ADR 0006 allows.
- **The `done` replay**, in its one `db.tx`, calls `billing.restoreOutcomes(userId, outcomes)`. Each restored
  payment of the user becomes `delivered` **only if the record lists it so**; every other one, a restored `unclaimed`
  one included, becomes `refunded` and owes a refund: `billing`'s refund step reads the payment's refunds at the
  provider and issues one only if none is shown (the adapter call is ADR 0001's, `UNVERIFIED`), retrying a refusal
  (F5) with the owner alerted until it succeeds. A replayed `PaymentConfirmed` then finds nothing `unclaimed`.
- **No path leaves a user paid and unrefunded** without a surviving record of delivery (f01 AC19 the other way: no
  delivered book refunded). What remains is `risk-001`'s (the refund call's order and retry against its commit) and
  ADR 0006's lost day: a payment the restored database lacks entirely is rebuilt from the provider (its A6).
- The `confirmed` and `cancelled` replays touch no payment: the account still lives, so the usual rules apply.

## Mandates at the provider

`billing.closeAccount` cancels the plan and every mandate in `billing`'s tables in `close`'s `db.tx` and enqueues one
`billing.mandates` entry per mandate, keyed by it (AC21). **Each entry carries what it needs**: the provider's customer
and token ids, no contact. So it runs whatever `billing.eraseUser` has removed meanwhile, in a `done` replay (whose
entries run once the runbook starts the job runner, after step 6) as in the normal steps (f01 AC21, f09 AC28).

**Done means final at the provider** (ADR 0001 E31, E33). A card token's delete is done when the provider confirms
it. A UPI token's cancel returns `cancellation_initiated`, which Razorpay says not to treat as a final state: the
entry stays, re-reading the token on `jobs`' retry, until it reads `cancelled` or a `token.cancelled` event names it;
only then is it done. A provider event for a token whose mandate row is gone acts on no user and changes nothing.

## Every refusal in its write's transaction

Each `isClosing` or `isErasing` check in [account-deletion.md](account-deletion.md#the-steps) and above, and each event
handler that writes for a user (`ledger` on `UserSignedUp` skips a closing or erased user), reads the flag in the
`db.tx` that makes the write, so no write can slip between a check and a close.
