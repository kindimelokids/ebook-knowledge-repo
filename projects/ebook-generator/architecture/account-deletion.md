# Account deletion — how the modules erase a user

> F1's deletion across the modules of [module-map.md](module-map.md): the order of steps, what makes each step
> safe to repeat, what happens to every owned table, prefix and queue, and how a database restore is undone.
> Split out of the module map by `p4-01-module-map.m3-deletion-hardening`, 2026-12-24, to keep both ≤300 lines;
> brought in line with ADRs 0006-0008 by `p4-01-module-map.m4-gathered`, 2026-12-24.
> Choices not traced to the spec, an owner decision or an ADR are the author's and say so.

## INDEX
1. [What every owned item becomes](#what-every-owned-item-becomes) — when a module gains a table, prefix or queue (map rule 8)
2. [The steps](#the-steps) — when building `account-closure`, or a module's `eraseUser`
3. [Erasure records](#erasure-records) — when writing `close`, `cancel` or step 5 (ADR 0006)
4. [Payments while closing](#payments-while-closing) — when building `billing`'s provider events or `orders`' handler
5. [What keeps the steps safe](#what-keeps-the-steps-safe) — when reviewing a race, a retry or a crash
6. [After a database restore](#after-a-database-restore) — when writing the restore runbook
7. [Open questions](#open-questions) — two for the owner at the Phase 4 gate, one of them a spec gap

F1 deletes "the account, books, files and credits", keeping "only the payment records the law requires"
(SPEC F1, R14, R48); afterwards the admin finds "no user, book, file or credit balance of it" and nothing that
leads to its books (feature-01 AC23, AC28-AC30). ADRs 0006, 0007 and 0008 are `proposed`; their details are
followed as proposed.

## What every owned item becomes

Every item the map's §Modules lists as owned. Each module with a user's or a book's data has
`eraseUser(userId, bookIds)`, idempotent; `account-closure` (rank 10) calls them, so every call points down.

| Owned item | At deletion | Why |
|---|---|---|
| `accounts_users` (with the paid mark and the closing state), `accounts_identities`, `accounts_sessions`, `accounts_verifications`, `accounts_links` | erased | AC23 (signed out everywhere), AC29 (no account found); `accounts_links` holds one-time link records (ADR 0007) |
| `accounts_rate_limits` | every row keyed by the user's number or address erased: L2 (per number and requester), L3's record of a new number counted against a requester, L5 (per number across requesters, known or new); kept only counts with no number or address in them (L3's per-requester totals), which lapse within their hour | AC28 (no number kept), AC30; ADR 0007 L2, L3, L5 |
| `messaging_pools` | nothing to erase: rupee spend and counts per day, pool, share, part and country (L4, L6, L7), no user or contact | ADR 0008 Decision 7; AC28, AC30 |
| `catalog_quotes` | the user's erased, found by `userId` | AC30 |
| `catalog_tiers`, `_prices`, `_packs`, `_plan`; `policy_refused_topics`, `policy_disclaimers`; `images_presets`; `validator_readability_limits`; prompt, template, theme, catalogue, token and both routing files | nothing to erase | admin or product data; no user or book in them |
| `metering_usage` | anonymised: user and book removed, cost and date kept | AC30; the owner's cost totals stay right (author's choice) |
| `notifications_notices`, `notifications_sent` | erased (neither holds an address) | AC28: no address or number kept |
| queues `messaging.send`, `messaging.signin` | an entry holds a contact until sent or dropped (a queued notice at most 3 days, ADR 0007), a sign-in entry until its code or link expires (10 minutes or 1 hour); then `jobs` deletes its payload and keeps only its key | AC26 (a refund notice still arrives), AC28 (nothing kept after); ADR 0008 Decision 4 |
| `ledger_entries` | erased | AC19, AC23, AC26: credits given up and deleted; whether forfeiting is lawful: `UNVERIFIED`, for a lawyer (research Q41) |
| `billing_payments`, `billing_refunds` | **kept**, with the link to orders and books and the user's contact removed | the payment records the law requires (SPEC F1; AC19, AC28, AC30). Which records, and how long: `UNVERIFIED`, for a lawyer (feature-01 §Out of scope; SPEC §Left to Phase 4) |
| `billing_mandates` | cancelled at confirmation, in `close`'s `db.tx` (AC21), at the provider through `billing.mandates`; only the provider's mandate and payment ids kept, inside the kept payment record | AC22, AC22a: a debit taken or confirmed later is refunded at once |
| `billing_plans`, `billing_country` | erased | AC23 |
| `images_assets`, `images_guides`, storage `images/` | erased | AC23 (uploads and generated images are the book's files) |
| `validator_reports` | erased | AC30: no sensitive finding of the book left for the admin (R36) |
| `library_books`, `library_versions`, `library_files`, storage `library/` | erased | AC23; AC29: a download fails |
| `generation_jobs`, `generation_attempts` | erased | AC30: they hold topics and instructions |
| `orders_orders`, `orders_previews`, `edits_requests`, `fixes_requests` | erased | AC30: they hold topics, instructions and complaints |
| `admin_actions` | anonymised: user and book removed, the action and date kept | AC30 (author's choice: the owner keeps a record of grants and refunds) |
| `closure_requests` | every row of the user erased in step 8, once none owes a record: the closing one with its contact, language, pool and final-notice facts, and any earlier cancelled one | AC28, AC29: nothing but payment records remains |
| storage `closure/`, `closure/erasures/`, `library/erasures/` | write-once records of ids, a state and a time; each expires by itself 8 days after it is written | ADR 0006: a restore cannot bring an erased user or book back; lawful for 8 days: `UNVERIFIED`, its LQ2 |
| every other queue (`*.events`, `messaging.events` among them, `billing.renewals`, `billing.mandates`, `generation.attempts`, `library.remake`, `closure.steps`) | entries carry ids or keys, never content or addresses; a step for an erased id does nothing; `jobs` deletes each finished payload | AC24: running work has ended before erasure |

## The steps

**Confirmation.** `close(userId)` runs one `db.tx`, which every module called inside it joins (map rule 9). It calls
`accounts.isClosing(userId)`, which locks the user's row, and is refused if a deletion already waits or erases: two
closes at once serialise there, so a user never has two live rows (a unique index on `closure_requests` over
`userId` for `waiting` and `erasing` rows backs it). Otherwise it takes a new closure id and `stateAt` and, in the
same `db.tx`, runs **`confirmClosure(userId, closureId, stateAt)`**, internal to `account-closure`: the one place the
confirmation's effects live, shared with the [restore replay](#after-a-database-restore) so the two cannot drift.
Each effect is idempotent, so a second run changes nothing a first one made:

- **C1** `accounts.isClosing(userId)`: the user's row locked (again, for a replay).
- **C2** Under that lock, `billing.finalNoticeFacts(userId)` (an announced renewal debit, a pending plan, pack or
  per-book payment, an unclaimed one, the bank's refund time) **as of the confirmation**, which is when f01 AC22 and
  AC22a judge them; a claim or refund of an unclaimed payment takes the same lock
  ([below](#payments-while-closing)), so the facts never show a state it has left. A row that already holds facts
  keeps them.
- **C3** `billing.closeAccount(userId)`: the plan and every mandate cancelled in `billing`'s tables in this commit
  (AC21; one already cancelled stays so), and each mandate's cancellation at the provider enqueued on
  `billing.mandates`, keyed by mandate, which runs whatever the closure does next, so **a cancel that wins before
  step 1 cannot leave either live** (AC21, AC27).
- **C4** The row written as `waiting` with the facts, `stateAt` and `recordDue` (inserted, or reset if it exists).
- **C5** `accounts.setClosing(userId, waiting)`.
- **C6** `closure.steps` enqueued, keyed by the closure; a sweep of that queue restarts any row whose steps lag its
  state, so a lost enqueue, or a key already used, only delays.

After the commit, `close` puts the `confirmed` record and clears `recordDue` (C7; `exists` counts as written); the
[record sweep](#erasure-records) does it if `close` does not get to it.

**Told in advance.** `preview(userId)` reads the same facts, and the deletion screen says, as the final message will
(AC19, AC22, AC22a): an announced debit, if taken anyway, is refunded in full; a pending plan payment, if confirmed,
is refunded in full; a pending per-book payment, if confirmed, is refunded in full and no order is made; each with
how long the bank may take to show it. The per-book line carries SIGN-OFF X10's pattern to per-book payments
(author's choice: AC19 names plan payments only). A pending pack payment's line follows [OQ-D1](#open-questions).

From the commit on **the account is read-only** (owner Q4, `ANSWERS-F01-F06.md`: "sign in, watch running work,
download, cancel the deletion"; feature-01 states table "read-only", Q4 row "nothing new", AC24's assumption, AC25).
Every write the user starts is refused through `accounts.isClosing`, with the reason and a pointer to cancelling,
unless it is on Q4's list; AC25 names the paid ones:

| Module | Refused while waiting (each a new write) | Stays open (Q4's list) |
|---|---|---|
| `accounts` | `setAppLanguage` | signing in, with what it writes: sessions, codes, links, rate counts, a reset to get in |
| `orders` | `draft`, `preview`, `accept` (an order, a free preview, a per-book payment) | watching running orders |
| `billing` | `pay` (a pack, a per-book payment), `subscribe` (the plan), `setBillingCountry` | none of its writes is on the list |
| `edits` | `saveEdit` (a text edit), `swapImage` (a paid swap), `rewrite`, `check` | watching a running rewrite, check or swap |
| `fixes` | `request` (a fix) | watching a running fix |
| `library` | `deleteBook` (the erasure deletes it anyway) | `download` of any version until step 6, a `library.remake` of a missing file included (f08 AC22); a remake does not hold erasure back (step 3) |
| `account-closure` | a second `close` | `cancel` (AC27) |

Not the user's writes, so not refused while waiting: running work ending by its own rules (AC24, AC26), and its
notices; `notifications.markRead`, the mark left by watching (author's reading); the admin's actions (Q4 governs the
user) **until erasure begins**: from step 4 every admin action for the user is refused through `accounts.isErasing`.

Each later step is its own `jobs.step`, in this order, and first stops if the row is no longer its expected state:

1. Put the `confirmed` record if it is still owed, and clear `recordDue` ([Erasure records](#erasure-records)).
2. `orders.stopPreviews(userId)` (AC24): nothing is charged or returned for a preview.
3. Wait until `running(userId)` is false in `orders`, `edits` and `fixes`: an accepted order, fix, rewrite, check or
   paid image swap not yet ended (AC24; each bounded by N4: 24 hours, or 30 minutes for a rewrite or check; a swap
   by f07's rules, see [OQ-D2](#open-questions)), and a preview being stopped, until its `JobEnded`, at most one
   attempt step (author's choice); and `billing.unclaimed(userId)` empty: a payment confirmed before the close
   committed whose `PaymentConfirmed` `orders` has not yet handled, one handler run away. That wait ends when the
   handler's `db.tx` commits the payment's move out of `unclaimed`; the provider's refund call comes after it
   (`risk-001-provider-refund-outside-tx`), so a provider outage does not hold erasure back. Two outages do: the
   database's (no step runs) and the file store's, since step 5 holds every erase step until `done` is stored
   ([limitations](#after-a-database-restore)). Nothing else holds erasure back: not a remake, not a pending payment.
   With none of these at confirmation, erasure follows at once (AC23), the store answering.
4. One `db.tx`, **`beginErasure(closureId, stateAt, {bookIds?, recheck})`**: `accounts.setClosing(userId, erasing)`
   locks the user's row; with `recheck` (always, but in a replay) step 3's conditions are checked again under that
   lock, and if any holds, nothing is committed and step 3 runs again (an admin fix committed just before, say).
   Then it reads the contact and language (`accounts.profile`), the text pool (`accounts.poolOf`) and the book ids
   (`library.books`, with any `bookIds` passed), and moves the row from `waiting` to `erasing` (compare-and-set)
   with `stateAt` and `recordDue`, storing them: the `done` record is owed from this commit (ADR 0006). After it,
   `cancel` is refused, and so is every admin action and every notice for the user.
5. Put the `done` record with the book ids, and clear `recordDue`. No erase step starts until it is stored, so a
   restore can never bring back a `waiting` row, open to a cancel, for an account already partly erased.
6. `eraseUser` on `fixes`, `edits`, `orders`, `generation`, `library`, `validator`, `images`, `metering`, `ledger`,
   `billing`, `catalog`, `notifications`, `admin`, `accounts`. `library.eraseUser` first deletes the book rows in one
   `db.tx`, so a queued remake finds no book and ends and a new download fails (f08 AC24); it then waits until no
   remake step of those books is in flight (each checks the book before it renders and before it stores, so at
   most one render per remake step), and only then erases files. So a remake's render and its `metering` record
   land before `metering.eraseUser`, which runs later in this step. A remake still running here is dropped and its
   download lost (author's choice: the account is being erased). **No write lands after its module's `eraseUser`**:
   running work ended in step 3, admin actions are refused from step 4, and a remake ends inside `library.eraseUser`.
7. `messaging.send(contact, lang, "accountDeleted", facts, {key: "final:<closureId>", pool})` (AC28, with AC22 and
   AC22a's text from the stored facts). `jobs` keeps at most one entry per key, so a retry after a crash does not
   send it twice. A text draws on its pool's notice share and may wait up to 3 days (ADR 0007). Skipped after a
   restore that found a `done` record ([below](#after-a-database-restore)).
8. Once no row of the user owes a record, erase **every** `closure_requests` row of the user: this one, the last
   copy of the contact, and any earlier cancelled one with its `stateAt` and facts (AC30).

**Cancel** (AC27) is one `db.tx`, **`cancelClosure(closureId, stateAt)`**: a compare-and-set of the row from `waiting`
to `cancelled` with `stateAt` and `recordDue`, `accounts.setClosing(userId, off)`, and `ledger.grantSignUp(userId)`, so a sign-up grant skipped while closing is
added now (f01 AC3; once per user, so one already made adds nothing). After the commit it puts the `cancelled`
record (or the sweep does). It and step 4 race on the same row, so exactly one wins; a lost cancel commits and owes
nothing. The plan
stays cancelled and `billing.mandates` runs on (AC27).

## Erasure records

ADR 0006's design, as it stands after `p4-16-adr-data-storage.m2-gathered`. `account-closure` keeps write-once records
in a per-user folder, `closure/erasures/<userId>/<closureId>.<state>.json`, one for each state a closure commits:

| Record | Owed by the commit of | Holds |
|---|---|---|
| `confirmed` | `close` (C4) | user and closure ids, the state, `stateAt` |
| `cancelled` | `cancel` (AC27) | the same |
| `done` | step 4, which moves the row to `erasing`: erasure cannot be undone after it | the same, and the book ids |

- **Owed in the database first** (ADR 0006's `recordDue` outbox, the author's choice there). The committing `db.tx`
  sets `recordDue` on the row. The writer puts the record right after the commit; a sweep every 10 minutes (the
  author's bound; `p4-06` picks the scheduler) puts it for every row with `recordDue` set, whatever its state, so
  `cancelled` and `erasing` rows and deleted books are included, retrying until the store accepts; only then is
  `recordDue` cleared. **Nothing that owes a record is removed**: step 8 waits, and a deleted book's row and blobs
  stay until its record is stored. A store outage delays records and the start of erasure
  (step 5 waits for `done`), never a cancel.
- **Write.** `blob-store.put("closure", key, record, {expiresInDays: 8})`, never edited: a key that exists returns
  `exists`, which counts as written (the bytes are the same). `stateAt` is the time the committing `db.tx` stamped on
  the row. Ids, a state and a time only, never a name, contact, topic or content. A record expires 8 days after it is
  written, so it outlives every backup older than its commit (7 days).
- **Order.** No erase step starts until `done` is stored (step 5). A failed or refused cancel commits nothing and
  owes nothing; cancel is refused once erasure begins (step 4).
- **Books.** `library.deleteBook`'s `db.tx` marks the whole book deleted and sets `recordDue` on its row; the record
  `library/erasures/<bookId>.json` is put after the commit, or by the same sweep, and only then are the book's rows
  and blobs removed.
- **Precedence on replay:** the latest committed state wins ([After a database restore](#after-a-database-restore)).

## Payments while closing

**A payment confirmed while closing, after erasure, or after a cancel.** `billing.handleProviderEvent` acts on a
provider event once, by its event id, and only if it moves its payment's state forward (so `payment.captured` after
`payment.authorized` still counts; a payment id alone would drop it). It decides a confirmed payment in the `db.tx`
that records it, reading `accounts.isClosing(userId)`, which locks the user's row, so a cancel commits wholly
before or after. If the account is closing or erased, the payment is refunded in full at once and no
`PaymentConfirmed` is published: for a plan payment that is f01 AC22a and f09 AC29; for a per-book payment pending
at confirmation it is the author's choice (the read-only account, Q4, can no longer take an order, as AC24 reasons
for a preview); for a pack payment it is **open** ([OQ-D1](#open-questions)), refunded until the owner answers.
Otherwise the usual rules apply: a plan payment for a cancelled plan is refunded (f09 AC29: the plan stays cancelled
after a cancel, AC27); a pack or plan month that already has a confirmed payment refunds the later one (f09 AC22); a
pack's credits or a plan's allowance are added through `ledger` in that same `db.tx`; a per-book payment is
recorded `unclaimed` and `PaymentConfirmed` published. A refund while closing is told to the user as F3 and F9 tell
it; **once erasure begins (step 4) no receipt or notice goes out**: `notifications.notify` reads `accounts.isErasing`
in its own `db.tx` and writes and sends nothing, so a provider event during step 6, between `notifications.eraseUser`
and `accounts.eraseUser`, leaves no notice row and sends no email (f01 AC22a, AC30); the refund lives only in the kept
payment record (f01 AC28), and the final message said it in advance.

**The handoff to `orders`** (author's choice of three; option (a) of `…f1-payment-confirm-race`). The handler runs
one `db.tx` that reads `accounts.isClosing(userId)` under the same row lock and then moves the payment out of
`unclaimed`: if the account is not closing and the order is not yet accepted, `billing.claim(paymentId)` and, only if
it returns true, accepts the order (f09 AC21) and, for a paid order, calls `accounts.markPaid`; if closing or erased,
or the order is already accepted by another payment (f09 Q12, AC22: the later one refunded in full, the user told),
`billing.refundUnclaimed(paymentId)`. Both are compare-and-sets from `unclaimed` under the payment's row lock, so
**the first run that commits decides, once**: a close that commits before it gets a refund, one that commits after
it finds an accepted order that `orders.running` holds in step 3 (AC24). Events come at least once, so a redelivery
(after a crash before the ack, and a close or cancel since) finds the payment claimed or refunded and does nothing,
whatever the flag now says: never delivered and refunded, never claimed after a refund. No payment confirmed after
the close commits is ever `unclaimed`, so step 3's wait is fixed at the commit and ends once the handler has run:
every confirmed payment ends delivered or refunded in the database, never neither (f09 AC5, AC21; f03); the provider
call after it is `risk-001`'s. Beat: (b) `billing` accepting the order itself, which needs an upward call (rank 4 to
7); (c) `close` refusing while a payment is unclaimed, which turns a queue delay into a refused confirmation.

**Every refusal is in the write's own transaction.** Each `isClosing` or `isErasing` check above, and each event
handler that writes for a user (`ledger` on `UserSignedUp` skips a closing or erased user), reads the flag in the
`db.tx` that makes the write, so no write can slip between a check and a close.

## What keeps the steps safe

| Hazard | What stops it |
|---|---|
| A step crashes and is retried | Every step is idempotent: `eraseUser` deletes what is there; steps 1 and 5 get `exists`, which counts as done; step 7's key stops a second send; step 8 deletes a row or finds none |
| An event is delivered twice (at least once, `jobs`) | Every handler that writes for a user acts only on a state transition, under the row it moves: `billing` records a provider event once, by its event id, and only on a forward move of its payment; `orders` on `PaymentConfirmed` moves the payment out of `unclaimed` (above), on `PaymentFailed` ends a pending draft once; `orders`, `edits` and `fixes` on `generation.*` move their request to late or ended once, and refund or notify only on that move; `ledger` grants sign-up credits once per user; `billing` on `Sent(key, at)` takes one debit per notice key. A notice carries a key from its event, so `messaging` sends it once |
| A refund notice from the last failing work (AC26) is lost | The work hands it to `messaging` with its contact before it counts as ended, so it is queued before step 4 |
| A cancel wins before step 1 | The plan and mandates were cancelled in `close`'s commit, the provider's side by `billing.mandates`, which no closure state stops (AC21, AC27) |
| Two closes at once | The first locks the user's row; the second sees a deletion waiting and is refused; the unique index backs it |
| An admin action races step 4 | Both take the user's row lock: one that commits first is seen by step 4's re-check (step 3 runs again); one after is refused |
| A write lands after `eraseUser` (a preview's image, a swap, a file remake, an admin grant) | Step 3 waits for a stopped preview and a running swap; `JobEnded` follows only after the attempt's last call has returned. `library.eraseUser` drops remakes and waits out the steps in flight, at most one render per remake step (step 6). Admin actions are refused from step 4. Backstop: a module that writes a blob then inserts its row checks, in that `db.tx`, a row **of its own** for the book (`library` its book row; `images` the book's style guide in `images_guides`, deleted by its `eraseUser` and `deleteForBook`), and removes the blob if the row is gone |
| A payment is refunded once erasure has begun (step 6 included) | No receipt or notice: `notifications.notify` reads `accounts.isErasing` in its own `db.tx` and writes and sends nothing; the kept payment record holds the refund |
| A user acts during confirmation | The flag is set in the same commit as the row, so there is no gap between "confirmed" and "refused" |
| The final message names facts that changed later | They were stored at confirmation (above); `billing.eraseUser` does not touch them |

## After a database restore

A restore replaces the whole database (ADR 0006), so it can bring back rows erased, or states changed, after the
backup. **Before it**, the runbook stops writes (the app shows a maintenance page and the job runner is paused) until
the reconcile ends, and, if the live database still answers, runs the record sweep until nothing is owed, waiting
out a store outage, so no commit lands between the drain and the restore. **After it**, still with writes stopped,
it calls `account-closure.replayErasures()` and `library.replayErasures()`, which run every step themselves, not as
jobs. `account-closure` lists `blob-store.list("closure", "erasures/")` and reconciles **one user's closures oldest
first**, by each closure's latest `stateAt`, so the newest sets the flag (ADR 0006). An older closure whose row comes
back live is set `cancelled`, the row only: a newer closure followed it, so it was cancelled (a `done` erases the
user, and a returning person gets a new id). For each closure **the latest committed state wins**: if its latest
record is later than the restored row's `stateAt`, or the row is missing, or the record is `done`, it re-runs, with the record's
closure id and `stateAt`, the functions that committed those states. **One closure's replay is one `db.tx`**: all its
functions commit together or none does, so a crash mid-replay leaves the row as restored, and the re-run, finding
the same record later than it, replays it whole again. No partial replay can leave a `waiting` row at a
`cancelled` record's `stateAt`, which would read as "not later" and resume:

- `confirmed`: `confirmClosure`, C1-C6 above: the row back to `waiting` or recreated, the facts read again from the
  restored `billing` if it is recreated, the plan and every mandate cancelled again with their provider cancels
  enqueued (AC21), the flag set, `closure.steps` enqueued; it erases once running work ends.
- `cancelled`: `confirmClosure`, then `cancelClosure`, in the one `db.tx`: the plan and mandates stay cancelled (AC27), the flag is off,
  the sign-up grant made, the account back in use (p4-16.m3 brings ADR 0006 to the same).
- `done`: `confirmClosure`, then `beginErasure(closureId, stateAt, {bookIds: the record's, recheck: false})`, row and
  flag set to `erasing` (the record proves step 3 passed), with `billing.holdUnclaimed(userId)`, all in the one `db.tx`: a
  payment the backup holds as `unclaimed` was in fact claimed or refunded before erasure, so it is set `held`, and a
  replayed `PaymentConfirmed` neither refunds a delivered book (f01 AC19) nor delivers one; the admin settles it
  against the provider. After that commit the replay puts any record a restored row owes and runs steps 6 and 8 itself; a crash there
  replays the `done` path again, every function idempotent on a partly erased user. **Step 7
  never runs**: a closure with a `done` record is finished by the replay whatever its restored row, one restored as
  `erasing` included, so nothing need be stored to skip it. Steps 1 and 5 wrote records, which a restore does not
  touch; a preview or running work the restored database brings back is rows, which step 6 erases.

Otherwise the restored row stands and resumes as it stood once the job runner starts. Restored queue entries run
only after the replay, and every step first checks its own row, so an entry for an erased id does nothing and writes
no `metering` row (AC30). A user the restored database does not hold has nothing to cancel or erase. `library` lists
`library/erasures/` and runs `deleteBook` again for each book record. The runbook then sweeps only blobs that no
restored row references, and **never an erasure record** (`closure/erasures/`, `library/erasures/`), per p4-16.m3.

**Accepted limitations** (author's choice).
- **No second final message.** It is lost when the restore lands after step 5 and before `messaging` has had the
  provider's delivery report (`Sent`), which for a queued phone text can be up to 3 days; sending again could send a
  second one.
- **Stale notice facts.** A recreated row's facts come from the restored `billing`, as of the backup, so a renewal
  notice or payment after the backup is missing from the final message (f01 AC28). Records hold ids only, so the
  facts cannot be re-derived.
- **A store outage delays erasure.** f01 AC23 and AC24 say "at once"; step 5 holds every erase step until `done` is
  stored, so erasure starts at most one sweep (10 minutes) after the store answers again, step 5's own retry often
  sooner. Erasing first would let a restore bring back a cancellable row over erased data (ADR 0006), so the wait stays.
- ADR 0006 keeps one window open: the live database lost while a record is owed.

## Open questions

- **OQ-D1 — for the owner, at the Phase 4 gate** (HANDOFF §Next action; `p4-01-module-map.m3-deletion-hardening`
  finding 8). A pack payment pending at confirmation and confirmed while the deletion waits or after it: refund it in
  full, or deliver its credits (given up at erasure unless the user cancels, AC19, AC27)? The spec does not say: f01
  AC22a covers plan payments only. Until the answer, the map refunds it (author's provisional choice); delivering
  changes only `billing.handleProviderEvent`, and the screen's wording in `languages`.
- **OQ-D2 — for the owner: a spec gap.** A paid image swap running at confirmation. feature-07 counts a swap as a
  paid AI action (:31) and sends "account deletion while a paid AI action runs" to feature-01 (:224), but f01 AC24
  names only an order, fix, rewrite or check, and AC19's screen lists only those. Until the answer, `edits.running`
  counts a running swap, so step 3 waits for it as for a rewrite (author's choice, so no write lands after erasure);
  what the deletion screen says of it and whether its returned credits are given up (AC26) are the owner's.
