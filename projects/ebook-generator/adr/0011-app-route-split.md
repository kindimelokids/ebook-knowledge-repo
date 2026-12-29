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
1. [Decision](#decision) — the `modules:` entry of a screen card, the route folders and who holds them, the shared files
2. [Consequences](#consequences) — what still serialises, the gate on `p0f-65`, follow-ups
3. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
4. [Evidence](#evidence) — the measurement, its command, and the sources
5. [Context](#context) — the 53-card chain
6. [Revisit when](#revisit-when)

`E<n>`: [Evidence](#evidence). Coordinator decision 2026-12-29, owner-delegated (recommended option, for the owner's bulk
review): split `src/app` per route. Every route-folder name and glue-file rule below that no plan or the surface fixes is
the author's choice, marked *(author)*. The numbers are from `prototypes/app-route-split/measure.py` (E1) over the board at
knowledge-repo `5b13b2f`.

## Decision

1. **A screen card names, in `modules:`, one route folder per route it adds or edits** (`ebook-app/src/app/<route>`),
   never `ebook-app/src/app` whole. Under `admin` and `api` the entry is one level deeper (`ebook-app/src/app/admin/orders`,
   `ebook-app/src/app/api/auth`), since one folder there would hold every admin screen or every API. Only a card that edits
   every page (a sweep: `p6-f12-07`, `p6-f12-08`) keeps `ebook-app/src/app` whole, and by prefix (`p0f-65`) it then holds
   every route folder.
2. **Every file directly in `src/app` is glue and is named file by file:** `layout.tsx`, `not-found.tsx`, `error.tsx`,
   `global-error.tsx`, `page.tsx` (A01, the home), and A22's helpers `page-context.ts`, `client-lang.ts`,
   `error-screen.tsx` (`ebook-app/src/app/layout.tsx`). The same holds for a file directly in a route folder that the
   card's entry does not cover (`ebook-app/src/app/admin/layout.tsx`, held otherwise only by `p6-f11-01`, which makes it).
3. **`app`'s composition is one file per module, `src/app/_wiring/<module>.ts`** *(author)*: that module's instance for
   both processes (`createOrders({...})`), the subscriptions it is the subscriber of (map rule: "the higher one
   subscribes"), and its queues and schedules. A `_` folder is out of routing (E2). A card that adds an instance, a
   subscription or a queue names that one file (`ebook-app/src/app/_wiring/orders.ts`). The worker entry
   (`ebook-app/src/worker`, `p6-f03-worker-adapters`) calls every `_wiring` file and is edited only by cards that change
   the process itself, which name it whole. A22's "a file that only route files import" widens to "route files and the
   worker entry" for `_wiring`.
4. **`languages` is split per feature, for words only.** The catalogue becomes `src/modules/languages/catalogue/<fNN>/`
   (`en.ts`, `hi.ts`, later languages beside them) plus `catalogue/core/` for words no one feature owns (`app.name`, `nav.*`,
   `notfound.*`, `error.*`); `catalogue/index.ts` merges them and lists every feature folder of the plan (f01-f12, core)
   from the start, so no card edits it again. A card that adds or changes words names its feature's folder
   (`ebook-app/src/modules/languages/catalogue/f08`); a card that changes `languages`' code (`badChars`, `pickLang`,
   `sms`, `OFFERED`) names `ebook-app/src/modules/languages/index.ts` as well; a card that sweeps every word
   (`p6-f12-08`, `strings:export`) names `ebook-app/src/modules/languages` whole. A word belongs to the feature of the card
   that adds it; a later card of another feature that needs it reuses the key and does not move it.
5. **`ui-kit` stays whole** (`ebook-app/src/modules/ui-kit`). Measured: splitting it too shortens the chain by 0 (E1,
   row 4), because `orders` and the shared test helpers bound the same path.
6. **Root files** stay as module-map §Files no module owns says, by file. A request proxy, if a card adds one, is Next 16's
   `proxy.ts`, the file once called middleware (E2), at `src/proxy.ts`: a root file no module owns, named by file
   (`ebook-app/src/proxy.ts`). None exists at `origin/master` `f352cc2` (E3).
7. **Gate.** A folder entry beside file entries inside it (`ebook-app/src/app` and `ebook-app/src/app/library`, or
   `…/languages` and `…/languages/catalogue/f08`) is safe only once `p0f-65-claim-prefix-aware-modules` is done: until
   then `claim.sh` compares entries as exact strings, and a sweep card and a route card could both be in flight on the
   same file. So re-moduling a screen card from `ebook-app/src/app` to route sub-folders is safe only after `p0f-65` is
   done **and** this ADR is accepted; until both, every card keeps `ebook-app/src/app` (and `languages`) whole, as A22 says.

### Route folders and who holds them

From the todo cards' Goals and design screen ids (E4); "exists" = at `origin/master` `f352cc2` (E3). The second column is
the URL or screen; a name the surface or a plan fixes is cited, the rest are *(author)*.

| Entry under `ebook-app/src/app/` | Route or screen | Cards that hold it (feature) |
|---|---|---|
| `new` (exists) | A07-A09 order form, summary, price *(author: price stays in the form's rail)* | f02-05, -08, -09, -10, -11; f05-11; f09-08 |
| `sign-in` (exists) | A03, A04 | f01-06, f01-07 |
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
| `src/app` whole | every page | f12-07, f12-08 |

`p6-f02-01-order-form.m2-gathered` splits `test/helpers/conditionals.ts`'s `KNOWN` per module "and one for `src/app`"; under
this ADR that list is one per route folder (`src/app/<route>/conditionals.known.ts`), held by the route entry *(author)*.

## Consequences

**Accepted costs**
- Longer `modules:` lists: a screen card names 1-6 entries where it named one, and a card that later finds it edits a
  route or glue file it did not name must stop and release (claim-protocol §Module exclusivity).
- Most route names are fixed here, ahead of the cards: 3 of the 42 `src/app` cards name a `src/app` path today, 9 a URL
  (E4). A card that needs another folder name changes this table through the planner, not silently.
- One code change before any re-moduled card names a catalogue folder: the catalogue moves to `catalogue/<fNN>/` and
  `core/`, and `_wiring/` is made (Follow-ups).
- The split alone is not enough: measured, splitting `src/app` while `languages` stays whole shortens the chain by 1
  (55 → 54); with `languages` per feature it is 55 → 37 (E1). Both parts are one decision.

**What still serialises work** (the links of the 37-card chain, E1 `-w`)
- Of the chain's 36 links, 30 are `depends_on` edges the split keeps (23 inside a feature), and 6 only a shared entry: 4
  `orders` (26 open cards), 1 `ui-kit` with the shared test helpers, 1 a test file. Several paths tie at 37 (one ends
  through f05's layout cards, another through f08's screens and the f12 sweeps); the script reports the first by card id.
- The shared test helpers (`test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts`, ADR 0010 item 9) on f01-f03 cards,
  until `p6-f02-01-order-form.m2-gathered` lands.
- `ui-kit` (14 cards), `admin` (10), `billing` (10), `languages/index.ts` (3), `_wiring/orders.ts` (5), `new` (7).
- The sweeps `p6-f12-07`, `p6-f12-08` (`src/app` whole) by design come after every route card.
- Each of these is claimed the same way: the card names the entry, `claim.sh` holds it apart (exit 3), and the planner
  orders the holders with `depends_on`.

**Constraints this imposes**
- No card lists `ebook-app/src/app` whole except a sweep. No card edits `catalogue/index.ts` after the restructure card.
- Composition goes in `_wiring/<module>.ts`, not in a route file, so two routes never both build an instance.

**Follow-ups**
- The planner step `p5-milestone-reorder` AC5 seeds: once this ADR is accepted **and** `p0f-65` is done, re-module the todo
  screen cards to the table above, drop the eight edges E1 `-v` lists that only carried `src/app` or `languages`, and
  add `p6-f12-05`'s three edges (E1 rule ADD). It re-runs `measure.py` and records the chain.
- A code card *(not yet carded; the planner step cuts it, before the first re-moduled card)*: move the catalogue to
  `catalogue/<fNN>/` and `core/` with `catalogue/index.ts` listing f01-f12 and core, a test that no key is defined twice,
  and create `src/app/_wiring/` with one file per module already wired.
- The next lever, `orders`, is not this ADR's (Revisit when).

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| Keep A22: `src/app` whole | The 53-card chain stays (E1 row 1); every screen card of f08, f09, f11 waits on every other | `p0f-65` is rejected, so a folder and a file inside it cannot be held apart |
| Split `src/app` only, `languages` and `ui-kit` whole | Measured 55 → 54 (E1 row 3): 44 open cards hold `languages`, so the chain moves onto it | — (measured; it would be the choice only if the catalogue could not be split) |
| Split `ui-kit` too, one file per component | Measured 37 → 37 (E1 row 5); costs an export list every new component edits, itself a serialiser | `orders` and the test helpers stop bounding the path, and `ui-kit` shows in the chain again |
| Route groups by feature (`(f08)/library`) | URLs stay, but screens are shared: A10 by F3, F4; A11 by F8, F3; `admin/orders` by f08, f11 (table). A group per feature would move routes between groups as features meet | Each screen ends up edited by one feature only |
| Name every file a card edits | Most parallel, but 39 of 42 cards name no `src/app` path today (E4): every unforeseen file would release a card | Cards that list their files at planning time |
| Words in each module (`src/modules/<m>/words.ts`) | Breaks the `languages` row ("holds every word") and puts `strings:export` and `p6-f12-08`'s sweep over 20 places | A third app language whose translators work per module |
| Words per card or per screen, not per feature | Same-feature cards are already ordered by `depends_on` (the measurement keeps every same-feature edge), so no gain, more files | A feature whose screen cards have no order between them |

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Longest open chain: `depends_on` only 53 (milestones.md method); with every overlapping unordered pair ordered as today (p0f-65 prefix rule), 55; `src/app` split 54; + `languages` per feature 37; + `ui-kit` split 37. 8 edges dropped; 36 of 42 `src/app` cards and 84 of 141 open cards start earlier | `cd projects/ebook-generator/board && python3 -I ../prototypes/app-route-split/measure.py -v -w -d`, output `prototypes/app-route-split/run-output.txt`; knowledge-repo `5b13b2f` | 2026-12-29 |
| E2 | `_folder` opts it and its subfolders out of routing; `(group)` leaves the URL unchanged; `proxy.ts` is the request proxy file; a route is public only with `page` or `route` | https://nextjs.org/docs/app/getting-started/project-structure (last updated 2026-07-21); ebook-app `package.json` `"next": "^16.5.3"` | 2026-12-29 |
| E3 | `src/app` at `origin/master` `f352cc2`: `layout.tsx`, `not-found.tsx`, `error.tsx`, `global-error.tsx`, `page-context.ts`, `client-lang.ts`, `error-screen.tsx`, `new/page.tsx`, `sign-in/page.tsx`; no `proxy.ts` or `middleware.ts` | `git ls-tree -r --name-only origin/master src/app` in ebook-app | 2026-12-29 |
| E4 | Open cards holding: `languages` 44, `src/app` 42, `orders` 26, `ui-kit` 14; of the 42, 3 name a `src/app` path and 9 a URL path; screen ids per card | grep of `modules:` and card bodies over `todo/`, `in-progress/`, `review/` | 2026-12-29 |
| E5 | Each of the 8 dropped edges is explained, in its card's "Why these dependencies" or in `plans/milestones.md` §Dependency conflicts, only as the last or tail card on `src/app` or `languages`; two of them (f11-09 → f04-11, f08-10 → f12-05) are two of the four edges that make an M3 card wait on M4. 3 cross-feature edges that shared only these modules name a call and are kept (KEEP: f03-12 → f02-14, f02-14 → f09-03, f09-03 → f02-15) | the cards' sections and milestones.md, read by the author | 2026-12-29 |
| E6 | The ordering of still-shared pairs follows today's topological order, not the best one: 37 is an upper bound for this split, and a milestone-aware order can only shorten it (`UNVERIFIED` how much) | `measure.py` rule; re-run by the Follow-up planner step | 2026-12-29 |

## Context

Map choice A22 made `src/app` one module, named whole, because `claim.sh` compared entries as exact strings. With
`languages` and `ui-kit`, which nearly every screen card also holds, that made 53 open cards one line, from
`p6-f02-05b` to `p6-f12-09` (`plans/milestones.md` §Next speed lever), and four M3 cards wait on M4 cards only for it
(§Dependency conflicts). The owner asked for a shorter delivery without less review. `p0f-65` makes `claim.sh` treat a
folder as holding every path under it, which makes a narrower entry safe. ADR 0010 item 9 already names test files one
by one; this ADR does the same for routes and words.

## Revisit when

- The planner step's re-run of `measure.py` after re-moduling gives more than 37, or a route folder gets more than 7
  open holders (today's most: `new`, 7).
- `orders` (26 open cards) is split or its screens move out of it: re-measure, and `ui-kit` may then show in the chain.
- `p0f-65` is rejected or reverted: Decision 7 falls, and every card returns to A22.
- A third app language is added: check that per-feature catalogue folders still suit its translators.
