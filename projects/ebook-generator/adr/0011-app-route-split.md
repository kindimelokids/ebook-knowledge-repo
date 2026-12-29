---
id: 0011
title: A screen card holds the route folders it edits, not all of src/app, and the words of its own feature, not all of languages; ui-kit stays whole
status: proposed
date: 2026-12-29
deciders: s-Prashants-MacBook-Pro-29c28627 (architect, `p4-a22-app-route-split`, author), amit (accepts or rejects at the owner's bulk review)
modules: [app, languages, ui-kit]   # how a card names them in `modules:`; amends map choice A22 (module-map-choices.md) once accepted
supersedes:      # none; amends A22, a map choice, not an ADR
---

# ADR-0011 — `src/app` per route folder, `languages` per feature, `ui-kit` whole

## INDEX
1. [Decision](#decision) — the `modules:` entry of a screen card, the worker entry, the sweeps, the route folders and who holds them
2. [Consequences](#consequences) — the honest gain (54 → 48), what still serialises, the edges the planner changes
3. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
4. [Evidence](#evidence) — the measurement, its command, and the sources
5. [Context](#context) — the 53-card chain
6. [Revisit when](#revisit-when)

`E<n>`: [Evidence](#evidence). Coordinator decision 2026-12-29, owner-delegated (recommended option, for the owner's bulk
review): split `src/app` per route. Every route-folder name and rule below that no plan or the surface fixes is the
author's choice, marked *(author)*. Numbers: `prototypes/app-route-split/measure.py` (E1) over knowledge-repo `e9b1a60a`.
Round 2 (after round 1's Highs 1-3): milestone-aware ordering, the edges each card relies on, the worker entry settled.

## Decision

1. **A screen card names, in `modules:`, one route folder per route it adds or edits** (`ebook-app/src/app/<route>`),
   never `ebook-app/src/app` whole. Under `admin` and `api` the entry is one level deeper (`ebook-app/src/app/admin/orders`,
   `ebook-app/src/app/api/auth`), since one folder there would hold every admin screen or every API.
2. **Every file directly in `src/app` is glue and is named file by file:** `layout.tsx`, `not-found.tsx`, `error.tsx`,
   `global-error.tsx`, `page.tsx` (A01, the home), and A22's helpers `page-context.ts`, `client-lang.ts`,
   `error-screen.tsx` (`ebook-app/src/app/layout.tsx`). The same holds for a file directly in a route folder that the
   card's entry does not cover (`ebook-app/src/app/admin/layout.tsx`, held otherwise only by `p6-f11-01`, which makes it).
3. **`app`'s composition is one file per module, `src/app/_wiring/<module>.ts`** *(author)*: that module's instance for
   both processes (`createOrders({...})`), and a `register(ctx)` that adds the subscriptions it is the subscriber of (map
   rule: "the higher one subscribes") and its queues and schedules. A `_` folder is out of routing (E2). A card that adds or
   changes an instance, a subscription or a queue names that one file (`ebook-app/src/app/_wiring/orders.ts`). Routes
   import a `_wiring` file by name for its instance; only the worker calls `register`.
4. **The worker entry is `ebook-app/src/worker/index.ts`, created by `p6-f02-11-pay-accepts-order`**, which names
   `ebook-app/src/worker` in `modules:` (the path `p6-f03-worker-adapters` already holds). At start-up, before
   `jobs.start()`, it reads the folder `src/app/_wiring/` (`fs.readdirSync`, E7), imports every `*.ts` file in name order
   and calls its `register(ctx)` once; it refuses to start if one has no `register`. So **no card that adds a `_wiring`
   file edits the worker entry**; only a card that changes the process itself (its start-up, its adapters, as
   `p6-f03-worker-adapters` does) names `ebook-app/src/worker`. `p6-f02-11`'s tests cover the refusal and that each
   file's `register` ran once. A22's "a file that only route files import" widens to "route files and the worker entry"
   for `_wiring`. *(author; the rejected option, each card naming the worker entry, is in Alternatives.)*
5. **`languages` is split per feature, for words only.** The catalogue becomes `src/modules/languages/catalogue/<fNN>/`
   (`en.ts`, `hi.ts`, later languages beside them) plus `catalogue/core/` for words no one feature owns (`app.name`, `nav.*`,
   `notfound.*`, `error.*`); `catalogue/index.ts` merges them and lists every feature folder of the plan (f01-f12, core)
   from the start, so no card edits it again. A card that adds or changes words names its feature's folder
   (`ebook-app/src/modules/languages/catalogue/f08`); a card that changes `languages`' code (`badChars`, `pickLang`,
   `sms`, `OFFERED`) names `ebook-app/src/modules/languages/index.ts` as well. A word belongs to the feature of the card
   that adds it; a later card of another feature that needs it reuses the key and does not move it.
6. **`ui-kit` stays whole** (`ebook-app/src/modules/ui-kit`). Measured in the milestone order the board must use:
   splitting it too gives 48, the same as keeping it whole (E1 rows 4, 5), because `orders`, `billing`, `admin` and the
   f05 layout cards bound the same path.
7. **Root files** stay as module-map §Files no module owns says, by file. A request proxy, if a card adds one, is Next 16's
   `proxy.ts`, the file once called middleware (E2), at `src/proxy.ts`: a root file no module owns, named by file
   (`ebook-app/src/proxy.ts`). None exists at ebook-app `origin/master` `fb73e47` (E3).
8. **The two M3 sweeps cover M1-M3 routes only** (owner-delegated 2026-12-29: recommended option). `p6-f12-07` and
   `p6-f12-08` are M3 and check every page; with `src/app` whole they would wait on every M4 admin route card, an M3
   card waiting on M4. So each names the route folders and glue files of the M1-M3 cards (§Route folders, rows not under
   `admin` or `api/admin`, and no `_wiring` file), and `p6-f12-08` names `languages/index.ts`, `catalogue/core` and the
   catalogue folders of the features with an M1-M3 card on `languages`, not `languages` whole. Each M4 admin card carries
   its own words in both languages and keeps the sweeps' checks green for its pages: `p6-f12-08`'s check walks every
   `page.tsx` it finds, so a later admin page is checked when it lands. Rejected: the sweeps hold `src/app` whole and come
   last (M3 then waits on M4); the admin cards wait for the sweeps with `languages` whole (milestone order kept, but every
   M4 card on `languages` then waits on `p6-f12-08`: 51 against 48, E1 `-s`).
9. **Gate.** A folder entry beside file entries inside it (`ebook-app/src/worker` and a file in it, or
   `…/languages/catalogue` and `…/catalogue/f08`) is safe only once `p0f-65-claim-prefix-aware-modules` is done: until
   then `claim.sh` compares entries as exact strings. So re-moduling a screen card from `ebook-app/src/app` to route
   sub-folders is safe only after `p0f-65` is done **and** this ADR is accepted; until both, every card keeps
   `ebook-app/src/app` (and `languages`) whole, as A22 says.

### Route folders and who holds them

From the todo cards' Goals and design screen ids (E4); "exists" = at ebook-app `origin/master` `fb73e47` (E3). A name the
surface or a plan fixes is cited, the rest are *(author)*.

| Entry under `ebook-app/src/app/` | Route or screen | Cards that hold it (feature) |
|---|---|---|
| `new` (exists) | A07-A09 order form, summary, price *(author: price stays in the form's rail)* | f02-05, -08, -09, -10, -11, f02-01.m2; f05-11; f09-08 |
| `sign-in` (exists) | A03, A04 | f01-06, f01-07, f02-01.m2 |
| `sign-up` | A02 *(author)* | f01-06 |
| `account` | A05, A06 *(author)* | f01-07, f12-06 |
| `refused-topics` | page `/refused-topics` (surface §Routes) | f02-05 |
| `orders` | A10, an order's page: record, progress, ended *(author)* | f02-12, f02-15, f03-13, f04-12, f09-10 |
| `pay` | B05 *(author)* | f02-11, f09-07, f09-10 |
| `receipts` | B06, `/receipts/<paymentId>` (named by `p6-f09-07`) | f09-07 |
| `prices` | B01 *(author)* | f09-06, f09-08 |
| `billing` | B02, later B03, B04, B07 *(author)* | f09-08 |
| `notices` | A18 list *(author)* | f03-14 |
| `library` | A11 `/library`, A12 `/library/books/<bookId>` (surface §Routes) | f03-15, f08-05, f08-06, f08-07 |
| `terms`, `link-refused`, `d`, `blob` | `/terms`, A13, `GET /d/<token>`, the local storage route (surface §Routes) | f08-06; f08-04 (the other three) |
| `admin` | B10 gate, B11 home, `admin/layout.tsx` (`p6-f11-01`) | f11-01 |
| `admin/orders` | B14, B15 *(author)* | f11-04, -05, -09; f08-09 |
| `admin/prices`, `admin/payments`, `admin/costs` | B12, B16, B17 *(author)* | f11-03; f11-06; f11-08 |
| `admin/overdue` | B18 *(author)* | f11-07; f08-10 |
| `api/auth` | `accounts.handle`, Better Auth (surface §Routes) | f01-06, f01-07 |
| `api/lang` | `POST /api/lang` (surface §Routes) | f12-05, f12-06 |
| `api/library` | `POST /api/library/download` (surface §Routes) | f08-04 |
| `api/payments` | the provider's event route *(author)* | f02-11, f09-03, f09-10 |
| `api/admin` | `p6-f11-01`'s guard test walks it | f11-01 |
| `api/admin/library`, `…/orders`, `…/payments`, `…/prices` | `POST /api/admin/library/download` (surface); the rest *(author)* | f08-09; f11-05; f11-06; f11-03 |
| `page.tsx`, `layout.tsx`, `page-context.ts` (glue) | A01 home; the switcher in the header; the page language | f12-05 |
| `_wiring/orders.ts` | orders' instance, its subscriptions | f02-05, f02-11, f02-14, f02-15, f03-14 |
| `_wiring/billing.ts`, `…/messaging.ts`, `…/library.ts` | instance, queues, schedules | f02-11, f09-03, f09-04; f01-06, f03-09; f08-04, f08-07 |
| `_wiring/accounts.ts`, `…/content-policy.ts`, `…/generation.ts`, `…/notifications.ts`, `…/blob-store.ts` | the same | f01-06; f02-05; f03-12; f03-09; f08-04 |
| every row above not under `admin`, `api/admin` or `_wiring` (Decision 8) | the M1-M3 pages | f12-07, f12-08 |
| `ebook-app/src/worker` (outside `src/app`) | the worker entry (Decision 4) | f02-11 (creates it); f03-worker-adapters |

`p6-f02-01-order-form.m2-gathered` splits `test/helpers/conditionals.ts`'s `KNOWN` per module "and one for `src/app`"; under
this ADR that list is one per route folder (`src/app/<route>/conditionals.known.ts`), so it holds `new` and `sign-in`.

## Consequences

**Accepted costs**
- The honest gain is small: **54 → 48** in the order the board must use (E1). Measured the way round 1 did (today's
  order, no reliance edges) it looked like 55 → 37; ordering shared holders M3-first (`p5-milestone-reorder` AC1) and
  keeping every ordering a card's ACs or Why rely on (E5) takes most of that back. What remains: 27 of the 42 `src/app`
  cards and 66 of 140 open cards start earlier, and two of the four M3-waits-on-M4 edges go (E5).
- Longer `modules:` lists: a screen card names 1-6 entries where it named one, and a card that later finds it edits a
  route or glue file it did not name must stop and release (claim-protocol §Module exclusivity).
- Most route names are fixed here, ahead of the cards: 3 of the 42 `src/app` cards name a `src/app` path today, 9 a URL
  (E4). A card that needs another folder name changes this table through the planner, not silently.
- One code change before any re-moduled card names a catalogue folder (Follow-ups).

**What still serialises work** (the links of the 48-card chain, E1 `-w`)
- The chain runs M1 → M2 → M3 → M4: f02's form cards, two test-tooling cards on `package.json` and the test helpers, f03's
  attempt cards, f09's refunds (`billing`), f04-12 and the f05 layout cards (`orders`, `layout`, `render`), f08's library
  screens, `p6-f12-05` (`catalog` with `p6-f11-03`), then f11's admin cards on `admin` and the M4 end-to-end cards.
- `orders` (26 open cards), `billing` (10), `admin` (10), `ui-kit` (14), the shared test helpers until
  `p6-f02-01-order-form.m2-gathered` lands, `new` (8 holders besides the sweeps), `_wiring/orders.ts` (5).
- Three M4 → M3 `depends_on` edges remain, outside this ADR: `f11-01 → f08-01` and `f04-13 → f12-02` (milestones.md
  §Dependency conflicts), and `f11-02 → f05-11` (f05-11's AC names f11-02's suite). 18 M3 cards still have an M4 card
  upstream through them; `p5-milestone-reorder` re-orders them, and the 48 includes them.
- Each of these is claimed the same way: the card names the entry, `claim.sh` holds it apart (exit 3), and the planner
  orders the holders with `depends_on`, by (milestone, today's order).

**Constraints this imposes**
- No card lists `ebook-app/src/app` whole. No card edits `catalogue/index.ts` after the restructure card. No card but one
  that changes the worker process edits `src/worker`.
- Composition goes in `_wiring/<module>.ts`, not in a route file, so two routes never both build an instance.

**Follow-ups**
- The planner step `p5-milestone-reorder` AC5 seeds: once this ADR is accepted **and** `p0f-65` is done, re-module the todo
  screen cards to the table above, and change exactly these `depends_on` edges (E1 `-v`, net of the old graph):
  - **Drop 4:** `f02-12 → f03-04`, `f03-15 → f01-04`, `f08-10 → f12-05`, `f11-09 → f04-11`.
  - **Add 12:** `f01-06 → f12-05`, `f02-05 → f12-05`, `f09-06 → f12-05` (the pages f12-05 translates); `f01-07 → f08-01`,
    `f03-15 → f08-03`, `f02-14 → f04-12`, `f03-14 → f04-12`, `f11-02 → f05-11` (named in an AC or for a call);
    `f01-07 → f11-01`, `f04-12 → f11-01`, `f05-11 → f11-03`, `f12-05 → f08-10` (a module kept whole, ordered M3-first).
  - The other four dropped edges come back as they are (`f05-07 → f08-04`, `f01-07 → f09-04`, `f09-10 → f11-01`,
    `f02-12 → f03-09`): their cards' Why names a module this ADR keeps whole.
  - Then `measure.py -e` must show, for every card whose upstream shrinks, no lost card its Goal or ACs name (E5); it
    re-runs the chain and records it.
- A code card *(not yet carded; the planner step cuts it, before the first re-moduled card)*: move the catalogue to
  `catalogue/<fNN>/` and `core/` with `catalogue/index.ts` listing f01-f12 and core, and a test that no key is defined twice.
- `p6-f02-11-pay-accepts-order` gains, through the same planner step, `ebook-app/src/worker` in `modules:` and Decision 4's
  folder read and its tests (it is todo, so its ACs may change).

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| Keep A22: `src/app` whole | 54 (E1 row 1); every screen card of f08, f09, f11 waits on every other | `p0f-65` is rejected, so a folder and a file inside it cannot be held apart |
| Split `src/app` only, `languages` and `ui-kit` whole | 54 → 54 (E1 row 3): 44 open cards hold `languages`, so the chain moves onto it | — (measured; the choice only if the catalogue could not be split) |
| Split `ui-kit` too, one file per component | 48 → 48 (E1 row 5); costs an export list every new component edits, itself a serialiser | `orders`, `billing` and `admin` stop bounding the path, and `ui-kit` shows in the chain |
| Split `orders` (26 open cards, 4 of round 1's 6 shared links) | Not a file-ownership change: `orders` is a domain module with one table set and one state machine (map row `orders`); splitting it is a boundary decision with its own ADR, and in the milestone order its cards are mostly ordered by their own ACs (E1 `-w`: of the 48-card chain's 7 shared-entry links, 3 include `orders` and none is `orders` alone) | A re-run in which `orders`-only links are the longest part of the chain |
| Each card that adds a `_wiring` file names the worker entry | Safe without a folder read, but 12 cards from five features then hold one file: 49 against 48 (E1 `-a`), and none of them can run beside another | The folder read proves unsafe (a file loaded that should not be), or Next bundles the worker |
| A generated import list for the worker, written by a script | Still one committed file every new `_wiring` file changes, unless generated at start-up, which is the folder read with an extra step | — |
| Route groups by feature (`(f08)/library`) | URLs stay, but screens are shared: A10 by F3, F4; A11 by F8, F3; `admin/orders` by f08, f11 (table) | Each screen ends up edited by one feature only |
| Name every file a card edits | Most parallel, but 39 of 42 cards name no `src/app` path today (E4): every unforeseen file would release a card | Cards that list their files at planning time |
| Words in each module (`src/modules/<m>/words.ts`) | Breaks the `languages` row ("holds every word") and spreads `strings:export` and the sweep over 20 places | A third app language whose translators work per module |
| Words per card or per screen, not per feature | Same-feature cards are already ordered by `depends_on` (the measurement keeps every same-feature edge), so no gain, more files | A feature whose screen cards have no order between them |

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Longest open chain: `depends_on` only 52 (milestones.md method). With every overlapping unordered pair ordered by (milestone, today's order), in-flight first (p0f-65 prefix rule): today's modules 54; `src/app` split 54; + `languages` per feature 48; + `ui-kit` split 48; Decision 4's rejected option 49. 27 of 42 `src/app` cards and 66 of 140 open cards start earlier | `cd projects/ebook-generator/board && python3 -I ../prototypes/app-route-split/measure.py -v -e -w -d` (`-a`: the rejected worker option), output `prototypes/app-route-split/run-output.txt`; identical under three hash seeds | 2026-12-29 |
| E2 | `_folder` opts it and its subfolders out of routing; `(group)` leaves the URL unchanged; `proxy.ts` is the request proxy file; a route is public only with `page` or `route` | https://nextjs.org/docs/app/getting-started/project-structure (last updated 2026-07-21); ebook-app `package.json` `"next": "^16.5.3"` | 2026-12-29 |
| E3 | `src/app` at ebook-app `origin/master` `fb73e47`: `layout.tsx`, `not-found.tsx`, `error.tsx`, `global-error.tsx`, `page-context.ts`, `client-lang.ts`, `error-screen.tsx`, `new/page.tsx`, `sign-in/page.tsx`; no `src/worker`, `proxy.ts` or `middleware.ts` | `git ls-tree -r --name-only origin/master src/app src/worker` in ebook-app | 2026-12-29 |
| E4 | Open cards holding: `languages` 44, `src/app` 42, `orders` 26, `ui-kit` 14; of the 42, 3 name a `src/app` path and 9 a URL path; screen ids per card | grep of `modules:` and card bodies over `todo/`, `in-progress/`, `review/` | 2026-12-29 |
| E5 | 8 edges shared only `src/app` or `languages`. For each card whose upstream shrinks (32 cards), every lost card is classed by the card's own text: named in its Goal or ACs, or in a Why sentence naming a call → kept upstream (F); named in a Why sentence for a module kept whole, or for none → ordered by (milestone, today's order) (M); named only for a split module → dropped. After the fixpoint no card loses an upstream card its Goal or ACs name (`-e`). f08-04 keeps f03-02, f03-15, f03-16 and f04-12; it loses only f11-03…f11-09 (M4). Two of the four M3-on-M4 edges go: f11-09 → f04-11 (dropped), f08-10 → f12-05 (reversed) | `measure.py` rules KEEP, ADD, REQ; `-v` lists the edges, `-e` the diff per card | 2026-12-29 |
| E6 | The (milestone, today's order) order is the one `p5-milestone-reorder` AC1 requires, not the shortest one; a planner who also removes the three M4 → M3 edges left (Consequences) may get below 48 (`UNVERIFIED` how far) | `measure.py` rule; re-run by the Follow-up planner step | 2026-12-29 |
| E7 | `fs.readdirSync` lists a folder; `fs.globSync` is stable since Node 24.0.0 and 22.17.0 if a pattern is wanted | https://nodejs.org/api/fs.html (`fs.globSync` history: "Marking the API stable", v24.0.0, v22.17.0); this Mac's Node 24.14.0 | 2026-12-29 |

## Context

Map choice A22 made `src/app` one module, named whole, because `claim.sh` compared entries as exact strings. With
`languages` and `ui-kit`, which nearly every screen card also holds, that made 53 open cards one line
(`plans/milestones.md` §Next speed lever), and four M3 cards wait on M4 cards only for it (§Dependency conflicts). The
owner asked for a shorter delivery without less review. `p0f-65` makes `claim.sh` treat a folder as holding every path
under it, which makes a narrower entry safe. ADR 0010 item 9 already names test files one by one; this ADR does the same
for routes and words.

## Revisit when

- The planner step's re-run of `measure.py` after re-moduling gives more than 48, or a route folder gets more than 8
  open holders besides the sweeps (today's most: `new`, 8).
- `p5-milestone-reorder` removes the three M4 → M3 edges: re-measure; if `ui-kit` then shows in the chain, reopen Decision 6.
- `orders` is split, or `orders`-only links become the longest part of the chain: re-measure.
- `p0f-65` is rejected or reverted: Decision 9 falls, and every card returns to A22.
- The worker is bundled or its `_wiring` folder read loads a file it should not: reopen Decision 4.
- A third app language is added: check that per-feature catalogue folders still suit its translators.
