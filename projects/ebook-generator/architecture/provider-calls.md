# Provider calls and their records

> How `billing` keeps a call to the payment provider and the database row that records it in step, so that a
> crash, a timeout, a refusal, a failed refund or a restore never leaves money moved and unrecorded, or recorded
> and never moved. Written for `risk-001-provider-refund-outside-tx`, 2026-12-25, which it closes; its round-1
> Highs fixed the same day. Choices not traced to the spec, an owner decision or an ADR are the author's and say
> so. Razorpay pages were read on 2026-12-25.

## INDEX
1. [The rule](#the-rule) — before adding any call to a provider that moves money or changes state there
2. [Refunds: the billing.refunds queue](#refunds-the-billingrefunds-queue) — when building `billing.refund` or anything that refunds
3. [Keys, attempts and job keys](#keys-attempts-and-job-keys) — when building the queue, the sweep or a restore
4. [What each provider answer does](#what-each-provider-answer-does) — retry, refusal, failure; [the stop and the failure bound](#the-stop-and-the-failure-bound)
5. [Every other provider call](#every-other-provider-call) — the class: mandates, debits, checkout, reads, non-money calls
6. [Alternatives rejected](#alternatives-rejected) — for the reviewer

## The rule

A call that moves money or changes state at the provider is **never made inside a `db.tx`** (map rule 9), and
**never decided by its own response**. The `db.tx` that decides it writes an intent row whose state says what is
still to do, and enqueues an entry. The enqueue takes effect only if the commit lands (`jobs`, a requirement on
`p4-06`). The intent row, not the queue, is the record of what is owed: a sweep re-enqueues any row whose state still
needs the provider. After the commit, the entry runs these steps in order:
1. Reads the provider first.
2. Makes the call only if that read shows it not yet done, and sends a provider key, so a repeat cannot act twice.
3. Records the result in its own short `db.tx`, by compare-and-set from the row's state.

**A lost decision loses its call** (none was made). A call made whose record was lost is found by the next read.

## Refunds: the billing.refunds queue

**Deciding.** `billing.refund(paymentId)` runs inside its caller's `db.tx`. It moves the payment to `refund-owed` by
compare-and-set (from `captured`, `unclaimed` or `delivered`), inserts a `billing_refunds` row in state `owed` with
the amount and attempt 1, and enqueues `billing.refunds`. No provider call is made. Every refund path decides this way:
- `refundUnclaimed` and `handleProviderEvent` (closing or erased, a cancelled plan, a duplicate on another provider
  order, a payment whose mandate f09 AC28 cancelled);
- `orders`' deadline refund (f03), and `fixes`' refund (f10);
- the admin's refund;
- `restoreOutcomes` (`refund-owed`, [deletion-payments.md](deletion-payments.md#payments-after-a-restore)).

**The row's states**: `owed` (to send) → `pending` (the provider accepted it, its refund id recorded) → `processed`.
Two states wait: `refused` (low balance, until payments come in) and `stopped` (a failure that will not clear:
the provider's 6-month limit, or [the failure bound](#the-stop-and-the-failure-bound); handed to the owner). The **payment** follows its row: `refund-owed` while `owed` or `refused`, **`refund-pending`**
while `pending`, and **`refunded` only when the provider shows the refund `processed`**: "Final success state. The
money has left Razorpay" (https://razorpay.com/docs/payments/payment-gateway/s2s-integration/refunds/how-to-integrate.md).

**Issuing**, after the commit; this is [the refund step](deletion-payments.md#payments-after-a-restore):
1. It reads the payment and its refunds (`GET /v1/payments/:id`, `GET /v1/payments/:id/refunds`; each refund has
   `id`, `receipt` and `status`: `pending`, `processed` or `failed`;
   https://razorpay.com/docs/api/refunds/fetch-multiple-refund-payment.md).
2. If a refund whose `receipt` is one of this payment's attempt keys is `pending` or `processed`, it records that
   refund, and the step stops. So does a full refund by any other refund, such as one the owner made in the
   provider's dashboard.
3. **The age check.** If the payment's `created_at` (step 1's read) is more than 6 calendar months ago, the row goes
   to `stopped` and nothing is sent ([the stop](#the-stop-and-the-failure-bound)). So does a row that has reached
   the failure bound.
4. Otherwise, on a payment the provider shows `captured`, it calls `POST /v1/payments/:id/refund`. The
   `X-Refund-Idempotency` header and `receipt` are both set to the current attempt's key, with the same body on every
   try (https://razorpay.com/docs/api/refunds/create-normal.md): "the idempotency key ensures the refund is created
   only once, never duplicated"; "the request body must be the same as the first request for idempotency to work";
   "`receipt` is treated as an idempotency key".
5. It records the answer by compare-and-set, as [below](#what-each-provider-answer-does).

**A refund that later fails** is moved back to `owed` with the next attempt number and its payment back to
`refund-owed`, unless [the stop](#the-stop-and-the-failure-bound) applies; the owner is alerted at the row's first
failure only. The trigger is the `refund.failed` event, "Triggered when we are not able
to process a refund" (https://razorpay.com/docs/webhooks/refunds.md), which `billing.handleProviderEvent` matches by
`receipt`, or a read. Razorpay on `failed`: "Retry or reconcile; it will not resolve itself" (how-to-integrate.md).
Every `pending` row is read daily until it settles, in case the event is lost (author's choice). Some accounts skip
`pending` and go straight to `processed` or `failed` (how-to-integrate.md); the states cover both.

**After the fix, the finding's two failures cannot happen.** A refund is made only once its decision has committed,
so a decision lost before its commit made no refund; a redelivery then decides afresh, and a claim after a cancel
delivers a book that was never refunded (f03 AC17: "delivered or refunded, never both"). A refund that fails, before
or after Razorpay accepted it, stays visible as `refund-owed` with a row that the sweep keeps issuing.

## Keys, attempts and job keys

- **The provider key** (header and `receipt`) is `rf-<paymentId>-<attempt>`. It is unique across every payment and,
  because payment ids come from the provider, across a restore. A row id is not used: a restore can bring back a
  sequence already used.
- **Before every attempt the step reads the receipts.** The attempt number becomes the larger of the row's and one
  more than the highest `rf-<paymentId>-n` the provider lists as `failed`. A restored row therefore never reuses a key
  that failed after the backup, and a key that succeeded after it is found by its receipt and recorded.
- **A new attempt, with a new key, follows any refusal or failure.** Resending a failed attempt's key would replay
  its first answer, and its receipt is refused ("Duplicate receipt found for this refund request", create-normal.md).
  Only a timeout, a 5xx or "Another request with the same idempotency key is still in progress" resends the same key,
  after the read.
- **Job keys name the trigger, never the refund alone**, so `jobs`' one-entry-per-key rule never swallows one:
  - `<provider key>:decided` (the deciding `db.tx`);
  - `<provider key>:cap:<capture event id>` (a payment-in nudge);
  - `<provider key>:day:<date>` (the daily retry);
  - `<provider key>:sweep:<10-minute slot>` (the sweep).

  They are built from the provider key, not a row id, so a restore cannot bring back one already used. If it does
  (a runner kept outside the restored database), the next slot's sweep still enqueues it.

  Two entries for one row at once are safe: each takes the row's lock, and the provider key makes a repeat a replay.
- **`UNVERIFIED`, each with its fallback:**
  - **Header scope** (per payment or per account): the key holds the payment id, so either is safe.
  - **How long a key is remembered:** not stated; the receipt read before every try finds an earlier refund whatever
    the window.
  - **Whether a key can be reused after a 400:** it never is; a refusal moves to a new attempt. After a restore a
    refused attempt's number can come back, since a 400 leaves no refund to read. Its key then either replays the 400,
    and the next attempt follows, or tries afresh; both are safe.

## What each provider answer does

Set against ADR 0001 Decision 4: a refund refused for a low balance "is issued again once payments come in (E18),
and the admin is alerted at once". Razorpay: if the balance is lower than the refund, "initiate the refund once you
receive further payments" (https://razorpay.com/docs/payments/refunds/faqs.md), and "the payments received from your
customers are added to your Available Balance" after fees and tax
(https://razorpay.com/docs/payments/dashboard/account-settings/balances.md).

| Provider answer | Row, then what issues it again |
|---|---|
| A refund, `pending` | `pending`, refund id recorded; payment `refund-pending`; settled by `refund.processed`, `refund.failed` or the daily read |
| A refund, `processed` | `processed`; payment `refunded` |
| A refund, `failed`, or later `refund.failed` | On a payment more than 6 months old, or at the failure bound: **the stop**. Otherwise `owed`, next attempt; payment `refund-owed`; owner alerted at the row's first failure only; the sweep issues it |
| No answer, a timeout, a 5xx, or "Another request with the same idempotency key is still in progress" | Stays `owed`, same key; `jobs`' retry, then the sweep every 10 minutes |
| "Your account does not have enough balance to carry out the refund operation." | `refused`, next attempt; owner alerted at the first refusal. **Issued again once payments come in**: each capture `billing.handleProviderEvent` records, any user's, enqueues the oldest `refused` rows, and a daily retry backs it up (author's choice: a balance can rise without a capture we see). Never abandoned for low balance |
| "The payment has been fully refunded already." | Read the refunds and record the one found, as in step 2 |
| "The payment status should be captured for action to be taken." | Read the payment and apply it as [a read](deletion-payments.md#payments-after-a-restore) does; nothing more is issued |
| "Refund is not supported by the bank because the payment is more than 6 months old" (https://razorpay.com/docs/payments/refunds/errors.md) | **The stop** (below) |
| **Any other 400**, such as "Refunds cannot be created on your account for {payment method} payments." or "Refund is currently not supported for this payment method." (create-normal.md, 400s, read 2026-12-27 by `risk-001…f1` round 1) | **The stop**, at once: only the low-balance 400 is one that payments can clear, so no other refusal is retried. An answer this table does not name is treated the same way |

### The stop and the failure bound

A refund failure that will not clear ends in **`stopped`**: the payment stays `refund-owed`, the owner is alerted
**once**, and the row is listed on the admin's payments screen as the owner's call. Nothing issues it again: the sweep
and the daily retry take only `owed` rows, and a capture nudges only `refused` ones. Four ways in:
- **The 6-month limit, however it arrives.** The 400 above; a `failed` refund, or `refund.failed`, on a payment more
  than 6 calendar months old, which create-normal.md lists under `failed`: "Normal refund is not possible for a
  payment which is more than 6 months old" (https://razorpay.com/docs/api/refunds/create-normal.md, read
  2026-12-25 by `risk-001` round 2); and the age check before any attempt (Issuing, step 3), which also catches a row
  that waited in `refused` past the limit. The age is counted from the payment's `created_at` in step 1's read
  (author's reading of "6 months old"; `UNVERIFIED` whether Razorpay counts from creation or capture. Fallback: a
  capture-dated count only makes the provider fail the refund, and the `failed` path above stops it).
- **The failure bound: 3 failed refunds on one row** (author's bound). Counted from the provider's own list: the
  refunds whose `receipt` is one of this payment's attempt keys, status `failed`, above the attempt at which the owner
  last issued it again. A restore cannot reset the count, since the provider keeps the list. Refusals (400s) and
  timeouts are not failed refunds and never count: the low-balance refusal waits in `refused`, a timeout resends
  the same key.
- **Any refusal other than low balance**: the stop at its first answer (the answer table's "Any other 400" row).
  A refusal for the account's set-up or the payment method is not cleared by payments coming in, so retrying it
  only delays the owner's call until a normal refund is no longer possible.
- **Why 3:** "it will not resolve itself" (how-to-integrate.md), so a second failure on a fresh key is already
  evidence; the third leaves room for one failure that a bank-side fix clears. Each try costs nothing at Razorpay for
  a normal refund (ADR 0001 E6).

**The owner's call.** From the admin's payments screen the owner either refunds outside this step (Instant Refund,
which costs a fee, ADR 0001 A6, or by hand), then marks it done, or issues it again: that moves the row to `owed`
with the next attempt and records that attempt as the new floor for the bound. Either is logged with the owner's id.

**Regression check** (AC3 of `risk-001…f1`; a paper walk, since no code exists): walk the finding's reproduction.
1. A refund is refused for low balance; the row waits in `refused` past the payment's 6-month mark.
2. A capture nudges it. **Expected:** Issuing step 3 sees `created_at` more than 6 months ago → `stopped`, one alert,
   no call. Before this fix there was no step 3: the call was sent and failed.
3. Variant: the refund was sent the day before the mark and fails after it. **Expected:** the `failed` row of the
   answer table sees the age → `stopped`. Before: `owed`, next attempt, alert, sweep; repeated every 10 minutes.
4. Variant: a young payment whose refunds fail for another reason. **Expected:** failures 1 and 2 → `owed` (one
   alert, at the first); failure 3 → `stopped` (one alert). Before: unbounded.
The check fails on the text at 8bbb7ae (no step 3, `failed` always → `owed`) and passes on this one.

**However long the outage.** The runner may end an entry after its own retry limit. The row stays `owed`, and the
sweep enqueues it again every 10 minutes. A row that has stayed `owed` for 24 hours alerts the owner once (author's
bound, ADR 0001 Decision 4's alert). A low-balance refund waits in `refused` for payments until the 6-month limit, then stops (Issuing, step 3). The 6-month
limit is the provider's; ADR 0001 E6's page no longer states it on 2026-12-25, but errors.md does.

## Every other provider call

| Call | Owner, queue | How it keeps the rule |
|---|---|---|
| Cancel a mandate at the provider | `billing`, `billing.mandates` | **The same shape** ([mandates](deletion-payments.md#mandates-at-the-provider)): cancelled in the deciding `db.tx`, one entry keyed by the mandate carrying the provider's ids, a re-read of the token before each retry; a cancel of a cancelled token changes nothing. Its record is the entry, so it needs `p4-06` AC7 (the last step always runs); a refund's record is its row, so it needs only that each enqueue has its own key. Stops: 14 days (author's) as `cancel-unconfirmed`, against a refund's provider-set 6 months; both leave the owner a listed item |
| A renewal or retry debit | `billing`, `billing.renewals` | One step creates the attempt's provider order and records it. A later step raises the debit only on the recorded order. A retried debit goes to the same order, so a second payment there is a duplicate on a paid order, which Razorpay auto-refunds "Immediately" (ADR 0001 E18). An order whose creation response was lost has no payment and moves no money |
| Checkout (`billing.pay`) | `billing`, in the request | Creates and records a provider order before the user pays; no money moves until the user pays that recorded order |
| Capture | none | `billing` never calls capture: auto-capture is the default (capture-settings.md, [deletion-payments.md](deletion-payments.md#payments-after-a-restore)) |
| Any other retried provider failure | the queue that owns it | **The class** (`risk-001…f1`): every call above that can fail without clearing has a stop. A refund: the age check, the failure bound, and the stop at once on every 400 but low balance (create-normal.md's 400s as `risk-001…f1` round 1 read them on 2026-12-27: low balance waits, fully refunded and not captured are read, the 6-month one and every other one stop; an answer not listed stops too). A mandate cancel: 14 days. A debit: f09's retry schedule, then the plan's own outcome. A timeout or 5xx retries without end on purpose, since it moves no money and clears when the provider recovers, and alerts once at 24 hours. Found no other unbounded path |
| Reads: the refund step, the restore's reads, `recheck` | `billing` | Read-only, so any repeat is safe; each applies its result only forward |
| A message, a file, an AI call | `messaging`, `blob-store`, `ai-text` | Not money: a message is keyed (ADR 0008), a file `put` never overwrites (`created \| exists`), an AI call's cost is recorded by `metering`. A lost record repeats at most a send or a cost, accepted where each is mapped |

## Alternatives rejected

- **Call the provider inside the deciding `db.tx`.** A crash after the call and before the commit refunds a
  payment that a redelivery then delivers: the finding's first failure. Map rule 9 forbids it.
- **Call right after the commit, in the same handler, with no queue.** A crash between the commit and the call
  leaves `refund-owed` with nothing to issue it: the finding's second failure.
- **One job key per refund.** `jobs` keeps one entry per key, ever, so a second enqueue would vanish (round 1, H1).
- **`refunded` on the provider's first answer.** A `pending` refund can still fail (round 1, H2).
- **A key from the refund row id, or a random one not recorded first.** A restore reuses row ids; an unrecorded
  random key cannot be found again (round 1, H3).
- **A fixed retry window**, such as m6.f1's 6 hours for 7 days. It stops before payments come in, against ADR 0001
  Decision 4.
- **Stop a failed refund only on the 6-month 400** (the text at 8bbb7ae). The provider documents the same limit as
  a `failed` refund, so the stop never fired on that path and the sweep resent it every 10 minutes (`risk-001`
  round 2, High 1).
- **A time bound on failures** (stop after N days of failing). It still sends a refund every 10 minutes until then;
  a count of the provider's own failed refunds stops after 3 calls and survives a restore.
