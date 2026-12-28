---
id: 0006
title: Keep the app's data in Supabase Postgres in Mumbai and its files in a private Vercel Blob store in Mumbai
status: accepted
date: 2026-12-24
deciders: s-Prashants-MacBook-Pro-fad310b9 (author), amit (accepts or rejects at the Phase 4 gate)
modules: [db, blob-store]   # rank-0 modules of architecture/module-map.md; constrains every module that owns a table or a prefix
supersedes:
---

# ADR-0006 — Keep the app's data in Supabase Postgres in Mumbai and its files in a private Vercel Blob store in Mumbai

## INDEX
1. [Decision](#decision) — read this alone if you only need the outcome
2. [Deletion and backups](#deletion-and-backups) — when building account deletion, book deletion, or a restore
3. [Open questions](#open-questions) — for the owner and a lawyer; nothing here is guessed
4. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
5. [Cost at the expected scale](#cost-at-the-expected-scale) — the arithmetic, for `p4-11`
6. [Consequences](#consequences) — what this costs us, and what later cards may no longer do
7. [Context](#context) — the forces, the hosting assumption, India data residency
8. [Evidence](#evidence) — every price and rule, with its source and date
9. [Revisit when](#revisit-when) — the triggers that reopen this

Who chose what: SPEC C1 locks Next.js on Vercel; the owner chose core first and the individual seller (2026-12-23,
`board/HANDOFF.md`). **Every other choice is the author's**, pending the Phase 4 gate. `E<n>`: an [Evidence](#evidence) row.

## Decision

One decision: **where the app's own data lives, and how it is erased** (the card scopes the `db` and `blob-store`
ports together, module map §Ports). Its two halves share one region, one deletion path and one backup rule; either
half may be superseded by a new ADR that restates the other unchanged.

1. **Database: one Supabase project on the Pro plan, region South Asia (Mumbai), `ap-south-1`** (E1, E2), used as
   plain Postgres. Only `db/adapters/postgres/` imports a Postgres driver. App functions connect through Supabase's
   transaction-mode pooler on port 6543 with prepared statements off; `db.migrate` connects in session mode (port
   5432) or directly, never through the transaction pooler (E5). No module uses Supabase Auth, Storage, Realtime,
   Edge Functions, row-level security or `supabase-js`; using any of them needs its own ADR (`p4-17` may propose
   Supabase Auth for `accounts` there). Compute starts at Micro, covered by the plan's compute credit (E2, E6).
2. **Files: one private Vercel Blob store, region `bom1` (Mumbai)**, in the Vercel team that SPEC C1 already needs
   (E9, E13). Only `blob-store/adapters/vercel-blob/` imports `@vercel/blob`. A pathname is `<prefix>/<key>` and is
   never overwritten: each new file gets a new key (E9 advises immutable blobs; overwrites are refused by default).
3. **Downloads.** The link the app gives (feature-08 AC9, 15 minutes) points at the app, never at the store. Each time
   it is opened, `library` checks in the database that the version still exists and the link is unexpired, then
   redirects to `blob-store.signedUrl(prefix, key, 60 s, {fresh})`: a presigned GET with `useCache: false`, read from
   origin storage (E10, E11). Every `library/` file is uploaded with `cacheControlMaxAge` 60 s, the minimum (E24),
   which sets the CDN's cache duration (E9, E11), and **every** read of a `library/` file, by a browser or by a
   function (a print file sent on, say), is `fresh`. If a URL's holder strips `cache=0` and the edge caches the file,
   that copy lives at most 60 s. E10 does not say whether the copy belongs to that URL or is shared by every URL for
   the pathname. Per URL: a book URL serves at most 120 s after issue. Shared, and if a cache hit ignores `validUntil`:
   an expired URL that was passed on is served within 60 s of an authorised holder's fetch of the same file, a stripped
   one, or any if a `fresh` read also refills the edge (edge test step 6). Either way the copy lasts at most 60 s past
   a delete, the gap OQ3 puts to the owner. Functions read `images/` blobs as input with cached reads, which is safe
   because keys are never reused.
4. **Backups.** The database relies on Supabase's daily backups, kept 7 days on Pro (E2, E3). Point-in-time recovery
   stays off and no extra `pg_dump` copy is kept, so that every copy of a user's data is one this ADR can account for.
   Files are not backed up: `library/` files are remade from the version's content (C2, module-map rule 6), and
   `images/` rely on the store's S3 durability (E9). Deleting erases at once; backups expire on their own
   ([Deletion and backups](#deletion-and-backups)).
5. **Boundary.** `db`'s `index.ts` exposes `tx`, `query` and `migrate` with plain rows; `blob-store`'s exposes bytes,
   streams and URL strings. No Supabase, driver or `@vercel/blob` type leaves an adapter. Moving either store to another
   vendor adds an adapter and touches no other module.

## Deletion and backups

The module map's [Account deletion](../architecture/module-map.md#account-deletion) table says what each module
erases; this section says how the stores chosen here make that true end to end, backups included.

| Copy of the data | What happens at deletion | Why that meets the spec |
|---|---|---|
| Live database rows | Each module's `eraseUser` (or `library.deleteBook`) deletes them in one `db.tx` per step | feature-01 AC23, AC29, AC30; feature-08 AC24 |
| Daily database backups (7 on Pro) | Not edited: the backups page describes no way to edit or delete a backup (E3). Each backup holding the erased rows ages out within 7 days of the erasure | The app and the admin cannot read a backup; only a restore can bring rows back, and the rule below stops that |
| Blob files (`library/`, `images/`) | `blob-store.remove` deletes them at once; the pages read describe no backup, version history or undelete for blobs (E9, E12) | Downloads read from origin (Decision 3), so a link fails once the file is gone: feature-08 AC24, AC28, except the next row |
| Edge copy of a book file whose URL had `cache=0` stripped (Decision 3) | Lasts up to 60 s after the delete (E9, E24) | **Not met as it stands**: AC24 and AC28 allow no window. Follows the owner's answer to OQ3 at the Phase 4 gate |
| Edge copies of `images/` blobs | A function's cached read may see a deleted image for up to 60 s (E9); it is reached only through modules whose database check already fails | No user-facing path reaches it |
| Supabase logs (7 days on Pro, E2) | Not edited. Postgres error lines can carry values from the failed statement, such as an email in a unique-violation detail (`UNVERIFIED` for Supabase's logs) | Our own log lines carry ids only (constraint below); the database's own error lines age out in 7 days, and LQ2 asks whether that is acceptable |
| Kept payment records | Kept, live and in backups, as the map's deletion table says | SPEC F1 "the payment records the law requires" |

**The restore rule.** A point-in-time restore "replaces the current database state"; a daily one restores "the desired
backup data to your project" (E3). Either could bring back users and books erased since the backup. Therefore:

1. **Erasure records** live outside the database, under the deleting module's own prefix. Each holds ids, a state and
   `stateAt`, the time the committing `db.tx` stamped on the row (never a name, contact, topic or content); it is never
   edited and expires 8 days after its put (`ttlDays`, E12), so it outlives every backup older than its commit (7
   days). `account-closure` writes `closure/erasures/<userId>/<closureId>.<state>.json` for `confirmed`, `cancelled`
   (feature-01 AC27) and `done` (with the book ids). `done` is owed by the `db.tx` that moves the row to `erasing`, and
   no erase step starts until it is stored, so no loss mid-erasure can restore a cancellable row over erased data.
   `library` writes `library/erasures/<bookId>.json` for a whole book marked deleted. A failed or refused cancel
   commits nothing and owes nothing; cancel is refused once erasure begins.
2. **Each record is owed in the database first** (the author's choice: a put inside the commit can leave a record with
   no commit; failing a cancel on a store fault leaves the user stuck). The committing `db.tx` also sets `recordDue` on
   that row. The writer puts the record right after the commit; a sweep every 10 minutes (the author's bound; `p4-06`
   picks the scheduler) puts it for every row with `recordDue` set, whatever its state, so terminal `cancelled` rows,
   `erasing` rows and deleted books are included, retrying until the store accepts. Only then is `recordDue` cleared (a
   record that exists counts as written). Nothing that owes a record is removed, a deleted book's blobs included. A
   store outage delays records and the start of erasure (it waits for `done`), never a cancel.
3. **Before a restore** the runbook stops writes (the author's choice: a maintenance page, the job runner paused) until
   the reconcile ends; then, if the live database still answers, it runs the record sweep itself until nothing is owed,
   waiting out any store outage. So no commit lands between the drain and the restore. After the restore it lists both
   prefixes (`blob-store.list`, in the map by `p4-01-module-map.m2-round-1-mediums`) and reconciles each closure on its
   own, by closure id: **the latest committed state wins.** A `done` record always replays; any other latest record
   only if later than the restored row's `stateAt`, or the row is missing. It sets the row in one `db.tx`. `confirmed`:
   back to `waiting` (recreated if missing, notice facts read again from the restored `billing`), re-running the
   confirmation's own effects as account-deletion.md lists them (flag, plan, mandates), idempotently, so a live or
   cancelled restored plan ends cancelled; the steps then erase as usual. `cancelled`: the confirmation's effects
   again, then the cancel's (flag off, sign-up grant), so the plan stays cancelled and the account is back in use.
   `done`: the confirmation's own effects again, row and flag set to `erasing`, then the erase steps at once without
   the final message, so no backup leaves a live plan behind an erased account or sends that message twice. Otherwise
   the row resumes. One user's closures go oldest first by latest `stateAt`, so the newest sets the flag; an older one
   restored live under a newer one was cancelled (a `done` erases the user, and a returning person gets a new id: the
   author's reading of the map), so it is set cancelled. A book record runs `deleteBook` again. The runbook then sweeps
   only blobs that no restored row references, never `closure/erasures/` or `library/erasures/`, so a second restore
   from the same backup still finds every record.
4. Deleting the Supabase project removes its backups too (E3); that is the end-of-life path.

**Why it holds, whatever the backup time.** A record copies only a committed state and its time, and each commit owes
its record until the store holds it, so reconciling restores the last state committed before the loss.
Confirm 10:00, backup 10:30, cancel 11:00, restore 12:00: the row comes back `waiting` at 10:00, `cancelled` at 11:00
is later, so the account is kept (at 0fad244 it was erased). With a backup at 00:00 the row is missing, and `confirmed`
then `cancelled` leave it cancelled. A late `confirmed` carries 10:00 and loses to 11:00. A failed cancel owes nothing,
so a closure that went on to erase is erased again from `done`, or resumed from its row. Confirm 10:00 with an order
running, backup 10:30, cancel 11:00 and its put fails, restore 14:00 from the 10:30 backup: the row still owes
`cancelled`, the sweep writes it by 11:10 or once the store is back, and the runbook drains it before restoring, so the
account is kept (at edfc2af nothing wrote it and the restore erased it). `confirmed`, `done` and book records are owed
the same way. The one window left, the live database lost while a record is owed, is in Open risks.

So nothing erased outlives its deletion by over 7 days in a backup, or 8 days past its record's put as ids, states and
times, unseen by app or admin (LQ1, LQ2).

## Open questions

Only the owner or a lawyer can answer these; none is assumed in the decision.

Lawyer's questions add to research row 41 and `adr/0001` LQ1. Each question is put as written.

| # | For | Question | What the answer changes |
|---|---|---|---|
| LQ1 | lawyer | "India's DPDP Rules 2025, Rule 8(3), as reported, require a data fiduciary to keep personal data, traffic data and processing logs for at least one year, for the purposes in the Seventh Schedule, from 13 May 2027 (E17). Does this apply to a small individual seller of ebooks, and does it override our promise to delete an account's data at once when the user asks?" | Yes: a new ADR adds a sealed retention store and the deletion screen changes |
| LQ2 | lawyer | "After a user deletes their account, our database backups keep their data for up to 7 more days, and a list of internal ids, states and times for 8 days after it is written (later than the deletion by however long a storage outage delays it), so that a restore cannot bring it back; our database provider's logs keep error lines, which can hold an email, for 7 days. Is that acceptable, and must the deletion screen or our privacy notice say so?" | No: a new ADR for the backup tail |
| OQ1 | owner | "The database costs $25 a month on Supabase Pro from the first sale (the free plan pauses after a week without use and has no backups, E2): about ₹23 a book at 100 books a month, more than a Basic book's price of about ₹20; about ₹2.3 at 1,000 ([Cost](#cost-at-the-expected-scale)). If you say no, Neon replaces Supabase (A1): no monthly minimum, but no India region, so the app would run from Singapore (`p4-06`) and OQ2 could not be answered yes. Do you accept the $25?" | No: Neon (A1) |
| OQ1b | owner | "Files in Mumbai need Vercel Pro, $20 a month (E14), whatever you answer to OQ1: Mumbai Blob prices apply only to Pro (E13), and Hobby shuts Blob for 30 days past its limit (E12). If you say no, files need another store (A2 or A3, in a new ADR). Do you accept Vercel Pro?" | No: a new ADR for files |
| OQ2 | owner | "Do you want to tell buyers their data is stored in India? This ADR keeps our own data in Mumbai, but the AI, sign-in and email providers (`p4-14`, `p4-15`, `p4-17`, `p4-18`) would have to as well before the app could say so." | Yes: those ADRs must place data in India |
| OQ3 | owner | "After a book or an account is deleted, a download started in the minute before can keep working for up to 60 seconds, but only if someone deliberately edits the file's address. If Vercel keeps one cached copy per file, such an edit can also let an expired link passed on to someone else work within a minute of the owner's own download (feature-08 AC10, AC11). Closing both means sending every download through our own server: $10.00 to $22.50 a month more at 1,000 books, by how often its cached reads hit (none to $12.50 if Vercel's flat CDN rate covers it, E11, E25), and a very large print file may fail on a slow connection (A2 (b)). Accept the minute, or stream?" | Until answered, Decision 3 stands; "stream" supersedes it in a new ADR, whose server checks the database before each read, so its reads may use the cache |

## Alternatives rejected

| # | Alternative | Why rejected | What would change our mind |
|---|---|---|---|
| A1 | Neon Postgres | No India region: the nearest of its 8 AWS regions is Singapore (E7), so every query from a Mumbai function crosses borders and adds a round trip (size `UNVERIFIED`). It would cost less at low volume: no monthly minimum, $0.106 per CU-hour, $0.35 per GB-month (E8), against Supabase's fixed $25 | Neon opens a Mumbai region; or the owner answers OQ1 no and `p4-06` places functions in Singapore |
| A2 | Supabase Storage for files, so one vendor holds all user data | Cheaper: Pro includes 100 GB of files and 250 GB of transfer (E2), so at 1,000 books a month it costs (600 − 100) GB × $0.0213 = $10.65, transfer included, against about $31 for Blob ([Cost](#cost-at-the-expected-scale)); files sit in the project's region (E22); one vendor fewer to erase from. Its deletion matches Blob's but for a URL fetched before the delete and fetched again within the minute: each token is its own cache key, so a new 60 s URL per opened link (Decision 3) reaches the origin first, and a delete invalidates every token within 60 s (E4). **Its expiry does not hold, by its own documentation:** a cached response "can continue to be served for the same signed URL until the CDN cache duration expires, even if the token in that URL has already expired", and to cut off access the page says to delete the object (E4). So a URL fetched once and passed on keeps serving a live book until that cache duration runs out, which breaks feature-08 AC10 and AC11 unless the duration is short. **What sets it is not documented:** the page names `cacheControl` as "the object's response cache TTL", yet also says that with Smart CDN "the asset is cached on the CDN for as long as possible" and that `cacheControl` sets the browser's (E4). Two ways around it, weighed: (a) every upload at `cacheControl` 60 s: saves about $20.50 a month at 1,000 books, and if `cacheControl` did bound the edge, an entry cached at the URL's last second would end 120 s after issue, the same as Blob's per-URL bound below; but that rests on the undocumented point; (b) stream every download through a function, never handing out a storage URL: $10.65 + 50 GB × ($0.20 Fast Data + $0.25 Fast Origin Transfer) = $33.15 (E11, E13), about $2 more than Blob ($23.15 if Flat Rate CDN covers the Fast Data Transfer, E25: then about $4.65 less than Blob on the same footing), but a download then holds a function open: a 200-page print file of about 94.5 MB (E20, the 200-page result) needs 2.5 Mbit/s to finish inside the 300 s default limit (E23; 0.95 Mbit/s for 800 s), and Vercel advises against streaming files over 100 MB (E11). **Both stores have open points** (for Blob, whether a cache hit checks `validUntil` and whether `cache=0` is signed, E10), so the decision rests on what is documented: Blob's worst case is bounded by a setting its pages define, `cacheControlMaxAge` of at least 60 s for the CDN (E9, E11, E24), so a copy lasts at most 60 s past a delete, and a book URL serves at most 120 s after issue if edge copies are per URL, or, if they are shared, within 60 s of an authorised holder's fetch (Decision 3, OQ3); Supabase's worst case has no documented bound. Paying about $20.50 a month at 1,000 books ($17.15 if Flat Rate CDN covers Blob transfer, E25; `UNVERIFIED`) for that is the **author's choice** | Supabase states in writing that, with Smart CDN on, an object's `cacheControl` caps how long the edge serves a cached signed-URL response from a private bucket: supersede Decision 2 with (a). Until then (a) is closed. Or Blob costs pass the trigger in [Revisit when](#revisit-when) |
| A3 | Cloudflare R2 for files | No charge for downloads (E15), the largest variable cost here. But no India location: jurisdictions are EU, FedRAMP and US, and the `apac` hint is "best effort" (E16); a third account and a second CDN | Download transfer becomes the largest storage cost line, and OQ2 is answered no |
| A4 | AWS directly: RDS Postgres and S3 in `ap-south-1` | Both in Mumbai and fully under our control, but a third cloud account whose network, access rules, pooling and backups an individual seller must run alone. Prices were not read for this ADR (`UNVERIFIED`) | Supabase fails a need it cannot meet (a lawyer requires backups provably in India, say); or the business takes on someone to run infrastructure |
| A5 | Keep only content and images; treat rendered files as a cache that expires and is remade on demand | Cuts stored bytes by about half, since the PDF is about as large as its images (E20, `UNVERIFIED`), but F8 promises a download any time, and a remade file makes the user wait (feature-08 AC22) | Blob storage passes its trigger in [Revisit when](#revisit-when) |
| A6 | Point-in-time recovery from launch | $100 a month per 7 days (E2), four times the plan itself, to cut the worst data loss from a day to 2 minutes (E3). Payments are also recorded by Razorpay (`adr/0001`), so a lost day's orders can be rebuilt and refunded | The trigger in [Revisit when](#revisit-when) |

## Cost at the expected scale

The scale is `p4-06`'s: 100 and 1,000 books a month, read at month 12 of steady sales (12 months of books kept, as F8
keeps every book). Prices are published (E2, E13), not measured; the per-book inputs are `UNVERIFIED` until `p4-07` and
the prototype measure them, **so every total below is `UNVERIFIED`**. Rupees at ₹92.31 = $1 (E21).

**Inputs.** S = 0.05 GB stored per book in the core (its images plus the screen PDF: research's laptop test made a
50-page book with a photo on every page at 24 MB, and the PDF grew by the size of its photos, E20; `UNVERIFIED`).
D = 0.05 GB downloaded per book in its first month (two downloads of the PDF, `UNVERIFIED`). 1 MB of database per
book, versions and jobs included (`UNVERIFIED`). About 60 blob uploads per book (`UNVERIFIED`).

| Line | Rate | 100 books a month (1,200 kept) | 1,000 books a month (12,000 kept) |
|---|---|---|---|
| Supabase Pro, Micro compute | $25 a month (E2) | $25.00 | $25.00 |
| Database disk above 8 GB | $0.125 per GB (E2) | 1.2 GB: $0.00 | (12 − 8) × 0.125 = $0.50 |
| Blob storage | $0.025 per GB-month (E13) | 1,200 × 0.05 × 0.025 = $1.50 | 12,000 × 0.05 × 0.025 = $15.00 |
| Downloads from origin | $0.067 Blob transfer + $0.25 Fast Origin Transfer per GB (E11, E13) | 100 × 0.05 × 0.317 = $1.59 | 1,000 × 0.05 × 0.317 = $15.85 |
| Blob uploads | $5.00 per million (E13) | 6,000 ops: $0.03 | 60,000 ops: $0.30 |
| **Total a month** | | **$28.12 ≈ ₹2,596** | **$56.65 ≈ ₹5,229** |
| **Per book made that month** | | **$0.281 ≈ ₹26.0** | **$0.0567 ≈ ₹5.23** |

For `p4-11`: at 100 books a month the database fee alone is ₹23 a book, above a Basic book's ~₹20 (C8); N1 (cost of
making) holds, the margin does not (OQ1). Origin reads (Decision 3) cost $1.25 more at 100 books and $12.50 more at
1,000 than cached reads at $0.067 per GB: the price of AC24 and AC28. Blob storage grows: $30 at month 24 of 1,000 a
month. Not netted: Pro's Flat Rate CDN covers Blob Data Transfer to 1 TB, not Fast Origin Transfer, cutting $0.34 and
$3.35 (E25), but excludes "download services" and file delivery that is "a majority of bandwidth usage", so whether
ours counts is `UNVERIFIED`; and Pro's $20 usage credit (E14) is shared with functions, for `p4-06` and `p4-11`.

## Consequences

**Accepted costs**
- A fixed $25 a month from the first sale (OQ1), and storage that grows for as long as books are kept.
- Two vendors hold user data, so deletion and the restore rule cover both.
- Up to a day of database writes can be lost (daily backups, A6), and a restore takes the app offline (E3).
- A lost image is remade with the book's model and style guide (C4), not restored.

**Constraints this imposes**
- Only `db/adapters/postgres/` imports a Postgres driver, and only `blob-store/adapters/vercel-blob/` imports
  `@vercel/blob` (module-map rule 3). No other module may reach Supabase or Vercel Blob directly.
- No SQL that needs a session (prepared statements, `LISTEN`/`NOTIFY`, session advisory locks, temporary tables)
  runs from a function through the transaction pooler (E5).
- No blob is overwritten; no store is public; no store URL is stored in a table or shown on a page. The only one a
  browser receives is Decision 3's 60 s presigned GET, by redirect.
- `library/` files are uploaded at `cacheControlMaxAge` 60 s and read only with `useCache: false`. That bounds, not
  closes, E10's three open points (Decision 3); closing them means streaming downloads (OQ3).
- No module logs a topic, book content, name, contact or address; logs carry ids only.
- No copy of the database or files (no exports, no laptop dumps) without a row in the [deletion table](#deletion-and-backups).
- A commit that owes an erasure record sets `recordDue` in its own `db.tx`; the sweep selects by it, never by state.

**Follow-ups** (not yet carded; the coordinator files them)
- Module map (next `p4-01` card): `blob-store.put` gains expiry and cache-max-age options; `account-closure` gets the
  prefix `closure/`; account-deletion.md gains the runbook's stopped writes, records expiring 8 days past the put,
  oldest-first closure order, a store outage delaying the start of erasure, and book records owed through `recordDue`
  with their blobs kept until written; §Ports names this ADR for both ports.
- A prototype card once the owner opens the two accounts: a query round trip from a `bom1` function through the pooler;
  a presigned GET with `useCache: false` failing at once after a delete; bytes per book from real renders; a restore
  drill on a throwaway project, reconciling `confirmed`, `cancelled`, `done` and book records, one owed while the store
  refuses writes, then the runbook's blob sweep and the same backup restored again, passing if the second reconcile
  finds every record and leaves each closure and book as the first did; and the Vercel edge test on `library/` objects
  X (max age 60 s), Y and Z (default), with 60 s URLs, in this order: (1) X fetched with its URL intact is served
  (control), then stripped of `cache=0`: refused (4xx) means it is signed, the gap closed; (2) else a second stripped
  fetch within 10 s must show a cache hit (control); (3) Y served at expiry + 5 s means a hit ignores `validUntil`; (4)
  X refused from 60 s after its last cached fetch while Y is still served (max-age control); (5) 70 s after X's last
  cached fetch (copy gone, step 4), a stripped fetch with a new URL, then within 10 s another new URL's first stripped
  fetch: a hit means copies are shared per pathname; (6) 70 s later, a `fresh` fetch, then within 10 s a new URL's
  first stripped fetch: a hit means `fresh` reads refill the edge; (7) Z cached, then deleted: its refusal time, Y
  still served, measures delete invalidation apart from max age.
- `p4-11` cost model: the lines above, per tier, with measured S and D.
- The restore runbook, with the replay, before the first deletion feature ships (F1 or F8 deletion; not in the core).

**Open risks** (risky assumptions with no prototype: this card may open no account)
- A `bom1` function and the Mumbai database are close enough that a page's queries stay fast (`UNVERIFIED`).
- Micro compute (1 GB, 200 pooler clients, E6) carries launch traffic and the job runner `p4-06` picks.
- Supabase keeps its backups in the project's region: its pages do not say (`UNVERIFIED`).
- The live database lost while a row owes its record (from the commit to the first accepted put: one store write, under
  a second, `UNVERIFIED`; up to 10 minutes if that put fails; as long as a Blob outage lasts), then restored from a
  backup older than that commit: a cancelled closure resumes and erases, a confirmation is lost, a deleted book returns
  whole; a closure whose `done` was owed had erased nothing and resumes. A restore chosen while the database still
  answers stops writes and drains first, so it has no such window.

## Context

- **What the stores must hold** (SPEC C2, F8, F1, R14, R48; feature-08 AC9, AC10, AC24, AC28; feature-01 AC23, AC29,
  AC30): versioned content and files per user, behind a 15-minute link that fails once the book or account is deleted;
  deletion leaves only the payment records the law requires. Large uploads can go straight to Blob (E19).
- **Hosting, assumed** (author's, until `p4-06`): the app runs on Vercel (C1) in `bom1` (E18). Otherwise: (a) Vercel
  Workflows or Queues in `bom1`: no change; (b) a Postgres-backed queue: its worker needs session-mode or direct
  connections (E5), of Micro's 60 (E6); (c) a worker off Vercel or outside Mumbai: Blob by read-write token (E9), the
  database in session mode, latency to measure; (d) the app leaves Vercel: that supersedes C1; A2 and A3 reopen.
- **India data residency.** The research names none, only Mumbai prices (E13, E18). As reported, the DPDP Rules 2025
  impose no general localisation, only on Significant Data Fiduciaries' traffic data (E17), which a small seller is not
  expected to be (`UNVERIFIED`, LQ1). Keeping data in Mumbai is the author's choice: it costs nothing extra (E1, E13),
  keeps everything in one region and leaves OQ2 open. Neon and R2 have no India location (E7, E16).
- **No accepted ADR exists**; `adr/0001` (proposed) is not contradicted: payment records are kept as it and the map say.

## Evidence

Rows E18 to E21 and E23 are Phase 1 claims (`research/INDEX.md`, cited only as it allows). Every other row was read by
this card on 2026-12-24, not checked by a second party. **No price, limit or time below was measured**: each is a
published term, `UNVERIFIED` as a measurement until the prototype or the first month's bills read it.

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Supabase region list includes "South Asia (Mumbai)", `ap-south-1`; the page says the region decides where the primary project data is stored, and says nothing of backups | https://supabase.com/docs/guides/platform/regions | 2026-12-24 |
| E2 | Free: 500 MB database, 1 GB files, "paused after 1 week of inactivity", no automatic backups. Pro: from $25/month; $10 a month of compute credits, enough for one Micro instance; 8 GB disk then $0.125/GB; 100 GB files then $0.0213/GB; 250 GB egress then $0.09/GB; daily backups kept 7 days; logs 7 days. PITR $100/month per 7 days | https://supabase.com/pricing | 2026-12-24 |
| E3 | "Pro Plan projects can access the last 7 days of daily backups"; "Database backups do not include objects you store via the Storage API"; PITR RPO 2 minutes, and with PITR "we will no longer take Daily Backups"; a daily restore puts "the desired backup data to your project" and "The project is inaccessible during this process"; under PITR, "Restoring to an earlier point in time replaces the current database state"; deleting a project removes "all associated data, including any backups". No way to delete a single backup is described | https://supabase.com/docs/guides/platform/backups | 2026-12-24 |
| E4 | Smart CDN, on Pro and above. "Smart CDN treats each unique token as a separate cache key"; "the first request with any given signed URL results in a cache miss"; "If you generate a new signed URL on every request, the cache will never be warm and every request hits the origin"; a `cacheNonce` query string bypasses it; "Deleting the object invalidates all cached entries for that object across all tokens", in "up to 60 seconds"; "subsequent requests using that exact same URL will receive a cache hit"; "Revoking or expiring a token does not purge its CDN cache entry". "Token expiry (`expiresIn`) and the object's response cache TTL (`cacheControl`) are independent. Once a response is cached at the edge, that cached response can continue to be served for the same signed URL until the CDN cache duration expires, even if the token in that URL has already expired. If you need to cut off access to an asset, delete the object from the bucket rather than relying on token expiry alone." Elsewhere: "When Smart CDN is enabled, the asset is cached on the CDN for as long as possible. You can still control how long assets are stored in the browser using the `cacheControl` option"; a browser TTL "typically set to 1 hour" by default (re-read for this fix) | https://supabase.com/docs/guides/storage/cdn/smart-cdn | 2026-12-24 |
| E5 | Transaction-mode pooler, port 6543, "for serverless and edge functions"; no prepared statements in transaction mode; `listen`/`notify`, session advisory locks and temporary tables are "lost between transactions"; direct connections for migrations, on IPv6 unless the IPv4 add-on; session mode on port 5432 | https://supabase.com/docs/guides/database/connecting-to-postgres | 2026-12-24 |
| E6 | Micro: ~$10/month, 1 GB, 60 direct connections, 200 pooler clients. Small: ~$15/month, 2 GB, 90 and 400 | https://supabase.com/docs/guides/platform/compute-and-disk | 2026-12-24 |
| E7 | Neon's AWS regions: N. Virginia, Ohio, Oregon, Frankfurt, London, Singapore, Sydney, São Paulo; Azure regions closed to new projects; none in India | https://neon.com/docs/introduction/regions | 2026-12-24 |
| E8 | Neon Launch: $0.106 per CU-hour, $0.35 per GB-month, "no monthly minimum"; history window up to 7 days; instant restore $0.20 per GB-month | https://neon.com/pricing | 2026-12-24 |
| E9 | Vercel Blob: private or public chosen at creation, "You can't change the mode later"; private files are streamed by a function or given by signed URL; "Each store lives in one region that you choose", any of 19, not changeable; CDN caches blobs up to one month by default, and "To change the cache duration, set the cache max age when you upload the file"; after a delete or overwrite "the CDN can take up to 60 seconds", and "Browsers can keep serving an older copy until it expires, even after the CDN updates"; "Treat blobs as immutable"; overwrites refused by default; stored on S3, designed for 99.999999999% durability; a read-write token is for code "outside Vercel"; "Blob Data Transfer applies when a browser downloads a public blob or a Vercel Function fetches a private blob. When the function streams the file to the browser, Fast Data Transfer also applies to that response" (§Blob Data Transfer, re-read 2026-12-25) | https://vercel.com/docs/vercel-blob | 2026-12-24, 2026-12-25 |
| E10 | Signed URLs: "Vercel Blob rejects requests outside the token's scope"; a URL's `validUntil` is "Serialized as the `vercel-blob-valid-until` query parameter and signed"; a token's `validUntil` defaults to 1 hour, maximum 7 days; `useCache: false` makes a presigned GET "read the latest content directly from origin storage", private blobs only. Against: "By default, presigned `GET` requests use the Vercel CDN cache", which "can serve the previous version for up to 60 seconds"; the page does not say whether `cache=0` is signed or whether a cache hit checks `validUntil` | https://vercel.com/docs/vercel-blob/vercel-signed-urls | 2026-12-24 |
| E11 | Origin reads "are slower and incur Fast Origin Transfer on each request"; the function-to-store fetch costs "Blob Data Transfer + Fast Origin Transfer" on a miss and the response "Fast Data Transfer + Fast Origin Transfer"; "You control the CDN cache duration with the cache max age you set when uploading (defaults to 1 month)"; "Presigned GET URLs accept the same useCache option"; avoid streaming files over 100 MB through a function; "If the blob is already cached, no Fast Origin Transfer is charged" (re-read 2026-12-25) | https://vercel.com/docs/vercel-blob/private-storage | 2026-12-24, 2026-12-25 |
| E12 | Hobby: 1 GB included, and past a limit "you lose access to Blob and must wait 30 days"; deletes cost nothing; `ttlDays` expiry, one operation per started 60 days, up to 730 days; Pro rate limits 120 simple and 75 advanced operations a second | https://vercel.com/docs/vercel-blob/usage-and-pricing | 2026-12-24 |
| E13 | `bom1`: Blob storage $0.025 per GB, simple operations $0.40 per million, advanced $5.00 per million, Blob Data Transfer $0.067 per GB, Fast Origin Transfer $0.25 per GB, Fast Data Transfer $0.20 per GB; "available only to Pro plan users". Storage and transfer match `pdf-rendering` C5.7 (safe form) | https://vercel.com/docs/pricing/regional-pricing/bom1 | 2026-12-24 |
| E14 | Vercel Pro: "$20/month Pro platform fee", including "$20/month in usage credit" | https://vercel.com/docs/plans/pro-plan | 2026-12-24 |
| E15 | R2: $0.0185 per GB-month for new subscriptions from 1 January 2027 ($0.015 before); egress free; Class A $4.50, Class B $0.36 per million | https://developers.cloudflare.com/r2/pricing/ | 2026-12-24 |
| E16 | R2 location hints `wnam`, `enam`, `weur`, `eeur`, `apac`, `oc` are "a best effort and not a guarantee"; jurisdictions `eu`, `fedramp`, `us`; none for India | https://developers.cloudflare.com/r2/reference/data-location/ | 2026-12-24 |
| E17 | `UNVERIFIED` as law: DPDP Rules 2025 notified 13 November 2025; Rules 3, 5–16, 22, 23 from 13 May 2027; Rule 8(3) keeps personal data, traffic data and logs "at least one year from the date of processing for the purposes listed in the Seventh Schedule"; Rule 13(4) bars Significant Data Fiduciaries from moving traffic data abroad; no general localisation rule identified. Law-firm and publisher summaries; the gazette text was not read (pib.gov.in refused the read) | https://www.barandbench.com/law-firms/view-point/meity-notifies-final-digital-personal-data-protection-rules-2025 · https://www.scconline.com/blog/post/2025/11/14/meity-notified-digital-personal-data-protection-rules-2025/ | 2026-12-24 |
| E18 | Vercel functions in Mumbai: $0.140 per hour of active CPU, $0.0116 per GB-hour | `pdf-rendering` C1.6 (CONFIRMED) | 2026-12-20 |
| E19 | Function request bodies capped at 4.5 MB; "larger uploads can go straight to Vercel Blob" | `pdf-rendering` C1.5 (CONFIRMED) | 2026-12-20 |
| E20 | `UNVERIFIED`: with one photo a page, 50 pages made a 24 MB PDF and 200 pages a 94.5 MB one; the file grew by about the size of the photos | `pdf-rendering` C7.3, C7.4 (UNSOURCED: our laptop test), used only as a planning input | 2026-12-20 |
| E21 | ₹92.31 = $1, dated 18 December 2026 | `ai-cost` C7.1 (PARTIAL; cited in its safe form: the rate and its date) | 2026-12-20 |
| E22 | Storage's origin is "the storage server running in the same region as your project"; the page says nothing of signed URLs or token expiry | https://supabase.com/docs/guides/storage/cdn/fundamentals | 2026-12-24 |
| E23 | Vercel function time limit: 300 s default; Pro and Enterprise up to 800 s | `pdf-rendering` C1.1 (CONFIRMED) | 2026-12-20 |
| E24 | `put()` option `cacheControlMaxAge`: "A number in seconds to configure how long Blobs are cached. Defaults to one month. Cannot be set to a value lower than 1 minute." Whether `cache=0` is signed, or `validUntil` checked on a cache hit, is not on this page either | https://vercel.com/docs/vercel-blob/using-blob-sdk | 2026-12-24 |
| E25 | Flat Rate CDN, Pro: the included tier is "1M" CDN requests and "1 TB" of data transfer; it covers "Fast Data Transfer" and "Blob Data Transfer" (Fast Origin Transfer is not listed); not eligible: "Bulk file distribution or download services" and delivery of files "where such delivery constitutes a majority of bandwidth usage" | https://vercel.com/docs/pricing/flat-rate-cdn | 2026-12-24 |

## Revisit when

- `p4-06` puts functions outside `bom1` or any part off Vercel: check [Context](#context); moving data supersedes this.
- The lawyer answers LQ1 yes, or LQ2 no: a new ADR for retention or for the backup tail.
- The owner answers OQ1 no, or Neon opens a Mumbai region: reweigh A1. OQ1b no: reweigh A2 and A3 for files.
- Supabase's bill exceeds 10% of a month's revenue for three months running (author's threshold): reweigh A1.
- Supabase states in writing that `cacheControl` caps its Smart CDN edge cache for signed URLs: adopt A2 (a).
- The Vercel edge test serves X more than 60 s after its last cached fetch, or Z more than 60 s after its delete, with
  the controls passing: stream `library/` downloads (OQ3's cost) or reopen A2, in a new ADR.
- The owner answers OQ3 "stream": supersede Decision 3.
- Download transfer passes $25 a month: reweigh A2 and A3, or cached Blob reads if the owner accepts a 60-second window.
- Blob storage passes $25 a month: reweigh A5.
- A day's lost orders would cost more than PITR's $100 a month (revenue above about ₹9,230 a day): adopt A6.
- Pooler clients near Micro's 200, or the database's CPU stays high: move to Small (E6); a setting, not a new ADR.
- The prototype measures a round trip, bytes per book or a delete behaviour unlike this ADR's: a new ADR corrects it.
- A full month's Supabase or Blob bill a quarter off [Cost](#cost-at-the-expected-scale): fix `p4-11`, reweigh A1 to A3.
- Any restore is ever run: confirm the replay erased every record; if it did not, supersede this ADR.
