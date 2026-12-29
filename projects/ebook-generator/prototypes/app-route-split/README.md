# prototypes/app-route-split — the edges ADR 0011 changes, and the chain before and after

## INDEX
1. [Results](#results) — the chain before and after, per variant
2. [Edge list](#edge-list) — the exact `depends_on` changes the planner applies (ADR 0011 Follow-ups)
3. [Whitelist](#whitelist) — every upstream card a card loses, and why the only tie was a split module
4. [Commands](#commands) — `measure.py`, `diff_up.py`, the outputs
5. [Rules](#rules) — how the list is derived, and what the numbers are not

Card `p4-a22-app-route-split.f1-upstream-closure-proven`, 2026-12-29, board of knowledge-repo `15671f2c` and later (the
script reads the board as it is). Evidence for [ADR 0011](../../adr/0011-app-route-split.md) E1, E5. No app code.

## Results

| Variant | `depends_on` only (milestones.md method) | Claim-time model |
|---|---|---|
| Today's modules | 52 | 54 |
| `src/app` per route folder; `languages`, `ui-kit` whole | 52 | 54 |
| `src/app` per route folder, `languages` per feature (**the decision**), with the edge list below | **47** | **51** |
| The same, and `ui-kit` per component (`-u`: each card also edits `ui-kit/index.ts`) | 45 | 49 |
| The decision, every `_wiring` card also naming the worker entry (`-a`) | 47 | 52 |
| The decision, `p6-f12-08` keeping `languages` whole (`-s`) | 47 | 51 |

The first column is the planner's graph: the board's `depends_on` with the edge list applied, nothing else. The second is a
model, not edges: it also orders, by (milestone, today's order), every pair of cards that still hold an overlapping entry
and that no edge orders, because `claim.sh` holds such a pair apart (exit 3). Under the decision 34 of the 42 `src/app` cards
and 74 of the 142 open cards start earlier (`-d`). 20 M3 cards still have an M4 card upstream (22 today), through edges
this ADR keeps because cards rely on them; `p5-milestone-reorder` re-orders those. Rounds 1 and 2 reported 37 and 48 from
a model that let re-serialisation stand in for edges no planner adds; neither number holds.

## Edge list

Exactly these changes, and no others. `diff_up.py` applies them and fails on any loss outside §Whitelist.

| Change | From | To |
|---|---|---|
| drop | `f02-12` | `f03-04` |
| drop | `f03-15` | `f01-04` |
| drop | `f11-09` | `f04-11` |
| add | `f11-09` | `f04-12` |

The dropped edges' cards give them, in "Why these dependencies", only for `languages`:

| Dropped edge | The sentence |
|---|---|
| `f02-12` → `f03-04` | "`p6-f02-12-order-record` is the f02 chain's last card on `languages` before this one;" |
| `f03-15` → `f01-04` | "`p6-f03-15-library-being-made` is the last open card on `languages`, where this card adds the email's words (plan Risk 1)." |
| `f11-09` → `f04-11` | "`p6-f11-09` is the last open card on `languages`: it follows `p6-f09-10` and every other card that edits it (plan Risk 10)." |

The add, `f11-09` → `f04-12` (M4 → M3), keeps an order `f04-12` relies on (its Why names `p6-f11-09` for `orders` and
`ui-kit`, which stay whole); it was upstream already, through the dropped edge.

## Whitelist

141 losses (board after knowledge-repo `8f22b202`; the count falls as cards reach done), each upstream of its card only
through one dropped edge above. For every row, `measure.py` checked that the
card does not rely on the lost card: not named in its Goal, ACs, Files to load or Out of scope, nor in a Why sentence that
gives anything but `src/app` or `languages`; none of the lost card's screens (its Goal's design ids) in the card's Goal,
ACs or Why; no "every screen" or "every public page" need; no `calls` row (`measure.py` `CALLS`); and no entry the two still
share after the split.

| Card | Loses | Through the dropped edge |
|---|---|---|
| `f03-04` | f02-05, f02-07, f02-08, f02-09, f02-10, f02-11, f02-12, f04-01.m2 | `f02-12` → `f03-04` |
| `f03-05` | f02-05, f02-07, f02-08, f02-09, f02-10, f02-11, f02-12, f04-01.m2 | `f02-12` → `f03-04` |
| `f03-10` | f02-05, f02-08, f02-09, f02-10, f02-11, f02-12, f04-01.m2 | `f02-12` → `f03-04` |
| `f03-11` | f02-05, f02-08, f02-09, f02-10, f02-11, f02-12, f04-01.m2 | `f02-12` → `f03-04` |
| `f03-worker-adapters` | f02-12 | `f02-12` → `f03-04` |
| `f04-02` | f02-05, f02-07, f02-08, f02-09, f02-10, f02-11, f02-12, f04-01.m2 | `f02-12` → `f03-04` |
| `f05-02` | f02-05, f02-07, f02-08, f02-09, f02-10, f02-11, f02-12, f04-01.m2 | `f02-12` → `f03-04` |
| `f01-04` | f02-13, f02-14, f02-15, f03-04, f03-05, f03-07, f03-08, f03-10, f03-11, f03-12, f03-13, f03-14, f03-15, f09-01, f09-03 | `f03-15` → `f01-04` |
| `f01-05` | f02-13, f02-14, f02-15, f03-04, f03-05, f03-07, f03-08, f03-10, f03-11, f03-12, f03-13, f03-14, f03-15, f09-01, f09-03 | `f03-15` → `f01-04` |
| `f04-11` | f02-13, f02-14, f02-15, f03-13, f03-14, f03-15, f09-01, f09-03 | `f03-15` → `f01-04` |
| `f12-01` | f02-13, f02-14, f02-15, f03-13, f03-14, f03-15, f09-01, f09-03 | `f03-15` → `f01-04` |
| `f04-11` | f01-03, f01-04, f01-05, f01-06, f01-07, f03-16, f03-worker-adapters, f09-02, f09-04, f09-05, f09-06, f09-07, f09-08, f09-09, f09-10, f11-01, f11-02, f11-03, f11-04, f11-05, f11-06, f11-07, f11-08, f11-09 | `f11-09` → `f04-11` |
| `f12-01` | f01-03, f01-04, f01-05, f01-06, f01-07, f03-16, f03-worker-adapters, f09-02, f09-04, f09-05, f09-06, f09-07, f09-08, f09-09, f09-10, f11-01, f11-02, f11-03, f11-04, f11-05, f11-06, f11-07, f11-08, f11-09 | `f11-09` → `f04-11` |

## Commands

```sh
cd projects/ebook-generator/board
python3 -I ../prototypes/app-route-split/measure.py -v -w -d   # derives the two tables above, measures; run-output.txt
python3 -I ../prototypes/app-route-split/diff_up.py            # checks §Edge list against §Whitelist: exit 0
python3 -I ../prototypes/app-route-split/diff_up.py --round2   # round 2's list: exit 1 (the regression check)
```

Both `diff_up.py` runs are in [diff-output.txt](diff-output.txt), the `measure.py` run in [run-output.txt](run-output.txt).
Flags `-a`, `-s`, `-u` give the other rows of §Results. Output is the same under any hash seed.

## Rules

- `R` maps each card that holds `ebook-app/src/app` to its entries (ADR 0011 §Route folders); `SWEEP` cards name every
  route entry of an M1-M3 card (Decision 8). `languages`: per feature folder, plus `index.ts` for the three cards that
  change its code; `p6-f12-08` names `index.ts`, `core` and every M1-M3 feature's folder.
- A cross-feature edge is a candidate drop when its two cards shared only split modules and share no entry after.
- Then, to a fixpoint, every upstream card a card loses and relies on (the checks in §Whitelist) is added back as a direct
  edge; the adds are transitively reduced, and a drop that comes straight back is no change. What is left lost is the
  whitelist.
- The reliance checks read the cards' text. They can miss a tie no card writes down; `diff_up.py` makes every such loss
  visible, row by row, for a reviewer to read.
