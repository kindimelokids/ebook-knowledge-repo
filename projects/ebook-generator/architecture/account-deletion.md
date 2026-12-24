# Account deletion — how the modules erase a user

> F1's deletion across the modules of [module-map.md](module-map.md): the order of steps, what makes each step
> safe to repeat, what happens to every owned table, prefix and queue, and how a database restore is undone.
> Split out of the module map by `p4-01-module-map.m3-deletion-hardening`, 2026-12-24, to keep both ≤300 lines.
> Choices not traced to the spec, an owner decision or an ADR are the author's and say so.

## INDEX
1. [What every owned item becomes](#what-every-owned-item-becomes) — when a module gains a table, prefix or queue (map rule 8)
2. [The steps](#the-steps) — when building `account-closure`, or a module's `eraseUser`
3. [What keeps the steps safe](#what-keeps-the-steps-safe) — when reviewing a race, a retry or a crash
4. [After a database restore](#after-a-database-restore) — when writing the restore runbook

F1 deletes "the account, books, files and credits", keeping "only the payment records the law requires"
(SPEC F1, R14, R48); afterwards the admin finds "no user, book, file or credit balance of it" and nothing that
leads to its books (feature-01 AC23, AC28-AC30). ADRs 0006 and 0007 are `proposed`; their details are followed
as proposed.

## What every owned item becomes

Every item the map's §Modules lists as owned. Each module with a user's or a book's data has
`eraseUser(userId, bookIds)`, idempotent; `account-closure` (rank 10) calls them, so every call points down.

| Owned item | At deletion | Why |
|---|---|---|
| `accounts_users` (with the closing flag), `accounts_identities`, `accounts_sessions`, `accounts_verifications`, `accounts_links` | erased | AC23 (signed out everywhere), AC29 (no account found); `accounts_links` holds one-time link records (ADR 0007) |
| `accounts_rate_limits` | the per-number code counts (ADR 0007 L2) for the user's number erased; per-IP counts (L3) expire within their hour; the daily rupee budgets (L4, L5) are totals with no user in them | AC28 (no number kept), AC30 |
| `catalog_quotes` | the user's erased, found by `userId` | AC30 |
| `catalog_tiers`, `_prices`, `_packs`, `_plan`; `policy_refused_topics`, `policy_disclaimers`; `images_presets`; `validator_readability_limits`; prompt, template, theme, catalogue, token and both routing files | nothing to erase | admin or product data; no user or book in them |
| `metering_usage` | anonymised: user and book removed, cost and date kept | AC30; the owner's cost totals stay right (author's choice) |
| `notifications_notices`, `notifications_sent` | erased (neither holds an address) | AC28: no address or number kept |
| queue `messaging.send` | an entry holds a contact only until sent; then `jobs` deletes its payload and keeps only its key | AC26 (a refund notice still arrives), AC28 (nothing kept after) |
| `ledger_entries` | erased | AC19, AC23, AC26: credits given up and deleted; whether forfeiting is lawful: `UNVERIFIED`, for a lawyer (research Q41) |
| `billing_payments`, `billing_refunds` | **kept**, with the link to orders and books and the user's contact removed | the payment records the law requires (SPEC F1; AC19, AC28, AC30). Which records, and how long: `UNVERIFIED`, for a lawyer (feature-01 §Out of scope; SPEC §Left to Phase 4) |
| `billing_mandates` | cancelled (AC21); only the provider's mandate and payment ids kept, inside the kept payment record | AC22, AC22a: a debit taken or confirmed later is refunded at once |
| `billing_plans`, `billing_country` | erased | AC23 |
| `images_assets`, `images_guides`, storage `images/` | erased | AC23 (uploads and generated images are the book's files) |
| `validator_reports` | erased | AC30: no sensitive finding of the book left for the admin (R36) |
| `library_books`, `library_versions`, `library_files`, storage `library/` | erased | AC23; AC29: a download fails |
| `generation_jobs`, `generation_attempts` | erased | AC30: they hold topics and instructions |
| `orders_orders`, `orders_previews`, `edits_requests`, `fixes_requests` | erased | AC30: they hold topics, instructions and complaints |
| `admin_actions` | anonymised: user and book removed, the action and date kept | AC30 (author's choice: the owner keeps a record of grants and refunds) |
| `closure_requests` | erased in step 8, contact, language and final-notice facts with it | AC28, AC29: nothing but payment records remains |
| storage `closure/`, `closure/erasures/`, `library/erasures/` | records hold ids only and expire by themselves after 8 days | ADR 0006: a restore cannot bring an erased user or book back; lawful for 8 days: `UNVERIFIED`, its LQ2 |
| every other queue (`*.events`, `billing.renewals`, `generation.attempts`, `library.remake`, `closure.steps`) | entries carry ids, never content or addresses; a step for an erased id does nothing; `jobs` deletes each finished payload | AC24: running work has ended before erasure |

## The steps

**Confirmation.** `close(userId)` runs one `db.tx`, which every module called inside it joins (map: `db.tx`):
it reads `billing.finalNoticeFacts(userId)` (an announced renewal debit, a pending plan or per-book payment, the bank's refund
time) **as of the confirmation**, which is when f01 AC22 and AC22a judge them; inserts the `closure_requests` row
as `waiting` with those facts; and sets `accounts.setClosing(userId, true)`. From the commit on **the account is
read-only** (owner Q4, `ANSWERS-F01-F06.md`: "sign in, watch running work, download, cancel the deletion"; feature-01
states table "read-only", Q4 row "nothing new", AC24's assumption, AC25). Every write the user starts is refused
through `accounts.isClosing`, with the reason and a pointer to cancelling, unless it is on Q4's list:

| Module | Refused while waiting (each a new write) | Stays open (Q4's list) |
|---|---|---|
| `accounts` | `setAppLanguage` | signing in, with what it writes: sessions, codes, links, rate counts, a reset to get in |
| `orders` | `draft`, `preview`, `accept` (an order, a free preview, a per-book payment) | watching running orders |
| `billing` | a pack, the plan, a per-book payment, `setBillingCountry` | none of its writes is on the list |
| `edits` | `saveEdit` (a text edit), `swapImage` (a paid swap), `rewrite`, `check` | watching a running rewrite or check |
| `fixes` | `request` (a fix) | watching a running fix |
| `library` | `deleteBook` (the erasure deletes it anyway) | `download` of any version until step 6, a `library.remake` of a missing file included (f08 AC22); a remake does not hold erasure back (step 3) |
| `account-closure` | a second `close` | `cancel` (AC27) |

Not the user's writes, so not refused: running work ending by its own rules (AC24, AC26), and its notices; `notifications.markRead`, the
mark left by watching (author's reading); the admin's actions (Q4 governs the user). Then it
enqueues `closure.steps` keyed by the request; a sweep of that queue restarts any row whose steps are not done, so a
lost enqueue only delays.

Each later step is its own `jobs.step`, in this order, and first stops if the row is no longer its expected state:

1. `billing.closeAccount(userId)`: the plan and every mandate cancelled (AC21). Nothing is registered for later:
   a payment is decided **when it is confirmed** (below), so no rule outlives a cancel.
2. `orders.stopPreviews(userId)` (AC24): nothing is charged or returned for a preview.
3. Wait until `running(userId)` is false in `orders`, `edits` and `fixes`: an accepted order, fix, rewrite or check
   not yet ended (AC24; each bounded by N4: 24 hours, or 30 minutes for a rewrite or check), and a preview being
   stopped, until its `JobEnded`, at most one attempt step (author's choice); and `billing.unclaimed(userId)` empty: a
   payment confirmed before the close committed whose `PaymentConfirmed` `orders` has not yet handled (below), one
   handler run away. Nothing else holds erasure back: not a remake, not a pending payment. With none of these at
   confirmation, erasure follows at once (AC23).
4. Read the contact and language (`accounts.profile`) and the book ids (`library.books`); then one `db.tx` on its
   own row moves it from `waiting` to `erasing` (compare-and-set) and stores them. After this, `cancel` is refused.
5. `blob-store.put("closure", "erasures/<closureId>.json", ids, {expiresInDays: 8})`: user and book ids only. The
   key is fixed and never overwritten, so a retry gets `exists`, which counts as done (the bytes are the same).
6. `eraseUser` on `fixes`, `edits`, `orders`, `generation`, `library`, `validator`, `images`, `metering`, `ledger`,
   `billing`, `catalog`, `notifications`, `admin`, `accounts`. `library.eraseUser` first deletes the book rows in one
   `db.tx`, so a queued remake finds no book and ends and a new download fails (f08 AC24); it then waits until no
   remake step of those books is in flight (each checks the book before it renders and before it stores, so at
   most one render), and only then erases files. So a remake's render and its `metering` record land before
   `metering.eraseUser`, which runs later in this step. A remake still running here is dropped and its download
   lost (author's choice: the account is being erased).
7. `messaging.send(contact, lang, "accountDeleted", facts, {key: "final:<closureId>"})` (AC28, with AC22 and
   AC22a's text from the stored facts). `jobs` keeps at most one entry per key, so a retry after a crash does not
   send it twice.
8. Erase the row: the last copy of the contact.

**Cancel** (AC27) is one `db.tx`: a compare-and-set of the row from `waiting` to cancelled, and
`accounts.setClosing(userId, false)`. It and step 4 race on the same row, so exactly one wins; a lost cancel
changes nothing. The plan stays cancelled (AC27).

**A payment confirmed while closing, after erasure, or after a cancel.** `billing.handleProviderEvent` decides a
confirmed payment in the `db.tx` that records it, reading `accounts.isClosing(userId)`, which locks the user's row,
so a cancel commits wholly before or after. If the account is closing or erased, the payment is refunded in full at
once and no `PaymentConfirmed` is published: for a plan payment that is f01 AC22a and f09 AC29; for a per-book or
pack payment pending at confirmation it is the author's choice (the read-only account, Q4, can no longer take an
order, as AC24 reasons for a preview). Otherwise the usual rules apply: a plan payment for a cancelled plan is
refunded (f09 AC29: the plan stays cancelled after a cancel, AC27); a pack's credits or a plan's allowance are added
through `ledger` in that same `db.tx`; a per-book payment is recorded `unclaimed` and `PaymentConfirmed` published.

**The handoff to `orders`** (author's choice of three; option (a) of `…f1-payment-confirm-race`). The handler runs
one `db.tx` that reads `accounts.isClosing(userId)` under the same row lock and then moves the payment out of
`unclaimed`: if the account is not closing, `billing.claim(paymentId)` and, only if it returns true, accepts the
order (f09 AC21); if closing or erased, `billing.refundUnclaimed(paymentId)`. Both are compare-and-sets from
`unclaimed` under the payment's row lock, so **the first run that commits decides, once**: a close that commits
before it gets a refund, one that commits after it finds an accepted order that `orders.running` holds in step 3
(AC24). Events come at least once, so a redelivery (after a crash before the ack, and a close or cancel since)
finds the payment claimed or refunded and does nothing, whatever the flag now says: never delivered and refunded,
never claimed after a refund. No payment confirmed after the close commits is ever `unclaimed`, so step 3's wait is
fixed at the commit and ends once the handler has run: every confirmed payment ends delivered or refunded, never
neither (f09 AC5, AC21; f03). Beat:
(b) `billing` accepting the order itself, which needs an upward call (rank 4 to 7); (c) `close` refusing while a
payment is unclaimed, which turns a queue delay into a refused confirmation.

**Every refusal is in the write's own transaction.** Each `isClosing` check above, and each event handler that
writes for a user (`ledger` on `UserSignedUp` skips a closing or erased user), reads the flag in the `db.tx` that
makes the write, so no write can slip between a check and a close.

## What keeps the steps safe

| Hazard | What stops it |
|---|---|
| A step crashes and is retried | Every step is idempotent: `eraseUser` deletes what is there; step 5's `exists` counts as done; step 7's key stops a second send; step 8 deletes a row or finds none |
| An event is delivered twice (at least once, `jobs`) | Every handler that writes for a user acts only on a state transition, under the row it moves: `billing` records a provider event once, by its payment id; `orders` on `PaymentConfirmed` moves the payment out of `unclaimed` (above), on `PaymentFailed` ends a pending draft once; `orders`, `edits` and `fixes` on `generation.*` move their request to late or ended once, and refund or notify only on that move; `ledger` grants sign-up credits once per user. A notice carries a key from its event, so `messaging` sends it once |
| A refund notice from the last failing work (AC26) is lost | The work hands it to `messaging` with its contact before it counts as ended, so it is queued before step 4 |
| A write lands after `eraseUser` (a preview's image, a file remake) | Step 3 waits for a stopped preview; `JobEnded` follows only after the attempt's last call has returned. `library.eraseUser` drops remakes and waits out the one render in flight (step 6). Backstop: a module that writes a blob then inserts its row checks in that `db.tx` that the book still exists, and removes the blob if not |
| A user acts during confirmation | The flag is set in the same commit as the row, so there is no gap between "confirmed" and "refused" |
| The final message names facts that changed later | They were stored at confirmation (above); `billing.eraseUser` does not touch them |

## After a database restore

A restore replaces the whole database (ADR 0006), so it can bring back rows erased after the backup. Before the app
serves a request, the runbook calls `account-closure.replayErasures()` and `library.replayErasures()`. Each lists
its prefix (`blob-store.list("closure", "erasures/")`, `blob-store.list("library", "erasures/")`), and for every
record still stored repeats the idempotent erasures: `eraseUser` on every module for a closure record,
`deleteBook` for a book record. A restored `closure_requests` row whose record exists is erased with its contact,
**without** sending: the final message was sent before the restore, unless the restore landed between steps 5
and 7, when it is lost (accepted, author's choice; the alternative, sending again, could send a second message). A
restored row with no record never reached step 5, so the sweep resumes it as it stood. Blobs written after the
backup and no longer referenced are swept by the same runbook (ADR 0006).
