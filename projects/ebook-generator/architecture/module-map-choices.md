# Module map choices — what the map's author chose

> The `Choices this map makes` section of [module-map.md](module-map.md), moved here by `p6-f02-map-sync`, 2026-12-29, to
> keep the map under 300 lines when A16-A21 were added. None of these is the owner's; each is the author's and open to
> review. Each names what it beat. Read it when a map row says "A<n>", or before changing a boundary one of them set.

## INDEX
1. [A16-A21: f02 as built, and what its test cards assumed](#a16-a21-f02-as-built-and-what-its-test-cards-assumed) — before building or testing `db`, `jobs`, `catalog`, `orders`, `billing`, or any factory or event subscription
2. [A22: route glue in `src/app`, and files no module owns](#a22-route-glue-in-srcapp-and-files-no-module-owns) — before adding a file to `src/app` that is not a route, editing a root config file, or naming `src/app` or `languages` in a card (`languages` per feature by ADR 0011, accepted; `src/app` per route by ADR 0013, pending the owner)
3. [A23-A27: the second map sync](#a23-a27-the-second-map-sync) — before building `jobs`, `db`, `book-model`'s schema check, start-up, `orders.draft`, or `catalog`'s page span
4. [A1-A15: Phase 4 and the Phase 5 plans](#a1-a15-phase-4-and-the-phase-5-plans) — before changing a rank, an ownership or a rule they set

## A16-A21: f02 as built, and what its test cards assumed

Author `p6-f02-map-sync`, 2026-12-29, from what `p6-f02-02-topic-check` built (ebook-app `14e521c`) and the interfaces
`p6-f02-03` (`tests/f02-quote`, `0543cf7`) and `p6-f02-04` (`tests/f02-pay/VERIFY.md`, `21470bb`) assumed. What each
test card must change is on [known-issues-architecture.md](known-issues-architecture.md#p6-f02-map-sync-interfaces-the-test-cards-assumed-that-the-map-changes).
*Owner-delegated 2026-12-29: recommended option.*

- **A16** A module that needs a clock, a provider or another module's instance is built by `create<Module>({now, ...})`,
  once per process by `app`'s wiring; `db`, `languages`, `metering` and today's `accounts` export plain functions. `db`
  is never passed in: there is one connection per process, and a call joins its caller's `db.tx` through it (A12);
  tests run on a real Postgres (ADR 0002 Decision 6), so a fake `db` would not test the SQL. Beat: `createCatalog({db,
  now})` (`p6-f02-03`'s list: a second way to reach the connection, nothing a test could swap); a factory for every
  module (ceremony where nothing is injected).
- **A17** `db` keeps one migration ledger, `db_migrations` (module, file), and each module with tables exports `setup()`,
  which runs its own folder through `db.migrate`. Beat: a ledger per module (one job in N tables, each module re-coding
  it); "`db` owns no table" kept with the ledger outside every module (rule 2 would then have an exception nobody owns).
- **A18** The held price is part of the open order: `draft` keeps the form, `summary` shows and holds a quote, `reopen`
  drops it, `held` says which quote a payment would charge, `accept` pays it or answers `reshow` (f02 AC14-AC17, Q6). Beat: `orders.priceHold({catalog,
  userId, currency, now})` (`p6-f02-03`): an object in the web process's memory, lost between the summary request and
  the pay request, and a second mechanism beside `draft`/`accept`; the quote id kept in the browser (a topic, extras or
  language change moves no quote row, so the server could not tell a changed order without keeping the form, which
  `draft` does anyway).
- **A19** Every publisher registers handlers with `on(eventName, handler(event))`, one name for all of them (`billing`'s
  `subscribe` stays the plan's start). The subscriber exports each handler (`orders.onPaymentConfirmed`,
  `onPaymentFailed`), and `app` registers it once, in the worker entry, before `jobs.start()`: the map's `app` row,
  p6-f02-11 and p6-f02-14 already say `app` wires subscriptions. A test wires the same two lines itself. The
  dependency still points down. Beat: the subscriber's factory registering its own handlers (round 1 of this card:
  `createOrders` would then need a `billing` instance before `p6-f02-07` exists, and a second registration in `app`
  would run every handler twice); `subscribe` as the event name (`billing` already has a `subscribe`, the plan).
- **A20** A port's fake is exported through its module's `index.ts` (`ai-text`'s `fakeAdapter`, `billing`'s
  `createFakeProvider`), for tests and the local stand-ins (ADR 0002 Decision 1); vendor adapters never are. Beat:
  tests importing `<module>/adapters/fake/` (rule 1; and `app`, which runs the fake locally, may import only `index.ts`).
- **A21** `billing.pay` charges the quote as stored (`catalog.quoteById`) and refuses a passed `Quote` that differs from
  its stored row (`{refused: 'quote'}`), so the caller's copy is never the price (rule 5). Beat: charge the stored
  price silently (a caller that altered a price would go unseen; `p6-f02-04`'s VERIFY allows either).

## A22: route glue in `src/app`, and files no module owns

Author `p6-f02-tooling-adr-and-map-rows`, 2026-12-29, from what `p6-f02-01-order-form.m1-gathered` built (ebook-app
`6e01f17`) and its round 1 finding 3 (known-issues-architecture.md §p6-f02-map-sync round 2, the coordinator's note).
*Owner-delegated 2026-12-29: recommended option.*

- **A22** `src/app/` may hold route glue beside the route files: a file that only route files import, which draws on
  `languages` and `ui-kit` and decides nothing they do (`page-context.ts`, `client-lang.ts`, `error-screen.tsx`). It is
  the `app` row's, and a card lists `src/app` whole in `modules:` (`ebook-app/src/app`), because one card edits route
  glue and screens across it. (When A22 was written `claim.sh` compared entries as exact strings, which was a second
  reason; since `p0f-65` it compares by prefix on whole path segments, so a card naming `src/app` holds every path under
  it: [claim-protocol.md §Module exclusivity](../../../factory/standards/claim-protocol.md#module-exclusivity). The choice
  stands; a narrower one is ADR 0013's. Restated by `p0f-65…m3-citing-files`, 2026-12-30, owner-delegated 2026-12-30:
  recommended option.) Root config files belong to no module and are named file by file
  ([Files no module owns](module-map.md#files-no-module-owns)). Beat: (a) move `error-screen.tsx` into `ui-kit`:
  `ui-kit` (rank 0) may call nothing, and the screen calls `languages.t`; (b) move `client-lang.ts` into `languages`:
  it reads `document` and `navigator`, and `languages` is a rank-0 module the server and the tests import, with no
  browser in it; `pickLang`, its rule, is already there; (c) the coordinator's proposed "belong to no module" for
  `layout.tsx`, `not-found.tsx`, `error.tsx`, `global-error.tsx`: the `app` row already owns `src/app/`, and a file no
  module owns is held apart from a parallel card only when each card names it; one name for the folder is simpler.
  Would change: a piece of glue that decides something (a rule, a price, a refusal) moves into its module.
- **A22, amended by [ADR 0011](../adr/0011-app-route-split.md)** (`p4-a22-app-route-split`, narrowed by
  `p4-a22-languages-only`, 2026-12-29; **accepted by the owner 2026-12-30**; `p0f-65-claim-prefix-aware-modules` has
  landed; `p5-a22-remodule-screens` re-modules the cards). `languages` is held per feature: a card names
  `…/languages/catalogue/<fNN>` for its words (`index.ts` too for `languages`' code), and `p6-f12-08` names `index.ts`,
  `catalogue/core` and the A-D features' folders; `ui-kit` stays whole. Measured again on the milestone A-F board
  (`p4-a24`, README §Results): chains to finish B, C, D, E 9/33/38/51 today, 7/29/33/46 with this split.
  Would change: `p0f-65` reverted.
- **A22, amended by [ADR 0013](../adr/0013-app-route-split-per-route.md)** (`p4-a24-app-route-split-remeasured`,
  2026-12-30; **ADR 0013 pending the owner**; until accepted, `src/app` stays whole as the first bullet says). A card
  names the route folders it edits (`ebook-app/src/app/new`; `admin/<area>`, `api/<area>`, `api/admin/<area>`) and each
  root file by path (`layout.tsx`, `page.tsx`, the glue, `composition.ts`, `ai.ts`, `local-ai.ts`); `src/app` whole only
  for a change under every route; `p6-f12-07` and `-08` name A-D's route folders; a route a card did not name is a
  stop-and-release. Beat (ADR 0013 E1): `src/app` whole (7/29/33/46, against 7/26/30/42); every file named, composition
  per module, route groups per feature, `ui-kit` per component and shared test files per feature (no gain: 42 each).
  Would change: fewer than 3 cards gained on E at the re-module pass, or more than 2 of the first 10 re-moduled route
  cards stopping for an unnamed `src/app` path.

## A23-A27: the second map sync

Author `p6-f02-map-sync-2`, 2026-12-29, from ebook-app master `ebe800b` (`tests/f02-pay`, `tests/f02-quote`, `db`,
`content-policy`), `p6-f04-01-dated-disclaimer-wording.m1-gathered` (merged at `721b23a`) and the branch
`card/p6-f03-01-write-course-book` (`7de23cc`). Each keeps both test-first suites passing as written. What each card
does: [known-issues-architecture-part2.md](known-issues-architecture-part2.md).

- **A23** `jobs` may call `db`, the one same-rank edge: `db` calls nothing, so no cycle can form, and ADR 0002 Decision 3
  ("`jobs.enqueue` inside a `db.tx` writes its key row and its job with the tx's own connection") already needs it; the
  map's "none" contradicted the accepted ADR. `db` adds `raw(sql, args?)`, one result per statement, always on a pooled
  connection of its own and never in a `db.tx`, because pg-boss's multi-statement plans carry their own `begin`/`commit`
  and would commit a caller's transaction. pg-boss is built with `db: {executeSql}` over `db.raw`; `send` inside a
  `db.tx` gets pg-boss's per-call `db` option over `db.query` (ADR 0002 E1, P1). Evidence: the pay suite's round-1
  reviewer ran 68 of 68 tests green on a throwaway `jobs` with scratch-only raw exports on `db`
  (`board/done/p6-f02-04-pay-tests.f1-refunds-out-and-alert-key.md` §Review, Notes). Beat: (a) pg-boss's own pool, as
  the job-runner prototype ran it: `createJobs` has no URL in the suite (`support.ts:227`), so `db` would hand out its
  connection string, a second pool would escape `db.close()`, and ADR 0006 Decision 1 lets only `db/adapters/postgres/`
  import a Postgres driver and choose a pooler mode (session mode for `migrate`); (b) renumber `db` below every other module: every rank in every document and card shifts by
  one for a single edge; (c) `jobs` calls nothing and the caller passes its transaction in: a vendor client type in
  `db`'s `index.ts` (rule 3) and a change to every `enqueue` caller. Would change: pool exhaustion measured under the
  worker's summed concurrency (UNVERIFIED; part2 file), or a second caller of `raw`. If `p4-07`'s M1 finds the runner
  needs session mode, `raw` gets a session-mode pool inside `db`, as `migrate` has; nothing outside `db` changes.
- **A24** The JSON-schema check lives in `book-model` (rank 0), which owns the schema; `ai-text` (rank 2) imports it, a
  downward edge, so `book-model` never imports `ai-text` (`p6-f03-01` round 1 High 1; coordinator's fix (a)).
  `validate(content, createdAt)`: the copyright year is the calendar year at the offset written in `createdAt`, not UTC,
  so a version made at 00:30 on 1 January in India says the new year (*coordinator decision 2026-12-29, owner-delegated:
  recommended option*). The maker of a version (`generation`'s attempt; `edits`) reads its clock once, has
  `book-model.versionTime(ms)` write `createdAt` at India's offset `+05:30` (one place for the offset; built by
  `p6-f03-book-model-version-time`), sets `copyrightPage.year` from it and passes the same value to
  `validator.freeChecks` (`ctx.createdAt`) and to `library.addVersion` (`{originRef, createdAt}`), which stores it and
  reads no clock: one time for the check and the record. **`ctx.createdAt` is required, fail-closed**: a missing or
  malformed value makes the `schema` check fail, never `not-checked`, since under f04 plan Risk 12 a `not-checked`
  result never sets `passed` false, and an omitted field would skip `validate` for the whole book (round 1 High 1;
  *coordinator decision 2026-12-29, owner-delegated: recommended option*). Beat for that: (e) optional, `not-checked`
  without it (the whole content gate silently skipped); (f) run the schema and table rules and leave only the year
  rule `not-checked` (a wrong copyright year delivered, and a caller's omission still unreported); (g) answer
  `unavailable` (closed too, but it names a caller's bug as an outage, so every attempt is spent on a fault no retry
  fixes, and no failure names the `schema` check). Beat: (a) `ai-text` keeps the check and `book-model` imports it
  (upward, rank 0 → 2, against the rule); (b) a third module for the check alone (a module with no data and one user
  apart from its owner); (c) `library` stamps `createdAt` at its lock: the checked year and the stored one can differ
  across midnight on 31 December, and `p6-f03-02` AC3 says `library` reads no clock; (d) UTC: an Indian user's book
  made before 05:30 on 1 January would carry last year.
- **A25** `content-policy.draftsInForce` is called at each process's start-up, which names every kind and language still on
  a draft wording: a warning locally, a refusal outside local mode, as a stand-in setting is (surface §Settings), so
  draft legal wording cannot reach a sale unnoticed (`p6-f04-01…m1-gathered` AC1, C6). Beat: (a) only the admin screen
  (B20) shows it: no core card builds that screen (f11 plan Risk 14), and the owner may not open it before launch; (b) a
  log line in every mode: nobody reads it at launch; (c) a refusal in every mode: the seeded wordings are drafts, so
  every local run and test world would fail to start.
- **A26** `createOrders` takes the `content-policy` instance as `contentPolicy`, and `draft` runs `checkTopic` itself and
  keeps the outcome with the form; `accept` refuses an order with no clear outcome (`p6-f02-10` AC5). `contentPolicy` is
  optional as `billing` is, so the quote suite's `createOrders({now, catalog, accounts})` still drafts and summarises
  (`tests/f02-quote/support.ts:109`), and such an order can never be paid. Beat: (a) the route runs the check and hands
  the result to `draft`: a route could skip or forge it, `draft` would store no check, and the pay suite's 14 orders
  tests fail (`p6-f02-04…f1` round 1 finding 1); (b) the name `policy`: a change to `tests/f02-pay/support.ts:178`, held
  by no implementer, for no gain; (c) `contentPolicy` required: `tests/f02-quote` would need a test card's change.
- **A27** A book's lowest page count is one product-wide constant, 24, in `catalog`'s code (the surface's 24-300 range),
  not a tier's and never read from the seed or a table; `setTier` keeps its five fields and has no `minPages`; every
  tier's span is 24 to its `maxPages` (`p6-f02-06` round 1 High 1; *coordinator decision 2026-12-29, owner-delegated:
  recommended option*). The suites agree: `tests/f02-quote` refuses 23 for Basic and accepts 24 for both tiers. Beat:
  (a) a per-tier `min_pages` column, seeded from `seed.json` as `p6-f02-06` built it: production never runs `seedLocal()`
  (map row `catalog`), so on an unseeded database the first `setTier` has no lowest count to carry forward, and the five
  fields cannot give one; (b) a sixth `setTier` field: a change to f11's admin interface and `p6-f11-03` for a number the
  owner has never asked to vary by tier. Would change: the owner wants a tier whose books start above 24 pages.

## A1-A15: Phase 4 and the Phase 5 plans

None of these is the owner's; each is the author's (A1-A7 p4-01, 2026-12-23; A8-A10 p4-01.m1, A11 p4-01.m2, A12 p4-01.m3, A9's count p4-01.m4, 2026-12-24; A13-A15 p5-10, 2026-12-29, A13 and A14 carried from their plans) and open to review.

- **A1** Modules under `src/modules/`, routes under `src/app/` only, as Next.js allows ([nx]).
- **A2** All wording in nine languages in `languages`, so the Hindi native reader (owner 2026-12-23) reviews one place.
- **A3** Ranks and events instead of mutual calls, so no cycle can form.
- **A4** Retries and deadlines are the caller's policy; `generation` only enforces them, and stops attempts at the end.
- **A5** The back-cover cap's value lives in `layout`, because the owner tied it to the theme's type size; the book
  schema (`p4-02`) names the field and points here for the number.
- **A6** The core reading of the owner's slice (the table above): per-book payment only, the screen PDF only,
  generated images only, no previews, edits, fixes, credits or account deletion. Whether account deletion must
  exist at launch is a legal question no research covered (`UNVERIFIED`), for the owner or a lawyer.
- **A7** Cost per book is recorded in its own module, `metering`, so that N1 can be checked at launch.
- **A8** `messaging` (rank 1) sends and keeps nothing, so `accounts` can send sign-in messages and wording stays in
  `languages`; `notifications` (rank 3) keeps notices. Beat: notices in `accounts` (two reasons to change).
- **A9** The deletion-waiting flag lives in `accounts`, which every refusing module may read; the progress stays in
  `closure_requests`. Beat: an event to each module (seven copies of one fact: `ledger`, `billing`, `library`,
  `orders`, `edits`, `fixes`, `admin`).
- **A10** `library` owns the cross-version rules: it holds the versions. Beat: `book-model` (sees one version only).
- **A11** `addVersion` completes a page raced by another job's new kind (rule 6), so one module holds that policy.
  Beat: each caller re-reads and retries (two modules); failing the attempt (the user pays for a race).
- **A12** `db.tx` is ambient, so a confirmation or a cancel writes two modules' rows in one commit, each module still
  touching only its own tables. Beat: a flag set by a later job step (a gap in which work is not yet refused).
- **A13** Admin is the account whose verified address equals the configured owner address, read at each check (f01 plan
  Risk 4, owner-delegated 2026-12-28). Beat: a stored flag set by a seed script (a second way in); the first account (a race).
- **A14** `billing` sends the owner alert itself through `messaging.send`, a rank 4 → 1 edge (f09 plan Risk 8, owner-delegated
  2026-12-28). Beat: an `OwnerAlert` event (no module above `billing` but `account-closure` may send); `notifications` to an
  owner user (no owner account before `p6-f01-03`).
- **A15** `judge` takes the stand-in marks as an optional 4th argument `marks`, so `p6-f03-07`'s three-argument calls stay
  valid; `addVersion` and `seal` answer `{sealed}`, as f03's §Generation interface writes `seal` (its Risk 12 text said
  `seal(bookId, originKey)` and `{refused: 'sealed'}`); `accounts.links` keeps Risk 17's own settings (1 worker, 300 s expiry),
  not ADR 0002's event-queue row (known-issues-f01 §7 finding 4). *Owner-delegated 2026-12-29: recommended option.* Beat:
  `judge(content, {parts, marks}, costRef)` (changes 07's call); a `refused` form (a seal is not a rule broken).

[nx]: https://nextjs.org/docs/app/getting-started/project-structure
