# prototypes/app-route-split — how long the open chain is if `src/app` and `languages` are split

## INDEX
1. [Results](#results) — the numbers ADR 0011 rests on
2. [Command](#command) — how to re-run it
3. [Rules](#rules) — what the script assumes, and where it is only a bound

Card `p4-a22-app-route-split`, 2026-12-29, knowledge-repo `5b13b2f`. Evidence for
[ADR 0011](../../adr/0011-app-route-split.md) E1. No app code; the script reads the board only.

## Results

| Variant | Longest open chain |
|---|---|
| `depends_on` only, as the board stands (`plans/milestones.md` §Dependency conflicts method) | 53 |
| Today's modules, every overlapping unordered pair ordered as today (`p0f-65`'s prefix rule) | 55 |
| `src/app` per route folder; `languages`, `ui-kit` whole | 54 |
| `src/app` per route folder; `languages` per feature (code in `index.ts`) | **37** |
| The same, and `ui-kit` per component | 37 |

36 of the 42 cards holding `src/app` and 84 of the 141 open cards start earlier under row 4. Full output, with each
link of the chain and why it is there (`-w`), the dropped edges (`-v`) and per-card depth and route holders (`-d`):
[run-output.txt](run-output.txt).

## Command

```sh
cd projects/ebook-generator/board && python3 -I ../prototypes/app-route-split/measure.py -v -w -d
```

## Rules

- `R` maps each card that holds `ebook-app/src/app` to its route entries (ADR 0011 §Route folders); `*` keeps it whole.
- `languages`: per feature folder, plus `index.ts` for the three cards that change its code; `p6-f12-08` keeps it whole.
- An edge between cards of different features is dropped when the two shared only `src/app`, `languages` or `ui-kit`
  before and share nothing after; `KEEP` lists three such edges whose card names a call; `ADD` gives `p6-f12-05` the
  three pages it translates, which the dropped edge from `p6-f08-10` carried.
- Every pair that still overlaps and is unordered is ordered as the board orders it today. That order is not the best
  one, so 37 is an upper bound (ADR 0011 E6).
