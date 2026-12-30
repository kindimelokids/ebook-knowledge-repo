# Module map surface — notices, settings, routes, commands and shapes

> What the Phase 5 plans fixed beside the [module map](module-map.md)'s interfaces: every notice and message kind, setting,
> route, command and table or queue shape their cards build, with the card that adds it and the plan section that is the
> full rule. Written by `p5-10-pre-build-coordinator-edits`, 2026-12-29, from the nine plans' interface sections; a later
> change is a map change (map rule 7). Code review checks a card against this file as against the map (DoD §Code).

## INDEX
1. [Notice and message kinds](#notice-and-message-kinds) — before sending a notice, email or alert, or adding its words
2. [Routes](#routes) — before writing or testing a route file under `src/app/`
3. [Table and queue shapes](#table-and-queue-shapes) — before a migration, a queue definition or a test that reads a row
4. [Settings](#settings) — before reading configuration, or adding a start-up refusal
5. [Commands](#commands) — before adding an `npm run` script

## Notice and message kinds

Every notice goes through `notifications.notify(userId, kind, params, {key, inAppOnly?})` (one notice and one email per
key) unless the row says `messaging.send`. Words are `languages`', English and Hindi in the core, added by the card named.

| Kind | Sent by (card) | Params | Key | Source |
|---|---|---|---|---|
| `book-ready` | `orders`, on its own job's `JobSucceeded` (`p6-f03-14`) | `{title, link}` | `<orderId>:ready` | f03 plan; `p6-f03-14` AC1 |
| the delay notice | `orders`, on `JobLate` (`p6-f02-14`) | named by the card | keyed, one per order | f02 plan Risk 5; `p6-f02-14` |
| "could not be made" and its refund | `orders`, on `JobEnded` (`p6-f02-15`) | links to the order's page (feature-03 D5) | keyed, one per order | f02 plan Risk 5 |
| `disclaimer-added` | `orders`, only for `disclaimer.addedBecause: 'ai-judge'` (`p6-f04-12`) | `{title, kinds, link}` | `<orderId>:disclaimer` | f04 plan §Validator interface |
| `admin-refund` | `orders`, after `adminRefund` commits (`p6-f11-05`) | `{topic, amount, bankTime}`, `bankTime` the words `p6-f02-15`'s refund notice uses | `admin-refund:<orderId>` | f11 plan §Admin interface |
| `payment-receipt` | `billing`, at capture (`p6-f09-07`) | the payment's `item` (topic, tier) | `receipt:<paymentId>` | f09 plan §Billing interface, Risks 4-5 |
| `payment-extra-refunded` | `billing` (`p6-f09-09`) | — | `extra-refund:<paymentId>` | f09 plan §Billing interface |
| `payment-failed` | `billing` (`p6-f09-10`) | — | `failed:<paymentId>` | f09 plan §Billing interface |
| `payment-extra-failed` | `billing` (`p6-f09-10`) | — | `extra-failed:<paymentId>` | f09 plan §Billing interface |
| `owner-alert` | `billing` by `messaging.send(OWNER_ALERT_EMAIL, 'en', …)`, English only, one wording per `reason`, all added by `p6-f09-03` | `{reason, paymentId, providerPaymentId, rowState}` | `alert:<provider key>:<reason>` | f09 plan Risk 8 |
| `file-ready`, `file-not-available` | `library`, at a remake round's end (`p6-f08-07`), with `inAppOnly` as that card sets | `{bookId, versionId, format}` | `library:remake:<fileId>:<round>:ready` / `…:not-available` | f08 plan §Library interface row 10 |
| sign-in link | `accounts` by `messaging.send` (a sign-in kind; waits on `messaging.signin` if refused) (`p6-f01-04`) | the link | per record | f01 plan; ADR 0007, 0008 |

## Routes

All route files live in `src/app/` (map A1); a route only calls modules' `index.ts`. Every time is an ISO 8601 UTC string.

| Route | Answers | Card; source |
|---|---|---|
| `POST /api/auth/link` (through `accounts.handle`) | body `{email, lang, captchaToken, returnTo?}` or `{resendOf, lang, captchaToken}` (a resend counts against L2 and L3 as a request for its record's address); `200 {status: 'sent'}` for a known and a new address alike; `400 {error: 'malformed-email'}`; `400 {error: 'resend-unknown'}` once the record has no address; `403 {error: 'bot-check'}`; `429 {error: 'limit', limit: 'L2' \| 'L3', retryAt}` | `p6-f01-04`, `-05`; f01 plan §Accounts interface, Risks 5, 16 |
| `GET /api/auth/link/open?token=` | `302` to `returnTo` (an app path only) or `/library`, with a session; or `302 /sign-in?refused=expired&resend=<ref>`, `…refused=used&resend=<ref>`, `…refused=invalid`; decided by `accounts`' own one-time record before Better Auth sees the token | `p6-f01-04`; f01 plan §Accounts interface |
| Google | Better Auth's own paths (`POST /api/auth/sign-in/social` `{provider: 'google', callbackURL}`, `GET /api/auth/callback/google`; `p6-f01-02` confirms them on the pinned version); a cancel or failure `302 /sign-in?refused=google-cancelled` | `p6-f01-02`; f01 plan Risk 8 |
| `POST /api/lang` `{lang, back}` | a plain form post: `303`, `Location` = `back` when it is a same-site path, else `/`, and the cookie `lang=<code>; Path=/; Max-Age=31536000; SameSite=Lax; HttpOnly`; `400 {error: 'not-offered'}` and no cookie for any other code; with a session it also calls `accounts.setAppLanguage` | `p6-f12-05`, `-06`; f12 plan §Languages interface, Risk 6 |
| `POST /api/library/download` `{versionId, format}` | `200 {link, expiresAt}`, `202 {remaking: {requestedAt}}`, `400 {error: 'format'}`, `401 {error: 'sign-in'}`, `404 {error: 'not-found'}` | `p6-f08-04`, `-07`; f08 plan §Library interface row 4 |
| page `/orders/<orderId>` | the owner's accepted order (`OrderScreen`: its book being made, ready with the PDF link, or not made), refreshed every 3 s while it runs; an open order `302 /new?order=<orderId>`; another user's or none `404`, showing nothing of it; a visitor `302 /sign-in?next=<path>` | `p6-f02-17` |
| `GET /library/versions/<versionId>/screen.pdf` | local mode only: the owner's screen PDF, `attachment` named after the title in ASCII, `cache-control: private, no-store`; `401 {error: 'sign-in'}`; `404 {error: 'not-found'}` for another user's version, none, or any mode but local; `404 {error: 'file-missing', file: 'screen.pdf'}`; `p6-f08-04`'s link replaces it | `p6-f08-12` |
| `GET /d/<token>` | `302` to `library.open`'s `url`; `302 /link-refused?reason=expired` or `…reason=invalid` | `p6-f08-04` |
| page `/refused-topics` | anyone, signed in or not (SPEC §Users and roles); every entry of `content-policy.refusedTopics(lang)` in the app language, the reason sentence of each; linked from the form's refusal (A07 `#s-recov`) | `p6-f02-05` (the page), `p6-f02-05b` (the read); `p6-f02-recut-05`, owner-delegated 2026-12-29: recommended option (the path) |
| pages `/library`, `/library/books/<bookId>`, `/link-refused`, `/terms` | a visitor's page `302 /sign-in?returnTo=<path>` | `p6-f08-06`, `-05`, `-04`, `-06` |
| `GET /blob/<prefix>/<key>?exp=&sig=` (`src/app/blob/[...path]/route.ts`) | the local adapter's signed address; `403` for a bad `sig` or a passed `exp` | `p6-f08-04`; f08 plan row 5, Risk 4 |
| every page under `src/app/admin/`, request under `src/app/api/admin/` (`POST /api/admin/library/download` among them) | through `admin.guard`: a visitor `302 /sign-in?returnTo=<path>` (pages) or `401 {error: 'sign-in'}` (requests); a user `403` with B10's "for the admin only" page or `403 {error: 'not-admin'}`; `p6-f11-01`'s test finds every route file in both folders | `p6-f11-01`, `p6-f08-09`; f11 plan §Admin interface |

## Table and queue shapes

| Item (owner) | Shape | Source |
|---|---|---|
| `accounts_links` (`accounts`) | one-time record: unguessable id (the `resend` reference), the token's hash, kind, issue time, used or voided time, and the address, language and return path asked with; the last three blanked 24 hours after issue, leaving a tombstone with no address and no user id, kept for good, so `expired` and `used` stay answerable. Column names: `p6-f01-04` (known-issues-f01 §7 finding 3) | f01 plan §Accounts interface, Risks 16-17 |
| queue `accounts.links` (`accounts`) | payload `{recordId}` only, key `<recordId>:blank`, `runAt` issue + 24 hours, enqueued in the issue's `db.tx`; 1 worker, 5,000 retries, 60 s backoff, 540 s cap, retention 10 years, expiry 300 s, `giveUp` an owner alert naming the record id (Risk 17's own settings, not ADR 0002's event-queue row of 2 workers and 900 s: A15); defined and its handler exported by `p6-f01-04`, registered by `p6-f01-06` | f01 plan Risk 17; known-issues-f01 §7 findings 1, 4 |
| `catalog`'s dated rows (`catalog`) | per tier: `maxPages` whole 24-300, prices `{INR, USD}` each `minor` whole > 0, `imageCount` T and `chapterCap` K whole ≥ 1, `since`; seeded Basic 24-50 pages, T 5, K 7, ₹23 / $0.96; Premium 24-300, T 10, K 45, ₹122 / $2.14; Standard none until set. Per type: a for-sale term, seeded on for course and how-to, off for case and picture books | `p6-f02-06` AC2; f11 plan §Admin interface; `p6-f05-11` AC1 |
| `billing_refunds` rows (`billing`) | states `owed`, `pending`, `processed`, `refused`, `owner-fix`, `stopped`, `closing`, `closed-by-owner` (provider-calls §Refunds) | f09 plan §Billing interface |
| `validator_calibrations`, `validator_readability_limits` (`validator`) | a run row per `calibrate` call (pair, estimate, counts, limits or none, reason); limits `{level, lang, maxWordsPerSentence, maxLettersPerWord, calibrationId}` | f04 plan §Validator interface (10) |
| `ValidationRecord` (`library_versions`' check record) | `{passed: true, attempt, at, checks: [{check, result}], chapters: [{partRef, scores: {simplicity, accuracy, repetition, topicFit}, kinds}], images: [{placeRef, result}], regenerations: [{partRef, used}], kinds: Kind[], disclaimer: null \| {addedBecause, kinds}, confirmedNotFindings: Kind[]}`; read back by `library.version(id)` | f04 plan §Validator interface (07) |
| `library_links` (`library`) | `token_hash` (SHA-256 of a 32-byte random token, base64url; the token never stored) primary key, `version_id`, `format`, `requester_kind` (`user` \| `admin`), `requester_id`, `issued_at`, `expires_at` | f08 plan §Library interface row 3 |
| `library_books.disclaimer_rev`, `library_files`' remake columns (`library`) | `disclaimer_rev` integer, default 0, up by one when a version adds a kind; `remake_state` (`null` \| `making` \| `unavailable`), `remake_round` (integer, default 0), `remake_requested_at`, `remake_attempts` | f08 plan rows 8, 12 |
| `library_stray_files` (`library`) | `blob_key` text primary key, `reason` text (the store's own words); a row per file `addVersion` put under `library/` and could not remove when its save kept no version (a repeat's, or a race's loser), so no `library_files` row names it; `user_id` text, nullable, the book's user read before the put (null only for a row recorded before migration 003 whose book was already gone), indexed by `library_stray_files_user`; the key `<bookId>/<uuid>.pdf` holds a user's book, so the user's erasure removes the user's rows, and each file if still there, through `eraseStrayFiles(userId)` (`library.eraseUser` calls it; dropped books' rows included), and `deleteBook` removes one book's rows by the key's `<bookId>/` prefix; no time column (`library` reads no clock, A24); if the row cannot be written either, the key and both errors go to the log | `p6-f03-02-first-version-in-library.m1-gathered` (`002-stray-files.sql`, merged as ebook-app `b6d3cc4`); finding 1 of its round 1; `user_id` by `p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books` (`003-stray-files-user.sql`, merged as `17a0a77`) |
| queue `library.remake` (`library`) | ADR 0002's row (2 workers, 5,000 retries, 60 s backoff to 540 s, 10 years, 900 s expiry); payloads ids only: `{fileId, round, attempt}` keyed `library:remake:<fileId>:<round>:<attempt>`, and `{fileId, round, deadline: true}` keyed `…:<round>:deadline`, `runAt` request + 30 min; `giveUp` marks the round unavailable | f08 plan row 8, Risk 5 |
| `admin_actions` (`admin`) | `{id, adminId, action, targetKind, targetId, at, outcome}`, `outcome` `done` or `fn`'s refusal reason; ids and names only, no contact, topic or note text | f11 plan §Admin interface |
| `generation_attempts` (`generation`) | keeps the attempt's last `failures` `[{partRef, check, detail}]` | f04 plan (07); f04 AC22 |
| `generation_jobs`, `generation_steps` (`generation`) | a job: its spec (the order's ids, profile, author), the caller's policy, `state` `running` \| `succeeded` (with `version_id`) \| `ended` (with `ended_reason`), `finished_at`; a step: `(job_id, attempt, name)` key, `result` JSON and `bytes` (a picture's or a render's file), deleted with its attempt row | `p6-f03-17` (`001-attempts.sql`, `002-jobs.sql`) |

## Settings

Each is read from the owning module's injected configuration; locally a stand-in serves, and outside local mode start-up
refuses a stand-in (f01 plan Risks 2, 3, 7). The setting's exact name is the card's where none is given.

| Setting | Read by | Without it | Source |
|---|---|---|---|
| `DATABASE_URL` | the start-up of each process (`src/instrumentation.ts` `register`; the worker entry), then `app`'s composition | under `APP_MODE=local`: an `embedded-postgres` the start-up starts and sets it to (ADR 0002 D1, D6); any other mode: start-up refuses, naming it | `p6-f02-05a` AC4; worker `p6-f02-11` AC5; f02 plan Risk 15 |
| `LOCAL_PG_DIR`, `LOCAL_PG_PORT` | the same start-up, local mode only | `.tmp/postgres` (git-ignored, kept between runs) and port 54329; a server on the port is reused only if its `data_directory` is this `LOCAL_PG_DIR`, else start-up refuses naming `LOCAL_PG_PORT`; `startApp` passes a temporary folder (removed by `stop()` or at exit) and a free port, and an empty `DATABASE_URL` | `p6-f02-05a` AC4, AC5; f02 plan Risk 15 |
| `OWNER_ALERT_EMAIL` | `billing` (the owner alert) | — (a local stand-in address) | f09 plan Risk 8 |
| the owner address | `accounts.isAdmin`, at each check | nobody is admin; start-up refuses outside local | f01 plan Risk 4; `p6-f01-03` AC3 |
| `BLOB_LOCAL_SIGNING_KEY` | `blob-store`'s local adapter | a random key per process, never a refusal | f08 plan Risk 4 |
| the stand-in user's local switch | `accounts.session` | on in the test runner, off in local development from `p6-f01-06` | f01 plan Risk 3 |
| the Google fake, the bot-check stand-in | `accounts`' adapters | refused outside local mode | f01 plan Risks 2, 7 |
| the disclaimer wordings in force (not a setting: data) | the start-up of the web process (`src/instrumentation.ts`) and of the worker (its entry), after `db.connect` and `content-policy`'s `setup()`: `draftsInForce(<now, ISO 8601>)` | each kind and language still on a `draft` wording is named; a warning locally, and start-up refuses outside local mode until the owner's approved wordings are in force. Cards: the web process, `p6-f04-01-dated-disclaimer-wording.m2-gathered` AC1; the worker entry, the same card's AC6: one exported `content-policy` check that `register` calls and the card creating the worker entry calls too, never a second guard | map A25; `p6-f04-01-dated-disclaimer-wording.m1-gathered` AC1 |

## Commands

| Command | Module | Rule | Source |
|---|---|---|---|
| `npm run calibrate:readability -- --lang <en\|hi> --level <level> [--spend]` | `validator` | no provider call without `--spend`; the run is the owner's spend before launch | f04 plan §Validator interface, Risk 5 |
| `npm run strings:export -- --lang <code>` | `languages` | CSV on standard output, header `key,en,<code>,used_in`, one row per catalogue key; a file inside the module run directly: no database, adapter or `src/app` entry | f12 plan §Languages interface (08) |
