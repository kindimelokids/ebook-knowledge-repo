# prototypes/app-route-split — the edges ADR 0011 and ADR 0013 change, and each milestone's chain before and after

## INDEX
1. [Results](#results) — the chain to finish B, C, D and E, per lever, real and upper bound
2. [Edge list](#edge-list) — ADR 0011 alone: the exact `depends_on` changes
3. [Edge list, ADR 0013](#edge-list-adr-0013) — ADR 0011 and the route split together: the exact changes
4. [Upper-bound edges](#upper-bound-edges) — the seed's 15 edges, each judged
5. [Whitelist](#whitelist) and [Whitelist, ADR 0013](#whitelist-adr-0013) — every upstream card a card loses
6. [What still serialises](#what-still-serialises) — the links of the 42-card chain
7. [Commands](#commands) — `measure.py`, `diff_up.py`, the outputs
8. [Rules](#rules) — how the lists are derived, and what the numbers are not

Re-measured by `p4-a24-app-route-split-remeasured` (2026-12-30) on the milestone A-F board at knowledge-repo `78f3ffb2`
(155 open cards), after `p5-reorder-milestones-b-to-e` and its `.f2`. Evidence for [ADR 0011](../../adr/0011-app-route-split.md)
(accepted 2026-12-30) and [ADR 0013](../../adr/0013-app-route-split-per-route.md) (proposed). No app code; ebook-app was read
at `origin/master` `c969741`. The first measurement (`p4-a22-…f1`, `p4-a22-languages-only`, board `d5a54c65`) is this file's
history at `eb22fdf1`; its lists no longer apply (`diff_up.py` exits 2 on them).

## Results

Chain to finish a milestone = the depth of its deepest open card on `depends_on` (plans/milestones.md method). Each lever has
its own derived edge list. Claim-time model: also orders, by (milestone, today's order), every pair still holding an
overlapping entry that no edge orders, because `claim.sh` holds such a pair apart (exit 3); per milestone it gives the same
figures as `depends_on` on every row (its longest, 54 today, 49 under ADR 0011, is a side card).

| Lever | Drops, adds | B | C | D | E | Cards starting earlier |
|---|---|---|---|---|---|---|
| Today | — | 9 | 33 | 38 | 51 | — |
| `src/app` per route alone | 3, 3 | 9 | 31 | 36 | 49 | 61 |
| **ADR 0011 alone** (`languages` per feature; accepted) | 4, 4 | **7** | **29** | **33** | **46** | 72 |
| **ADR 0011 + `src/app` per route (ADR 0013)** | 9, 11 | **7** | **26** | **30** | **42** | 72 |
| + `ui-kit` per component | 9, 11 | 7 | 26 | 30 | 42 | 72 |
| + shared test files per feature | 9, 11 | 7 | 26 | 30 | 42 | 72 |
| `-c`: ADR 0011 + 0013, composition per module, not `composition.ts` whole | 9, 11 | 7 | 26 | 30 | 42 | 72 |
| `-s`: ADR 0011 + 0013, `p6-f12-08` holding `languages` whole (ADR 0011 Decision 4's rejected option) | 8, 9 | 7 | 26 | 30 | 43 | 72 |
| Seed upper bound, ADR 0011 (5 edges dropped, nothing checked) | 5, 0 | 7 | 25 | 19 | 32 | — |
| the same, with `claim.sh` holds | | 7 | 27 | 31 | 44 | — |
| Seed upper bound, ADR 0011 + 0013 (15 edges dropped) | 15, 0 | 7 | 17 | 18 | 24 | — |
| the same, with `claim.sh` holds | | 7 | 24 | 28 | 40 | — |

The route split gains **4 cards on E** (46 → 42), 3 on C and 3 on D, on top of ADR 0011; B gains nothing. No milestone card
waits on a later milestone in any row (0 today). The seed's upper bound (the card's table, reproduced: 33 → 32 since `.f2`)
drops edges cards rely on (§Upper-bound edges) and ignores that cards still sharing a route folder, `composition.ts`,
`orders` or a test file are held apart by `claim.sh`: with those holds it is 40, not 24.

## Edge list

ADR 0011 alone. Exactly these changes; `diff_up.py` applies them and fails on any loss outside §Whitelist.

| Change | From | To |
|---|---|---|
| drop | `f03-14` | `f01-04` |
| drop | `f05-07` | `f03-15` |
| drop | `f05-07` | `f08-04` |
| drop | `f05-11` | `f04-11` |
| add | `f03-14` | `f01-06` |
| add | `f04-12` | `f04-11` |
| add | `f05-04` | `f03-15` |
| add | `f05-11` | `f12-05` |

## Edge list, ADR 0013

ADR 0011 and the route split applied together (the full list, not a difference). `diff_up.py --0013` checks it.

| Change | From | To |
|---|---|---|
| drop | `f01-07` | `f09-04` |
| drop | `f02-12` | `f03-09` |
| drop | `f03-14` | `f01-04` |
| drop | `f05-07` | `f03-15` |
| drop | `f05-07` | `f08-04` |
| drop | `f05-11` | `f04-11` |
| drop | `f09-04` | `f09-06` |
| drop | `f09-10` | `f08-07` |
| drop | `f12-08` | `f11-01` |
| add | `f01-06` | `f09-04` |
| add | `f01-07` | `f09-06` |
| add | `f02-11` | `f03-09` |
| add | `f03-14` | `f01-06` |
| add | `f04-12` | `f04-11` |
| add | `f05-04` | `f03-15` |
| add | `f05-11` | `f12-05` |
| add | `f09-04` | `f08-07` |
| add | `f09-10` | `f04-12` |
| add | `f12-07` | `f11-01` |
| add | `f12-08` | `f08-09` |

Every add keeps an order the downstream card relies on (named in its text, or a still-shared entry: `composition.ts`,
`src/worker`, `orders`, `ui-kit`, a catalogue folder); each was upstream already, through a dropped edge.

## Upper-bound edges

The seed's 15 edges (shared modules only `languages` or `src/app`), each judged for ADR 0011 + 0013 by `measure.py -v`:

| Edge | Verdict | Why |
|---|---|---|
| `f03-14` → `f01-04`, `f05-07` → `f03-15`, `f05-07` → `f08-04`, `f05-11` → `f04-11` | dropped (ADR 0011 already) | the Why gives only an order on `languages` |
| `f01-07` → `f09-04`, `f02-12` → `f03-09`, `f09-04` → `f09-06`, `f09-10` → `f08-07`, `f12-08` → `f11-01` | dropped | the Why gives only an order on `src/app` (and `languages`) |
| `f09-03` → `f02-15` | kept | `f02-15` calls `billing.refund`, which `f09-03` builds (`CALLS`) |
| `f03-12` → `f03-13` | kept | named in Why for `status` |
| `f08-07` → `f08-09` | kept | named in `f08-09`'s criteria |
| `f09-06` → `f09-07` | kept | named in a Why sentence that also gives `billing` and `orders`; its "(`src/app`, `languages`)" is a parenthesis, which the checks read as a need, as they must for "`p6-f03-12` (`status`)". Not on the 42-card chain |
| `f04-11` → `f12-05` | kept | both still hold `languages/index.ts` (`languages`' code) |
| `f12-07` → `f12-08` | kept | `f12-08` checks every screen, and `f12-07` builds one |

`diff_up.py --upper` applies all 15 drops against §Whitelist, ADR 0013 and fails (exit 1): 70 cards lose upstream cards,
1,296 losses on no whitelist row, through the six kept edges.

## Whitelist

ADR 0011 alone: 95 losses. Each row: the cards that lose the same upstream cards through the same dropped edge. For every
pair, `measure.py` `relies` checked that the card does not rely on the lost card (§Rules).

| Card | Loses | Through the dropped edge |
|---|---|---|
| f01-04, f01-05 | f02-13, f02-14, f02-15, f03-11, f03-12, f03-13, f03-14, f05-03, f05-05, f05-06, f05-07, f05-08, f05-09, f09-01, f09-03 | `f03-14` → `f01-04` |
| f01-01, f01-02, f01-03, f02-09, f02-10, f02-11, f02-12, f02-13, f03-09, f03-15, f03-worker-adapters, f08-04, f08-05, f08-06, f09-02 | f05-03, f05-05, f05-06, f05-07 | `f05-07` → `f03-15` |
| f04-11, f04-13, f12-01, f12-02, f12-04 | f05-11 | `f05-11` → `f04-11` |

## Whitelist, ADR 0013

ADR 0011 and the route split together: 149 losses.

| Card | Loses | Through the dropped edge |
|---|---|---|
| f08-07, f08-08, f09-04, f09-05, f11-02 | f01-07 | `f01-07` → `f09-04` |
| f01-01, f01-02, f01-03, f01-04, f01-05, f03-09 | f02-12, f05-03, f05-05, f05-06, f05-07 | `f02-12` → `f03-09` |
| f03-12, f04-03, f04-04, f04-05, f04-06, f04-07, f04-08, f04-09, f04-10, f08-03 | f02-12 | `f02-12` → `f03-09` |
| f01-04, f01-05 | f02-13, f02-14, f02-15, f03-11, f03-12, f03-13, f03-14, f05-08, f05-09, f09-01, f09-03 | `f03-14` → `f01-04` |
| f02-09, f02-10, f02-11, f02-12, f02-13, f03-15, f03-worker-adapters, f08-04, f08-05, f08-06, f09-02 | f05-03, f05-05, f05-06, f05-07 | `f05-07` → `f03-15` |
| f04-11, f04-13, f12-01, f12-02, f12-04 | f05-11 | `f05-11` → `f04-11` |
| f09-06 | f09-04 | `f09-04` → `f09-06` |
| f08-07, f08-08 | f09-02, f09-05, f09-06, f09-07, f09-08, f09-09, f09-10 | `f09-10` → `f08-07` |
| f11-01, f11-03, f11-04, f11-05, f11-06, f11-07, f11-08, f11-09, f11-10 | f12-04, f12-08 | `f12-08` → `f11-01` |

The last row: E's admin cards no longer wait on D's word sweep. ADR 0011 Decision 4 already covers it: each admin card
carries its own words in both languages, and `f12-08`'s test reads the whole catalogue and every `page.tsx`, so an admin
page is checked whichever lands first.

## What still serialises

The 42-card chain (`measure.py -w`): B's layout and library cards (`layout`, `render`, `library`, `ui-kit`); `f08-06 → f02-09`
(`orders`); C's form cards (`new`, `orders`, the f02 catalogue folder and the shared screen test files); the composition
line `f02-11 → f03-09 → f03-12 → f02-14 → f09-03 → f02-15` (`composition.ts`, `src/worker` on the first four links, the last
three `calls` ties too) and `f03-14 → f01-06 → f09-04` (`composition.ts` with `orders` and test files, then `src/worker`);
f03's screens, f09's `billing` line; `f12-07 → f11-01` (`ui-kit`: `f12-07` changes the font stacks, so holds it whole); f11's
`admin` line and E's end-to-end cards. **No link is a tie through a route folder alone**, so naming route files one by one
cannot shorten it; nor can composition per module (`-c`), `ui-kit` per component or the shared test files per feature.

## Commands

```sh
cd projects/ebook-generator/board   # E1 ran on a copy of this folder at 78f3ffb2 (git archive), so no other session moved it
python3 -I ../prototypes/app-route-split/measure.py -v -w -d   # all rows, both lists, the verdicts, the links: run-output.txt
python3 -I ../prototypes/app-route-split/measure.py -c         # composition per module; -s: f12-08 keeps languages whole
python3 -I ../prototypes/app-route-split/diff_up.py            # §Edge list against §Whitelist: exit 0
python3 -I ../prototypes/app-route-split/diff_up.py --0013     # §Edge list, ADR 0013 against its whitelist: exit 0
python3 -I ../prototypes/app-route-split/diff_up.py --upper    # the seed's 15 drops: exit 1 (the regression check)
```

Outputs: [run-output.txt](run-output.txt) (`measure.py`, identical under `PYTHONHASHSEED` 1 and 7) and
[diff-output.txt](diff-output.txt) (the three `diff_up.py` runs). A run takes about a minute. `diff_up.py` exits 2 when the
board has moved so that an edge of a list is gone or has a card in done: re-derive with `measure.py -v`, copy the tables
here, and re-run. `measure.py` prints whether each README list is still the derived one.

## Rules

- `languages`: per feature folder (`…/languages/catalogue/<fNN>`), plus `index.ts` for the three cards that change its code;
  `p6-f12-08` names `index.ts`, `core` and every A-D feature's folder (ADR 0011 Decision 4).
- `src/app` (the route rows): each card's route folders and glue files from `measure.py` `R`, read from its criteria, Goal's
  design ids and module-map-surface §Routes; the card's composition is `composition.ts` by file (`-c`: a file per module);
  `p6-f12-07` and `-08` name every A-D route folder (`SWEEP`). A card that already names a narrower `src/app` path keeps it.
- Shared test files (last row): `rendered-words.test.ts`, `helpers/conditionals.ts`, `languages.test.ts` per feature;
  `explore.ts` and `rendered.ts` are code and stay whole.
- **Candidate drop**: an edge whose two cards shared only split modules, share no entry after, and that the downstream card
  does not rely on. Same-feature edges are candidates too (since `p4-a24`; the reliance checks apply to them).
- **Reliance** (`relies`, in order): a `calls` row (`CALLS`); the upstream card named in the Goal, criteria, Files to load or
  Out of scope; named in a Why sentence that gives a need, or a module not split — unless the sentence ties the two by order
  only ("the card before this one on `x`", "B's last card on `x`", with no "needs", "makes", "builds", "calls" and the like
  in what it says of that card; `ordering`, since `p4-a24`): whatever module the two still share is then the next check's;
  one of its screens named; "every screen" in the Goal or criteria (not in an ordering sentence); "every public page"; an
  entry the two still share after the split.
- Then, to a fixpoint, every upstream card a card loses and relies on is added back as a direct edge; the adds are
  transitively reduced. What is left lost is the whitelist.
- The checks read the cards' text. They can miss a tie no card writes down; `diff_up.py` makes every such loss visible, row
  by row, for a reviewer to read.
