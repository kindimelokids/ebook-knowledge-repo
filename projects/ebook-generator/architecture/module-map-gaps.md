# Module map gaps — what no card or ADR covers yet

> The `Gaps` section of [module-map.md](module-map.md), moved here by `p5-10-pre-build-coordinator-edits`, 2026-12-29, to
> keep the map under 300 lines. §ADR follow-ups is the map's list (its first item put in the past tense, with a dated
> note); §Phase 5 is what the nine plans left open.
> Read it before superseding an ADR the map extends, or before building one of the calls named below.

## INDEX
1. [Phase 5: open after the plans](#phase-5-open-after-the-plans) — before building `accounts.links`, the admin's actions, the refund notes, or a later slice's card
2. [ADR follow-ups from Phase 4](#adr-follow-ups-from-phase-4) — before the next ADR 0001, 0006 or 0008 card

## Phase 5: open after the plans

- **Refund notes at Razorpay.** The `PATCH /v1/payments/:id` notes write and the `notes` read that every refund step now
  depends on are this map's additions to ADR 0001's adapter as well, besides the reads below (known-issues-architecture
  §1 finding 5; f09 plan Risk 10): for the next 0001 card to carry.
- **`accounts.links` in ADR 0002.** ADR 0002's queue table has no `accounts.links` row; the map gives its settings as f01
  plan Risk 17 states them (A15): for the next 0002 card (f01 plan Risk 17).
- **`accounts.links`' `giveUp` alert.** Risk 17 says its `giveUp` is an owner alert naming the record id, but only
  `billing` has an owner-alert route (`messaging.send` to `OWNER_ALERT_EMAIL`, A14). `accounts` may call `messaging`
  (rank 2 → 1), so `p6-f01-04` can send it the same way; the map invents no setting for it: the card's implementer
  and reviewer settle it, or a later map edit moves the address to the owner's account (f09 plan Risk 8).
- **The deletion plan's reads.** `admin.act` holds the place for `accounts.isErasing` (f11 plan Risk 8); `billing.recheck`
  has no caller in the core (f11 plan Risk 11, `p6-f09-10` §Out of scope): both wait for account deletion's plan.
- **Notice kind names** for the order's delay, "could not be made" and refund notices are chosen by `p6-f02-14` and
  `p6-f02-15`; the plans fixed only their keys' owners ([surface](module-map-surface.md#notice-and-message-kinds)).

## ADR follow-ups from Phase 4

- No ADR was accepted on 2026-12-24. ADRs 0006-0008 were `proposed`; their details here (erasure records, cache
  max age, `handle`, `markPaid`, pools, `messaging.signin`, `Sent`/`Dropped`, DLT ids) follow them as proposed.
  (Since 2026-12-29 all eight ADRs are `accepted`, Phase 4 gate; the follow-ups below still stand.)
- How `messaging.handleReport` knows an MSG91 delivery report is genuine is `UNVERIFIED` in ADR 0008: open until it
  is settled there; the map invents no mechanism. A forged "delivered" could let a renewal debit go ahead.
- `messaging.send`'s `ref`, `dropQueued` and its index `messaging_queued` are this map's additions to ADR 0008's port
  (`p4-01…m6`, `…m7`): for the next 0008 card to carry.
- The `done` record's payment outcomes, and the `done` replay's `billing.restoreOutcomes` and `messaging.dropQueued`,
  are this map's additions to ADR 0006 (`p4-01…m6`): for the next 0006 card to carry.
- Reading a payment and its refunds at Razorpay (`GET /v1/payments/:id`, `…/refunds`; verified 2026-12-25,
  [deletion-payments.md](deletion-payments.md#payments-after-a-restore)) is this map's addition to ADR 0001's
  adapter, for the next 0001 card. A refused refund's retry, its queue `billing.refunds` and its stop are in [provider-calls.md](provider-calls.md)
  (`risk-001`, 2026-12-25). ADR 0001 Decision 4 still says "the map's `billing` has no refund queue" and that
  `risk-001` settles what issues a refused refund again: stale since `billing.refunds`, for the next 0001 card to
  supersede (`risk-001` round 1, finding 5).
- Three owner questions for the Phase 4 gate, two of them spec gaps, are in [account-deletion.md](account-deletion.md#open-questions).
- `p4-02`, `p4-11` and `p4-12` add files to `architecture/` but do not list `architecture/INDEX.md` in `modules`.
