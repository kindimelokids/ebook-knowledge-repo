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
4. [Payments while closing](#payments-while-closing) — points to [deletion-payments.md](deletion-payments.md), for `billing`'s provider events or `orders`' handler
5. [What keeps the steps safe](#what-keeps-the-steps-safe) — when reviewing a race, a retry or a crash
6. [After a database restore](#after-a-database-restore) — when writing the restore runbook
7. [Open questions](#open-questions) — three for the owner at the Phase 4 gate, two of them spec gaps

F1 deletes "the account, books, files and credits", keeping "only the payment records the law requires"
(SPEC F1, R14, R48); afterwards the admin finds "no user, book, file or credit balance of it" and nothing that
leads to its books (feature-01 AC23, AC28-AC30). ADRs 0006, 0007 and 0008 are `proposed`; their details are
followed as proposed.

## What every owned item becomes

Every item the map's §Modules lists as owned. Each module with a user's or a book's data has
`eraseUser(userId, bookIds)`, idempotent; `account-closure` (rank 10) calls them, so every call points down.

| Owned item | At deletion | Why |
|---|---|---|
| `accounts_users` (with the paid mark, the closing state and the account language), `accounts_identities`, `accounts_sessions`, `accounts_verifications` | erased | AC23 (signed out everywhere), AC29 (no account found) |
| `accounts_links` | a record under 24 hours old holds the address, language and return path it was asked with and may hold no user id: `accounts.eraseUser` erases it **by the user's address** as well as by user id (else an erased user's address could stay up to 24 hours: known-issues-f01 §5 finding 6, §7 finding 2). A tombstone (older than 24 hours: token hash, kind, issue and used or voided time; no address, no user id) holds no personal data: nothing to erase, kept | AC28 (no address kept), AC29; f01 plan Risks 16-17; ADR 0007 Decision 4 |
| `accounts_rate_limits` | every row keyed by the user's number or address erased: L2 (per number and requester), L3's record of a new number counted against a requester, L5 (per number across requesters, known or new); kept only counts with no number or address in them (L3's per-requester totals), which lapse within their hour | AC28 (no number kept), AC30; ADR 0007 L2, L3, L5 |
| `messaging_pools` | nothing to erase: rupee spend and counts per day, pool, share, part and country (L4, L6, L7), no user or contact | ADR 0008 Decision 7; AC28, AC30 |
| `catalog_quotes` | the user's erased, found by `userId` | AC30 |
| `catalog_tiers`, `_prices`, `_packs`, `_plan` (with T, K and the per-type for-sale rows); `policy_refused_topics`, `policy_disclaimers` (dated wordings, kept: f04 D2); `images_presets`; `validator_readability_limits`, `validator_calibrations` (run rows: pair, estimate, counts, limits; no user or book); prompt, template, theme, catalogue, token and both routing files | nothing to erase | admin or product data; no user or book in them (f04 plan Risk 8, f11 plan, `p6-f05-11`) |
| `metering_usage` | anonymised: user and book removed, cost and date kept | AC30; the owner's cost totals stay right (author's choice) |
| `db_migrations` | nothing to erase: a row per module and migration file with the time it ran; it holds no user, book or contact, so deletion never touches it and `db` has no `eraseUser` | map rule 8; `db`'s migration ledger ([choices](module-map-choices.md) A17; built by `p6-f02-02-topic-check`) |
| `jobs_keys`, queue `jobs.lost` (a sweep slot only) | nothing to erase: a key is built from ids, a slot or a provider key, never content or a contact (a requirement on every enqueuer), and is kept for ever (ADR 0002 Decision 3); `jobs` keeps no record of a step (`jobs.step` and `jobs_steps` are not built, and no card builds them: map `jobs` row), a step's result being its owner's to keep and to erase. A user id left in a key leads to nothing once the user is erased | AC28 (no contact kept), AC29 (nothing leads to a book) |
| `jobs_lost`, queue `jobs.giveup` | a copy of an unfinished entry's payload, kept until that entry's last step (`giveUp`) has run, then deleted (ADR 0002 §Queues). Payloads carry ids, except a `messaging.send` or `messaging.signin` entry's contact, which a copy holds as long as its entry would; a copy whose last step keeps failing stays, listed for the owner and alerted at its first failure, contact included, until the owner clears it | as the queues `messaging.send`, `messaging.signin` below; ADR 0002 §Queues |
| `notifications_notices`, `notifications_sent` | erased (neither holds an address) | AC28: no address or number kept |
| queues `messaging.send`, `messaging.signin` | an entry holds a contact until sent or dropped (a queued notice at most 3 days, ADR 0007), a sign-in entry until its code or link expires (10 minutes or 1 hour); then `jobs` deletes its payload and keeps only its key | AC26 (a refund notice still arrives), AC28 (nothing kept after); ADR 0008 Decision 4 |
| `messaging_queued` | nothing to erase: a row per queued entry (its key, queue and `ref`, the user id, no contact), deleted when its entry is sent, dropped or expires, as the entry's payload is | AC28, AC30; what `dropQueued` reads after a restore |
| `ledger_entries` | erased | AC19, AC23, AC26: credits given up and deleted; whether forfeiting is lawful: `UNVERIFIED`, for a lawyer (research Q41) |
| `billing_payments`, `billing_refunds` | **kept**, with the link to orders and books and the user's contact removed; on `billing_payments`, the `item` column (`pay`'s `{topic, tierId}`) has its `topic` blanked and keeps `tierId`, so no kept payment holds a book's topic (feature-01 AC30; known-issues-f09 §p5-05 round 1 finding 6; owner-delegated 2026-12-29: recommended option) | the payment records the law requires (SPEC F1; AC19, AC28, AC30). Which records, and how long: `UNVERIFIED`, for a lawyer (feature-01 §Out of scope; SPEC §Left to Phase 4) |
| `billing_mandates` | cancelled at confirmation, in `close`'s `db.tx` (AC21), at the provider through `billing.mandates`, whose entries carry the provider's customer and token ids and so run after `billing.eraseUser` too ([mandates](deletion-payments.md#mandates-at-the-provider)); only the provider's mandate and payment ids kept, inside the kept payment record, and a row whose cancel stayed unconfirmed at its retry limit kept with only the provider's customer and token ids, no user, until the owner sees it final | AC22, AC22a: a debit taken or confirmed later is refunded at once |
| `billing_plans`, `billing_country` | erased | AC23 |
| `images_assets`, `images_guides`, storage `images/` | erased | AC23 (uploads and generated images are the book's files) |
| `validator_reports` | erased | AC30: no sensitive finding of the book left for the admin (R36) |
| `library_books`, `library_versions`, `library_files` (with the remake columns: state, round, times, attempts; no content), `library_stray_files` (a file put and not kept, its key `<bookId>/<uuid>.pdf`, its row keeping the book's user: `library.eraseUser` calls `library.eraseStrayFiles(userId)`, which removes each row of the user, with its file if still there, dropped books' included, so step 4's `bookIds` need not find them; `deleteBook` takes the deleted book's rows by `<bookId>/`; added by `p6-f02-07-per-book-payment.m2-gathered`, user column by `p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books`, ebook-app `17a0a77`, 2026-12-30), storage `library/` | erased | AC23; AC29: a download fails |
| `library_links` | deleted with the user's books and with a book's versions (`library.eraseUser`, `deleteBook`), whoever requested the link (`requester_id` a user or an admin id; the token is kept only as its hash), so an open link of an erased book answers `refused` at once | AC29; f08 plan Risks 3, 16 |
| `generation_jobs`, `generation_attempts`, `generation_steps` (each step's result and a picture's or render's bytes; deleted with its attempt row) | erased: `generation.eraseUser(userId, bookIds)` deletes the user's jobs and those of the books, their attempts and, by the foreign key (on delete cascade), their steps; no step row outlives its attempt | AC30: they hold topics and instructions, and the steps a book's content and files |
| `orders_orders`, `orders_previews`, `edits_requests`, `fixes_requests` | erased | AC30: they hold topics, instructions and complaints |
| `admin_actions` | anonymised: user and book removed, the action and date kept | AC30 (author's choice: the owner keeps a record of grants and refunds) |
| `closure_requests` | every row of the user erased in step 8, once none owes a record: the closing one with its contact, language, pool and final-notice facts, and any earlier cancelled one | AC28, AC29: nothing but payment records remains |
| storage `closure/`, `closure/erasures/`, `library/erasures/` | write-once records of ids, a state and a time; each expires by itself 8 days after it is written | ADR 0006: a restore cannot bring an erased user or book back; lawful for 8 days: `UNVERIFIED`, its LQ2 |
| every other queue (`*.events`, `messaging.events` among them, `accounts.links` (`{recordId}` only), `billing.renewals`, `billing.mandates`, `billing.refunds`, `generation.attempts`, `library.remake` (file, round and attempt ids only, f08 plan row 8), `closure.steps`) | entries carry ids or keys, never content or addresses; a step for an erased id does nothing; `jobs` deletes each finished payload | AC24: running work has ended before erasure |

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
  per-book payment, a `failed` one still open to late authorization counted as pending, an unclaimed one, the bank's refund time) **as of the confirmation**, which is when f01 AC22 and
  AC22a judge them; a claim or refund of an unclaimed payment takes the same lock
  ([deletion-payments.md](deletion-payments.md#the-handoff-to-orders)), so the facts never show a state it has left. A row that already holds facts
  keeps them.
- **C3** `billing.closeAccount(userId)`: the plan and every mandate cancelled in `billing`'s tables in this commit
  (AC21; one already cancelled stays so), and each mandate's cancellation at the provider enqueued on
  `billing.mandates`, keyed by mandate, which runs whatever the closure does next, so **a cancel that wins before
  step 1 cannot leave either live** (AC21, AC27).
- **C4** The row written as `waiting` with the facts, `stateAt` and `recordDue` (inserted, or reset if it exists).
- **C5** `accounts.setClosing(userId, waiting)`.
- **C6** `closure.steps` enqueued, keyed by the closure; a sweep of that queue every 10 minutes (author's bound;
  `p4-06` picks the scheduler) restarts any row whose steps lag its state, so a lost enqueue, or a key already used, only delays.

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
| `library` | `deleteBook` asked by the user (the erasure deletes it anyway; a replay's is not the user's, so not refused) | `download` of any version until step 6, a `library.remake` of a missing file included (f08 AC22); a remake does not hold erasure back (step 3) |
| `account-closure` | a second `close` | `cancel` (AC27) |

Not the user's writes, so not refused while waiting: running work ending by its own rules (AC24, AC26), and its
notices; `notifications.markRead`, the mark left by watching (author's reading); the admin's actions (Q4 governs the
user) **until erasure begins**: from step 4 every admin action for the user is refused through `accounts.isErasing`.

Each later step is its own unit of work, in this order (`jobs.step` is not built and no card builds it: a step's state is the row's own, which the check below reads), and first stops if the row is no longer its expected state:

1. Try once to put the `confirmed` record if it is still owed, and clear `recordDue`; on a store fault go on, the
   record sweep still owing it ([Erasure records](#erasure-records)), so an outage never holds step 2 back.
2. `orders.stopPreviews(userId)` (AC24): nothing is charged or returned for a preview.
3. Wait until `running(userId)` is false in `orders`, `edits` and `fixes`: an accepted order, fix, rewrite, check or
   paid image swap not yet ended (AC24; each bounded by N4: 24 hours, or 30 minutes for a rewrite or check; a swap
   by f07's rules, see [OQ-D2](#open-questions)), and a preview being stopped, until its `JobEnded`, at most one
   attempt step (author's choice); and `billing.unclaimed(userId)` empty: a payment confirmed before the close
   committed whose `PaymentConfirmed` `orders` has not yet handled, one handler run away. That wait ends when the
   handler's `db.tx` commits the payment's move out of `unclaimed`; the provider's refund call comes after it, on
   `billing.refunds` ([provider-calls.md](provider-calls.md)), so a provider outage does not hold erasure back. Two outages do: the
   database's (no step runs) and the file store's, since step 5 holds every erase step until `done` is stored
   ([limitations](#after-a-database-restore)). Nothing else holds erasure back: not a remake, not a pending payment.
   With none of these at confirmation, erasure follows at once (AC23), the store answering.
4. One `db.tx`, **`beginErasure(closureId, stateAt, {bookIds?, recheck})`**: `accounts.setClosing(userId, erasing)`
   locks the user's row; with `recheck` (always, but in a replay) step 3's conditions are checked again under that
   lock, and if any holds, nothing is committed and step 3 runs again (an admin fix committed just before, say).
   Then it reads the contact and language (`accounts.profile`), the text pool (`accounts.poolOf`) and the book ids
   (`library.books`, with any `bookIds` passed), and each payment's state then (`billing.outcomes`,
   [after a restore](deletion-payments.md#payments-after-a-restore)), and moves the row from `waiting` to `erasing` (compare-and-set)
   with `stateAt` and `recordDue`, storing them: the `done` record is owed from this commit (ADR 0006). After it,
   `cancel` is refused, and so is every admin action and every notice for the user.
5. Put the `done` record with the book ids and payment states, and clear `recordDue`. No erase step starts until it is stored, so a
   restore can never bring back a `waiting` row, open to a cancel, for an account already partly erased.
6. `eraseUser` on `fixes`, `edits`, `orders`, `generation`, `library`, `validator`, `images`, `metering`, `ledger`,
   `billing`, `catalog`, `notifications`, `admin`, `accounts`. `library.eraseUser` first deletes the book rows in one
   `db.tx`, so a queued remake finds no book and ends and a new download fails (f08 AC24); it then waits until no
   remake step of those books is in flight (each checks the book before it renders and before it stores, so at
   most one render per remake step), and only then erases files, its stray files through `eraseStrayFiles(userId)`
   (it throws while the store refuses one, so this step runs again). Known gap, accepted: a row recorded before migration
   003 whose book was already gone keeps `user_id` null, and neither `eraseStrayFiles` nor `deleteBook` finds it; none can
   exist, as nothing was deployed before 003 (`p6-f03-02-first-version-in-library.m3-docs` round 1 Low 1).
   So a remake's render and its `metering` record land before `metering.eraseUser`, which runs later in this step. A remake still running here is dropped and its download lost
   (author's choice: the account is being erased). **No write lands after its module's `eraseUser`**:
   running work ended in step 3, admin actions are refused from step 4, and a remake ends inside `library.eraseUser`.
7. `messaging.send(contact, lang, "accountDeleted", facts, {key: "final:<closureId>", pool, ref: userId})` (AC28, with AC22 and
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
| `done` | step 4, which moves the row to `erasing`: erasure cannot be undone after it | the same, the book ids, and each payment id with its state at step 4, whichever of billing's states it is |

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

In [deletion-payments.md](deletion-payments.md): a payment confirmed while a deletion waits, during erasure or
after it; the handoff to `orders`; payments after a restore and how each ends; mandates at the
provider; and the rule that every refusal reads its flag in the write's own `db.tx`.

## What keeps the steps safe

| Hazard | What stops it |
|---|---|
| A step crashes and is retried | Every step is idempotent: `eraseUser` deletes what is there; steps 1 and 5 get `exists`, which counts as done; step 7's key stops a second send; step 8 deletes a row or finds none |
| An event is delivered twice (at least once, `jobs`) | Every handler that writes for a user acts only on a state transition, under the row it moves: `billing` records a provider event once, by its event id, and only on a forward move of its payment; `orders` on `PaymentConfirmed` moves the payment out of `unclaimed` (above), on `PaymentFailed` ends a pending draft once, and a late capture after it is still a `PaymentConfirmed` ([late authorization](deletion-payments.md#payments-after-a-restore)); `orders`, `edits` and `fixes` on `generation.*` move their request to late or ended once, and refund or notify only on that move; `ledger` grants sign-up credits once per user; `billing` on `Sent(key, at)` takes one debit per notice key. A notice carries a key from its event, so `messaging` sends it once |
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
  flag set to `erasing` (the record proves step 3 passed), with `billing.restoreOutcomes(userId, the record's outcomes)`, all in the one
  `db.tx`: each payment takes the later of its recorded and restored state, and only a captured, undelivered one is
  refunded ([after a restore](deletion-payments.md#payments-after-a-restore)). After that commit the replay calls
  `messaging.dropQueued(userId)`: every restored `messaging.send` or `messaging.signin` entry whose `ref` is the
  user is dropped before the runner starts, by its row in `messaging`'s own index `messaging_queued` (beat: a
  `jobs.dropByRef`, which would make `p4-06`'s runner search payloads it should only run), the final text included, so none is sent again. It needs no contact,
  which `accounts.profile` no longer has once step 6 ran; then it puts any record a restored row owes and runs steps 6 and 8 itself; a crash there
  replays the `done` path again, every function idempotent on a partly erased user. **Step 7
  never runs**: a closure with a `done` record is finished by the replay whatever its restored row, one restored as
  `erasing` included, so nothing need be stored to skip it. Steps 1 and 5 wrote records, which a restore does not
  touch; a preview or running work the restored database brings back is rows, which step 6 erases.

Otherwise the restored row stands and resumes as it stood once the job runner starts. Restored queue entries run
only after the replay, and every step first checks its own row (`messaging`'s its `messaging_queued` row, which
`dropQueued` marked), so an entry for an erased id does nothing and writes
no `metering` row (AC30). A user the restored database does not hold has nothing to cancel or erase. `library` lists
`library/erasures/` and runs `deleteBook`'s erasure again for each book record; not being a user's request, it is not
refused while `isClosing` is set (f08 AC24). The runbook then sweeps only blobs that no
restored row references, and **never an erasure record** (`closure/erasures/`, `library/erasures/`), per p4-16.m3.

**Accepted limitations** (author's choice).
- **No second final message.** It is lost when the restore lands after step 5 and before `messaging` has had the
  provider's delivery report (`Sent`), which for a queued phone text can be up to 3 days; sending again could send a
  second one.
- **Stale notice facts.** A recreated row's facts come from the restored `billing`, as of the backup, so a renewal
  notice or payment after the backup is missing from the final message (f01 AC28). Records hold ids only, so the
  facts cannot be re-derived.
- **A store outage delays erasure.** f01 AC23 and AC24 say "at once"; step 5 holds every erase step until `done` is
  stored. What restarts it once the store answers: `jobs`' retry of step 5, and the `closure.steps` sweep every 10
  minutes (C6; a requirement on `p4-06`), after which step 6 follows at once. So erasure starts at most 10 minutes
  after the store answers again. Step 1 waits for nothing (it goes on past a store fault). Erasing first would let a restore bring back a cancellable row over erased data (ADR 0006), so the wait stays.
- ADR 0006 keeps one window open: the live database lost while a record is owed.

## Open questions

- **OQ-D1 — for the owner, at the Phase 4 gate** (HANDOFF §Next action; `p4-01-module-map.m3-deletion-hardening`
  finding 8). A pack payment pending at confirmation and confirmed while the deletion waits or after it: refund it in
  full, or deliver its credits (given up at erasure unless the user cancels, AC19, AC27)? The spec does not say: f01
  AC22a covers plan payments only. Until the answer, the map refunds it (author's provisional choice); delivering
  changes only `billing.handleProviderEvent`, and the screen's wording in `languages`.
- **OQ-D3 — for the owner: a spec gap.** Razorpay may capture a payment up to 3 days after marking it failed
  (late authorization, [deletion-payments.md](deletion-payments.md#payments-after-a-restore)). f09 AC20 tells the
  user a failed payment "did not go through" and charged nothing; AC21 accepts the first confirmed payment. Until the
  answer, a late capture is accepted if its purchase is unpaid and the account open, else refunded (author's
  choice); what the user is told when it is accepted is the owner's. And what does a late capture do to a plan's
  first payment, or a paused plan's own payment (f09 AC25), once f09 AC28 cancelled its mandate? Three options:
  **refund it** (the first starts no plan, the paused plan stays paused); **wait for a new mandate**; or **resume a
  paused plan on its still-live earlier mandate**, as the spec does when an AC24 retry succeeds. Until the answer,
  either is refunded in full at once (author's choice,
  [deletion-payments.md](deletion-payments.md#a-payment-confirmed-while-closing)).
- **OQ-D2 — for the owner: a spec gap.** A paid image swap running at confirmation. feature-07 counts a swap as a
  paid AI action (:31) and sends "account deletion while a paid AI action runs" to feature-01 (:224), but f01 AC24
  names only an order, fix, rewrite or check, and AC19's screen lists only those. Until the answer, `edits.running`
  counts a running swap, so step 3 waits for it as for a rewrite (author's choice, so no write lands after erasure);
  what the deletion screen says of it and whether its returned credits are given up (AC26) are the owner's.
