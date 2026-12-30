---
id: 0011
title: A card holds the words of its own feature, not all of languages; src/app and ui-kit stay whole
status: accepted; Decision 2 superseded by ADR 0013 (accepted 2026-12-30)
date: 2026-12-29
deciders: s-Prashants-MacBook-Pro-29c28627 (architect, `p4-a22-app-route-split`, narrowed by `p4-a22-languages-only`, author), amit (accepts or rejects at the owner's bulk review)
modules: [languages]   # how a card names it in `modules:`; amends map choice A22 (module-map-choices.md) once accepted
supersedes:      # none; amends A22, a map choice, not an ADR
---

# ADR-0011 — `languages` per feature; `src/app` and `ui-kit` whole

## INDEX
1. [Decision](#decision) — a card's `languages` entry, the sweep, what stays whole, the gate
2. [Consequences](#consequences) — the honest gain (52 → 47; M1-M3 28 → 25), what still serialises, the exact edges
3. [Alternatives rejected](#alternatives-rejected) — the route split, the worker folder read, `ui-kit`, each with a trigger
4. [Evidence](#evidence) — the measurement, its command, and the sources
5. [Context](#context) — the 53-card chain
6. [Revisit when](#revisit-when)

`E<n>`: [Evidence](#evidence). Numbers: `prototypes/app-route-split/measure.py` and `diff_up.py` (E1, E5) over the board at
knowledge-repo `d5a54c65` (142 open cards), the same board the prototype README names. History: `p4-a22-app-route-split`
proposed a split of `src/app` per route and of `languages` per feature; its follow-up `.f1-upstream-closure-proven` proved
the edge list; that card's round 1 measured that the whole gain comes from `languages` (finding 1), and the coordinator
narrowed this ADR to it (2026-12-29, owner-delegated, recommended option; card `p4-a22-languages-only`). The route split
is now an alternative rejected; its route table is in this file's history at `d5a54c65`.

## Decision

1. **`languages` is split per feature, for words only.** The catalogue becomes `src/modules/languages/catalogue/<fNN>/`
   (`en.ts`, `hi.ts`, later languages beside them) plus `catalogue/core/` for words no one feature owns (`app.name`, `nav.*`,
   `notfound.*`, `error.*`); `catalogue/index.ts` merges them and lists every feature folder of the plan (f01-f12, core)
   from the start, so no card edits it again. A card that adds or changes words names its feature's folder
   (`ebook-app/src/modules/languages/catalogue/f08`), not `ebook-app/src/modules/languages`; a card that changes
   `languages`' code (`badChars`, `pickLang`, `sms`, `OFFERED`) names `ebook-app/src/modules/languages/index.ts` as well.
   A word belongs to the feature of the card that adds it; a later card of another feature that needs it reuses the key
   and does not move it.
2. **`src/app` stays whole, as A22 says.** A card that edits any route, glue file or composition under `src/app` lists
   `ebook-app/src/app`. Composition and the worker entry stay as the map has them (`app` row: "wires all subscriptions …
   in the worker entry"); `p6-f02-11` makes the worker entry and `p6-f03-worker-adapters` AC2 sets its path. This ADR adds
   no `_wiring` folder and no folder read.
3. **`ui-kit` stays whole** (`ebook-app/src/modules/ui-kit`). With `src/app` whole, splitting it changes no measured number
   (E1).
4. **The `languages` sweep names the M1-M3 words only** (owner-delegated 2026-12-29: recommended option). `p6-f12-08` is M3
   and checks every word; it names `languages/index.ts`, `catalogue/core` and the catalogue folders of the features with
   an M1-M3 card on `languages`, not `languages` whole, so f11's M4 word cards hold `catalogue/f11` beside it. Each M4
   admin card carries its own words in both languages and keeps the sweep's checks green: `p6-f12-08`'s test reads the
   whole catalogue and every `page.tsx` (its AC1, AC2), so a later admin word or page is checked when it lands. `p6-f12-07` and `p6-f12-08` hold `src/app`
   whole; the claim check holds each apart from an M4 admin card on it, and the planner orders such pairs M3-first
   (`p5-milestone-reorder` AC1). Rejected: `p6-f12-08` holding `languages` whole (47 either way, E1 `-s`; it only makes
   f11's word cards wait on it).
5. **Root files** stay as module-map §Files no module owns says, by file. A request proxy, if a card adds one, is Next 16's
   `proxy.ts`, the file once called middleware (E2), at `src/proxy.ts`: a root file no module owns, named by file
   (`ebook-app/src/proxy.ts`). None exists at ebook-app `origin/master` `fb73e47` (E3).
6. **Gate.** A card naming `…/languages/catalogue/f08` and an older card naming `ebook-app/src/modules/languages` overlap
   only once `p0f-65-claim-prefix-aware-modules` is done: until then `claim.sh` compares entries as exact strings. So
   re-moduling a card's `languages` entry is safe only after `p0f-65` is done **and** this ADR is accepted; until both,
   every card keeps `ebook-app/src/modules/languages` whole, as A22 says.

## Consequences

**Accepted costs**
- The gain is small and all of it comes from `languages`: **52 → 47** on `depends_on` alone, the planner's graph after the
  edge list; **28 → 25** among M1-M3 cards, what ships before admin; 54 → 50 in a model that also orders the pairs
  `claim.sh` holds apart (E1). 74 of 142 open cards start earlier. The split lets the planner drop 3 edges: the other
  candidates carry something a card relies on (E5). 11 cards lose upstream cards they never relied on (README §Whitelist).
- One code change before any re-moduled card names a catalogue folder (Follow-ups), and a card that later finds it adds a
  word of another feature reuses that feature's key or stops and releases (claim-protocol §Module exclusivity).

**What still serialises work** (the links of the 47-card chain, E1 `-w`; every link is a `depends_on` edge)
- f02's form cards and `f02-12`; f03's notice and attempt cards; f09's refunds and payments (`billing`, `orders`); f11's
  admin cards (`admin`); `f04-12`, `f05-11` and the f05 layout cards; f08's library screens; `f12-05` to `f12-09`.
- It crosses the milestones twice, through edges cards rely on: `f11-09 → f04-12` (M4 → M3, the one edge this ADR adds:
  `f04-12`'s Why names `p6-f11-09` for `orders` and `ui-kit`, which stay whole; it was upstream already, through the
  dropped `f11-09 → f04-11`) and `f08-10 → f12-05` (M4 → M3, kept: `f12-05`'s Why names it for `accounts`, `orders`,
  `catalog`, `messaging`). With `f11-01 → f08-01` and `f04-13 → f12-02` (milestones.md §Dependency conflicts) these are the
  four direct M4 → M3 edges left; 20 M3 cards have an M4 card upstream (22 today). `p5-milestone-reorder` AC2 re-orders
  them, the add included; the 47 includes them.
- Shared entries the claim check still holds apart: `src/app` (42 open cards), `orders` (26), `ui-kit` (14), `billing`
  (10), `admin` (10), the shared test helpers until `p6-f02-01-order-form.m2-gathered` lands, and per catalogue folder at
  most 9 (`f02`). They are in the claim-time model (50), not in the edge list: by milestones.md §Decisions a same-module
  pair needs no `depends_on`; `claim.sh` holds it apart (exit 3) and the planner orders it where a plan puts both in one
  phase. `layout.tsx` and the other glue are part of `src/app`; `src/proxy.ts`, if made, is named by file (Decision 5).

**Constraints this imposes**
- No re-moduled card lists `ebook-app/src/modules/languages` whole. No card edits `catalogue/index.ts` after the
  restructure card.

**Follow-ups**
- `p5-milestone-reorder` (its AC2 and AC5): re-order the M4 → M3 edges, this ADR's add `f11-09 → f04-12` among them, and
  seed the re-module card. Once this ADR is accepted **and** `p0f-65` is done, that card re-modules each todo card's
  `languages` entry to its catalogue folder (and `index.ts` for the three code cards, Decision 4 for `p6-f12-08`), and
  changes exactly the `depends_on` edges of [README §Edge list](../prototypes/app-route-split/README.md#edge-list) at that
  time: today **drop 3** (`f02-12 → f03-04`, `f03-15 → f01-04`, `f11-09 → f04-11`) and **add 1** (`f11-09 → f04-12`). It
  first re-derives both tables with `measure.py -v` on the board as it then stands, and applies them only when `diff_up.py`
  exits 0 (every loss a README §Whitelist row, 133 losses on 11 cards today). Exit 2 means the board moved: re-derive.
- A code card *(not yet carded; the planner step cuts it, before the first re-moduled card)*: move the catalogue to
  `catalogue/<fNN>/` and `core/` with `catalogue/index.ts` listing f01-f12 and core, and a test that no key is defined twice.

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| Keep A22: `languages` whole | 52 on `depends_on`, 28 on M1-M3 (E1): 44 open cards hold `languages`, so cards of different features wait on each other for words | `p0f-65` is rejected, so a folder and a file inside it cannot be held apart |
| `src/app` per route folder (this ADR's Decisions 1-2 until `p4-a22-languages-only`): one route folder per route a card edits, glue named by file | Changes no number: 47, 50 and 25 with it or without it, and 52 alone (E1). Costs re-moduling 42 cards onto about 30 route entries, fixing route names ahead of the cards (39 of 42 name no `src/app` path, E4), and a stop-and-release for every unforeseen route file. Its variants (route groups by feature, every file named) fall with it | A re-run in which a tie only through `src/app` is on the longest chain, or the claim-time model shows `src/app` costing 2 cards or more |
| Composition in `src/app/_wiring/<module>.ts`, the worker reading that folder at start-up (Decisions 3-4 until `p4-a22-languages-only`) | With `src/app` held whole the files are covered by its entry, so a file per module buys no claim; the folder read saves 1 card in the claim-time model only (51 against 50, E1 `-a`), none on `depends_on` or M1-M3, and brings four open Mediums (known-issues-architecture-part2 §round 2, findings 2-5: the runtime it loads under, `setup()` order, `register` order, every worker test loading every file) | `src/app` is split later, or `src/worker` is on the longest claim-time chain |
| Split `ui-kit` too, one file per component | With `src/app` whole: 47 → 47 (E1). Only with `src/app` split as well does it give 45, through 4 drops, 4 adds and 181 losses never closure-checked (f1 round 1 finding 3); and it needs a `ui-kit` restructure card | A re-run, after `p5-milestone-reorder`, in which a tie only through `ui-kit` is on the longest chain |
| Split `orders` (26 open cards) | Not a file-ownership change: `orders` is a domain module with one table set and one state machine (map row `orders`); splitting it is a boundary decision with its own ADR, and its cards are ordered by their own `depends_on` (E1 `-w`: every link of the 47-card chain is an edge) | A re-run in which `orders`-only ties are the longest part of the chain |
| Words in each module (`src/modules/<m>/words.ts`) | Breaks the `languages` row ("holds every word") and spreads `strings:export` and the sweep over 20 places | A third app language whose translators work per module |
| Words per card or per screen, not per feature | Same-feature cards are already ordered by `depends_on` (the measurement keeps every same-feature edge), so no gain, more files | A feature whose word cards have no order between them |

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Longest open chain on `depends_on` (milestones.md method), each variant with its own derived edge list; then the claim-time model (also orders, by (milestone, today's order), every still-overlapping pair no edge orders); then M1-M3 cards only. Today 52 / 54 / 28; `src/app` per route only 52 / 54 / 28; **`languages` per feature 47 / 50 / 25**; with `src/app` per route too 47 / 50 / 25; with `ui-kit` per component, `src/app` whole, 47 / 50 / 25; all three 45 / 48 / 25; `-a` 47 / 51 / 25; `-s` 47 / 50 / 25. 74 of 142 open cards start earlier | `cd projects/ebook-generator/board && python3 -I ../prototypes/app-route-split/measure.py -v -w -d` (`-a`, `-s`, `-u` the other rows), output `prototypes/app-route-split/run-output.txt`; identical under two hash seeds | 2026-12-29 |
| E2 | `proxy.ts` is Next 16's request proxy file | https://nextjs.org/docs/app/getting-started/project-structure (last updated 2026-07-21); ebook-app `package.json` `"next": "^16.5.3"` | 2026-12-29 |
| E3 | `src/app` at ebook-app `origin/master` `fb73e47`: `layout.tsx`, `not-found.tsx`, `error.tsx`, `global-error.tsx`, `page-context.ts`, `client-lang.ts`, `error-screen.tsx`, `new/page.tsx`, `sign-in/page.tsx`; no `src/worker`, `proxy.ts` or `middleware.ts` | `git ls-tree -r --name-only origin/master src/app src/worker` in ebook-app | 2026-12-29 |
| E4 | Open cards holding `languages` 44, `src/app` 42 (3 name a `src/app` path, 9 a URL path), `orders` 26, `ui-kit` 14. After the split, per catalogue folder: f02 9, f11 8, f08 7, f09 7, f03 5, f05 5, f01 4, f04 3, f12 3, core 1; `index.ts` 4 | grep of `modules:` and card bodies over `todo/`, `in-progress/`, `review/`; `measure.py` `remod` | 2026-12-29 |
| E5 | 3 drops, 1 add. With them applied, `diff_up.py` diffs every open card's full upstream set: 11 cards lose 133 upstream cards, every one a README §Whitelist row; 0 not whitelisted, 0 stale, 0 gained. On round 2's list (4 drops, 12 adds) it fails: 32 cards lose upstream, 389 losses not whitelisted. The f1 round 1 reviewer read every whitelist row against the cards' Goal, ACs, Why and Files to load | `python3 -I ../prototypes/app-route-split/diff_up.py` (exit 0) and `… --round2` (exit 1), output `prototypes/app-route-split/diff-output.txt`; the checks are `measure.py` `relies` | 2026-12-29 |
| E6 | The reliance checks read the cards' text; a tie no card writes down is not seen. A planner who also removes the four M4 → M3 edges left may get below 47 (`UNVERIFIED` how far) | `measure.py` `relies`; README §Whitelist | 2026-12-29 |

## Context

Map choice A22 made `src/app` one module, named whole, because `claim.sh` compared entries as exact strings. With
`languages` and `ui-kit`, which nearly every screen card also holds, that made 53 open cards one line
(`plans/milestones.md` §Next speed lever), and four M3 cards wait on M4 cards only for it (§Dependency conflicts). The
owner asked for a shorter delivery without less review. `p0f-65` makes `claim.sh` treat a folder as holding every path
under it, which makes a narrower entry safe. Measured edge by edge, only the `languages` entry bounds cross-feature
edges that no card relies on otherwise; ADR 0010 item 9 already names test files one by one, and this ADR does the same
for words.

## Revisit when

- The re-module card's re-run of `measure.py` gives more than 47 on `depends_on` or more than 25 on M1-M3, or `diff_up.py`
  fails, or a catalogue folder gets more than 9 open holders (today's most: `f02`, 9).
- `p5-milestone-reorder` has run: re-measure; reopen the `src/app` or `ui-kit` rows if a tie only through one of them is
  then on the longest chain.
- `p0f-65` is rejected or reverted: Decision 6 falls, and every card returns to A22.
- A third app language is added: check that per-feature catalogue folders still suit its translators.
