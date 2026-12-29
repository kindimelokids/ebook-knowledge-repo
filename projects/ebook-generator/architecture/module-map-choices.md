# Module map choices — what the map's author chose

> The `Choices this map makes` section of [module-map.md](module-map.md), moved here by `p6-f02-map-sync`, 2026-12-29, to
> keep the map under 300 lines when A16-A21 were added. None of these is the owner's; each is the author's and open to
> review. Each names what it beat. Read it when a map row says "A<n>", or before changing a boundary one of them set.

## INDEX
1. [A16-A21: f02 as built, and what its test cards assumed](#a16-a21-f02-as-built-and-what-its-test-cards-assumed) — before building or testing `db`, `jobs`, `catalog`, `orders`, `billing`, or any factory or event subscription
2. [A22: route glue in `src/app`, and files no module owns](#a22-route-glue-in-srcapp-and-files-no-module-owns) — before adding a file to `src/app` that is not a route, or editing a root config file
3. [A1-A15: Phase 4 and the Phase 5 plans](#a1-a15-phase-4-and-the-phase-5-plans) — before changing a rank, an ownership or a rule they set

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
  the `app` row's, and a card lists `src/app` whole in `modules:` (`ebook-app/src/app`), since `claim.sh` compares
  entries as exact strings. Root config files belong to no module and are named file by file
  ([Files no module owns](module-map.md#files-no-module-owns)). Beat: (a) move `error-screen.tsx` into `ui-kit`:
  `ui-kit` (rank 0) may call nothing, and the screen calls `languages.t`; (b) move `client-lang.ts` into `languages`:
  it reads `document` and `navigator`, and `languages` is a rank-0 module the server and the tests import, with no
  browser in it; `pickLang`, its rule, is already there; (c) the coordinator's proposed "belong to no module" for
  `layout.tsx`, `not-found.tsx`, `error.tsx`, `global-error.tsx`: the `app` row already owns `src/app/`, and a file no
  module owns is held apart from a parallel card only when each card names it; one name for the folder is simpler.
  Would change: a piece of glue that decides something (a rule, a price, a refusal) moves into its module.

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
