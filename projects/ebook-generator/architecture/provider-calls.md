# Provider calls and their records

> How `billing` keeps a call to the payment provider and the database row that records it in step, so that a
> crash, a timeout or a refusal never leaves money moved and unrecorded, or recorded and never moved. Written for
> `risk-001-provider-refund-outside-tx`, 2026-12-25, which it closes. Choices not traced to the spec, an owner
> decision or an ADR are the author's and say so. Razorpay pages were read on 2026-12-25.

## INDEX
1. [The rule](#the-rule) — before adding any call to a provider that moves money or changes state there
2. [Refunds: the billing.refunds queue](#refunds-the-billingrefunds-queue) — when building `billing.refund` or anything that refunds
3. [A refused refund: retry and stop](#a-refused-refund-retry-and-stop) — when building the queue's schedule or the admin's retry
4. [Every other provider call](#every-other-provider-call) — the class: mandates, debits, checkout, reads, non-money calls
5. [Alternatives rejected](#alternatives-rejected) — for the reviewer

## The rule

A call that moves money or changes state at the provider is **never made inside a `db.tx`** (map rule 9), and
**never decided by its own response**. The `db.tx` that decides it writes an intent: the row's new state, and a key
that names this one call. In the same `db.tx` it enqueues one entry under that key. The enqueue takes effect only if
the commit lands (`jobs`, a requirement on `p4-06`). A sweep every 10 minutes (author's bound, as `closure.steps`')
re-enqueues an intent whose entry was lost. After the commit, the entry runs these steps in order:
1. Reads the provider first.
2. Makes the call only if that read shows it not yet done, and sends the key, so a repeat cannot act twice.
3. Records the result in its own short `db.tx`, by compare-and-set from the intent's state.

**A lost decision loses its call** (none was made). A call made whose record was lost is found by the next read.

## Refunds: the billing.refunds queue

**Deciding.** `billing.refund(paymentId)` runs inside its caller's `db.tx`. It moves the payment to `refund-owed` by
compare-and-set (from `captured`, `unclaimed` or `delivered`), inserts a `billing_refunds` row in state `owed` with
the amount and a key `rf_<refund row id>` (at least 10 characters, letters, digits, `_` and `-` only), and enqueues
`billing.refunds` under that key. No provider call is made. Every refund path decides this way:
- `refundUnclaimed` and `handleProviderEvent` (closing or erased, a cancelled plan, a duplicate on another provider
  order, a payment whose mandate f09 AC28 cancelled);
- `orders`' deadline refund (f03), and `fixes`' refund (f10);
- the admin's refund;
- `restoreOutcomes` (`refund-owed`, [deletion-payments.md](deletion-payments.md#payments-after-a-restore)).

**Issuing**, after the commit: the entry is [the refund step](deletion-payments.md#payments-after-a-restore).
1. It reads the payment and its refunds (`GET /v1/payments/:id`, `GET /v1/payments/:id/refunds`; each refund has a
   `receipt`, "A unique identifier provided by you for your internal reference",
   https://razorpay.com/docs/api/refunds/fetch-multiple-refund-payment.md).
2. If a refund with `receipt` equal to the key exists and is not `failed`, it records `refunded` with that refund's
   `id`. The step stops.
3. If the payment is fully refunded by another refund, such as one the owner made in the provider's dashboard, it
   records that refund's `id`. The step stops.
4. Otherwise, on a payment the provider shows `captured`, it calls `POST /v1/payments/:id/refund` with the
   `X-Refund-Idempotency` header and `receipt`, both set to the key, and the same body on every try. Razorpay: "the
   idempotency key ensures the refund is created only once, never duplicated"; "you can safely retry the transaction
   using the same idempotency key without risk of double-refund or duplication"; "the request body must be the same as
   the first request for idempotency to work"; a reused `receipt` on the same payment is refused, since "`receipt` is
   treated as an idempotency key" (https://razorpay.com/docs/api/refunds/create-normal.md). That page does not say
   how long a key is remembered (`UNVERIFIED`), which is why step 1's read comes before every try.
5. A success records `refunded` with the returned `id`, by compare-and-set from `owed`.

**After the fix, the finding's two failures cannot happen.** A refund is made only once its decision has committed,
so a decision lost before its commit made no refund; a redelivery then decides afresh, and a claim after a cancel
delivers a book that was never refunded (f03 AC17: "delivered or refunded, never both"). A refund that fails after
the commit stays `owed` with its entry, which retries it as below; a crash between the call and its record is found
by the next read.

## A refused refund: retry and stop

Set against ADR 0001 Decision 4: a refund refused for a low balance "is issued again once payments come in (E18),
and the admin is alerted at once". Razorpay: if the balance is lower than the refund, "initiate the refund once you
receive further payments" (https://razorpay.com/docs/payments/refunds/faqs.md), and "the payments received from your
customers are added to your Available Balance" after fees and tax
(https://razorpay.com/docs/payments/dashboard/account-settings/balances.md).

| Provider answer | What the entry does |
|---|---|
| No answer, a timeout, a 5xx, or "Another request with the same idempotency key is still in progress" | Retried on `jobs`' retry, same key, same body, read first |
| "Your account does not have enough balance to carry out the refund operation." | Stays `owed`; the owner alerted at the first refusal. **Issued again once payments come in**: each capture `billing.handleProviderEvent` records, any user's, re-enqueues the oldest refused refunds (one nudge per capture event id), and a daily retry backs it up (author's choice: a balance can rise without a capture we see). Never abandoned for low balance |
| "The payment has been fully refunded already." | Read the refunds; record the one found, as in step 3 above |
| "The payment status should be captured for action to be taken." | Read the payment and apply it as [a read](deletion-payments.md#payments-after-a-restore) does (an auto-refund is recorded `auto-refunded`); nothing more is issued |
| "Refund is not supported by the bank because the payment is more than 6 months old" (https://razorpay.com/docs/payments/refunds/errors.md) | **The stop.** The entry ends, the payment stays `refund-owed`, the owner is alerted, and the admin's payments screen lists it. The page's fix, "You can try to process such refunds using Instant Refund", costs a fee (ADR 0001 A6), so it is the owner's call |

The 6-month limit is the provider's, not the author's. The ADR 0001 E6 page (refunds/normal.md) no longer states
it on 2026-12-25; errors.md does. Whatever the stop, the money owed stays visible as `refund-owed` and is never
silently dropped.

## Every other provider call

| Call | Owner, queue | How it keeps the rule |
|---|---|---|
| Cancel a mandate at the provider | `billing`, `billing.mandates` | **The same shape** ([mandates](deletion-payments.md#mandates-at-the-provider)): the mandate is cancelled in the deciding `db.tx`, which enqueues one entry keyed by the mandate, carrying the provider's customer and token ids; the step re-reads the token before each retry, and a cancel of a cancelled token changes nothing. The stops differ: a mandate stops at 14 days (author's bound) as `cancel-unconfirmed`, a refund only at the provider's 6 months; both leave the owner a listed item, never a silent loss |
| A renewal or retry debit | `billing`, `billing.renewals` | One step creates the attempt's provider order and records it. A later step raises the debit only on the recorded order. A retried debit goes to the same order, so a second payment there is a duplicate on a paid order, which Razorpay auto-refunds "Immediately" (ADR 0001 E18). An order whose creation response was lost has no payment and moves no money |
| Checkout (`billing.pay`) | `billing`, in the request | Creates and records a provider order before the user pays; no money moves until the user pays that recorded order |
| Capture | none | `billing` never calls capture: auto-capture is the default (capture-settings.md, [deletion-payments.md](deletion-payments.md#payments-after-a-restore)) |
| Reads: the refund step, the restore's reads, `recheck` | `billing` | Read-only, so any repeat is safe; each applies its result only forward |
| A message, a file, an AI call | `messaging`, `blob-store`, `ai-text` | Not money: a message is keyed (ADR 0008), a file `put` never overwrites (`created \| exists`), an AI call's cost is recorded by `metering`. A lost record repeats at most a send or a cost, accepted where each is mapped |

## Alternatives rejected

- **Call the provider inside the deciding `db.tx`.** A crash after the call and before the commit refunds a
  payment that a redelivery then delivers: the finding's first failure. Map rule 9 forbids it.
- **Call right after the commit, in the same handler, with no queue.** A crash between the commit and the call
  leaves `refund-owed` with nothing to issue it: the finding's second failure.
- **A fixed retry window**, such as m6.f1's 6 hours for 7 days. It stops before payments come in, against ADR 0001
  Decision 4.
- **The `receipt` alone, without the idempotency header.** It guards against duplicates too, but its errors differ
  from the header's, and the header is the page's recommended retry path. Both are sent.
