---
id: 0013
title: A card names the src/app route folders and root files it edits, not src/app whole
status: accepted   # owner (amit) accepted 2026-12-30
date: 2026-12-30
deciders: s-Prashants-MacBook-Pro-312bee73 (architect, `p4-a24-app-route-split-remeasured`, author), amit (accepts or rejects at the owner's bulk review)
modules: [app]   # how a card names `ebook-app/src/app` in `modules:`; amends map choice A22 and, once accepted, replaces ADR 0011 Decision 2
supersedes:      # none whole; once accepted, replaces ADR 0011 Decision 2 ("src/app stays whole") and its "src/app per route folder" row
---

# ADR-0013 — `src/app` per route folder, root files by name

## INDEX
1. [Decision](#decision) — the owner's question first; route folders, root files, the sweep, an unnamed route, the gate
2. [Context](#context) — why the route split is back: ADR 0011's own trigger fired
3. [Consequences](#consequences) — the gain (E 46 → 42), the costs, what still serialises
4. [Alternatives rejected](#alternatives-rejected) — `src/app` whole, every file, composition per module, route groups, `ui-kit`, test files, the upper bound
5. [Evidence](#evidence) — the measurement, its board commit, the sources
6. [Revisit when](#revisit-when)

`E<n>`: [Evidence](#evidence). Numbers: `prototypes/app-route-split/measure.py` and `diff_up.py` over the board at
knowledge-repo `78f3ffb2` (155 open cards), README §Results.

## Decision

**The owner's question (bulk review): accept ADR 0013, `src/app` named per route folder?** The author recommends **yes**:
on top of ADR 0011 (accepted), it shortens E by 4 cards, C and D by 3, with no criterion, test or review level changed (E1).

| Chain to finish (cards, `depends_on`; the claim-time model gives the same) | B | C | D | E |
|---|---|---|---|---|
| Today (`src/app`, `languages` whole) | 9 | 33 | 38 | 51 |
| ADR 0011 alone (`languages` per feature; accepted 2026-12-30) | 7 | 29 | 33 | 46 |
| **ADR 0011 + this ADR** | **7** | **26** | **30** | **42** |
| The seed's upper bound for both (15 edges dropped unchecked); with `claim.sh` holds | 7 | 17; 24 | 18; 28 | 24; 40 |

If accepted:

1. **Route folders.** A card that edits a route names its route folder, `ebook-app/src/app/<folder>`: the folder of the URL's
   first segment (`new`, `orders`, `library`, `sign-in`, `pay`, `prices`, `receipts`, `terms`, `notices`, `account`, …); under
   `admin/` and `api/` of its first two (`admin/orders`, `api/payments`), and under `api/admin/` its first three
   (`api/admin/prices`). The folder holds every
   file under it: `page.tsx`, `route.ts`, `actions.ts`, a nested `layout.tsx`, dynamic segments, colocated components (E3).
   A card names a single file in it instead only when its criteria name that file and it edits nothing else there, as three
   cards already do (E5). A card that creates a route names the folder it will create. A card that guards or walks a whole
   area names the area (`p6-f11-01`: `admin` and `api/admin`), which holds every route below it.
2. **Root files by name.** Each file at `src/app`'s root is named by path when a card edits it: `layout.tsx`, `page.tsx`,
   `not-found.tsx`, `error.tsx`, `global-error.tsx`, the A22 glue (`page-context.ts`, `client-lang.ts`, `error-screen.tsx`),
   `composition.ts`, `ai.ts`, `local-ai.ts` (E3); a card that adds one (a `globals.css`, a new glue file) names the new path,
   and it must fit A22 (only route files import it; it decides nothing) or go to its module. Composition stays in the one
   `composition.ts`; the worker entry stays `ebook-app/src/worker`; a request proxy stays `ebook-app/src/proxy.ts` by file
   (ADR 0011 Decision 5).
3. **`src/app` whole** stays a valid entry, for a card that changes something under every route (a framework codemod, a
   rename across routes). The two D cards that check every screen, `p6-f12-07` and `p6-f12-08`, name every route folder and
   root page file of A-D's cards instead, so E's admin cards run beside them, as ADR 0011 Decision 4 names A-D's catalogue
   folders.
4. **Test files unchanged.** module-map §Files no module owns rule (c) applies to a card that holds any `src/app` entry;
   the four shared screen test files stay whole (splitting them gains nothing, E1).
5. **A route the card did not name**: the card stops and releases, with the discovery in its handoff log
   (claim-protocol §Module exclusivity); the planner adds the entry, re-runs the collision check and adds the edge it needs.
   The re-module pass names each card's folders from its criteria, its Goal's design ids and module-map-surface §Routes
   (`measure.py` `R` is that reading), and where a card's text leaves it open names the wider folder (`admin`, not
   `admin/orders`): a wider entry costs parallel work, never correctness.
6. **Gate.** Takes effect when the owner accepts it (`p0f-65`'s prefix compare has landed, E4). `p5-a22-remodule-screens`
   applies it in the same pass as ADR 0011, from README §Edge list, ADR 0013, re-derived with `measure.py -v` and applied
   only when `diff_up.py --0013` exits 0. Until then every card keeps `ebook-app/src/app` whole (a card that already names
   a narrower path keeps it), and `p5-a22` applies ADR 0011 alone.

## Context

The owner asked (2026-12-30) to parallelise C, D and E as far as possible without loss of product quality, and chose "Both
splits": ADR 0011 (`languages` per feature) was accepted the same day, and the route split was to be re-measured. ADR 0011
rejected it on 2026-12-29 because it changed no number on the board of `d5a54c65`, and named its own trigger: "after
`p5-milestone-reorder` has run: re-measure; reopen the `src/app` or `ui-kit` rows if a tie only through one of them is then
on the longest chain". `p5-reorder-milestones-b-to-e` (its successor) put every shared module's cards in milestone order,
B first, and five edges now exist only to keep two cards off `src/app` (README §Upper-bound edges). 41 todo cards hold
`src/app` whole; 36 of them name no path in it. Next's App Router maps one folder to one URL segment, and files
colocated in a segment are not routable (E3), so a route folder is a natural unit of ownership; `claim.sh` compares entries
on whole path segments since `p0f-65` (E4), so `…/src/app/new` and `…/src/app` are held apart, and `…/new` and `…/orders`
are not.

## Consequences

**Accepted costs**
- 41 todo cards re-moduled onto route-folder and root-file entries (`measure.py -d` lists 39, the three cards that already
  name files included), the folders fixed before the cards are built.
- A stop-and-release for each route or root file a card finds it needs and did not name. How often is `UNVERIFIED` (E7);
  [Revisit when](#revisit-when) sets the limit.
- 9 drops and 11 adds on `depends_on` (README §Edge list, ADR 0013), with 149 upstream losses on 47 cards, every one a
  whitelist row a reviewer reads; the adds keep orders cards rely on (`composition.ts`, `src/worker`, `orders`, `ui-kit`).

**What it buys:** E 46 → 42, C 29 → 26, D 33 → 30 over ADR 0011 alone; 72 of 155 open cards start earlier than today; no
milestone card waits on a later milestone (0, as today). E's admin cards stop waiting on D's word sweep (`f12-08 → f11-01`
dropped; ADR 0011 Decision 4 keeps every admin word checked).

**What still serialises** (README §What still serialises): `orders`, `billing`, `admin`, `library`, `layout`; seven links
on `composition.ts`, each also on `src/worker`, `orders` or a test file, or a `calls` tie; `f12-07 → f11-01` on `ui-kit`;
E's end-to-end cards. No link of the 42-card chain is a tie through a route folder alone.

**Constraints this imposes**
- No re-moduled card lists `ebook-app/src/app` whole, except under Decision 3. No card edits a root file or a route folder it
  did not name.

**Follow-ups**
- `p5-a22-remodule-screens` (re-carded by `p4-a24`): one re-module pass, ADR 0011 now and this ADR once accepted; its code
  card adds, if this ADR passes, a test that `src/app`'s root holds only listed files, so a new root file cannot land unnamed.
- On acceptance: ADR 0011's status gains "Decision 2 superseded by 0013" (the one edit an accepted ADR allows), and
  module-map §Files no module owns and A22 drop "pending the owner".

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| Keep `src/app` whole (ADR 0011 Decision 2) | E 46, C 29, D 33 against 42, 26, 30 (E1); five edges then exist only to keep cards off one folder | The re-module pass measures under 3 cards gained on E, or the stop-and-release limit in Revisit when is hit |
| Name every file, not folders | No link of the 42-card chain is a tie through a route folder alone (E1 `-w`), so it gains nothing; a page and its `actions.ts` change together, so it multiplies stop-and-release | A re-run with a tie through one route folder only on the longest chain |
| Composition per module (`src/app/composition/<module>.ts`, ADR 0011's rejected `_wiring`) | 42 either way (E1 `-c`): every composition link of the chain also shares `src/worker`, `orders` or a test file, or is a `calls` tie; a folder read brings back ADR 0011's four open Mediums | `src/worker` is split, or a tie through `composition.ts` alone is on the chain |
| Route groups per feature (`src/app/(f08)/library`) | A code card to move every route, and routes are shared across features (`new`: f02, f05, f09; `orders`: f02, f03, f04, f09), so no feature group can own one; at best it equals the folder split | Most routes come to have one feature only |
| `ui-kit` per component as well | 42 either way (E1): `f12-07` changes the font stacks, so holds `ui-kit` whole, and that is the one `ui-kit` link left (`f12-07 → f11-01`) | `f12-07`'s font stacks move to one `ui-kit` file, so it no longer holds `ui-kit` whole |
| Shared screen test files per feature as well | 42 either way (E1); `explore.ts` and `rendered.ts` are code and cannot be split by feature | A re-run with a tie through those files alone on the chain |
| Take the seed's upper bound (drop all 15 edges) | Drops six edges cards rely on (`f09-03 → f02-15` calls `billing.refund`; `f12-07 → f12-08`, every screen; README §Upper-bound edges); `diff_up.py --upper` fails; and with `claim.sh` holds it is 40, not 24 | None: it trades quality for a number |

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Chains to finish B-E: today 9/33/38/51; route split alone 9/31/36/49; ADR 0011 7/29/33/46; ADR 0011 + 0013 7/26/30/42, the same with `ui-kit` per component, with test files per feature, and with `-c`; the claim-time model gives the same per milestone; 0 cards wait on a later milestone in every row. Upper bound 7/25/19/32 (0011) and 7/17/18/24 (both), 44 and 40 on E with `claim.sh` holds | `cd board && python3 -I ../prototypes/app-route-split/measure.py -v -w -d` (and `-c`) on a copy of `board/` at knowledge-repo `78f3ffb2`; `prototypes/app-route-split/run-output.txt`, identical under `PYTHONHASHSEED` 1 and 7 | 2026-12-30 |
| E2 | Of the seed's 15 edges, 9 are drops (4 of them ADR 0011's) and 6 are kept, each with the reason | README §Upper-bound edges (`measure.py -v`) | 2026-12-30 |
| E3 | Folders define URL segments; a route is public only with `page` or `route`; colocated files are not routable; route groups `(name)` leave the URL; `proxy.ts` is the request proxy. `src/app` at ebook-app `origin/master` `c969741`: root `layout.tsx`, `not-found.tsx`, `error.tsx`, `global-error.tsx`, `page-context.ts`, `client-lang.ts`, `error-screen.tsx`, `composition.ts`, `ai.ts`, `local-ai.ts`; routes `new/`, `orders/[orderId]/`, `refused-topics/`, `sign-in/`, `library/versions/[versionId]/screen.pdf/` | https://nextjs.org/docs/app/getting-started/project-structure (last updated 2026-07-21, read 2026-12-30); `git ls-tree -r --name-only origin/master src/app` in ebook-app | 2026-12-30 |
| E4 | `claim.sh` holds a folder entry and every path under it apart, compared on whole path segments | `factory/standards/claim-protocol.md` §Module exclusivity (`p0f-65`, landed) | 2026-12-30 |
| E5 | Three open cards already name `src/app` files: `p6-f02-05…m1` (`new/actions.ts`, `composition.ts`, `ai.ts`, `local-ai.ts`), `p6-f02-08…m1` (`new/page.tsx`), `p6-f02-17…m1` (`composition.ts`, `orders`) | their `modules:` at `78f3ffb2` | 2026-12-30 |
| E6 | `diff_up.py` exits 0 on README §Edge list (22 cards lose 95 upstream cards) and on §Edge list, ADR 0013 (47 cards, 149), every loss a whitelist row, none stale, none gained; and 1 on `--upper` (70 cards, 1,296 losses on no row) | `prototypes/app-route-split/diff-output.txt` | 2026-12-30 |
| E7 | How many re-moduled cards will find a route they did not name | `UNVERIFIED`: no card has run under this rule; the limit is in Revisit when | 2026-12-30 |

## Revisit when

- `p5-a22-remodule-screens`'s re-run gives fewer than 3 cards on E over ADR 0011 alone, or `diff_up.py --0013` fails.
- More than 2 of the first 10 re-moduled route cards stop and release for an unnamed `src/app` path (E7).
- `f12-07` no longer holds `ui-kit` whole, or a tie through one route folder, `composition.ts` or a shared test file alone is
  on the longest chain: re-measure the matching row above.
- A Next.js major version changes the folder-to-route convention (E3).
