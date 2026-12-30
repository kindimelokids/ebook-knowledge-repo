# Known issues — architecture (part 2)

> The continuation of [known-issues-architecture.md](known-issues-architecture.md), which this card's record would
> have taken past 300 lines (it had 292). Same rule:
> Medium and Low review findings and map rulings on architecture documents, kept here instead of as cards
> (`factory/standards/review-loop.md` §Follow-up cards). Read when the code for the named module is planned or built.

## INDEX
1. [p6-f02-map-sync-2: rulings, and what each card does](#p6-f02-map-sync-2-rulings-and-what-each-card-does) — `orders`, `content-policy`, `billing`, `jobs`, `db`, `book-model`, `ai-text`, `validator`, `library`, `generation`, `edits`, `app`, `catalog`: `contentPolicy` and `draft`'s check, `refundUnclaimed`'s builder, `listFor` moved to f02-11, `content-policy`'s refusals and `draftsInForce`, `jobs` → `db` and `db.raw`, the schema check in `book-model` and a required `createdAt`, the lowest page count 24
2. [p6-f02-map-sync-2: open items](#p6-f02-map-sync-2-open-items) — `app`, `content-policy`, `db`, `jobs`, `library`, `book-model`, `ai-text`, `validator`, `generation`: the start-up draft check's two halves (`…m2-gathered` AC1, AC6); pool size UNVERIFIED; 18 card texts to bring level for `createdAt`
3. [p6-f02-map-sync-2 round 1, finding 5](#p6-f02-map-sync-2-round-1-finding-5) — `db`, `jobs`, `billing`: edits outside the card's `modules:` (07's `modules:`, the f02 plan), accepted by the coordinator
4. [p6-f02-06-catalog-quote round 2, finding 4](#p6-f02-06-catalog-quote-round-2-finding-4) — `catalog`: `account-deletion.md`'s `catalog_tiers` row does not say that `changed_by` is nulled at erasure
5. [p6-f02-07-per-book-payment round 1, findings 9 and 11](#p6-f02-07-per-book-payment-round-1-findings-9-and-11) — `billing`, `jobs`: the table `billing_event_ids` is in neither the map's `billing` Owns cell nor `account-deletion.md`; `jobs.lost` has no `jobs:lost:<slot>` key and no row in ADR 0002's queue table
6. [p4-a22-app-route-split round 1, findings 4-11](#p4-a22-app-route-split-round-1-findings-4-11) — `app`, `languages`, `orders`, `ui-kit`: `orders` not split has no Alternatives row; the map's `app` row still says "worker entry"; per-route known lists; who owns a shared key; code shared across routes; a module added after the claim; no AC table; B14 under `admin/orders`
7. [p4-a22-app-route-split round 2, findings 2-6](#p4-a22-app-route-split-round-2-findings-2-6) — `app`, `generation`, `validator`, `library`: the runtime `_wiring` files load under (no tsx hook in the worker); `setup()` calls in the worker entry; `register` order; every worker test loads every `_wiring` file; `f11-02 → f05-11` called outside the ADR but added by it
8. [p4-a22-app-route-split.f1-upstream-closure-proven round 1, findings 1-5](#p4-a22-app-route-splitf1-upstream-closure-proven-round-1-findings-1-5) — `app`, `languages`, `ui-kit`: the route split adds nothing to the chain; the M4 → M3 add only in the ADR, not in `p5-milestone-reorder`; the `ui-kit` option's 45 has no closure proof; `diff_up.py` on a drop whose card is done; two board commits named
9. [p4-a22-languages-only round 1, findings 1-7](#p4-a22-languages-only-round-1-findings-1-7) — `app`, `languages`: the claim-time 50 is 51 for the option chosen; who owns `catalogue/core`; `p5-milestone-reorder` AC2's fifth edge read literally fails AC1; `p6-f02-05…m1-gathered` AC2 cites the rejected `_wiring`; milestones.md and HANDOFF still name route folders; the whitelist read overstated; `measure.py` flag comments
10. [p6-f03-02-first-version-in-library round 1, finding 4](#p6-f03-02-first-version-in-library-round-1-finding-4) — `library`: the map's `library` row and `account-deletion.md` do not name `originRef`'s shape, the table `library_seals` or the columns `origin_job` and `origin_attempt` (`checkRecord` added 2026-12-30; `p6-f02-07-per-book-payment.m2-gathered` finding 4)
11. [p6-f02-05-topic-refusal-on-form round 1, findings 7 and 8](#p6-f02-05-topic-refusal-on-form-round-1-findings-7-and-8) — `orders`, `app`: the map's `orders` row omits `parseForm`, `GoOn`, `FormState`; `AI_LIVE` has no row in the surface §Settings
12. [p6-f03-03-placeholder-pictures round 1, finding 1](#p6-f03-03-placeholder-pictures-round-1-finding-1) — `images`, `generation`: the map's `images` row and the plan's `images.make` row omit `assetId`, the `ok` tag, the failure shape and five exports; fix the map and plan rows before `p6-f03-10` is claimed
13. [p6-f02-shared-test-postgres round 1, finding 5](#p6-f02-shared-test-postgres-round-1-finding-5) — `app` (ADR 0010): Decision 6 and E8 still say `startTestPg()` starts a cluster of its own and `stop()` deletes it
14. [p6-f02-08-form-complete-and-pages: `orders` shapes](#p6-f02-08-form-complete-and-pages-orders-shapes) — `orders`: the map's `draft` row has no `incomplete` refusal, and `tiers`, `draftOf` are not in it
15. [p4-a23-images-settings-adr round 1, findings 1-5](#p4-a23-images-settings-adr-round-1-findings-1-5) — `images`, `metering`, `ai-text` (ADR 0012): "never mixes two rates" holds only for rows written after a reset; `@img/sharp-wasm32` not weighed; E1's formula omits the epsilon; no install-script record, the implementer's 2 s left out; no AC table, INDEX row's section name
16. [p6-f02-map-test-file-rows round 1, finding 3](#p6-f02-map-test-file-rows-round-1-finding-3) — `app`: the map's test-files rule gives a planner no way to find an existing test file a behaviour change breaks (`p6-f02-08`'s stop)
17. [p6-f02-map-test-file-rows round 2, findings 1-2](#p6-f02-map-test-file-rows-round-2-findings-1-2) — `app`: clause (d) misses that `start-up-database.test.ts` also names the four tables; (c) and (d) paths lack the `ebook-app/` prefix
18. [p5-generation-interface-decisions round 2, findings 1-2](#p5-generation-interface-decisions-round-2-findings-1-2) — `app`: the plans' phase tables and exclusivity maps have no `src/worker`; `p6-f03-worker-adapters` reaches no other `src/worker` card by `depends_on`

## p6-f02-map-sync-2: rulings, and what each card does

Source: card `p6-f02-map-sync-2` (AC1-AC8; AC7 and AC8 the coordinator's, from `p6-f03-01` and `p6-f02-06` round 1),
2026-12-29, revised after its round 1; the architect, from ebook-app master `ebe800b` and the branches
named in [module-map-choices.md](module-map-choices.md) A23-A27. Not review findings: the map's decision on each point,
the alternative it beat, and the card that builds it. **No ruling needs a change to `tests/f02-pay` or `tests/f02-quote`.**

Modules: `orders`, `content-policy`, `billing`, `jobs`, `db`, `book-model`, `ai-text`, `validator`, `library`, `generation`, `edits`, `app`, `catalog`.

| AC | Map decision (row) | Rejected, and why | Builds it | Suites |
|---|---|---|---|---|
| 1 | `createOrders({…, contentPolicy?})`, the `content-policy` instance; `draft` itself runs `checkTopic(topic, lang, {orderRef})` and keeps the outcome with the form, re-checking only on a changed topic or language or a kept `unavailable`; `accept` refuses an order with no clear outcome (`orders`; A26) | the route checks and hands the result to `draft` (a route can skip it; the 14 orders tests fail); `policy` (edits `support.ts:178`); `contentPolicy` required (breaks `tests/f02-quote/support.ts:109`, which passes none) | `p6-f02-05` (`draft`'s check), `p6-f02-10` (`accept` fail-closed) | unchanged: f02-pay passes `contentPolicy`; f02-quote passes none and never calls `accept` |
| 2 | `p6-f02-11`'s handler claims and accepts; a second payment for an accepted order stays `unclaimed`; `p6-f09-09` adds the `refundUnclaimed` call; the `isClosing` branch is the deletion plan's (`orders` Subscribes to; `billing` row names `claim` 07, `refundUnclaimed` 09-09) | keep the row as it was (11's implementer would build a refund its Out of scope excludes, or fail review against the map); have 07 build `refundUnclaimed` unused (dead code, its tests moved to `p6-f09-02` AC6) | `p6-f02-11`, `p6-f09-09` | unchanged: `orders-pay.test.ts:215` allows `unclaimed` or `refund-owed` |
| 3 | `listFor(userId)` moves to `p6-f02-11`, row 6's shape, a field not yet known `null`; `p6-f08-05` and `-06` read it (`orders` row; f08 plan §Library interface row 6, Risk 13) | leave it in `p6-f08-05` (11's AC1 fails: `orders-pay.test.ts:33`, `worker-kill.test.ts:64, :101` call it); rewrite those tests over `order(orderId)` (a test card for a suite already merged) | `p6-f02-11` | unchanged |
| 4 | `createContentPolicy({ai, now})`; `disclaimer` and `draftsInForce` answer `{error: 'invalid-input', field: 'at'}`, never throw; `setDisclaimer`'s refusals `{error: 'invalid-input', field}` and `{error: 'invalid-text', rule, field}`; `policy_disclaimers` append-only by row triggers (002) and a truncate statement trigger (003); start-up calls `draftsInForce` (A25; surface §Settings) | `disclaimer` throwing on a bad `at` (one module, two failure styles; a caller in `generation` would crash an attempt); the map's `{refused}` form (renames built, tested code for uniformity only; `{error: 'no-wording'}` is already the row's); for start-up see A25 | built: `p6-f04-01` and its `.m1-gathered` (merged at `721b23a`); the web process's start-up call: `p6-f04-01-dated-disclaimer-wording.m2-gathered` AC1 (`src/instrumentation.ts` `register`); the worker entry's: the same card's AC6 | none touched |
| 5 | `jobs` → `db`, the one same-rank edge; `db.raw(sql, args?) → [{command, rowCount, rows}]`, never in a `db.tx`; pg-boss built over `db.raw`, `send` in a tx over `db.query` (`db`, `jobs` rows; Allowed calls; A23). No ADR change: ADR 0002 Decision 3 already needs the edge | pg-boss's own pool (no URL reaches `createJobs` in the suite; a second pool outside `db`); renumber `db` (every rank shifts); the caller passes its transaction (a vendor type in `db`'s `index.ts`) | `p6-f02-07`, which adds `ebook-app/src/modules/db` to its `modules:` (done on its card by this card) | unchanged: `support.ts:57` checks `db`'s five members and allows more |
| 7 | `book-model` gains `schemaProblem`, `unsupportedKeyword`, `strictSchema`, type `JsonSchema`, and `versionTime(ms)`, the one place the `+05:30` offset is written; `ai-text` may call `book-model`; `validate(content, createdAt)`, the year at the offset written in `createdAt`; `freeChecks`' `ctx.createdAt` **required**, a missing or malformed one failing the `schema` check, never `not-checked` (coordinator decision 2026-12-29, round 1 High 1); `addVersion(…, {originRef, createdAt})`, stored, never stamped (A24) | see A24: the check kept in `ai-text`; a third module; `library` stamping; UTC; for `createdAt`: optional with `not-checked`, the year rule alone skipped, `unavailable` | the move: `p6-f03-01`'s round-1 fix (coordinator); `versionTime`: `p6-f03-book-model-version-time` (seeded by this card; `p6-f03-10` depends on it); `ctx.createdAt`: `p6-f03-06`; `addVersion`'s `createdAt`: `p6-f03-02`; the maker's stamp: `p6-f03-10`, passed to both calls by `p6-f03-11` | none on master; `p6-f03-01`'s own tests follow its fix |
| 8 | A book's lowest page count is one product-wide constant, 24, in `catalog`'s code, never from the seed or a table; every tier's span is 24 to `maxPages`; `setTier` has no `minPages` field (`catalog` row; A27; coordinator decision 2026-12-29, owner-delegated) | a per-tier `min_pages` column seeded from `seed.json` (an unseeded production database has none, and the five-field `setTier` cannot give one); a sixth `setTier` field (an f11 interface change nobody asked for) | `p6-f02-06` (its round-1 fix) | unchanged: `catalog-quote.test.ts:36-46` accept 24 and refuse 23 |

AC6: `p6-f02-07` and `p6-f02-11` already name this card in `depends_on` (coordinator edits, 2026-12-29). The `book-model`
→ `ai-text` import found on `p6-f03-01` (rank 0 → 2) is removed by A24; no ruling here adds an upward edge.

## p6-f02-map-sync-2: open items

Source: card `p6-f02-map-sync-2`, 2026-12-29, the architect. For the coordinator, who cuts or edits the cards named.

Modules: `app`, `content-policy`, `db`, `jobs`, `library`, `book-model`, `ai-text`, `validator`, `generation`.

| # | Item | Carrier |
|---|---|---|
| 1 | The start-up call of `content-policy.draftsInForce` (A25, surface §Settings) has two halves. The web process's, in `src/instrumentation.ts` `register`, is `p6-f04-01-dated-disclaimer-wording.m2-gathered` AC1 (seeded at `a5a2bc00`). The worker entry's is the same card's AC6 (added at `ad8a41ab`): the check becomes one exported `content-policy` function, which the card creating the worker entry calls; no second card or guard (its name enters the map row when built, rule 7). Before the first sale (C6) | `p6-f04-01…m2-gathered` (AC1, AC6); settled, kept for the record |
| 2 | `db.raw` shares the app's pool with every handler's `db.tx`. The worker's summed queue concurrency (ADR 0002 §Queues) plus pg-boss's own fetches may exceed `pg`'s default pool of 10, and a handler holding a client while pg-boss waits for one would stall. UNVERIFIED: the reviewer's throwaway ran the pay suite green, at test scale only | `p6-f02-07` measures it or sizes the pool from the queue table, and says which in its handoff |
| 3 | Every open card whose `freeChecks` or `addVersion` call (or test of it) lacks `createdAt`, now required (grep of `board/todo`, 2026-12-29): `p6-f03-02` (AC2's `addVersion(…, {originRef})`), `p6-f03-06`, `p6-f03-07`, `p6-f03-10` (stamps it with `versionTime`), `p6-f03-11` (AC2, AC3), `p6-f04-03`, `p6-f04-04`, `p6-f04-05`, `p6-f04-06`, `p6-f04-07` (`addVersion`), `p6-f04-08`, `p6-f04-09`, `p6-f04-11`, `p6-f08-01`, `p6-f08-03` (AC3), `p6-f08-08` (AC4, the raced-kind call), `p6-f12-01`, `p6-f12-02`. Each has a dated handoff-log note from this card; no criterion or `modules:` changed | coordinator edit of those cards' ACs |
| 4 | A24 follows an unmerged branch, `p6-f03-01` (round 1 High 1 and Medium 2, its fix pending). If its fix changes an interface, the map is changed again (rule 7). `p6-f04-01…m1-gathered`'s interface is merged (`721b23a`); its `.m2-gathered` must keep it or change the map | `p6-f03-01`'s and `p6-f04-01…m2-gathered`'s reviewers |
| 5 | `p6-f08-05`'s Goal ("It adds `orders.listFor`") and `p6-f08-06`'s dependency line still say 05 builds `listFor`; this card left a dated note in each handoff log instead of editing their text | coordinator, when either is next edited |

## p6-f02-map-sync-2 round 1, finding 5

Source: `board/*/p6-f02-map-sync-2.md` §Review, round 1 (2026-12-29, a fresh `reviewer-architecture`, Opus 5.5 high, FAIL).
Copied word for word. **Accepted, not reverted** (coordinator, 2026-12-29, in the message that sent the round-1 fixes):
the `p6-f02-07` `modules:` edit and the f02 plan's row 4 and `m/db` exclusivity row are coordinator-sanctioned.

Modules: `db`, `jobs`, `billing` (`p6-f02-07`'s modules).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | board/todo/p6-f02-07-per-book-payment.md `modules:`; plans/feature-02-order.md row 4 and the `m/db` exclusivity row | **Edits outside this card's `modules:`** (which holds only module-map.md, module-map-surface.md and known-issues-architecture.md). One kind has no AC behind it: changing another card's `modules:` front matter and the f02 plan's phase and exclusivity rows. AC5 names only module-map.md and the surface file, and claim-protocol §Module exclusivity leaves re-cutting to the planner. Both edits are recorded (07's log, this card's log). The other edits are allowed or harmless: the f08 plan's row 6 and Risk 13 (AC3 asks for them); module-map-choices.md (AC7 names it); part 2 and INDEX.md (follow from the 300-line rule); dated notes on 02-05, 02-11, 08-05 and 08-06 (log lines only, recorded). | No failure scenario identified: 07 is unclaimed and no other open card holds `ebook-app/src/modules/db`. The standard is still broken. |

## p6-f02-06-catalog-quote round 2, finding 4

Source: `board/*/p6-f02-06-catalog-quote.md` §Review, round 2 (2026-12-29, a fresh `reviewer-code`, Opus 5.5 xhigh, PASS).
Copied word for word. Recorded 2026-12-29.

Modules: `catalog`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low (document, not code) | knowledge-repo architecture/account-deletion.md:35 | The `catalog_tiers` row says "nothing to erase ... no user or book in them". But `catalog_tiers.changed_by` holds the admin's id (migration :10), and `eraseUser` now nulls it (index.ts:172). The handoff log routed this edit to p6-f02-map-sync-2, which is in `done/` and did not make it. The code meets the rule's intent: no user id is left after erasure. | Someone writing account-closure tests reads :35, asserts that `eraseUser` leaves `catalog_tiers` untouched, and that test fails against correct code. Or a reviewer flags the update as a breach of rule 8. |

## p6-f02-07-per-book-payment round 1, findings 9 and 11

Source: `board/*/p6-f02-07-per-book-payment.md` §Review, round 1 (2026-12-29, a fresh `reviewer-code`, Opus 5.5 xhigh, FAIL on
Highs 1 and 2, fixed on the card). Copied word for word. Recorded 2026-12-29, for whoever syncs the map and ADR 0002.
The map is not edited by this entry.

Modules: `billing`, `jobs`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 9 | Medium | src/modules/billing/migrations/001-payments.sql:25-30 | The new `billing_event_ids` table is sound, but it differs from the map and has no row in account-deletion.md (rule 8). | Sound: its primary key spends each event id once across all payments, inside the handling transaction. An id list on `billing_payments` (the map's wording) could not do that without a lock across payments. But the map's `billing` Owns cell and account-deletion.md still name only `billing_payments`, so a deletion or planning card would miss the table. It holds an event id, a payment id and a time, so there is nothing to erase. Needs a map sync. |
| 11 | Low | pg-boss/index.ts:154, 160 | `jobs.lost` is sent by `boss.schedule` with no `jobs:lost:<slot>` key (ADR 0002 "Every timed duty", map `jobs` row), and its settings have no ADR row. | The missing key causes no failure: pg-boss sends once per slot (E5), and a sweep pass is idempotent. The settings (5 retries, 60 s, no backoff, concurrency 1, expiry 900 s, 10 years) are workable; the dead letter is the unsound part (row 3). The ADR 0002 queue row and the map need syncing (known-issues-architecture §p6-f02-map-sync r2 finding 3). |

## p4-a22-app-route-split round 1, findings 4-11

Source: `board/*/p4-a22-app-route-split.md` §Review, round 1 (2026-12-29, a fresh `reviewer-architecture`, Opus 5.5 high,
FAIL on Highs 1-3, fixed in ADR 0011 round 2). Copied word for word; line numbers are those of the round 1 files. Recorded
2026-12-29 by the coordinator's instruction, for the planner step that re-modules the screen cards (ADR 0011 Follow-ups)
and whoever syncs the map with ADR 0011 once it is accepted. Finding 5 still stands after round 2: the map's `app` row and
§Allowed calls say "in the worker entry"; ADR 0011 Decisions 3-4 put the subscriptions in `_wiring/<module>.ts`, which the
worker entry calls.

Modules: `app`, `languages`, `orders`, `ui-kit`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | `adr/0011-app-route-split.md:138-148` | Not splitting `orders` is recorded only as "the next lever … not this ADR's" (`:136`, Revisit `:174`). It has no row in Alternatives rejected with a reason and a trigger, even though `orders` (26 open cards) causes 4 of the 6 shared-entry links in the measured chain. | A reader of the table cannot tell why the bigger remaining serialiser was left alone, or what would reopen it. |
| 5 | Medium | `architecture/module-map.md:89`, `:118` (row `app`) | AC4 says the map must say the same as the ADR. The `app` row and §Allowed calls still say subscriptions are registered "in the worker entry, each once (A19)". Decision 3 moves them into `_wiring/<subscriber>.ts`. Only §Files no module owns carries the "takes effect" note. | An implementer follows map row `app` and the log note on `p6-f02-11`, registers `billing.on(...)` in the worker entry, and a later card adds the same subscription in `_wiring/orders.ts`. The handler is registered twice. |
| 6 | Medium | `adr/0011-app-route-split.md:99-100`; `measure.py:10` | The prose says `p6-f02-01-order-form.m2-gathered` writes one `conditionals.known.ts` per route folder, held by the route entry. The script models it as a single `src/app/conditionals.known.ts`, and the route table leaves the card out (AC1: "which feature's cards hold it"). Under the prose rule, the card holds `src/app/new` and `src/app/sign-in`. | Once the planner re-modules it by the prose rule, it collides with the 7 `new` holders and the 2 `sign-in` holders, which the measured chain does not include. |
| 7 | Medium | `adr/0011-app-route-split.md:44-51` | It is unclear who owns a new shared key. `core/` holds "words no one feature owns (`nav.*` …)", but also "a word belongs to the feature of the card that adds it". No card's entry names `catalogue/core`. | Two cards that each add a nav entry (for example f03-14 notices and f09-08 billing) either both edit `core/` without naming it, or put `nav.*` keys in different feature folders. That gives an unnamed shared file, or a duplicate key that only the planned no-duplicate test catches. |
| 8 | Medium | `adr/0011-app-route-split.md:26-61` | There is no rule for code shared across routes: a server action or component in one route folder imported by another (for example `pay/` importing from `new/`, or `admin/orders` reusing `orders/` parts). Decision 2 covers only files directly in `src/app` and a route's own `layout.tsx`. | A card that edits a file in a route folder it does not hold must stop and release. This is an accepted cost (`:105-106`), so no failure beyond that was identified. |
| 9 | Medium | card `p4-a22-app-route-split.md` handoff log; `factory/standards/claim-protocol.md` §Module exclusivity | The author added `prototypes/app-route-split` and `prototypes/INDEX.md` to `modules:` after claiming, instead of stopping and releasing to `todo/` for the planner to re-cut, as §Module exclusivity requires. The deviation is recorded in the log. No in-flight card held either path between the claim (`014ae040`) and the work commit (`b525d49d`); I checked both commits. | No failure happened. Still, a card holding `prototypes/INDEX.md` claimed in that 11-minute window would have run alongside this one. The card's seed missed a prototype the architect's §Output requires. |
| 10 | Medium | card `p4-a22-app-route-split.md` §Pre-flight | The AC-to-evidence table that `review-loop.md` §Pre-flight requires is missing. | The reviewer has to hunt for the evidence of each AC. This round spent its time doing that. |
| 11 | Low | `adr/0011-app-route-split.md:84` | B14 ("admin users and books" in the design) and B15 are put under `admin/orders` (author). The folder name does not match the screen it holds. | A later card looking for B14's route by its design name will not find it. |

## p4-a22-app-route-split round 2, findings 2-6

Source: `board/*/p4-a22-app-route-split.md` §Review, round 2 (2026-12-29, a fresh `reviewer-architecture`, Opus 5.5 high,
FAIL on High 1, split into `p4-a22-app-route-split.f1-upstream-closure-proven`). Copied word for word; line numbers are
those of ADR 0011 at round 2. Recorded 2026-12-29 by the coordinator's instruction, for `p6-f02-11` and `p6-f03-12`
(the worker entry and start-up) and whoever builds `src/app/_wiring/` under ADR 0011 Decisions 3-4.

Modules: `app`, `generation`, `validator`, `library`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | `adr/0011-app-route-split.md:40-47` (Decision 4) | Decision 4 does not say which runtime the `_wiring` files must load under. The worker loads them with Node itself, unbundled. ebook-app `src/instrumentation.ts` already records that Node cannot load `orders/index.ts`, because it re-exports a `.tsx` screen. `npm test` and `worker-kill.test.ts` start the worker with `--import ./test/helpers/tsx-register.ts`, which can load `.tsx`. | A card writes `_wiring/orders.ts` importing `modules/orders/index.ts`. Its tests pass under the tsx hook, but a worker started without the hook fails to import the file and does not start. The first local end-to-end run catches it. |
| 3 | Medium | `adr/0011-app-route-split.md:3-4` (Decision 3), `:40-47` (Decision 4); card `p6-f03-12` AC6 (added in `cdf3b681`, after the `e9b1a60a` measurement) | `p6-f02-11` AC5 has the worker entry run the same `setup()` calls as `instrumentation.ts`. `register(ctx)` covers instances, subscriptions, queues and schedules, not `setup()`. `p6-f03-12` now adds `validator`, `library` and `generation` setup to start-up, but it is mapped only to `_wiring/generation.ts` and `instrumentation.ts`. | f03-12 either edits `src/worker/index.ts` without naming it, which is round 1's High 3 again for one card, or the worker never runs those three `setup()` calls. |
| 4 | Medium | `adr/0011-app-route-split.md:42-45` | `register` calls run in file-name order. The `tests/f02-pay` worker harness shows that subscribers of one event run in the order they were registered ("registered before orders'"). The ADR does not say whether `register` calls must work in any order. No failure scenario identified for a specific pair. | If two modules ever subscribe to one event, renaming a `_wiring` file silently changes which handler runs first. |
| 5 | Medium | `adr/0011-app-route-split.md:42-45`; card `p6-f03-worker-adapters` AC1 | Every test that starts the worker entry loads every `_wiring` file, because the folder read is fixed to `src/app/_wiring`. f03-12 AC5 makes start-up stop when the `images` setting is unset. Not specific to the folder read: the rejected option has the same property. | If f03-12 lands after f03-worker-adapters, f03-12's full test run fails `test/worker-adapters.test.ts`, a file f03-12 does not hold. |
| 6 | Low | `adr/0011-app-route-split.md:135-136` vs `:151` | `f11-02 → f05-11` is called one of three M4 → M3 edges left "outside this ADR", but the ADR's own Add 12 list adds it as a direct edge. The ordering already existed transitively. | A reader of the Consequences thinks the ADR adds no M4 → M3 edge, though `p5-milestone-reorder` AC1 forbids one. |

## p4-a22-app-route-split.f1-upstream-closure-proven round 1, findings 1-5

Source: `board/*/p4-a22-app-route-split.f1-upstream-closure-proven.md` §Review, round 1 (2026-12-29, a fresh
`reviewer-architecture`, Opus 5.5 high, PASS). Copied word for word; line numbers are those of ADR 0011 and the prototype
at that round. Recorded 2026-12-29 by the coordinator's instruction. Finding 1 led the coordinator to narrow ADR 0011 to
`languages` only (card `p4-a22-languages-only`), which also takes up findings 2 and 3; for the planner of the re-module
step and `p5-milestone-reorder`.

Modules: `app`, `languages`, `ui-kit`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `adr/0011-app-route-split.md:122-126` (Accepted costs), `:170-171` (Alternatives), `:185` (E1) | The committed `measure.py` shows that the `src/app` route split adds nothing to any measure this ADR states. I ran `derive(0,1,0)` in scratch: `languages` per feature with `src/app` kept whole gives 47 on `depends_on`, 51 in the claim-time model, 34 of 42 `src/app` cards and 74 of 142 open cards starting earlier, and 25 on the M1-M3 subgraph. Those are the same numbers as the decision. Its only measurable effect is 165 against 177 overlapping, unordered pairs, which is a claim-time count and not a chain number. The Alternatives table has "Split `src/app` only" but not "split `languages` only, keep `src/app` whole". "What remains: 34 of the 42 `src/app` cards … start earlier" reads as a gain from the route split. | At the bulk review the owner accepts the route split believing it buys 52 → 47. The planner then re-modules 42 cards to about 30 route entries and fixes route names ahead of the cards. Every unforeseen route file makes a card stop and release. All of this is for no chain gain in the committed measurement. Graded Medium because the `src/app` decision is the parent's passed scope; see Notes. |
| 2 | Medium | `adr/0011-app-route-split.md:131-135`, `:153-157`; `board/todo/p5-milestone-reorder.md` AC2, AC5 | The M4 → M3 add `f11-09 → f04-12` is handed over only in the ADR text. `p5-milestone-reorder` AC2 lists `f04-11 → f11-09`, not `f04-12`. Its AC5 seeds the re-module card with no mention of the edge list, `diff_up.py` or a re-derive. The add only exists once that re-module card applies the list. That card waits on ADR acceptance and `p0f-65`, while the reorder must be done before M2 closes. So the reorder will probably run first, and its AC1 script will not see the add. | The reorder removes `f04-11 → f11-09`. Later the re-module card applies README §Edge list as written and adds `f11-09 → f04-12`. M3's `f04-12` then waits on M4 admin work again, and no card re-orders it. What prevents this today: `diff_up.py` stops with an AssertionError on the dropped edge that is now missing, and ADR :157 says to re-derive. |
| 3 | Medium | `adr/0011-app-route-split.md:56-60` (Decision 6), `:172`, `:185` | The ui-kit option's "45" has no closure proof. Its derived list is drop 4 and add 4, not "one dropped edge": it drops `f09-10 → f11-01` and adds `f01-07 → f11-01`, `f09-06 → f11-03` and `f09-10 → f11-04`. It also leaves 22 losses that are not in any README table: f08-01 and f11-01 lose f09-02 and f09-04..10, and f11-03 loses f09-02, -05 and -07..10. `diff_up.py` has never run against that list. | Decision 6 says "the owner may take the 2 cards". If the owner does, the planner has no committed edge list or whitelist for that option, and `diff_up.py` checks only README's single list. |
| 4 | Low | `prototypes/app-route-split/diff_up.py:44-45` | It tolerates a whitelist row whose card is now done, but not a dropped edge whose card is now done. A drop whose card is done ends in a bare `AssertionError`, with no message telling the planner to re-derive with `measure.py -v`. | Once f02-12 (M2) is done, a planner running the Follow-up gets `AssertionError: ('drop of a missing edge', 'f02-12', 'f03-04')` and nothing saying what to do next. |
| 5 | Low | `adr/0011-app-route-split.md:24` against `prototypes/app-route-split/README.md:11` | The ADR's numbers are over the board "after `15671f2c`", the README's over the board "after `8f22b202`". | Small drift that confuses a reader. Both give 142 open cards and the same results today. |

## p4-a22-languages-only round 1, findings 1-7

Source: `board/*/p4-a22-languages-only.md` §Review, round 1 (2026-12-29, a fresh `reviewer-architecture`, Opus 5.5 medium,
PASS). Copied word for word; line numbers are those of ADR 0011 and the cards at that round. Recorded 2026-12-29 by the
coordinator's instruction. Findings 3, 4 and 5 touch other cards and plans: finding 3 is **for `p5-milestone-reorder`**
(its AC2 fifth-edge sentence and AC5 quote), finding 4 **for the `p6-f02-05-topic-refusal-on-form.m1-gathered`
implementer** (its AC2 cites the rejected `_wiring` and the old Decision 2), finding 5 **for the next planner**
(`plans/milestones.md` §Next speed lever and HANDOFF's 2026-12-29 route-split row still name route folders). Findings 1,
2, 6 and 7 are for whoever next edits ADR 0011 (it is `proposed`) or the prototype.

Modules: `app`, `languages`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | adr/0011-app-route-split.md Consequences ("54 → 50") and E1; prototypes/app-route-split/README.md §Results row "the decision" | The decision's claim-time figure of 50 only holds if no card that wires a subscription names the worker entry. That is true only under the folder read, which this ADR rejects. Decision 2 keeps wiring "in the worker entry" (`src/worker`, outside `src/app`), and that is the `-a` row: 47 / **51** / 25. I re-ran it on the board at `d5a54c65` and got 51. The Alternatives row for `_wiring` itself says the folder read is what gives 50. | At the owner's bulk review the claim-time gain reads 54 → 50. For the option actually chosen, the ADR's own measurement gives 54 → 51. The depends_on (47) and M1-M3 (25) figures are not affected. |
| 2 | Medium | adr/0011-app-route-split.md:30-33 (Decision 1) | The `core/` ownership rule is unclear. `core` is said to hold `nav.*`, `notfound.*` and `error.*`. But "a word belongs to the feature of the card that adds it", and the measurement gives `catalogue/core` to `p6-f12-08` only. Nothing says whether a later card may add a `nav.*` or `error.*` key, or which folder it goes in. | An f01 or f08 screen card adds a navigation or error word. Its implementer follows Decision 1's list and puts it in `catalogue/core`, which the card does not hold and `p6-f12-08` does. Either the card has to stop and release, or it edits a folder it never claimed. |
| 3 | Medium | board/todo/p5-milestone-reorder.md:44-47 (AC2, the fifth-edge sentence) | It is unclear which edge "AC1's script is run with that edge added" means. If it is the ADR's add (`f04-12` depends on `f11-09`), AC1 cannot pass, because that edge is itself an M3 card waiting on an M4 card. | The planner applies the ADR's add literally, sees AC1 fail, and uses AC2's escape route of moving `p6-f04-12` to M4. That shrinks M3 instead of re-ordering it. AC5's seeded quote has a similar slip: "this card's re-ordering" inside it would refer to the re-module card, not to `p5-milestone-reorder`. |
| 4 | Medium | board/todo/p6-f02-05-topic-refusal-on-form.m1-gathered.md:40, 52 (AC2) | Not in this card's `modules:`. That card's AC2 assumes ADR 0011 puts composition in `_wiring/orders.ts` and `_wiring/content-policy.ts`, and it cites "Decision 2" as a list of allowed glue files. After this card, Decision 2 means "`src/app` stays whole" and `_wiring` is rejected. | Its implementer works AC2 against a decision that no longer exists, for example by creating `_wiring` files. This goes to known-issues or the coordinator, because the card is outside this one's scope. |
| 5 | Low | plans/milestones.md:272-278 (§Next speed lever); board/HANDOFF.md:229 | Both still describe naming route folders as the planned lever. Neither file is in this card's `modules:`. | A planner reading milestones.md expects screen cards to be re-moduled to route folders. That conflicts with `p5-milestone-reorder` AC5's languages-only re-module. |
| 6 | Low | adr/0011-app-route-split.md E5; README §Whitelist | "The f1 round 1 reviewer read all of them" is not true of `f04-01.m3`, newly lost by `f04-11` and `f12-01`. | Nothing breaks: I read both rows. `f04-01.m3` only names `test/instrumentation.test.ts`, and neither card relies on it. The sentence still overstates what was checked. |
| 7 | Low | prototypes/app-route-split/measure.py:5, 22, 26 | The comments still say "Decision 4's rejected option" for `-a` and "Decision 8" for `-s`. In the narrowed ADR, `-a` is an Alternatives row and `-s` is Decision 4. | A re-module planner who follows a flag to "Decision 8" finds no such decision. |

## p6-f03-02-first-version-in-library round 1, finding 4

Source: `board/*/p6-f03-02-first-version-in-library.md` §Review, round 1 (2026-12-29, a fresh `reviewer-code`, Opus 5.5 high, FAIL on
High 1, fixed on the card). Copied word for word. Recorded 2026-12-29, for whoever syncs the map and `account-deletion.md`.
The map is not edited by this entry. The card's choices: `originRef` is `{jobId, attempt}`; the check record is `checkRecord` in the last
options object `{originRef, createdAt, checkRecord}`; tables `library_seals` and columns `origin_job`, `origin_attempt` on `library_versions`.

Modules: `library`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | `src/modules/library/library.ts:17` vs module-map row `library` (your questions 2 and 3) | The public interface differs from the map, and rule 7 says such a change is a map change. The map does not give `originRef`'s shape, now `{jobId, attempt}`, though that does match plan §Generation interface ("job and attempt"). `checkRecord` is passed in the last options object, but the map's `addVersion` has no slot for it even though the map says the check record is stored. The new table `library_seals` and the columns `origin_job` and `origin_attempt` are missing from the map and from `account-deletion.md` (rule 8). | The design is sound. An author coding from the map would leave out `checkRecord`, and `tsc` would catch that cheaply. A future `library.eraseUser` (feature 08) written from `account-deletion.md`'s row would delete `library_books` while `library_seals` still references it. The foreign key would refuse, and the erasure step would fail. The coordinator should sync the map row and the account-deletion row. |

Status 2026-12-30 (`p6-f02-07-per-book-payment.m2-gathered`): the map's `addVersion` now carries `{originRef, createdAt, checkRecord}`. Still open:
`originRef`'s shape, `library_seals` (Owns and `account-deletion.md`), `origin_job`, `origin_attempt`. That card's round 1, finding 4 (Low), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | architecture/module-map.md:56 (`library` Owns) and :11 (header); account-deletion.md:49; ebook-app master `library/migrations/001-library.sql:38` | The header says the `library` row was "read against ebook-app `9156ba0`", but `library_seals`, which is on master, is still missing from Owns and from account-deletion. This is already recorded in known-issues-architecture-part2 §10 (finding 4). The card fixed the `checkRecord` half of that finding and neither updated the entry nor closed the seals half. | Someone writing `library.eraseUser` from account-deletion deletes `library_books` while `library_seals` still references it, and gets an FK violation. The header claim suggests the row is complete. |

## p6-f02-05-topic-refusal-on-form round 1, findings 7 and 8

Source: `board/*/p6-f02-05-topic-refusal-on-form.md` §Review, round 1 (2026-12-29, a fresh `reviewer-code`, Opus 5.5 high, FAIL on Highs 1-2,
fixed on the card). Copied word for word. Recorded 2026-12-29 for whoever syncs the map and the surface; neither is edited by this entry.
Findings 3, 5 and 6 are the card `p6-f02-05-topic-refusal-on-form.m1-gathered`.

Modules: `orders`, `app`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 7 | Medium | `src/modules/orders/index.ts:2-4` | New public exports `parseForm`, `GoOn`, `FormState` are not in the map's `orders` row (map rule 7). No failure scenario identified. | The next `orders` card plans from a map that omits a public function the server action depends on. |
| 8 | Low | `src/app/ai.ts:10` | The setting `AI_LIVE` is the card's to name (surface §Settings allows that), but it has no row in `module-map-surface.md` §Settings. | Someone looking up local text-AI settings in the surface will not find it. |

The card's choices: `orders` exports `parseForm(input) → FormState | null`, type `GoOn`, type `FormState`; `OrderFormScreen({lang, goOn?})`;
the setting `AI_LIVE=on` (in `APP_MODE=local` only) asks for the real text AI, and `test/helpers/server.ts` blanks it and the AI keys for every test app.

## p6-f03-03-placeholder-pictures round 1, finding 1

Source: `board/*/p6-f03-03-placeholder-pictures.md` §Review, round 1 (2026-12-30, a fresh `reviewer-code`, Opus 5.5 high, PASS). Copied word for
word. Recorded 2026-12-30 for whoever syncs the map and the plan: **fix the map and plan rows before `p6-f03-10` is claimed.** Neither is edited by
this entry. The card's choices: `make` answers `{ok: true, assetId, bytes, standIn}` or `{ok: false, failure: {kind: 'failed', placeRef, attempt, reason}}`;
`images`' public `index.ts` exports `setup`, `connect`, `close`, `presets`, `styleGuide`, `make`, `settingsFromEnv` and `fakeAdapter`. Findings 4-7 are the
card `p6-f03-03-placeholder-pictures.m1-gathered`; findings 2 and 3 are the card `p4-a23-images-settings-adr`.

Modules: `images`, `generation`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/images/types.ts:28; architecture/module-map.md:56 (`images` row); plans/feature-03-generation.md §Generation interface row `images.make` | Map drift (map-sync). `make` returns `{ok: true, assetId, bytes, standIn}` or `{ok: false, failure}`. The map row and the plan say `{bytes, standIn}` or a typed failure, with no failure shape. The row also leaves out `setup`, `connect`, `close`, `settingsFromEnv` and `fakeAdapter`. The extra fields are acceptable and needed: `book-schema` `Image.asset` needs the id. The map is out of date, not the code. | `p6-f03-10`, built to the map row, has no `assetId` to write into `Image.asset`, and does not know `ok` is how to tell a picture from a failure. |

## p6-f02-shared-test-postgres round 1, finding 5

Source: `board/*/p6-f02-shared-test-postgres.md` §Review, round 1 (2026-12-29, a fresh `reviewer-code`, Opus 5.5 high, FAIL on High 1, fixed on the card;
Mediums 2-4 fixed in the same loop by the coordinator's decision of 2026-12-30). Copied word for word. Recorded 2026-12-30 for whoever next amends
ADR 0010 while it is `proposed`; the ADR is not edited by this entry.

Modules: `app`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | ADR 0010 Decision 6 and E8 (knowledge repo) | The ADR still says `startTestPg()` "starts one in a temp folder on a random port and deletes it on `stop()`". After this card that is false: one cluster per run, and `stop()` drops only the caller's database. | A test author following Decision 6 who calls `stop()` to simulate the database going down will get "database does not exist", not a server that has gone. The ADR is still `proposed`, so the wording can be corrected. |

## p6-f02-08-form-complete-and-pages: `orders` shapes

Source: `p6-f02-08-form-complete-and-pages` (coordinator re-cut 2026-12-30, owner-delegated 2026-12-29: recommended option). Map sync for `orders`, not a review finding.

- `draft` also answers `{refused: 'incomplete', problems, orderId}`, after the form is stored and before the topic check: a `problem` is `{field: 'topic' | 'type' | 'language' | 'tier' | 'pages', reason: 'missing'}`, `{field: 'language', reason: 'not-offered'}`, `{field: 'tier', reason: 'not-for-sale'}`, or `{field: 'pages', reason: 'not-whole' | 'too-few' | 'too-many', tier, range: [24, max] | null}`. A page count in a script's own digits is kept in 0-9.
- `createOrders` also returns `tiers() -> {basic?, standard?, premium?}` (each the maximum pages `catalog.tier` gives; a tier not for sale is absent) and `draftOf(orderId, {userId}) -> {orderId, form, level} | null` (the user's open order as entered; `level` the one chosen, else the type's default). `OrdersDeps.catalog` needs `tier(tierId)`.
- The page minimum 24 is `MIN_PAGES` in `orders` as well as `catalog`'s own, until `catalog` exports it.

## p4-a23-images-settings-adr round 1, findings 1-5

Source: `board/*/p4-a23-images-settings-adr.md` §Review, round 1 (2026-12-30, a fresh `reviewer-architecture`, Opus 5.5 medium, PASS).
Copied word for word. Recorded 2026-12-30 for whoever next amends ADR 0012 while it is `proposed`, or supersedes it; the ADR is not edited by this entry.

Modules: `images`, `metering`, `ai-text`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | adr/0012-image-rate-and-sharp.md:44-45 (vs :95-96) | Decision 2 says that if both settings are reset in one change, "one book's `metering.totalFor` never sums text costs at one rate and image costs at another". Consequences says "Rows already written keep their day's rate; nothing restates them". Both cannot hold for a book whose metering rows fall on both sides of a reset. The rule only ensures that **rows written after one deploy** use one rate. | A book's text is metered at 93.5 before a reset. Its pictures are made or remade (f06 AC21) after the reset to, say, 99. `totalFor` then mixes the two rates, which Decision 2 says can never happen. The effect is small (about 5% of a few rupees), but the "never" overstates what the rule guarantees. |
| 2 | Medium | adr/0012-image-rate-and-sharp.md:71, :131-132 | The alternatives do not weigh sharp's own WebAssembly package, `@img/sharp-wasm32` 0.35.6. It is already in the lockfile and installed alongside the native binary on darwin-x64. The install page lists it as supported in "multi-threaded Wasm via Workers", with "native text rendering unsupported". The pure-JS row's capability reason ("no colour-space conversion or tint") is also unsourced, though plausible. | If the first Vercel build fails E11, the revisit trigger points only to a two-package pure-JS rewrite. A same-API option that may keep the placeholder's bytes is never recorded or weighed. No failure on M1-M3. |
| 3 | Low | adr/0012-image-rate-and-sharp.md:79, :37 | E1 quotes the cost as `Math.ceil(price × rate × 100)`. The code at 097e54f `settings.ts:57` is `Math.ceil(price * rate * 100 - 1e-9)`. The claim "never understated" holds only up to the 1e-9 epsilon. | A reader checking E1 against the code finds a different formula. The effect on money is negligible. |
| 4 | Low | adr/0012-image-rate-and-sharp.md:88 (E10) | The install evidence is an offline `--ignore-scripts` install. That run would hide an install script the package needs. The ADR does not record that `sharp` 0.35.6 has no install script. I checked it: the lockfile has no `hasInstallScript`, and the package has no `scripts.install` or `postinstall`. E10 also cites only the reviewer's 0.78-1.0 s and 502 KB. The implementer measured about 2 s and 474 KB at the same size, and the ADR leaves that out. | A later upgrade card (a Constraint at :107) has nothing written down to re-check "no install script" against. The pure-JS speed comparison rests on a baseline with a conflicting measurement left out. |
| 5 | Low | board/review/p4-a23-images-settings-adr.md:71 | The Pre-flight line has no AC-to-evidence table, which `review-loop.md` §Pre-flight requires. Separately, the INDEX row for 0012 says "ADR 0005 §Settings", but the section is titled "§Choosing the adapter by setting". | The reviewer has to hunt for the evidence instead of checking it, and the section name does not match an anchor. |

## p6-f02-map-test-file-rows round 1, finding 3

Source: `board/*/p6-f02-map-test-file-rows.md` §Review, round 1 (2026-12-30, a fresh `reviewer-architecture`, Opus 5.5 medium, FAIL).
Copied word for word. The card's Pre-flight claim was corrected in round 2; the gap it names is open: a way to find, before the claim,
the existing test files a behaviour change breaks.

Modules: `app`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | board/review/p6-f02-map-test-file-rows.md (Pre-flight, AC1 evidence) | The pre-flight overclaims. It says the rule covers all three stops. Taking them in turn: `p6-f03-03` (its own new tests and the lockfile) is covered. `p6-f03-08` (`tests/PENDING`) is covered. `p6-f02-08` is not. Its stop came from `test/orders-topic-refusal.test.ts`, an existing test file from another card that the card's new behaviour broke. The planner did not know about that file, and the new rule ("each existing test file ... it changes") gives no way to find such files before the claim. | A planner reading this rule still cannot predict which existing test files a behaviour change breaks, so `p6-f02-08`'s kind of stop happens again. |

## p6-f02-map-test-file-rows round 2, findings 1-2

Source: `board/*/p6-f02-map-test-file-rows.md` §Review, round 2 (2026-12-30, a fresh `reviewer-architecture`, Opus 5.5 medium, PASS).
Copied word for word. Recorded 2026-12-30 for whoever next edits module-map.md §Files no module owns; the map is not edited by this entry.

Modules: `app`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | architecture/module-map.md:73-75 (clause (d)) | Clause (d) sends a table rename or drop only to `test/start-up-database-app.test.ts`. But `test/start-up-database.test.ts` names the same four tables too (`orders_orders`, `metering_usage`, `catalog_tiers`, `policy_refused_topics`, at :50; `orders_orders` again at :97 and :114, on ebook-app master `e34f84d`). The Pre-flight says the `-app` test is the one for "named tables", which is half right. | A card renames `catalog_tiers`. Following (d), it lists only `start-up-database-app.test.ts`. Its change then breaks `start-up-database.test.ts:50`, which is outside its `modules:`, so it stops on scope (the kind of stop this card set out to prevent). No todo card does this today. |
| 2 | Low | architecture/module-map.md:72-76 | The rule says "each by its path" and gives `ebook-app/test/helpers/server.ts` as the example. The files named in (c) and (d) are then written without the `ebook-app/` prefix (`test/helpers/conditionals.ts`, `test/start-up-database.test.ts`). `module_overlap` (lib.sh:251) compares exact path segments. | A planner copies (c) or (d) word for word into `modules:`. `claim.sh` then does not hold that card apart from one listing `ebook-app/test/start-up-database.test.ts`. Every `modules:` line on the board uses the prefix today, so this is wording only. |
- Round 1 finding 3 (Medium), verbatim: `knowledge-repo architecture/module-map.md` (rows `languages`, `ui-kit`, dependency row `orders`); `known-issues-architecture-part2.md` §p6-f02-08. The map-sync note covers only the `orders` shapes. Three new public interfaces are recorded nowhere: `languages.digitsToAscii` (which `orders` now imports), `ui-kit` `Field.error`/`errorFor` and `FieldError`. No failure scenario identified. The next card that reads the map will not know these exist.
- `languages.digitsToAscii(text) -> string`: every digit of a script's own (Devanagari, Bengali, Tamil, Telugu, Kannada, Malayalam, Arabic-Indic and the Urdu set) as 0-9, any other character as it is (f12 AC9). `orders` imports it (its `form-model.ts`), and the page-count box applies it as the user types.
- `ui-kit` `Field({label, hint?, error?, errorFor?, children})`: with `error` the field is drawn `field err` and the message follows the control (`errorFor` names the field in `data-error`); `FieldError({field, children})`: the same message for a group that is no `Field` (the type and tier tiles); both in the danger colour with the alert icon.
- Dependency rows: `orders` already lists `languages` and `ui-kit`, so no edge is added.

## p5-generation-interface-decisions round 2, findings 1-2

Source: `board/done/p5-generation-interface-decisions.md` §Review, round 2 (2026-12-30, `reviewer-plan`, Opus 5.5 medium), PASS.
Modules: `app`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `plans/feature-02-order.md:41, :44`; `plans/feature-03-generation.md:35, :39, :89`; `plans/feature-01-accounts.md:38, :83`; `plans/feature-08-library.md:34, :69`; `plans/feature-09-payments.md:31, :33, :71`; `plans/feature-11-admin.md:71`; `plans/feature-12-languages.md:72` | The key lines are fixed, but the phase tables' Modules column still lists only `src/app` for the 8 cards that edit the worker entry (f01-06, f02-11, f02-14, f03-09, f03-12, f08-07, f09-03, f09-04). None of the exclusivity maps has a `src/worker` row, so each plan's "No collision" claim never checks that module. The cards themselves are correct, and `claim.sh` reads only the cards. | A planner who re-cuts one of these cards from its phase-table row drops `ebook-app/src/worker` and brings back the round-1 collision. This only happens if the key line two screens up is ignored, so it is Medium, not High. |
| 2 | Medium | `board/todo/p6-f03-worker-adapters.md:8-9` against `p6-f02-14…:8-9`, `p6-f03-09…:8-9`, `p6-f03-12…:8-9`, `p6-f09-03…:8-9` | Now that all five cards declare `ebook-app/src/worker`, `p6-f03-worker-adapters` shares it with these four cards, and no `depends_on` path connects it to any of them (checked over the whole board). This breaks the plans' rule that cards sharing a module reach each other through `depends_on`. `claim.sh` refuses a second claim while the first card is in flight, and both cards hold the exact same string, so two sessions never edit `src/worker/index.ts` at once. The order between them is left to `milestones.md` steps 7/9/11/12/13. | After `p6-f02-11` merges, sessions claim worker-adapters and `p6-f03-09` in either order. The second session is refused ("held") and loses a claim attempt. Nothing in a card fixes the order in which the two wire the entry. |
