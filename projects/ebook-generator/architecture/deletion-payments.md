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
   - [A payment still open at the window's end](#a-payment-still-open-at-the-windows-end) — when building the admin's `recheck`
4. [Mandates at the provider](#mandates-at-the-provider) — when building `billing.mandates`
5. [Every refusal in its write's transaction](#every-refusal-in-its-writes-transaction) — when adding a refusal or a handler

## A payment confirmed while closing

`billing.handleProviderEvent` acts on a provider event once, by its event id (`x-razorpay-event-id`, ADR 0001 E33),
and only if it moves its payment's state forward ([the states](#payments-after-a-restore): so `payment.captured`
after `payment.authorized` still counts, and so does one after `failed`, Razorpay's late authorization; a payment id
alone would drop both). **A capture is always taken**, whatever the recorded state, except over one already past it
(`delivered`, `refund-owed`, `refund-pending`, `refunded`, `refunded-by-owner`), and then decided as below. It decides a confirmed payment in the `db.tx` that records it, reading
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
- **A late capture of a payment whose mandate f09 AC28 cancelled**: a payment that registers a mandate, which is
  a plan's first payment (AC10) or a paused plan's own payment (AC25); renewals and retries register none (AC28).
  When that payment failed, AC28 cancelled its mandate at once, and a plan may not run without a live one ("every
  plan has one", f09's term Mandate; AC25's new mandate was to replace the paused plan's earlier one). Until the owner
  answers ([OQ-D3](account-deletion.md#open-questions)) a late capture of either is refunded in full at once and the
  user told as for a duplicate; a first payment starts no plan, and a paused plan stays paused (author's choice).
  OQ-D3 offers the owner the two other outcomes: waiting for a new mandate (a plan state the spec does not define),
  and resuming a paused plan on its earlier mandate while that is still live, as the spec does when an AC24 retry
  succeeds. Not chosen meanwhile because AC25 meant the new mandate to replace it, and its own debits had failed.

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
so **the first run that commits decides, once**. A late capture after `failed` comes this way too: accepted if its
purchase has no confirmed payment and the account is open (f09 AC21), else refunded (AC22; closing or erased:
above); that AC20 told the user it "did not go through" is [OQ-D3](account-deletion.md#open-questions). Then: a close that commits before it gets a refund, one that commits
after it finds an accepted order that `orders.running` holds in step 3 (AC24). Events come at least once, so a
redelivery (after a crash before the ack, and a close or cancel since) finds the payment claimed or refunded and does
nothing, whatever the flag now says: never delivered and refunded, never claimed after a refund. No payment confirmed
after the close commits is ever `unclaimed`, so step 3's wait is fixed at the commit and ends once the handler has
run: every captured payment ends delivered or with its refund decided (`refund-owed`, then `refund-pending` and `refunded`, or
`refunded-by-owner`) in the
database, never neither (f09 AC5, AC21; f03); the
provider call after it is made by `billing.refunds` ([provider-calls.md](provider-calls.md)). Beat: (b) `billing` accepting the order itself, which needs an upward call
(rank 4 to 7); (c) `close` refusing while a payment is unclaimed, which turns a queue delay into a refused
confirmation.

## Payments after a restore

A restore can bring back a user's payment in a state the live database had left behind. **A restore writes only a
state the payment really reached, and refunds only a captured payment nobody was given anything for**
(Razorpay refunds only a payment in the `captured` state, https://razorpay.com/docs/api/refunds/create-normal.md).

**Every state `billing` holds**, on one path per payment, each later than the one before it: `created` (pending: no
result yet) → `failed` (failed, declined or timed out) → `authorized` → `captured` (per-book: `unclaimed`) →
`delivered` (claimed, or a pack's credits or a plan's allowance added) → `refund-owed` (a refund decided, not yet
accepted by the provider) → `refund-pending` (accepted, its refund id recorded, not yet `processed`) → `refunded`
(the provider shows the refund `processed`), or `refunded-by-owner` (the owner refunded it outside Razorpay and
closed it: [provider-calls.md](provider-calls.md#the-stop-and-the-failure-bound)). `auto-refunded` ends a path after
`authorized`: a payment Razorpay refunds itself, never captured: a same-order duplicate (ADR 0001 E18), or one
authorized but "not captured within your configured capture timeout (3 days by default)", or "authorised after your
capture timeout", refunded "Once the refund time window has passed"; "Only payments in the `authorized` state can be
auto-refunded", "An auto-refunded payment was never captured", and "Auto-refunds create a refund entity, just like the
refunds you initiate" (https://razorpay.com/docs/payments/refunds/auto-refunds.md, read 2026-12-25).
**`failed` is not final** while late authorization can follow. Razorpay, read 2026-12-25: a payment with no bank
response "even after 10 minutes" is "marked as `Failed` due to timeout"; "Razorpay polls the bank at various
intervals for 3 days, from the payment creation day", and on success "the payment is marked as `Authorized`"
(https://razorpay.com/docs/payments/payments/late-authorization.md); "All payments `authorized` within 3 days from the
time of creation are auto-captured", and "Payments in the `authorized` state are auto-refunded after the timeout",
whose default and maximum is 3 days (https://razorpay.com/docs/payments/payments/capture-settings.md). Both count
**from the payment's creation**, so a one-time payment is captured, failed for good, or left authorized for an
auto-refund within 3 days of being created; the auto-refund's own "refund time window" is not published. A recurring
debit (a renewal or retry) can take about 4 days from being raised, longer over a weekend or bank holiday (ADR 0001
F2). So a payment is **open** until **14 days after its creation** (author's bound: F2's 4 days, a long holiday, and
the unpublished refund window, with room to spare; a daily read costs nothing that matters) or until the provider has
decided it: `captured` (or any state after it) or `auto-refunded`.

**Reading a payment at the provider** (verified 2026-12-25, this map's addition to ADR 0001's adapter):
`GET /v1/payments/:id` returns `status` (`created`, `authorized`, `captured`, `refunded`, `failed`), `captured`
(true or false), `amount_refunded` and `refund_status` (`null`, `partial`, `full`), and no refund id
(https://razorpay.com/docs/api/payments/fetch-with-id.md); `GET /v1/payments/:id/refunds` lists its refunds, each with
`id`, `payment_id`, `amount` and `status` (`pending`, `processed`, `failed`)
(https://razorpay.com/docs/api/refunds/fetch-multiple-refund-payment.md). A read maps, and is applied as an event
would be, only forward: `created`, `failed`, `authorized`, `captured` to the same state; a refund listed (not
`failed`) on a payment with `captured` false to `auto-refunded`, with `captured` true to `refunded` with that refund's
`id` if it is `processed`, or `refund-pending` if it is `pending`; a payment with no such refund keeps its state.

- **What survives.** In step 4, `beginErasure` reads `billing.outcomes(userId)`: each of the user's payment ids with
  its state then, whatever it is. The `done` record stores them beside the book ids (ids and states only, ADR 0006).
- **The `done` replay**, in its one `db.tx`, calls `billing.restoreOutcomes(userId, outcomes)`. Each payment takes
  the **later** of its recorded and its restored state: both happened, on one path, so nothing that did not happen
  is written, and nothing moves back. One exception: **`refunded` is never written without a refund id**; the record
  holds states only, so a record's `refunded` over a restored row with no refund id is written `refund-owed`, and the
  refund step's provider read records `refunded` with the provider's id, never refunding twice. Beat: storing the
  refund id in the record (a further addition to ADR 0006, and the amount and time would still be missing). Then:

| State after the replay | Restore outcome |
|---|---|
| `created`, `failed`, `authorized` (pending at step 4, f01 AC22a, or timed out) | Kept. `billing` reads the payment at the provider once the replay is done, **whatever its age** (an event the restore lost may have moved it), and daily while **open**, so an event the restore lost, a late authorization included, still counts; one still `created` or `authorized` at the window's end goes to the owner ([below](#a-payment-still-open-at-the-windows-end)); whenever it is captured, the normal path refunds it at once (the user is erased: [above](#a-payment-confirmed-while-closing)). Never refunded while not captured |
| `auto-refunded` | Kept. `billing` never refunds it: the provider did |
| `captured` (`unclaimed`) | `refund-owed`: captured and undelivered, the only case a restore refunds (the record has none: step 3 let erasure start with none `unclaimed`, so this comes from a backup the record does not cover) |
| `delivered` | Kept (f01 AC19: no delivered book refunded) |
| `refund-owed` | Kept; the refund step below runs, on the payment's `billing_refunds` row (see the note below the table) |
| `refund-pending` | Kept; the refund step's read settles it at once and daily (`processed`; or `failed`, or no refund of ours listed, and issued again unless [the stop](provider-calls.md#the-stop-and-the-failure-bound) applies) |
| `refunded` | Kept if the restored row holds its refund id; else `refund-owed`, as above, until the provider's id is read |
| `refunded-by-owner` | Kept: the owner settled it. In the same `db.tx` each of its refund rows not `processed` or `closed-by-owner` goes to `closed-by-owner`, since the restored database can hold one from before the close (`risk-001…m1` round 1, High 1); nothing is issued |

- **Every `refund-owed` or `refund-pending` payment the replay leaves has a refund row.** The backup can predate
  the row (the refund decided after it), and the sweep and the daily read find a payment only through its row. So
  `restoreOutcomes`, in the replay's `db.tx`, inserts a `billing_refunds` row for any such payment that has none:
  `owed` for `refund-owed`, `pending` with no refund id for `refund-pending`, attempt 1 and the payment's whole
  amount (`refund` decides no other), and enqueues the refund step under `<provider key>:restored:<done record id>`
  ([provider-calls.md](provider-calls.md#keys-attempts-and-job-keys)). The step's receipt read raises the attempt
  past any failed refund and records a `pending` or `processed` one of ours; a `pending` row with nothing of ours
  listed has had its refund fail or never land, and goes back to `owed` as a failed refund does (author's choice).
  No row of a payment the owner closed is issued again: the replay closes those of a `refunded-by-owner` payment
  (the table above); a `closing` row (the close decided, its note still to write at the provider) is finished by the
  sweep, never refunded; and for a user not erased, whose close no record keeps, the refund step reads the owner's
  close note at the provider, closes the row before any call and alerts the owner
  ([provider-calls.md](provider-calls.md#the-stop-and-the-failure-bound)).
- **The refund step**, the one every refund in `billing` uses, reads the payment at the provider first (the two
  calls above): it issues a refund only on a payment the provider shows `captured` and not refunded, never on one
  the owner closed (`refunded-by-owner`, a `closing` row, or the owner's close note at the provider), and records
  `refunded` only with the provider's refund id, and only once the provider shows it `processed` (`refund-pending`
  until then; a refund that fails goes back to `refund-owed`, [provider-calls.md](provider-calls.md)). A payment the
  provider shows already refunded is recorded with that id, never refunded again. A refusal (ADR 0001 F5, low balance) leaves it `refund-owed` and alerts the
  owner at once (ADR 0001 Decision 4); it shows on the admin's payments screen, whose retry runs this step (a kept
  payment record belongs to no user, so this is not refused once `isErasing`). **It is issued again by
  `billing.refunds`** once payments come in, as ADR 0001 Decision 4's "issued again once payments come in" asks.
  Every other answer is mapped in [provider-calls.md](provider-calls.md#what-each-provider-answer-does): a refusal
  the owner can fix (the account or keys, or an answer not named) is retried for 7 days, alerted at once; it stops
  at the provider's 6-month limit, after 3 failed refunds, at once on a dispute, an amount over what is left, a
  method not refundable through the API or a fault in our request, or after a part refund made by hand
  ([the stop](provider-calls.md#the-stop-and-the-failure-bound)).
- **No path leaves a user paid and unrefunded, or refunded for nothing.** The refund call follows its commit
  and is retried with its key ([provider-calls.md](provider-calls.md)); what remains is ADR 0006's lost day: a payment the restored database lacks entirely is rebuilt
  from the provider (its A6).
- The `confirmed` and `cancelled` replays touch no payment: the account still lives, so the usual rules apply.

### A payment still open at the window's end

At the window's end `billing` reads the payment once more; a decided state closes it as any read does. For a
**one-time payment** a `failed` read is then final: Razorpay polls the bank only "for 3 days, from the payment
creation day" (late-authorization.md, read again 2026-12-25; the page covers individual payments and names no
recurring debit). A **payment that registers a mandate**, a plan's first payment (f09 AC10) or a paused plan's own
payment (AC25), is made by the user at checkout and counts here as one-time, but the page (read again 2026-12-25)
neither names nor excludes a mandate's registration, so its 3 days are `UNVERIFIED` (author's choice; beat: counting
it with recurring debits, as unsourced and further from how it is paid). For a **renewal or retry debit** that
finality is `UNVERIFIED`: when a failed card debit is known is ADR 0001's open RQ7 (f), and F2 takes it as no later
than the success path. It is treated as final at 14 days all the same (author's choice; revisit when RQ7 (f) is
answered by the first live renewals), and a later event still counts, since a capture is always taken over `failed`.
Beat: reading recurring debits with no end, a read that may never close, against a risk no source shows. One the
provider still shows `created` or `authorized` is listed on the admin's payments screen with its provider id, and
the owner alerted.
The owner's action there, **`billing.recheck(paymentId)`**, reads it at the provider (the two calls above) outside
any `db.tx`, then applies the result in one, only forward (a kept payment record belongs to no user, so it is not
refused once `isErasing`). It **closes only a payment that is decided or still `created`; an `authorized` one stays
listed**:
- **decided** (`failed`, `captured` or later, `auto-refunded`): recorded as any read is; a capture for an erased user
  is refunded by the normal path; the payment leaves the list.
- **still `created`**: the provider shows it never authorized or captured (`captured` false, `amount_refunded` 0).
  For a one-time payment that is 11 days past Razorpay's polling (for a mandate's registration `UNVERIFIED`, above);
  for a renewal or retry debit no source bounds it (`UNVERIFIED`, RQ7 (f)) and it is closed the same way. It is
  recorded `failed`, closed by the owner, with the date read, and leaves the list (author's choice). A later event
  still counts: a capture is always taken over `failed`. Beat: leaving it listed for ever, an alert with nothing to
  act on.
- **still `authorized`**: money is held at the provider, which auto-refunds an authorized payment not captured in
  time (quoted above), so it is not closed by hand: it stays listed, read daily with no end, until a read shows it
  decided. Beat: closing it `failed` by hand, a state that would hide money the user has not got back.

## Mandates at the provider

`billing.closeAccount` cancels the plan and every mandate in `billing`'s tables in `close`'s `db.tx` and enqueues one
`billing.mandates` entry per mandate, keyed by it (AC21). **Each entry carries what it needs**: the provider's customer
and token ids, no contact. So it runs whatever `billing.eraseUser` has removed meanwhile, in a `done` replay (whose
entries run once the runbook starts the job runner, after step 6) as in the normal steps (f01 AC21, f09 AC28).

**Done means final at the provider** (ADR 0001 E31, E33). A card token's delete is done when the provider confirms
it. A UPI token's cancel returns `cancellation_initiated`, which Razorpay says not to treat as a final state: the
entry stays, re-reading the token on `jobs`' retry, until it reads `cancelled` or a `token.cancelled` event names it;
only then is it done. A provider event for a token whose mandate row is gone acts on no user and changes nothing.

**A retry limit, and never a cancel lost unseen** (f09 AC28). An entry is retried on `jobs`' retry for at most 14 days
(author's bound: how long a UPI cancel stays `cancellation_initiated` is not published, `UNVERIFIED`). At the limit
it ends, and in that step `billing` writes the mandate's `billing_mandates` row as `cancel-unconfirmed` (again, if
`billing.eraseUser` removed it), holding only the provider's customer and token ids, no user, and alerts the owner. The
admin's payments screen lists it until a `token.cancelled` event names it or the owner's retry there, a new entry,
reads it final; only then is the row removed.

## Every refusal in its write's transaction

Each `isClosing` or `isErasing` check in [account-deletion.md](account-deletion.md#the-steps) and above, and each event
handler that writes for a user (`ledger` on `UserSignedUp` skips a closing or erased user), reads the flag in the
`db.tx` that makes the write, so no write can slip between a check and a close.
