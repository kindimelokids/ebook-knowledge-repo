# Provider calls and their records

> How `billing` keeps a call to the payment provider and the database row that records it in step, so that a
> crash, a timeout, a refusal, a failed refund or a restore never leaves money moved and unrecorded, or recorded
> and never moved. Written for `risk-001-provider-refund-outside-tx`, 2026-12-25, which it closes; its round-1
> Highs fixed the same day; every provider answer mapped by `risk-001…m1`, 2026-12-27. Choices not traced to the
> spec, an owner decision or an ADR are the author's and say so. Razorpay pages were read on 2026-12-25 and 2026-12-27.

## INDEX
1. [The rule](#the-rule) — before adding any call to a provider that moves money or changes state there
2. [Refunds: the billing.refunds queue](#refunds-the-billingrefunds-queue) — when building `billing.refund` or anything that refunds
3. [Keys, attempts and job keys](#keys-attempts-and-job-keys) — when building the queue, the sweep, the scheduler or a restore
4. [What each provider answer does](#what-each-provider-answer-does) — every answer, a default; [the stop and the failure bound](#the-stop-and-the-failure-bound)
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
the amount and attempt 1, and enqueues `billing.refunds`. No provider call is made. `refund` takes no amount, so every
refund `billing` decides is of the whole payment. Every refund path decides this way:
- `refundUnclaimed` and `handleProviderEvent` (closing or erased, a cancelled plan, a duplicate on another provider
  order, a payment whose mandate f09 AC28 cancelled);
- `orders`' deadline refund (f03), and `fixes`' refund (f10);
- the admin's refund;
- `restoreOutcomes` (`refund-owed` and `refund-pending`, [deletion-payments.md](deletion-payments.md#payments-after-a-restore)).

**The row's states**: `owed` (to send) → `pending` (the provider accepted it, its refund id recorded) → `processed`.
Three states wait: `refused` (a balance too low, until payments come in), `owner-fix` (a fault in the owner's account or
keys, retried until the owner fixes it, at most 7 days) and `stopped` (an answer that will not clear, or whose next
step is the owner's: [the stop](#the-stop-and-the-failure-bound)). `closed-by-owner` ends a row the owner refunded
outside Razorpay, a close first written on the payment at the provider, so no restore reopens it. The **payment** follows its row: `refund-owed` while `owed`, `refused`, `owner-fix` or `stopped`,
**`refund-pending`** while `pending`, `refunded-by-owner` once `closed-by-owner`, and **`refunded` only when the
provider shows the refund `processed`**: "Final success state. The
money has left Razorpay" (https://razorpay.com/docs/payments/payment-gateway/s2s-integration/refunds/how-to-integrate.md).

**Issuing**, after the commit; this is [the refund step](deletion-payments.md#payments-after-a-restore):
1. It reads the payment, its `notes` included, and its refunds (`GET /v1/payments/:id`,
   `GET /v1/payments/:id/refunds`; each refund has `id`, `receipt` and `status`: `pending`, `processed` or `failed`;
   https://razorpay.com/docs/api/refunds/fetch-multiple-refund-payment.md).
2. **A payment the owner closed is never refunded.** If the payment is `refunded-by-owner` in our database (a
   restore's replay can keep it while bringing its row back from before the close), or step 1's read shows the
   owner's close note (`rf_closed_by_owner`, [the owner's call](#the-stop-and-the-failure-bound)), the row goes to
   `closed-by-owner`, the payment to `refunded-by-owner`, and the step stops with nothing sent.
   If a refund whose `receipt` is one of this payment's attempt keys is `pending` or `processed`, it records that
   refund, and the step stops. So does a full refund by any other refund, such as one the owner made in the
   provider's dashboard. A **part** refund by any other (`refund_status` `partial`, no refund of ours) sends the
   row to `stopped` with nothing sent (author's choice: the owner has acted on this payment by hand, so the rest is
   the owner's call, and our whole-payment amount would be over what is left).
3. **The age check.** If the payment's **age mark** (its `created_at` in step 1's read, plus 6 calendar months and
   14 days; [why](#the-stop-and-the-failure-bound)) has passed, the row goes to `stopped` and nothing is sent. So does
   a row that has reached the failure bound.
4. Otherwise (not closed by the owner, step 2), on a payment the provider shows `captured`, it calls
   `POST /v1/payments/:id/refund`. The `X-Refund-Idempotency` header and `receipt` are both set to the current
   attempt's key, with the same body on every try (https://razorpay.com/docs/api/refunds/create-normal.md): "the
   idempotency key ensures the refund is created only once, never duplicated"; "the request body must be the same as the first request for idempotency to work";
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
or after Razorpay accepted it, stays visible as `refund-owed` with a row that `billing.refunds` issues again until it
is `processed`, or that [the stop](#the-stop-and-the-failure-bound) hands to the owner, alerted, never issued again.

## Keys, attempts and job keys

- **The provider key** (header and `receipt`) is `rf-<paymentId>-<attempt>`. It is unique across every payment and,
  because payment ids come from the provider, across a restore. A row id is not used: a restore can bring back a
  sequence already used.
- **Before every attempt the step reads the receipts.** The attempt number becomes the larger of the row's and one
  more than the highest `rf-<paymentId>-n` the provider lists as `failed`. A restored row therefore never reuses a key
  that failed after the backup, and a key that succeeded after it is found by its receipt and recorded.
- **A new attempt, with a new key, follows any refusal or failure.** Resending a failed attempt's key would replay
  its first answer, and its receipt is refused ("Duplicate receipt found for this refund request", create-normal.md).
  Only a timeout, a 5xx the answer table does not name, or "Another request with the same idempotency key is still
  in progress" resends the same key, after the read.
- **Job keys name the trigger, never the refund alone**, so `jobs`' one-entry-per-key rule never swallows one:
  - `<provider key>:decided` (the deciding `db.tx`);
  - `<provider key>:cap:<capture event id>` (a payment-in nudge);
  - `<provider key>:day:<date>` (the daily retry, and the daily read of a `pending` row);
  - `<provider key>:sweep:<10-minute slot>` (the sweep);
  - `<provider key>:restored:<done record id>` (the restore's step, [deletion-payments.md](deletion-payments.md#payments-after-a-restore)).

  They are built from the provider key, not a row id, so a restore cannot bring back one already used. If it does
  (a runner kept outside the restored database), the next slot's sweep still enqueues it.

  Two entries for one row at once are safe: each takes the row's lock, and the provider key makes a repeat a replay.
- **A requirement on `p4-06`** (its AC9): enqueues made inside a `db.tx` take effect only if it commits; each entry
  carries its own job key, as listed; the runner may end an entry after its own retry limit; and **the scheduler runs
  `billing`'s 10-minute sweep (`owed` and `owner-fix` rows) and its daily jobs (the retry of `refused` rows, the read of
  `pending` ones)**. If the chosen runner cannot, this design is revised on the next p4-01 card.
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
(https://razorpay.com/docs/payments/dashboard/account-settings/balances.md). Every answer quoted below is a 400 from
create-normal.md's error list (read 2026-12-27) unless another code or page is named.

| Provider answer | Row, then what issues it again |
|---|---|
| A refund, `pending` | `pending`, refund id recorded; payment `refund-pending`; settled by `refund.processed`, `refund.failed` or the daily read |
| A refund, `processed` | `processed`; payment `refunded` |
| A refund, `failed`, or later `refund.failed` | Past the age mark, or at the failure bound: **the stop**. Otherwise `owed`, next attempt; payment `refund-owed`; owner alerted at the row's first failure only; the sweep issues it |
| No answer, a timeout, a 5xx not named below, or (409) "Another request with the same idempotency key is still in progress" | Stays `owed`, same key; `jobs`' retry, then the sweep every 10 minutes |
| "Request failed because another payment operation is in progress." | Stays `owed`, next attempt; the sweep sends it again after the read, in 10 minutes. It clears with time; one that never clears meets the 24-hour `owed` alert |
| "Duplicate receipt found for this refund request." | Read the refunds: one of ours `pending` or `processed` is recorded (step 2); a `failed` one raises the attempt past it, and the row stays `owed` for the sweep. Never the stop |
| "The payment has been fully refunded already." or "Refund has already been processed." | Read the refunds and record the one found, as in step 2. Never the stop: a stopped row the provider has refunded invites the owner to pay it again by hand |
| "The payment status should be captured for action to be taken." | Read the payment and apply it as [a read](deletion-payments.md#payments-after-a-restore) does; nothing more is issued |
| "Your account does not have enough balance to carry out the refund operation." | `refused`, next attempt; owner alerted at the first refusal. **Issued again once payments come in**: each capture `billing.handleProviderEvent` records, any user's, enqueues the oldest `refused` rows, and a daily retry backs it up (author's choice: a balance can rise without a capture we see). Never abandoned for low balance |
| A USD (PayPal) payment refused for its PayPal balance | `refused`, as the row above. PayPal: "Ensure you have sufficient balance in your PayPal account before you initiate a refund" (https://razorpay.com/docs/payments/payment-methods/wallets/paypal.md, read 2026-12-27). The answer's text is `UNVERIFIED` (no page gives it): on a USD payment, the low-balance text or a 400 naming the balance matches. Fallback: any other text is the last row's, `owner-fix`, so the owner is alerted at once all the same. Whether USD payments in raise that balance is open (ADR 0001 F5, PQ2): the daily retry does not depend on it |
| "The refund on this payment is blocked due to ongoing dispute investigation." | **The stop**, at once: the dispute's outcome decides whether a refund is still owed, and a chargeback the user wins has returned the money already, so a refund sent after it could pay twice (author's reasoning; `UNVERIFIED` whether Razorpay would refuse that refund) |
| "The refund amount provided is greater than amount captured." (the nearest published answer to a refund over what is left after a dashboard part refund, which step 2 stops before any call) | **The stop**, at once: whether to refund the rest is the owner's call |
| "Refund is currently not supported for this payment method." | **The stop**, at once: create-normal.md's solution is to reconcile outside the API, not to retry |
| A fault in our own request: "{Payment_id} is not a valid id.", "The requested URL was not found on the server.", "The amount must be at least INR 1.00.", "The amount must be an integer.", "Amount cannot be blank.", "The selected speed is invalid.", "Partial refund is currently not supported for this payment method.", either idempotency-key format 400, (409) "Different request with the same idempotency key has already been processed.", (404) "no Route matched with those values" | **The stop**, at once, alerted as a defect: no retry clears it without a code change |
| A fault in the owner's account or keys: "Refunds cannot be created on your account.", "Refunds cannot be created on your account for {payment method} payments.", (4xx) "The API {key/secret} provided is invalid.", (500) "Merchant id not found in authentication"; the same answer to step 1's read | **`owner-fix`**, next attempt; owner alerted at once; listed on the admin's payments screen. The sweep sends it again every 10 minutes, so a fix (new keys, support enabling refunds) is taken up within 10 minutes. After 7 days `owner-fix`: **the stop** (author's bound) |
| **Any answer not named above** (another 4xx, or a text Razorpay adds) | **`owner-fix`**, as the row above: alerted at once, retried, stopped at 7 days. A refusal that clears is not stopped at once, and one that does not is not retried without end |

### The stop and the failure bound

A refund that will not clear, or whose next step is the owner's, ends in **`stopped`**: the payment stays
`refund-owed`, the owner is alerted **once**, and the row is listed on the admin's payments screen as the owner's
call. Nothing issues it again: the sweep takes `owed` and `owner-fix` rows, a capture and the daily retry `refused` ones,
the daily read `pending` ones, and none takes a `stopped` row; a row of a payment the owner closed, even one a restore
brings back in a state they take, is closed by Issuing step 2 before any call. Five ways in:
- **The 6-month limit, however it arrives.** The 400 "Refund is not supported by the bank because the payment is more
  than 6 months old" (https://razorpay.com/docs/payments/refunds/errors.md; create-normal.md has the limit only
  under `failed`: "Normal refund is not possible for a payment which is more than 6 months old",
  https://razorpay.com/docs/api/refunds/create-normal.md, read 2026-12-25 by `risk-001` round 2); a `failed` refund
  past the age mark; and the age check before any attempt (Issuing, step 3), which also ends a `refused` row that
  waited past it. `UNVERIFIED` whether Razorpay counts from creation or capture, so the age mark is set where neither
  reading stops a refund Razorpay would take: a payment is captured, if ever, within its 14-day open window
  ([deletion-payments.md](deletion-payments.md#payments-after-a-restore)), so the mark is never before a
  capture-dated limit (author's choice). If Razorpay counts from creation, a refund in the 14 days before the mark is
  refused with the 400 above (the stop at once) or fails, and the failure bound stops it within 3 calls.
- **The failure bound: 3 failed refunds on one row** (author's bound). Counted from the provider's own list: the
  refunds whose `receipt` is one of this payment's attempt keys, status `failed`, above the attempt at which the owner
  last issued it again. A restore cannot reset the count, since the provider keeps the list. Refusals (400s) and
  timeouts are not failed refunds and never count.
- **An answer the table stops at once**: a dispute, an amount over what is left, a payment method Razorpay will not
  refund through the API, or a fault in our own request. Retrying none of them can clear it.
- **7 days `owner-fix`**: a fault in the owner's account or keys, or an answer the table does not name, still there
  after 7 days of retries (author's bound; the owner was alerted on day one).
- **A part refund someone else made** (Issuing, step 2).

**Why 3:** "it will not resolve itself" (how-to-integrate.md), so a second failure on a fresh key is already
evidence; the third leaves room for one failure that a bank-side fix clears. Each try costs nothing at Razorpay for
a normal refund (ADR 0001 E6).

**The owner's call**, on a `stopped` or `owner-fix` row, from the admin's payments screen; each is logged with the owner's id:
- **Issue it again**: the row moves to `owed` with the next attempt, recorded as the bound's new floor. The step's
  read comes first, so a refund the owner made at Razorpay meanwhile (an Instant Refund, which costs a fee, ADR 0001
  A6, or a full dashboard refund) is recorded with its refund id (step 2), and the payment ends `refunded` once it is
  `processed`; no second refund is sent.
- **Close it as refunded outside Razorpay** (by bank transfer, say; the screen asks for the close before paying
  outside, as an `owner-fix` row is resent every 10 minutes until then). First the row goes to `stopped` in its own
  `db.tx`, so nothing issues it meanwhile. Then, outside any `db.tx`, `billing` writes the owner's close note on the
  payment at the provider and reads it back: `PATCH /v1/payments/:id`, "You can modify an existing payment to update
  the `Notes` field only" (https://razorpay.com/docs/api/payments/update.md, read 2026-12-28), key
  `rf_closed_by_owner`, the close time as value, sent with the payment's notes read just before (whether an update
  merges or replaces them is `UNVERIFIED`). Only then does the row go to `closed-by-owner` with the owner's id, the time and a
  note, and the payment to **`refunded-by-owner`**, a final state that holds no refund id; `refunded` keeps its rule
  of holding the provider's. If the provider refuses the note (keys at fault, an outage), nothing more commits: the
  row stays `stopped`, the screen says so, and the owner tries again.
- **A restore cannot undo a close** (`risk-001…m1` round 1, High 1). A close in ADR 0006's lost day can come back as
  the row it was (`owed`, `owner-fix`, `pending`), and a bank transfer leaves no refund at Razorpay to find. The
  provider keeps the note, so the row's next step closes it (Issuing, step 2) before any call, for any user; for an
  erased user the `done` record's `refunded-by-owner` also closes the rows in the replay
  ([deletion-payments.md](deletion-payments.md#payments-after-a-restore)). Left (accepted, author's): an owner who
  paid outside before a close the provider refused, never retried, then lost to a restore; that row is issued again
  once its fault clears.

**Regression check** (AC3 of `risk-001…f1`, steps 5-6 added by `risk-001…m1`; a paper walk, since no code exists).
1. A refund is refused for low balance; the row waits in `refused` past the payment's age mark.
2. A capture nudges it. **Expected:** Issuing step 3 sees the mark passed → `stopped`, one alert,
   no call. Before this fix there was no step 3: the call was sent and failed.
3. Variant: the refund was sent the day before the mark and fails after it. **Expected:** the `failed` row of the
   answer table sees the mark → `stopped`. Before: `owed`, next attempt, alert, sweep; repeated every 10 minutes.
4. Variant: a young payment whose refunds fail for another reason. **Expected:** failures 1 and 2 → `owed` (one
   alert, at the first); failure 3 → `stopped` (one alert). Before: unbounded.
5. `risk-001…f1` round-1 High 1: the call is refused "Refunds cannot be created on your account for {payment method}
   payments.", or "Refund is currently not supported for this payment method.". **Expected:** the first → `owner-fix`,
   owner alerted at once, resent every 10 minutes, `stopped` at day 7; the second → `stopped` at once. Before (7cf1dd5):
   both waited in `refused`, never counted, until the 6-month mark. A table that drops either row fails this step.
6. `risk-001…f1` round-2 Medium 1: "Request failed because another payment operation is in progress." and
   "Refund has already been processed.". **Expected:** the first stays `owed` and is resent; the second records the
   refund found. Before (d0d78a1): both `stopped` at once.
7. `risk-001…m1` round-1 High 1: 02:00 backup (payment P `refund-owed`, row `owner-fix`, "Refunds cannot be created
   on your account for upi payments."); 09:00 the owner pays by bank transfer and closes it; 11:00 the user's erasure
   stores P `refunded-by-owner` in the `done` record; 14:00 Razorpay enables UPI refunds; 20:00 restore from 02:00.
   **Expected:** the replay keeps P and sets its row `closed-by-owner`; a row still `owner-fix` is closed by Issuing
   step 2 (P `refunded-by-owner`, or the note). Not erased: P is back to `refund-owed`; step 2 reads the note and
   closes both. No call either way. Before (8db9209): the sweep read no refund and sent one: refunded twice.
Steps 1-4 fail on the text at 8bbb7ae (no step 3, `failed` always → `owed`), steps 5-7 on the texts named; all pass here.

**However long the outage.** The runner may end an entry after its own retry limit. The row stays `owed`, and the
sweep enqueues it again every 10 minutes. A row that has stayed `owed` for 24 hours alerts the owner once (author's
bound, ADR 0001 Decision 4's alert). A low-balance refund waits in `refused` for payments until the age mark, then
stops (Issuing, step 3). The 6-month limit is the provider's; ADR 0001 E6's page no longer states it on 2026-12-25,
but errors.md does.

## Every other provider call

| Call | Owner, queue | How it keeps the rule |
|---|---|---|
| Cancel a mandate at the provider | `billing`, `billing.mandates` | **The same shape** ([mandates](deletion-payments.md#mandates-at-the-provider)): cancelled in the deciding `db.tx`, one entry keyed by the mandate carrying the provider's ids, a re-read of the token before each retry; a cancel of a cancelled token changes nothing. Its record is the entry, so it needs `p4-06` AC7 (the last step always runs); a refund's record is its row, so it needs only that each enqueue has its own key. Stops: 14 days (author's) as `cancel-unconfirmed`, against a refund's [stops](#the-stop-and-the-failure-bound) (the age mark, 3 failed refunds, the answers that stop at once, 7 days `owner-fix`); both leave the owner a listed item |
| A renewal or retry debit | `billing`, `billing.renewals` | One step creates the attempt's provider order and records it. A later step raises the debit only on the recorded order. A retried debit goes to the same order, so a second payment there is a duplicate on a paid order, which Razorpay auto-refunds "Immediately" (ADR 0001 E18). An order whose creation response was lost has no payment and moves no money |
| Checkout (`billing.pay`) | `billing`, in the request | Creates and records a provider order before the user pays; no money moves until the user pays that recorded order |
| Capture | none | `billing` never calls capture: auto-capture is the default (capture-settings.md, [deletion-payments.md](deletion-payments.md#payments-after-a-restore)) |
| Any other retried provider failure | the queue that owns it | **The class** (`risk-001…f1`, `…m1`): every call above that can fail without clearing has a stop. A refund: the age mark, the failure bound, the stop at once on an answer only the owner can settle, and 7 days `owner-fix` on one the owner can fix. Every answer in create-normal.md's error list (read 2026-12-27) has its own row; one not named is `owner-fix`; the 6-month 400 is errors.md's. A mandate cancel: 14 days. A debit: f09's retry schedule, then the plan's own outcome. A timeout or an unnamed 5xx retries without end on purpose, since it moves no money and clears when the provider recovers, and alerts once at 24 hours; the 500 "Merchant id not found in authentication", which does not clear by itself, is `owner-fix`. Found no other unbounded path |
| The owner's close note | `billing`, in `resolveRefund` | Moves no money, but every refund step reads it ([the owner's call](#the-stop-and-the-failure-bound)): written outside any `db.tx`, after the row is `stopped`, and read back before the close commits; a repeat writes the same note; a refusal commits nothing more and the row stays `stopped`, listed |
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
- **Stop at once on every 400 but low balance** (`risk-001…f1` round 1). It stops answers that clear with time or
  an owner's fix, and "Refund has already been processed." can lead the owner to pay twice (`…f1` round 2, Medium 1).
- **Send every refusal to `refused` and wait for payments** (the text at 7cf1dd5). A refusal that payments cannot
  clear then waits up to 6 months, never counted (`…f1` round 1, High 1).
- **`refunded` with no refund id for a refund the owner made by hand.** A restore turns a `refunded` with no id back
  into `refund-owed` ([deletion-payments.md](deletion-payments.md#payments-after-a-restore)); a state of its own
  keeps the rule and records who settled it.
- **Trust the provider's refund state alone after a restore** (the text at 8db9209). A bank transfer leaves nothing
  at Razorpay, so a restored `owner-fix` row is sent again once its fault clears: a second refund (`…m1` round 1,
  High 1).
- **An ADR 0006 record per close** (`billing/closed/<paymentId>.json`, replayed by the runbook). It would hold, but
  it adds a `billing` → `blob-store` edge, a runbook step and a 10-minute owed window; the note rides on the read
  every refund step already makes.
- **Hold every restored refund row for the owner** after a restore. Safe, but every owed refund then waits on the
  owner after each restore, whether or not anything was closed.
