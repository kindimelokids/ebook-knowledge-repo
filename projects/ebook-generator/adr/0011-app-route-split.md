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
2. [Consequences](#consequences) — the honest gain (52 → 47), what still serialises, the exact edges the planner changes
3. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
4. [Evidence](#evidence) — the measurement, its command, and the sources
5. [Context](#context) — the 53-card chain
6. [Revisit when](#revisit-when)

`E<n>`: [Evidence](#evidence). Coordinator decision 2026-12-29, owner-delegated (recommended option, for the owner's bulk
review): split `src/app` per route. Every route-folder name and rule below that no plan or the surface fixes is the
author's choice, marked *(author)*. Numbers: `prototypes/app-route-split/measure.py` (E1) over the board after
knowledge-repo `15671f2c` (142 open cards). Round 2 settled the worker entry and the sweeps; `.f1-upstream-closure-proven`
replaced the edge list and the numbers: an exact list, checked by a full upstream diff (E5), measured on `depends_on` alone.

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
6. **`ui-kit` stays whole** (`ebook-app/src/modules/ui-kit`), at a measured cost: splitting it too, one file per
   component, gives 45 against 47 (E1), even with every card also editing `ui-kit/index.ts` (routes import a module only
   through its `index.ts`, surface §Routes). The gain is one dropped edge, `f09-10 → f11-01`, at the M3/M4 boundary that
   `p5-milestone-reorder` is re-ordering anyway; for 2 of 47 the split asks a restructure of `ui-kit` (`components.tsx`
   into a file per component) and two entries on 14 cards. *(author; the owner may take the 2 cards: Revisit when.)*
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
   last (M3 then waits on M4); the admin cards wait for the sweeps with `languages` whole (milestone order kept; no longer
   measured as longer, 47 and 51 either way, E1 `-s`, but the narrower entries let f11's word cards run beside `p6-f12-08`).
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
- The honest gain is small: **52 → 47** on `depends_on` alone, the planner's graph after the edge list (E1); in a model
  that also orders the pairs `claim.sh` holds apart, 54 → 51. Rounds 1 and 2 reported 37 and 48 from a model in which
  re-serialisation stood in for edges no planner adds, and which dropped orders cards rely on; neither holds. The split
  lets the planner drop 3 edges, not the 8 of round 2: the others carry something a card relies on (E5). What remains: 34 of the 42
  `src/app` cards and 74 of 142 open cards start earlier, and 11 cards lose upstream cards they never relied on.
- Longer `modules:` lists: a screen card names 1-6 entries where it named one, and a card that later finds it edits a
  route or glue file it did not name must stop and release (claim-protocol §Module exclusivity).
- Most route names are fixed here, ahead of the cards: 3 of the 42 `src/app` cards name a `src/app` path today, 9 a URL
  (E4). A card that needs another folder name changes this table through the planner, not silently.
- One code change before any re-moduled card names a catalogue folder (Follow-ups).

**What still serialises work** (the links of the 47-card chain, E1 `-w`; every link is a `depends_on` edge)
- f02's form cards and `f02-12`; f03's notice and attempt cards; f09's refunds and payments (`billing`, `orders`); f11's
  admin cards (`admin`); `f04-12`, `f05-11` and the f05 layout cards; f08's library screens; `f12-05` to `f12-09`.
- It crosses the milestones twice, through edges cards rely on: `f11-09 → f04-12` (M4 → M3, the one edge this ADR adds:
  `f04-12`'s Why names `p6-f11-09` for `orders` and `ui-kit`, which stay whole; it was upstream already, through the
  dropped `f11-09 → f04-11`) and `f08-10 → f12-05` (M4 → M3, kept: `f12-05`'s Why names it for `accounts`, `orders`,
  `catalog`, `messaging`). With `f11-01 → f08-01` and `f04-13 → f12-02` (milestones.md §Dependency conflicts) these are the
  four direct M4 → M3 edges left; 20 M3 cards have an M4 card upstream (22 today). `p5-milestone-reorder` re-orders them;
  the 47 includes them.
- Shared entries the claim check still holds apart: `orders` (26 open cards), `billing` (10), `admin` (10), `ui-kit` (14),
  the shared test helpers until `p6-f02-01-order-form.m2-gathered` lands, `new` (8 holders besides the sweeps),
  `_wiring/orders.ts` (5). They are in the claim-time model (51), not in the edge list: by milestones.md §Decisions a
  same-module pair needs no `depends_on`; `claim.sh` holds it apart (exit 3).

**Constraints this imposes**
- No card lists `ebook-app/src/app` whole. No card edits `catalogue/index.ts` after the restructure card. No card but one
  that changes the worker process edits `src/worker`.
- Composition goes in `_wiring/<module>.ts`, not in a route file, so two routes never both build an instance.

**Follow-ups**
- The planner step `p5-milestone-reorder` AC5 seeds: once this ADR is accepted **and** `p0f-65` is done, re-module the todo
  screen cards to the table above, and change exactly these `depends_on` edges, no others
  ([README §Edge list](../prototypes/app-route-split/README.md#edge-list), the one source):
  - **Drop 3:** `f02-12 → f03-04`, `f03-15 → f01-04`, `f11-09 → f04-11`.
  - **Add 1:** `f11-09 → f04-12`.
  - Then `diff_up.py` must exit 0: every upstream card any open card loses is a row of README §Whitelist (141 losses on 11
    cards), and none is stale. If the board has changed since, `measure.py -v` re-derives both tables (it prints whether
    README's list is still the derived one), and a reviewer reads the new rows.
- A code card *(not yet carded; the planner step cuts it, before the first re-moduled card)*: move the catalogue to
  `catalogue/<fNN>/` and `core/` with `catalogue/index.ts` listing f01-f12 and core, and a test that no key is defined twice.
- `p6-f02-11-pay-accepts-order` gains, through the same planner step, `ebook-app/src/worker` in `modules:` and Decision 4's
  folder read and its tests (it is todo, so its ACs may change).

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| Keep A22: `src/app` whole | 52 (54 in the claim-time model, E1); every screen card of f08, f09, f11 waits on every other | `p0f-65` is rejected, so a folder and a file inside it cannot be held apart |
| Split `src/app` only, `languages` and `ui-kit` whole | 52 → 52 (E1): 44 open cards hold `languages`, so no cross-feature edge can drop | — (measured; the choice only if the catalogue could not be split) |
| Split `ui-kit` too, one file per component | 47 → 45 (E1), all of it from one edge at the M3/M4 boundary, for a `ui-kit` restructure and two entries on 14 cards (Decision 6) | The owner takes the 2 cards, or `p5-milestone-reorder` leaves `f09-10 → f11-01` on the longest path |
| Split `orders` (26 open cards) | Not a file-ownership change: `orders` is a domain module with one table set and one state machine (map row `orders`); splitting it is a boundary decision with its own ADR, and its cards are ordered by their own `depends_on` (E1 `-w`: every link of the 47-card chain is an edge) | A re-run in which `orders`-only ties are the longest part of the chain |
| Each card that adds a `_wiring` file names the worker entry | Safe without a folder read, but 12 cards from five features then hold one file: 52 against 51 in the claim-time model (E1 `-a`; 47 either way on `depends_on`), and none of them can run beside another | The folder read proves unsafe (a file loaded that should not be), or Next bundles the worker |
| A generated import list for the worker, written by a script | Still one committed file every new `_wiring` file changes, unless generated at start-up, which is the folder read with an extra step | — |
| Route groups by feature (`(f08)/library`) | URLs stay, but screens are shared: A10 by F3, F4; A11 by F8, F3; `admin/orders` by f08, f11 (table) | Each screen ends up edited by one feature only |
| Name every file a card edits | Most parallel, but 39 of 42 cards name no `src/app` path today (E4): every unforeseen file would release a card | Cards that list their files at planning time |
| Words in each module (`src/modules/<m>/words.ts`) | Breaks the `languages` row ("holds every word") and spreads `strings:export` and the sweep over 20 places | A third app language whose translators work per module |
| Words per card or per screen, not per feature | Same-feature cards are already ordered by `depends_on` (the measurement keeps every same-feature edge), so no gain, more files | A feature whose screen cards have no order between them |

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Longest open chain on `depends_on` alone (milestones.md method), each variant with its own derived edge list: today 52; `src/app` split 52 (no edge droppable); + `languages` per feature 47; + `ui-kit` split 45 (`-u`, each card also on `ui-kit/index.ts`: 45). Claim-time model (also orders, by (milestone, today's order), every still-overlapping pair no edge orders): 54, 54, 51, 49; Decision 4's rejected option 52 (`-a`), Decision 8's 51 (`-s`). 34 of 42 `src/app` cards and 74 of 142 open cards start earlier | `cd projects/ebook-generator/board && python3 -I ../prototypes/app-route-split/measure.py -v -w -d`, output `prototypes/app-route-split/run-output.txt`; identical under two hash seeds | 2026-12-29 |
| E2 | `_folder` opts it and its subfolders out of routing; `(group)` leaves the URL unchanged; `proxy.ts` is the request proxy file; a route is public only with `page` or `route` | https://nextjs.org/docs/app/getting-started/project-structure (last updated 2026-07-21); ebook-app `package.json` `"next": "^16.5.3"` | 2026-12-29 |
| E3 | `src/app` at ebook-app `origin/master` `fb73e47`: `layout.tsx`, `not-found.tsx`, `error.tsx`, `global-error.tsx`, `page-context.ts`, `client-lang.ts`, `error-screen.tsx`, `new/page.tsx`, `sign-in/page.tsx`; no `src/worker`, `proxy.ts` or `middleware.ts` | `git ls-tree -r --name-only origin/master src/app src/worker` in ebook-app | 2026-12-29 |
| E4 | Open cards holding: `languages` 44, `src/app` 42, `orders` 26, `ui-kit` 14; of the 42, 3 name a `src/app` path and 9 a URL path; screen ids per card | grep of `modules:` and card bodies over `todo/`, `in-progress/`, `review/` | 2026-12-29 |
| E5 | 11 cross-feature edges shared only split modules and share no entry after; 8 come back because a card relies on what they carried (named outside a split-only Why sentence, a screen of the lost card named, an "every screen" or "every public page" need, a call by function name, or an entry still shared). Net: 3 drops, 1 add. With them applied, `diff_up.py` diffs every open card's full upstream set: 11 cards lose 141 upstream cards, every one a README §Whitelist row; 0 not whitelisted, 0 stale, 0 gained. On round 2's list (4 drops, 12 adds) it fails: 32 cards lose upstream, 385 losses not whitelisted (the reviewer's f12-07 and f12-08 among them) | `python3 -I ../prototypes/app-route-split/diff_up.py` (exit 0) and `… --round2` (exit 1), output `prototypes/app-route-split/diff-output.txt`; the checks are `measure.py` `relies` | 2026-12-29 |
| E6 | The reliance checks read the cards' text; a tie no card writes down is not seen. `diff_up.py` lists every loss for a reviewer; that each of the 141 is truly split-only beyond the checks is `UNVERIFIED` until that review. A planner who also removes the four M4 → M3 edges left may get below 47 (`UNVERIFIED` how far) | `measure.py` `relies`; README §Whitelist | 2026-12-29 |
| E7 | `fs.readdirSync` lists a folder; `fs.globSync` is stable since Node 24.0.0 and 22.17.0 if a pattern is wanted | https://nodejs.org/api/fs.html (`fs.globSync` history: "Marking the API stable", v24.0.0, v22.17.0); this Mac's Node 24.14.0 | 2026-12-29 |

## Context

Map choice A22 made `src/app` one module, named whole, because `claim.sh` compared entries as exact strings. With
`languages` and `ui-kit`, which nearly every screen card also holds, that made 53 open cards one line
(`plans/milestones.md` §Next speed lever), and four M3 cards wait on M4 cards only for it (§Dependency conflicts). The
owner asked for a shorter delivery without less review. `p0f-65` makes `claim.sh` treat a folder as holding every path
under it, which makes a narrower entry safe. ADR 0010 item 9 already names test files one by one; this ADR does the same
for routes and words.

## Revisit when

- The planner step's re-run of `measure.py` after re-moduling gives more than 47, `diff_up.py` fails, or a route folder
  gets more than 8 open holders besides the sweeps (today's most: `new`, 8).
- `p5-milestone-reorder` removes the four M4 → M3 edges, or leaves `f09-10 → f11-01` on the longest path: re-measure, and
  reopen Decision 6 if the `ui-kit` split still saves 2 cards or more.
- `orders` is split, or `orders`-only links become the longest part of the chain: re-measure.
- `p0f-65` is rejected or reverted: Decision 9 falls, and every card returns to A22.
- The worker is bundled or its `_wiring` folder read loads a file it should not: reopen Decision 4.
- A third app language is added: check that per-feature catalogue folders still suit its translators.
