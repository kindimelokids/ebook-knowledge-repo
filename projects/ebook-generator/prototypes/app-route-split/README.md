# prototypes/app-route-split — how long the open chain is if `src/app` and `languages` are split

## INDEX
1. [Results](#results) — the numbers ADR 0011 rests on
2. [Command](#command) — how to re-run it
3. [Rules](#rules) — what the script assumes, and where it is only a bound

Card `p4-a22-app-route-split`, 2026-12-29, knowledge-repo `e9b1a60a` (round 2: milestone order, reliance edges, worker
entry). Evidence for [ADR 0011](../../adr/0011-app-route-split.md) E1, E5. No app code; the script reads the board only.

## Results

| Variant | Longest open chain |
|---|---|
| `depends_on` only, as the board stands (`plans/milestones.md` §Dependency conflicts method) | 52 |
| Today's modules, overlapping unordered pairs ordered by (milestone, today's order) | 54 |
| `src/app` per route folder; `languages`, `ui-kit` whole | 54 |
| `src/app` per route folder; `languages` per feature (code in `index.ts`) | **48** |
| The same, and `ui-kit` per component | 48 |
| Row 4, every `_wiring` card also naming the worker entry (`-a`) | 49 |
| Row 4, `p6-f12-08` keeping `languages` whole (`-s`) | 51 |

Under row 4, 27 of the 42 cards holding `src/app` and 66 of the 140 open cards start earlier; 8 edges shared only
`src/app` or `languages`; after the reliance check the planner drops 4 and adds 12 (`-v`; ADR 0011 Follow-ups); no card
loses an upstream card its Goal or ACs name (`-e`). Round 1's 37 came from ordering shared pairs in today's order,
milestone-blind, and from dropping orderings that cards rely on. Full output: [run-output.txt](run-output.txt).

## Command

```sh
cd projects/ebook-generator/board && python3 -I ../prototypes/app-route-split/measure.py -v -e -w -d
```

`-v` dropped and required edges and the M3 cards still waiting on M4; `-e` the upstream diff per card; `-w` why each link
of the chain is there; `-d` per-card depth and the holders of each route entry. Output is the same under any hash seed.

## Rules

- `R` maps each card that holds `ebook-app/src/app` to its entries (ADR 0011 §Route folders); `SWEEP` cards name every
  route entry of an M1-M3 card (Decision 8). `languages`: per feature folder, plus `index.ts` for the three cards that
  change its code; `p6-f12-08` names `index.ts`, `core` and every M1-M3 feature's folder.
- An edge between cards of different features is dropped when the two shared only `src/app`, `languages` (or `ui-kit`)
  before and share nothing after; `KEEP` lists three such edges whose card names a call; `ADD` gives `p6-f12-05` the three
  pages it translates.
- `REQ`, to a fixpoint: a card that was upstream and is named in the card's Goal or ACs, or in a Why sentence naming a call,
  stays upstream (F); one named in a Why sentence for a module kept whole, or for none, is ordered by (milestone, today's
  order) (M); one named only for a split module is dropped. Edges are added one at a time and never close a cycle.
- Every pair that still overlaps and is unordered is ordered by (milestone, today's order), in-flight cards first: the
  order `p5-milestone-reorder` AC1 requires. Three M4 → M3 `depends_on` edges remain in the graph and in the 48.
