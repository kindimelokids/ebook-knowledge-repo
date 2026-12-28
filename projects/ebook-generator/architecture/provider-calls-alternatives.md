# Provider calls — alternatives rejected

> The designs [provider-calls.md](provider-calls.md) considered and did not take, each with why it lost. Moved out of
> that file, wording unchanged, by `risk-001-provider-refund-outside-tx.m1-gathered.f1-close-note-intent`, 2026-12-29, to keep
> it within 300 lines; the last three entries are that card's. Read with the section each names.

## INDEX
1. [Alternatives rejected](#alternatives-rejected) — for the reviewer of a change to `billing`'s provider calls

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
- **Stop a failed refund only on the 6-month 400** (the text at 8bbb7ae). The provider documents the same limit as a
  `failed` refund, so the stop never fired on that path and the sweep resent it every 10 minutes (`risk-001` round 2,
  High 1).
- **A time bound on failures** (stop after N days of failing). It still sends a refund every 10 minutes until then;
  a count of the provider's own failed refunds stops after 3 calls and survives a restore.
- **Stop at once on every 400 but low balance** (`risk-001…f1` round 1). It stops answers that clear with time or
  an owner's fix, and "Refund has already been processed." can lead the owner to pay twice (`…f1` round 2, Medium 1).
- **Send every refusal to `refused` and wait for payments** (the text at 7cf1dd5). A refusal that payments cannot
  clear then waits up to 6 months, never counted (`…f1` round 1, High 1).
- **`refunded` with no refund id for a refund the owner made by hand.** A restore turns a `refunded` with no id back
  into `refund-owed` ([deletion-payments.md](deletion-payments.md#payments-after-a-restore)); a state of its own
  keeps the rule and records who settled it.
- **Trust the provider's refund state alone after a restore** (the text at 8db9209). A bank transfer leaves nothing at
  Razorpay, so a restored `owner-fix` row is sent again once its fault clears: a second refund (`…m1` round 1, High
  1).
- **An ADR 0006 record per close** (`billing/closed/<paymentId>.json`, replayed by the runbook). It would hold, but
  it adds a `billing` → `blob-store` edge, a runbook step and a 10-minute owed window; the note rides on the read
  every refund step already makes.
- **Hold every restored refund row for the owner** after a restore. Safe, but every owed refund then waits on the
  owner after each restore, whether or not anything was closed.
- **Keep `stopped` and treat a note as a half-done close** (step 2 holds the row, asks the owner). The note is all a
  restore leaves of a real close, so each would return as a question; an "issue it" answer must remove the note at
  Razorpay, a second write ahead of its commit. With `closing` first, no note exists without a committed close.
- **Remove the note when the close fails.** The removal fails the same way, a crash between leaves the note, and a
  refused PATCH cannot be told from one that landed unanswered.
- **The payment `refunded-by-owner` in the `closing` `db.tx`.** A `done` record would then close an erased user's rows
  with no note, but a final state is recorded before the close is at Razorpay, against "the payment follows its row".
