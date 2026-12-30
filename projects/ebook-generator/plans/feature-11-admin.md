# Plan — feature-11-admin (core-first slice: the admin's guard, prices, orders, refunds)

## INDEX
1. [Phase table](#phase-table) — the plan: which card, when, on which modules
2. [Admin interface](#admin-interface) — the calls, routes and notice these cards build to, exactly
3. [Module exclusivity map](#module-exclusivity-map) — the collision check, against every open card
4. [Feature criteria covered](#feature-criteria-covered) — every AC of the feature file: a card, or later with its carrier
5. [Known-issues accounting](#known-issues-accounting) — every list found, and every entry loaded
6. [Cards produced](#cards-produced)
7. [Risks and open questions](#risks-and-open-questions) — owner-delegated choices, overlaps, edits for the coordinator

Source spec: `specs/features/feature-11-admin.md` (Open questions rows put in number order and AC24's trace corrected by
this card, from known-issues-f11 f1.m2 and m5)
Planned: 2026-12-29 by s-Prashants-MacBook-Pro-a20c58c3 (card `p5-09-plan-f11-admin`)
Slice: core first (HANDOFF §Decisions 2026-12-23), local stand-ins only (2026-12-28): the admin is the account whose
verified address is the configured owner address (`p6-f01-03`), signed in through the local log; the fake payment
provider; email to the local log. No key is read or needed. Module keys as `plans/feature-02-order.md`: `m/<name>` =
`ebook-app/src/modules/<name>`; `src/app` = route files; `src/worker` = the worker entry and subscriptions (`p5-generation-interface-decisions` D1); `ebook-app/tests/<suite>`.
Ids written short: `01` = `p6-f11-01-…`, `f09-10` = `p6-f09-10-…`.

## Phase table

Cards in one phase are parallel-safe. All are `repo: ebook-app`, `phase: 6`. Review depth by risk (HANDOFF §Decisions
2026-12-28; Risk 5): code that decides or resolves a refund, or sets the currency a user is charged, and its test-first
suite, reviewed by `reviewer-code` at Opus 5.5 `xhigh`, authored at Sonnet 5.5 `high`; the rest at Opus 5.5 `high`,
authored at Sonnet 5.5 `medium`. Phase 1 starts after `f09-10`, the tail of every open card on `src/app`, `languages`,
`orders` and `billing` (Risk 6).

| Phase | Card id | Behaviour (one line) | Agent (author effort) | Reviewer | Modules touched | Depends on | Files to load (beyond the agent file) |
|---|---|---|---|---|---|---|---|
| 1 | p6-f11-01-admin-gate | Only the admin opens the admin view: a visitor is sent to sign in, a user is refused, an admin action from anyone else changes nothing | implementer (medium) | high | src/app, m/admin, m/languages, m/ui-kit | f04-11, f01-03 | f11 AC1-AC4, A1; SPEC §Users and roles; map `admin`, `accounts`; B10, B11; f01 plan §Accounts interface; KI f11, f12 |
| 1 | p6-f11-02-admin-refund-tests | Failing tests: the admin refunds a delivered book once, never while it runs, never twice, and the user is told | test-writer (high) | xhigh | tests/f11-refund | f02-15, f09-05 | card 05; §Admin interface; f09 §Billing interface; provider-calls §The rule, §The stop; f11 AC23-AC25, AC33, AC34; KI f11, f09 §4, arch §1, §8 |
| 2 | p6-f11-03-tier-prices-and-limits | Set a tier's ₹ and $ price, maximum pages, image count T and chapter cap K together; Standard goes on sale once set | implementer (medium) | high | src/app, m/admin, m/catalog, m/languages | 01 | f11 AC5-AC7; f02 AC15-AC17; f02-06; B12; cost-model §Prices; f03 plan Risk 18; KI f11, f12, f09 §4, f03 §5-§7, adr §4, arch §3-§4 |
| 3 | p6-f11-04-orders-and-order-page | List every accepted order and open one: its record, state, payment and refund, its version and check record, read-only | implementer (medium) | high | src/app, m/admin, m/orders, m/languages | 03 | f11 AC14, AC15; f02 AC29; f02-12; B14, B15; library `version`; KI f11, f12, f02 |
| 4 | p6-f11-05-admin-refunds-a-book | Refund a delivered book paid in money: the refund decided once with the order locked, issued after the commit, the user told | implementer (high) | xhigh | src/app, m/admin, m/orders, m/billing, m/languages | 04, 02 | f11 AC23-AC25, AC33, AC34; provider-calls; f09 §Billing interface; f02-15; B15; KI f11, f09, f02, arch §1, §2, §8 |
| 5 | p6-f11-06-owner-refund-calls | See every refund that needs the owner and issue it again, or close it as refunded outside, never paying twice | implementer (high) | xhigh | src/app, m/admin, m/languages | 05 | provider-calls §The stop (the owner's call); f09-05; f11 AC15; B16; KI f11, f09 §5, arch §1, §2, §8 |
| 6 | p6-f11-07-overdue-orders | See every accepted order not ended 30 minutes after acceptance, with its user, book, start, time elapsed and attempt | implementer (medium) | high | src/app, m/admin, m/orders, m/languages | 06 | f11 AC17; SPEC N4; f03 plan §Generation interface (`status`); B18; KI f11, f12, f02, f03 §5 |
| 7 | p6-f11-08-book-cost | See what a book cost to make, item by item and totalled, beside what its order paid | implementer (medium) | high | src/app, m/admin, m/metering, m/languages | 07 | f11 AC16, A7; SPEC N1, C8; map `metering`; B17; KI f11, f12, adr §4, arch §3-§4, f03 §6 |
| 8 | p6-f11-09-admin-billing-country | Change a user's billing country from their order: later quotes in the new currency, quotes already held unchanged | implementer (high) | xhigh | src/app, m/admin, m/languages | 08, f12-08 | f09 AC2-AC4; f09-08 AC3; B14; ADR 0001 D2, D3; KI f11, f12, f09 §5 |
| 9 | p6-f11-10-admin-e2e | End to end: the admin sets Standard, a user buys one, the admin sees it, its cost and refunds it; anyone else is refused | e2e-tester (medium) | high | tests/f11-e2e | 09 | f11 §AC (core part); SPEC N4; f09 KI §4 finding 3 |

Test-first pair: 02 → 05 (the refund's invariants: once, never while a run may pay back, never twice, the order locked).
Every other implementer card writes its own failing tests first. Every card from 01 on edits `src/app`, `admin` and
`languages`, so the chain runs one card per phase; 02 shares no module with 01 and runs beside it.

## Admin interface

The shapes below are this plan's, inside the map's rows (Risk 7 asks the coordinator to copy them in before 01 is
claimed). Money is `{minor, currency: 'INR' | 'USD'}`; every time is an ISO 8601 UTC string (f03 KI §4 finding 9).

| Call, route or notice | Shape and rule (card that creates it) |
|---|---|
| `admin.guard(request) → {adminId} \| {refused: 'sign-in' \| 'not-admin'}` | `accounts.session(request)` then `accounts.isAdmin(userId)` (`p6-f01-03`), read on every call, nothing cached (01) |
| `admin.act(request, action, target, fn) → fn's answer \| {refused: 'sign-in' \| 'not-admin'}` | `guard` first; a refusal runs nothing and writes nothing. Then one `db.tx` in which `fn(adminId)` runs and one `admin_actions` row `{id, adminId, action, targetKind, targetId, at, outcome}` is written, `outcome` `done` or `fn`'s refusal reason; ids and names only, no contact, topic or note text (map rule 8) (01) |
| Admin routes | every page under `src/app/admin/` and request under `src/app/api/admin/`; a visitor gets `302 /sign-in?returnTo=<path>` (pages) or `401 {error: 'sign-in'}` (requests), a user `403` with B10's "for the admin only" page (pages) or `403 {error: 'not-admin'}` (requests). 01's test finds every route file under those two folders, so each later card's route is checked with no edit to it (01) |
| `catalog.tierTerms(tierId) → {tierId, forSale, maxPages, prices: {INR, USD} \| null, imageCount, chapterCap, since}` | `maxPages`, `imageCount`, `chapterCap` a whole number or `null`, `since` the time the terms took effect or `null`; reads `p6-f02-06`'s dated rows; Standard `forSale: false` until both its maximum pages and its prices are set (03) |
| `catalog.setTier(tierId, {maxPages, prices: {INR, USD}, imageCount, chapterCap}, {by}) → {ok: {since}} \| {refused: [{field, reason}]}` | all five together, inside the caller's `db.tx`, written as `p6-f02-06`'s dated rows, all or nothing; `reason` `missing`, `not-a-number`, `not-positive`, `not-whole` or `out-of-range`; `maxPages` whole 24-300, each `minor` whole > 0, `imageCount` and `chapterCap` whole ≥ 1 (03) |
| `orders.list({before, limit}) → {orders: [{orderId, userId, topic, tier, state, acceptedAt}], next}` | accepted orders only, newest `acceptedAt` first; `before` and `next` an opaque cursor or `null`; `limit` ≤ 50 (04) |
| `orders.order(orderId) → OrderView \| null` | `{orderId, userId, state: 'accepted' \| 'delivered' \| 'failed' \| 'refunded-by-admin', record: {topic, type, lang, tier, pages, extras, level, levelChosen, sensitive: 'ticked' \| 'confirmed-not' \| null, previewed: false, price, paidWith: 'money'}, acceptedAt, lateAt, endAt, endedAt, bookId, jobId, paymentId, versionId}`; `endedAt` and `versionId` `null` until known, `versionId` read through `generation.status(jobId)`; extends `p6-f02-12`'s read, keeping that card's names where they differ only in name (04) |
| `orders.notEnded(ageMinutes, {now}) → [{orderId, userId, bookId, acceptedAt, attempt, maxAttempts}]` | state `accepted` and `acceptedAt` ≤ `now` − `ageMinutes`; `attempt` from `generation.status(jobId)`; `now` given by the caller, so a test sets it (f03 KI §5 finding 5) (07) |
| `orders.adminRefund(orderId, adminId, {now}) → {decided: {paymentId}} \| {refused: 'not-found' \| 'running' \| 'already-refunded' \| 'own-book' \| 'too-old' \| 'not-captured'}` | one `db.tx`, the order's row locked first: `accepted` → `running`; `failed` or `refunded-by-admin` → `already-refunded`; the order's `userId` = `adminId` → `own-book`; `billing.refundableNow` false → `too-old`; then `billing.refund(paymentId)`: `decided` → the order `refunded-by-admin` with `adminId` and time; `already` → `already-refunded`; `not-captured` → `not-captured`. No provider call in it (05) |
| `billing.refundableNow(paymentId, now) → boolean` | false once the payment is past the age mark that Issuing step 3 uses (provider-calls §The stop, the 6-month limit), one rule in `billing` (05) |
| `metering.itemsFor(bookId) → [{at, kind, jobId, attempt, units, costMinor}]`; `metering.totalFor(bookId) → {minor, currency: 'INR'}` | every `metering_usage` row whose `costRef.bookId` is the book, oldest first; the total their sum, in paise (A7) (08) |
| Called, not changed | `billing.payment`, `payments({refundRows: 'owner'})`, `resolveRefund(paymentId, {reissue} \| {closedOutside: note}, ownerId)`, `setBillingCountry(userId, country, {by: 'admin'})`, `currencyFor` (f09 plan §Billing interface); `library.version(id)` (`p6-f03-02` AC4); `accounts.profile(userId)`; `notifications.notify` |
| Notice `admin-refund` | `notifications.notify(userId, 'admin-refund', {topic, amount, bankTime}, {key: 'admin-refund:<orderId>'})` after the commit; `bankTime` the same words `p6-f02-15`'s refund notice uses; English and Hindi words in `languages`, added by 05 |

## Module exclusivity map

| Module key | Cards that touch it | Phases | Collision? |
|---|---|---|---|
| src/app | the open f02, f03, f05-11, f03-15, f01, f09 cards and f04-12, ending at f04-11 (on `languages`); 01, 03, 04, 05, 06, 07, 08; then f08-04 … -07, f12-05 … -08; 09 | —, 1-8 | No — 01 depends on f04-11 (→ f04-12 → f09-10), then one per phase to 08; f08-01 → 08 holds the library behind it; 09 depends on 08 and f12-08 (`p5-reorder-milestones-b-to-e`) |
| m/admin | 01, 03, 04, 05, 06, 07, 08, 09 | 1-8 | No — chain 09 → 08 → … → 01 |
| m/languages | open cards ending at f04-11; 01, 03-08; then f08-04 … -07, f12-05 … -08; 09 | —, 1-8 | No — as `src/app` |
| m/ui-kit | open cards ending at f04-12; 01; then f08-04 … -06, f12-05 … -07 | —, 1 | No — 01 reaches f04-12 through f04-11; the later ones follow 08 through f08-01 (`p5-reorder-milestones-b-to-e`) |
| m/catalog | f02-06, f09-06; 03 | —, 2 | No — 03 reaches f09-06 through 01 → f09-10 → … → f09-07 |
| m/orders | 17 open cards ending at f09-10; 04, 05, 07 | —, 3, 4, 6 | No — each in the chain after 01 |
| m/billing | f02-07, f09-03 … f09-10; 05 | —, 4 | No — 05 reaches f09-10 through 04 → 03 → 01 |
| m/metering | f02-02; 08 | —, 7 | No — 08 reaches f02-02 through the chain |
| tests/f11-refund | 02 | 1 | No — single card |
| tests/f11-e2e | 10 | 9 | No — single card |

Checked by script over every card in `todo/`, `in-progress/` and `review/` (79 before this plan, 89 with it,
2026-12-29), a pair sharing a module key, a parent and child path counted as shared (f03 KI §4 finding 8), must reach
each other through `depends_on`: **no pair among the `p6-` cards, no cycle, no dependency missing.** It reports 11 pairs
among planning and factory cards, none of them this plan's cards (Risk 13). Cards from `p5-03`, `p5-04`, `p5-06` and
`p5-08`, still being planned, are not on the board yet (Risk 6).

## Feature criteria covered

| AC | Card | Notes |
|---|---|---|
| AC1, AC2, AC3 | 01 (every admin route); 03-09 (their routes, under 01's test) | |
| AC4 | 01 (core part) | the home shows the parts the core has: prices, orders, overdue, owner's refund calls; users, findings and wording with their slices (below) |
| AC5, AC7 | 03 | one price per tier (G6); with the maximum pages, T and K (card AC6) |
| AC6 | 03 (the change), `f02-09` (the hold) | `p6-f02-03`'s quote tests stay green |
| AC8 | later | packs: feature 09's credits slice (`ledger`, `catalog.packs`), with feature 11's credits planning card |
| AC9, AC10 | later | the plan: feature 09's plan slice (ADR 0001 Decision 2) |
| AC11, AC12 | later | sign-up credits: the credits slice; 0 meanwhile (G6) |
| AC13 | later | users list: its columns are credits and plan (the credits and plan slices); the core reaches a user through an order (04, 09) |
| AC14 | 04 (core part) | an order's book: type, tier, language, pages, its version with date, origin and check record, status, read-only; versions by edit, rewrite or fix with features 07 and 10; downloads after `p5-06`'s download card (Risk 11) |
| AC15 | 04 (an order's payment and refund), 06 (refund rows that need the owner) | the full list of payments, packs, plans and credit movements with the credits and plan slices |
| AC16 | 08 (core part) | every metered item of an order's attempts and AI checks; previews, fixes and rewrites with features 02, 07 and 10 |
| AC17 | 07 (orders) | fixes not ended: feature 10 |
| AC18 | later | sensitive findings: after `p5-03` stores the judge's findings (feature 04) |
| AC19 | later | the admin's own free books: with the credits slice and free previews (Risk 3; spec p2-20.m12) |
| AC20, AC21, AC22 | later | grants and credit returns: the credits slice; rewrites and checks: feature 07 |
| AC23 | 05 (money) | credits spent come back with the credits slice |
| AC24 | 05 (refused with the reason, Risk 2) | credits instead of an old payment: the credits slice |
| AC25 | 05 (already refunded by F3 or the admin; the admin's own book) | F10's refunds, returned credits and fix windows: feature 10 and the credits slice |
| AC26, AC32 | later | fixes and rewrites: features 10 and 07 |
| AC27 | 10 (no admin step charges or debits anyone) | no card here calls `billing.pay` or any debit |
| AC28-AC31 | later | disclaimer wording: after `p5-03` (content-policy wording, the validator's check) and feature 12's translations (X2) |
| AC33, AC34 | 05 (an order: F3's refund and the admin's, never both, never while it runs) | rewrite, check and fix runs: features 07 and 10 |
| f02 AC29 (the admin's view) | 04 | `plans/feature-02-order.md` Risk 6 |
| f09 AC3 (the admin changes the country) | 09 | `plans/feature-09-payments.md` AC3 row |
| card AC6 (Standard) | 03 | |

## Known-issues accounting

`find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` re-run 2026-12-29: 18 lists, as seeded;
`known-issues-rule.sh` passes. Modules scheduled: `admin`, `catalog`, `orders`, `billing`, `metering`, `languages`,
`ui-kit`, `app`. Step 3 literally: a list whose name or header names the feature or one of them is loaded whole; of the
rest, each section tagged with one of them, and each section tagged none. 151 entries loaded.

| List | Loaded (step 4) |
|---|---|
| specs/features/known-issues-f11.md | whole (the feature planned) |
| specs/known-issues-spec.md | whole (header: read at every Phase 5 planning card) |
| specs/features/known-issues-f02.md | whole (header: feature 02, order: `orders`) |
| specs/features/known-issues-f09.md | whole (header: feature 09, payments: `billing`) |
| specs/features/known-issues-f12.md | whole (header: feature 12, languages: `languages`) |
| specs/features/known-issues-f01.md | §4, §5 (tagged `app`; `app`, `orders`); §1-§3 skipped: names only features and modules this plan does not touch (header: feature 01, accounts; `accounts` is called, not edited) |
| specs/features/known-issues-f03.md | §4 (`app`), §5 (`orders`, `catalog`), §6 (`catalog`, `metering`), §7 (`catalog`); §1-§3, §8 skipped: names only features and modules this plan does not touch (header: generation; §8 `library`, `blob-store`, `generation`) |
| adr/known-issues-adr.md | §4 (`catalog`, `metering`); §1, §2, §3, §5, §6 skipped: names only features and modules this plan does not touch (`images`, `validator`, `edits`, `jobs`, `generation`, `account-closure`, `render`, `messaging`, `layout`) |
| architecture/known-issues-architecture.md | §1, §2, §8 (`billing`); §3, §4 (`metering`, `catalog`); §5, §7 (tagged none, loaded so nothing is ruled out); §6 skipped: names only features and modules this plan does not touch (`layout`) |
| specs/features/known-issues-f04 to f08, f10 | skipped: names only features and modules this plan does not touch (headers: validator, book types, images, editor, library, fixes; no section tagged) |
| prototypes/ai-cost/…, print-files/…, renderer-bench/… | skipped: names only features and modules this plan does not touch (headers: `generation`; the print-file module; `render`) |

| Entry | Becomes |
|---|---|
| f11 f1.m2 Open questions out of order | spec edit: rows 13, 14, 15, 16 now in number order |
| f11 m5 AC24's trace and C6.4 | spec edit: the AC24 trace row names C6.4 as a tension, not support; the SPEC §Left to Phase 4 line is the coordinator's (Risk 10) |
| f11 m1, m2 / m3 / f1.m1, f1.m3, m4 | dropped: packs and the plan (later) / credit kinds (credits slice) / fixes and rewrites (feature 10, 07); m4 is also settled by X1 (AC26) |
| f11 m6 / m8 | dropped: AC28 no longer says "none is made by translating another" (X2 replaced it) / a done card's record |
| spec p2-20.m12 (N4 and the admin's free books) | dropped: AC19 is later (Risk 3); N4 and f10 AC32 are outside this card's modules (Risk 10) |
| spec p2-15.m1-m3, m5, m6; p2-20.m1-m11; owner-answers.m1 (17) | dropped: each touches SPEC.md, SIGN-OFF, ANSWERS, GLOSSARY, a done card or features 02-10, 12; m2's "N4 lacks feature-11 #13" is SPEC "Changed by" bookkeeping (Risk 10); m9 resolved |
| f12 m4 native digits | criterion: 03 AC2 (an amount or page count typed in a script's own digits is read as that number, shown in 0-9, as f02 plan Risk 14); the AI's digits stay for `p5-08` |
| f12 m7 / m5, m6, m8-m13 | carried by `f02-01` AC4 / dropped: book characters, shaping, Marathi, Urdu, set-apart English, wording: `p5-03`, `p5-08` |
| f02 m1-m9 | dropped: previews, credits, the template, the preset style; m3, m6 done by `p5-01`; m9 carried by `f03-03` |
| f02 §4 f4 (planning cards as gates) | applied: every `depends_on` here is a build card on the board |
| f02 §4 f5 (tests before their payloads) | applied: 02 writes to §Admin interface and f09 §Billing interface, after `f02-15` and `f09-05`, which create every module it imports |
| f02 §4 f6, f7; r2 f1 | applied: review depth (Risk 5); card size (Risk 12) / dropped: `f02-01`'s stand-in language |
| f09 §4 f2 (image count reads as T) | criterion: 03 AC5 (the form says a book gets at least T pictures, max(T, 1 + chapters)) |
| f09 §4 f3 (`delivered` counted as N4) | criterion: 10 AC4 (a refund counts once `billing` shows `refunded`) |
| f09 §4 f5 (imports before their module exists) | applied: 02's dependencies (above) |
| f09 §4 f6 (a topic kept after deletion) | criterion: 01 AC5 (`admin_actions` keeps ids and action names only) |
| f09 §4 f4, f7, f8; f9, f10 | dropped: a decline reason, the dashboard refund, the switch-in duplicate (`f02-11`, `f09-03`, Risk 2 of f09) / fixed on `p5-05` |
| f09 §5 f11 (a map edge only requested) | applied: each card states every call it adds; Risk 7 asks for the map edits before 01 is claimed |
| f09 §5 f13 (start-up refusals in tests) | applied: no card adds a setting or a start-up refusal; 01 AC1 and 10 set the owner address as `p6-f01-03` reads it |
| f09 §5 f14 / f12, f15 | applied: 05, 06, 09 load `known-issues-f09.md` / dropped: `billing`'s alert key and words (`f09-03`, `f09-04`) |
| f09 m1-m11, f1.m1, f1.m2, f2.f1.m1-m3 (16) | dropped: mandates, renewals, retries, the plan's notices (plan slice); credits wording and balance (credits slice); m6, m7, f1.m1, f1.m2 settled by `p5-05` |
| f01 §4 f4 (`accounts.events` undefined) | dropped: `p5-07`'s; applied as a rule: every queue a card here uses is named with its creator (`billing.refunds`: `f09-03`; `messaging`: `f03-09`) |
| f01 §4 f5, f6; §5 f3-f6 | dropped: `p5-07`'s plan text, link records and deletion; f4's lesson applied: f09 §4 (tagged `orders`) is loaded |
| f03 §4 f8, f9 | applied: parent and child paths counted; ISO 8601 UTC times |
| f03 §4 f4-f7 | dropped: render, blob-store, picture and `Profile` wiring (`p5-02`'s cards) |
| f03 §5 f5 (fixtures and the database clock) | criterion: 07 AC2 (`notEnded` takes `now`; fixtures set it and `acceptedAt`) |
| f03 §5 f3, f4, f6, f7 | dropped: a library orphan file, a settled depth, `f02-13`'s Goal, `f02-14`'s Files to load |
| f03 §6 f3 (T against m) | criterion: 03 AC5, with f09 §4 f2 |
| f03 §6 f2; §7 f1 | dropped: Basic's text budget and the ₹0.85 image ceiling are the cost model's (coordinator, carried there) |
| f03 §7 f2 (K per tier or per type) | dropped here: `p5-04`'s choice; 03 edits the per-tier K that `f02-06` builds (Risk 6) |
| f03 §6 f4; §7 f3 | dropped: fixed on its card / a closed card's record |
| adr §4 r1 f9 (metering records peak prices) | criterion: 08 AC3 (costs labelled as metered, at the list rate) |
| adr §4 r1 f8, f11 (the release bar; Standard has no book set) | dropped: no tier takes real money locally; the launch gate's (Risk 9) |
| adr §4 r1 f2-f7, f10; r2 f2-f6; fix f1 | dropped: ADR 0004 structure, schema limits, image input, the bar's evidence and wording |
| arch §1 f3 (a row kept `closing`) | criterion: 06 AC3 (`closing` rows listed with no action) |
| arch §1 f2, f4, f5; §2 f1, f2; §8 f2-f5 | dropped: `billing`'s issuing and close, criteria of `f09-04`, `f09-05` (f09 plan); 06 only calls `resolveRefund` |
| arch §3 f2-f7, §4 f1-f3, §5 f2-f9, §7 f1-f2 | dropped: cost-model wording, gate-packet wording the owner answered (f3 honoured: every list found), a check on a done card |
| f11 §p5-09-plan-f11-admin (none yet) | this plan's own review findings go to `known-issues-f11.md` after review |

## Cards produced

- `board/todo/p6-f11-01-admin-gate.md` · `p6-f11-02-admin-refund-tests.md` · `p6-f11-03-tier-prices-and-limits.md`
- `board/todo/p6-f11-04-orders-and-order-page.md` · `p6-f11-05-admin-refunds-a-book.md` · `p6-f11-06-owner-refund-calls.md`
- `board/todo/p6-f11-07-overdue-orders.md` · `p6-f11-08-book-cost.md` · `p6-f11-09-admin-billing-country.md`
- `board/todo/p6-f11-10-admin-e2e.md`

## Risks and open questions

Each choice is owner-delegated 2026-12-28: recommended option (the owner's standing instruction, for the next bulk
review), options weighed.

| # | Risk or choice | Affects | Mitigation / who decides |
|---|---|---|---|
| 1 | **What of F11 the core holds.** (a) The card's four parts (guard, prices with maximum pages, T and K, refund, the order view) plus the map's core `admin` row's not-ended list and cost per book, the owner's refund calls `p6-f09-05` left to this plan, and the billing country `p6-f09-08` AC3 left to it; the wording screen later — **recommended**: every core hand-off gets a screen, N4's "the admin view lists" is checkable; (b) the four parts only — `resolveRefund` and `by: 'admin'` would have no caller, and a stopped refund no screen; (c) the whole map row with the 27 wordings — needs `p5-03`'s content-policy cards and feature 12's translations, neither planned | all | owner-delegated: (a) |
| 2 | **An admin refund past the provider's age mark** (AC24) in the core. (a) Refused with the reason, before anything is decided; AC24's credits come with the credits slice — **recommended**: no false "refund issued"; locally no payment is 6 months old; (b) decide it and let `billing` stop it, the owner closing it outside — the user is told "issued" for a refund that will not go; (c) build `ledger.addCredits` now — takes the credits slice into the core | 05 | owner-delegated: (a) |
| 3 | **The admin's own books** (AC19, AC25). (a) AC19 later (free orders bypass credits and previews, both later); 05 refuses a refund of an admin's own book now, as AC25 reads — **recommended**: the rule stays one rule; (b) allow it until AC19 — two rules over time. Spec p2-20.m12 (N4) for the coordinator | 05 | owner-delegated: (a) |
| 4 | **Where the admin refund is decided.** (a) `orders.adminRefund`, which owns the order's state and F3's refund and locks the order's row — **recommended**: F3's `JobEnded` handler and the admin are ordered by one lock (AC33, AC34); (b) `admin` calls `billing.refund` directly — no lock against a running order; (c) a `billing` call by order — `billing` does not know orders | 05 | owner-delegated: (a) |
| 5 | **Review depth.** 05 and 06 (refund) and 09 (the currency charged) at `xhigh`, authors Sonnet `high`, with 02's suite; 03 sets catalog data at `high` (`medium` author), as `f02-06` and `f09-06`; the rest at `high` | all | HANDOFF 2026-12-28 |
| 6 | **Concurrent planners.** `p5-03` (validator), `p5-04` (book types), `p5-06` (library) and `p5-08` (languages) will cut cards on `src/app` and `languages` after `f09-10` too. Overlaps: `p5-04` may make K per type in `catalog` (f03 KI §7 f2), against 03's per-tier K; `p5-03` owns the disclaimer wording and the judge's findings this plan leaves later; `p5-06` owns downloads, which the admin's book view gains later. **Coordinator:** order the plans' tails (01 depends on the last of theirs, or theirs on 10), and 03 after any `catalog` card of `p5-04`; re-run the exclusivity check | 01, 03 | coordinator |
| 7 | **Module-map edits for the coordinator, before 01 is claimed:** `admin` row: `guard(request)`, `act(request, action, target, fn)`, the routes and `admin_actions` columns as §Admin interface; `catalog` row: `tierTerms(tierId)`, `setTier(tierId, terms, {by})` (the named "setters for the admin"); `orders` row: `list({before, limit})`, `order(orderId)` with its fields, `notEnded(ageMinutes, {now})` with its fields, `adminRefund(orderId, adminId, {now})`, state `refunded-by-admin`; `metering` row: `itemsFor(bookId)`, `totalFor(bookId)` with their shapes; `billing` row: `refundableNow(paymentId, now)`; `languages`: the `admin-refund` notice kind. §Allowed calls: no new edge (`admin` already calls `accounts`, `catalog`, `billing`, `orders`, `metering`, `library`; `orders` calls `billing`, `generation`, `notifications`). §Core-first slice `admin` row: "prices with maximum pages, T and K; orders and an order's page; not-ended orders; cost per book; refunds and the owner's refund calls; billing country", with disclaimer wording moved to "later" (Risk 14) | 01-09 | coordinator |
| 8 | **The map's rule "an action for a user first reads `accounts.isErasing`"** needs a call no core card builds (deletion is later). `admin.act` holds the place: the deletion plan adds the read there | 01 | coordinator, with the deletion plan |
| 9 | **The admin can open Standard** (03), while ADR 0004 Decision 5 forbids a paying tier before its model clears the bar, and Standard has no book set (adr KI §4 r1 f8, f11). Locally no tier takes real money | 03 | the launch gate (f02 plan Risk 3) |
| 10 | **Edits outside this card's modules, for the coordinator:** SPEC §Left to Phase 4: AC24's credits refund against `payments-india` C6.4 (refund to the original method unless the payer asks), for the legal review (f11 m5); N4 and feature-10 AC32 for the admin's free books (spec p2-20.m12); `specs/INDEX.md` row 11's line count (269, unchanged); SIGN-OFF's delegated list gets this plan's Risks 1-4; `plans/feature-02-order.md` Risk 6 and `p6-f02-12`'s Out of scope now point to 04; `p6-f09-10`'s Out of scope sends `billing.recheck` to this plan, which leaves it to the deletion plan (Risk 11) | — | coordinator |
| 11 | **Later parts, and who carries them.** Feature 11's credits planning card, after feature 09's credits slice: AC8, AC11-AC13, AC19-AC22, the credits halves of AC23-AC25, AC15's full list. Its plan-slice card: AC9, AC10. Feature 10's plan: AC17's fixes, AC25's fix windows, AC26, AC32-AC34's fix parts. A wording card after `p5-03` and feature 12's translations: AC28-AC31, then AC18 (findings). The admin's downloads (AC14) after `p5-06`'s download card: now `p6-f08-09-admin-downloads`, and F8.13's files not made `p6-f08-10-admin-files-not-made` (f08 plan Risk 16). `billing.recheck` with account deletion. **Coordinator:** seed them when those slices are planned | later | coordinator |
| 12 | **Card size.** 05 adds a `billing` read, an `orders` call, a screen action and a notice: at the edge of a day; if it will not finish, split by the drift protocol (the decision, then the screen and notice) | 05 | implementer |
| 13 | The script reports 11 pairs outside this plan: among factory cards and `p0f-55-lean-review.m1-gathered` (module `projects/ebook-generator/specs`) against the planning cards, this one included | — | coordinator |
| 14 | **The map puts disclaimer wording in the core `admin` row**, and C6 applies from the first sale; this card leaves the wording screen later. Until it exists the wording is seed data in `content-policy` (`p5-03`'s plan), approved by the owner before launch (SPEC §Left to Phase 4) | — | coordinator, `p5-03` |
| 15 | **Signing in as the admin locally.** `p6-f02-01`'s stand-in user is not the owner address, so it is never admin; the owner signs in by email link through the local log (`p6-f01-04`, `-06`) with the configured address. No card adds a setting | 01, 10 | none |
