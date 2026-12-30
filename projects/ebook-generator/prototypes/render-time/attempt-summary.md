## Real text AI, per call (`../ai-cost/calls.csv`, book course-workbook-premium-en, measured 2026-12-28)

| Step | Calls | Mean s | Max s | Sum s |
|---|---|---|---|---|
| outline | 1 | 9.20 | 9.2 | 9.2 |
| write | 67 | 15.10 | 23.7 | 1011.8 |
| judge | 43 | 1.18 | 2.0 | 50.9 |

Write calls per chapter: 67 calls / 45 chapters = 1.49 (retries for length and format included).

## Whole attempts, fake adapters (`attempt-runs.csv`; seconds; one row per attempt)

| Case | Run | Renders | Pages per render | Render s per render | Load 1-min before / after | Total | Outline | Chapters (first write) | Pictures | Renders | Rewrites | Checks | Save + other | Outcome |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| bias0.627 | 1 | 1 | 301 | 13.425 | 7.35 / 6.70 | 30.283 | 0.005 | 0.379 | 14.565 | 13.425 | 0.000 | 0.095 | 1.815 | ok |
| bias0.627 | 2 | 1 | 301 | 11.791 | 6.70 / 5.79 | 26.857 | 0.002 | 0.409 | 12.868 | 11.791 | 0.000 | 0.084 | 1.702 | ok |
| bias0.627 | 3 | 1 | 301 | 11.635 | 5.79 / 6.32 | 23.009 | 0.002 | 0.367 | 9.377 | 11.635 | 0.000 | 0.079 | 1.548 | ok |
| bias0.627-check | 1 | 2 | 301, 301 | 11.715, 13.558 | 6.13 / 7.01 | 38.166 | 0.002 | 0.338 | 9.879 | 25.273 | 0.008 | 0.181 | 2.486 | ok |
| bias0.627-check | 2 | 2 | 301, 301 | 15.285, 15.551 | 7.01 / 8.77 | 49.176 | 0.003 | 0.435 | 14.476 | 30.836 | 0.010 | 0.203 | 3.213 | ok |
| bias0.62 | 1 | 3 | 297, 303, 301 | 15.549, 15.314, 16.520 | 8.77 / 8.99 | 64.331 | 0.002 | 0.414 | 14.224 | 47.383 | 0.039 | 0.096 | 2.173 | ok |
| bias0.62 | 2 | 3 | 297, 303, 301 | 22.289, 21.053, 19.638 | 8.99 / 14.17 | 84.409 | 0.003 | 0.450 | 18.663 | 62.980 | 0.045 | 0.100 | 2.168 | ok |
| bias1 | 1 | 4 | 410, 245, 297, 302 | 22.877, 15.174, 17.138, 17.567 | 14.17 / 12.22 | 93.171 | 0.003 | 0.232 | 17.297 | 72.756 | 0.269 | 0.095 | 2.519 | ok |
| bias1 | 2 | 4 | 410, 245, 297, 302 | 22.638, 15.443, 16.922, 17.088 | 12.22 / 11.85 | 92.388 | 0.003 | 0.233 | 17.255 | 72.091 | 0.293 | 0.099 | 2.414 | ok |
| bias0.57 | 1 | 5 | 269, 331, 304, 303, 302 | 15.483, 16.910, 13.761, 14.067, 15.526 | 11.85 / 11.30 | 94.488 | 0.002 | 0.443 | 15.972 | 75.748 | 0.312 | 0.085 | 1.926 | ok |
| bias0.57 | 2 | 5 | 269, 331, 304, 303, 302 | 11.320, 20.659, 16.622, 18.563, 17.666 | 11.30 / 12.88 | 100.491 | 0.002 | 0.383 | 12.996 | 84.829 | 0.330 | 0.095 | 1.856 | ok |
| bias0.5 | 1 | 6 | 249, 346, 320, 305, 303, 302 | 14.260, 21.027, 28.332, 15.675, 14.606, 15.917 | 12.88 / 16.22 | 127.071 | 0.003 | 0.504 | 13.711 | 109.816 | 0.617 | 0.085 | 2.336 | ok |
| bias0.5 | 2 | 6 | 249, 346, 320, 305, 303, 302 | 18.833, 28.045, 41.919, 33.173, 35.954, 32.176 | 16.22 / 24.74 | 208.790 | 0.002 | 0.482 | 14.541 | 190.100 | 0.718 | 0.175 | 2.771 | ok |
| bias1-check | 1 | 4 | 410, 245, 297, 302 | 38.415, 40.025, 29.369, 17.356 | 24.74 / 25.26 | 154.174 | 0.003 | 0.452 | 25.474 | 125.165 | 0.344 | 0.088 | 2.647 | ended: {"kind":"check","check":"judge","stage":"checking","r |
| bias1-check | 2 | 4 | 410, 245, 297, 302 | 18.412, 12.938, 22.995, 25.453 | 25.26 / 16.70 | 98.064 | 0.003 | 0.223 | 15.295 | 79.798 | 0.269 | 0.097 | 2.379 | ended: {"kind":"check","check":"judge","stage":"checking","r |
| bias1-check3 | 1 | 5 | 410, 245, 297, 302, 302 | 38.724, 23.834, 27.174, 29.917, 22.968 | 16.04 / 22.87 | 166.569 | 0.006 | 0.247 | 19.088 | 142.617 | 0.354 | 0.231 | 4.025 | ok |
| bias1-check3 | 2 | 5 | 410, 245, 297, 302, 302 | 29.825, 22.107, 25.014, 21.238, 20.605 | 22.87 / 16.78 | 142.924 | 0.003 | 0.237 | 18.800 | 118.788 | 0.364 | 0.219 | 4.512 | ok |

Per case (the attempts of one case are the same book: the fake writer is deterministic, so the pages per render repeat and only the times differ):

| Case | Attempts | Renders | Pages per render | Total s: min - max | Total min | Mean s per render | Load 1-min range (before and after) | Outcome |
|---|---|---|---|---|---|---|---|---|
| bias0.627 | 3 | 1 | 301 | 23.0 - 30.3 | 0.4 - 0.5 | 12.3 | 5.8 - 7.3 | ok |
| bias0.627-check | 2 | 2 | 301, 301 | 38.2 - 49.2 | 0.6 - 0.8 | 14.0 | 6.1 - 8.8 | ok |
| bias0.62 | 2 | 3 | 297, 303, 301 | 64.3 - 84.4 | 1.1 - 1.4 | 18.4 | 8.8 - 14.2 | ok |
| bias1 | 2 | 4 | 410, 245, 297, 302 | 92.4 - 93.2 | 1.5 - 1.6 | 18.1 | 11.8 - 14.2 | ok |
| bias0.57 | 2 | 5 | 269, 331, 304, 303, 302 | 94.5 - 100.5 | 1.6 - 1.7 | 16.1 | 11.3 - 12.9 | ok |
| bias0.5 | 2 | 6 | 249, 346, 320, 305, 303, 302 | 127.1 - 208.8 | 2.1 - 3.5 | 25.0 | 12.9 - 24.7 | ok |
| bias1-check | 2 | 4 | 410, 245, 297, 302 | 98.1 - 154.2 | 1.6 - 2.6 | 25.6 | 16.7 - 25.3 | ended on the check (chapter 0 had no regeneration left) |
| bias1-check3 | 2 | 5 | 410, 245, 297, 302, 302 | 142.9 - 166.6 | 2.4 - 2.8 | 26.1 | 16.0 - 22.9 | ok |

Full `uptime` line before and after each attempt, and the 1-minute load at the start of every call, are in `attempt-runs.csv` and `attempt-events.csv`.

## Renders (every render of every attempt, `attempt-runs.csv` `render_s`)

- 61 renders in 17 attempts: mean 20.9 s, median 18.4 s, min 11.3 s, max 41.9 s.
- Of them, the 21 that landed on 300 to 302 pages (the book that is kept): mean 18.2 s, max 32.2 s.
- Before the speed fix, a 302-page render took 106.4 s (mean of four) and 130.9 s (highest): `README.md` §Does a Premium book fit N2? The mean here is 5.1x lower.

Render time by the 1-minute load at its start (`attempt-events.csv`, kind `render`):

| Load 1-min | Renders | Mean s | Max s |
|---|---|---|---|
| 0 to 8 | 8 | 13.7 | 16.5 |
| 8 to 14 | 20 | 17.5 | 28.3 |
| 14 to 20 | 19 | 22.4 | 41.9 |
| 20 to 99 | 14 | 27.9 | 40.0 |

Render alone at the fit loop's counts (the table of `README.md` §Does a Premium book fit N2? again, on the faster render):

| Renders | At the mean 20.9 s | At the highest 41.9 s | Share of 30 min |
|---|---|---|---|
| 1 | 1 x 20.9 = 21 s = 0.3 min | 1 x 41.9 = 42 s = 0.7 min | 1% - 2% |
| 6 | 6 x 20.9 = 125 s = 2.1 min | 6 x 41.9 = 252 s = 4.2 min | 7% - 14% |
| 12 | 12 x 20.9 = 251 s = 4.2 min | 12 x 41.9 = 503 s = 8.4 min | 14% - 28% |
| 18 | 18 x 20.9 = 376 s = 6.3 min | 18 x 41.9 = 755 s = 12.6 min | 21% - 42% |
| 24 | 24 x 20.9 = 502 s = 8.4 min | 24 x 41.9 = 1006 s = 16.8 min | 28% - 56% |

## The same attempts with the real text AI added, pictures apart

`app` = total - the fake adapters' own time (`text_adapter_s`, `judge_adapter_s`, `image_adapter_s`): the app's code, the database steps, Typst, the free checks and the save.
`text` = outline 9.2 s + writes x 1.49 calls x 15.1 s (first writes and back cover, then every rewrite after a render). `judge` = judge calls x 1.18 s.
`no pictures` = app + text + judge. `p max` = the seconds a picture may take, 46 made one after another, for the attempt to end within 30 minutes: (1800 - no pictures) / 46.

| Case | Run | Renders | Writes (first + rewrites) | Judge calls | app s | text s | judge s | no pictures s (min) | p max s |
|---|---|---|---|---|---|---|---|---|---|
| bias0.627 | 1 | 1 | 46 + 0 | 45 | 15.9 | 1043 | 53 | 1113 (18.5) | 14.9 |
| bias0.627 | 2 | 1 | 46 + 0 | 45 | 14.1 | 1043 | 53 | 1111 (18.5) | 15.0 |
| bias0.627 | 3 | 1 | 46 + 0 | 45 | 13.7 | 1043 | 53 | 1110 (18.5) | 15.0 |
| bias0.627-check | 1 | 2 | 46 + 1 | 90 | 28.4 | 1066 | 107 | 1201 (20.0) | 13.0 |
| bias0.627-check | 2 | 2 | 46 + 1 | 90 | 34.8 | 1066 | 107 | 1207 (20.1) | 12.9 |
| bias0.62 | 1 | 3 | 46 + 3 | 45 | 50.3 | 1111 | 53 | 1214 (20.2) | 12.7 |
| bias0.62 | 2 | 3 | 46 + 3 | 45 | 65.9 | 1111 | 53 | 1230 (20.5) | 12.4 |
| bias1 | 1 | 4 | 46 + 66 | 45 | 76.1 | 2527 | 53 | 2657 (44.3) | -18.6 |
| bias1 | 2 | 4 | 46 + 66 | 45 | 75.3 | 2527 | 53 | 2656 (44.3) | -18.6 |
| bias0.57 | 1 | 5 | 46 + 27 | 45 | 78.7 | 1651 | 53 | 1782 (29.7) | 0.4 |
| bias0.57 | 2 | 5 | 46 + 27 | 45 | 87.6 | 1651 | 53 | 1791 (29.9) | 0.2 |
| bias0.5 | 1 | 6 | 46 + 52 | 45 | 113.6 | 2213 | 53 | 2380 (39.7) | -12.6 |
| bias0.5 | 2 | 6 | 46 + 52 | 45 | 194.3 | 2213 | 53 | 2460 (41.0) | -14.4 |
| bias1-check | 1 | 4 | 46 + 66 | 45 | 128.9 | 2527 | 53 | 2710 (45.2) | -19.8 |
| bias1-check | 2 | 4 | 46 + 66 | 45 | 83.0 | 2527 | 53 | 2664 (44.4) | -18.8 |
| bias1-check3 | 1 | 5 | 46 + 67 | 90 | 147.7 | 2550 | 107 | 2804 (46.7) | -21.8 |
| bias1-check3 | 2 | 5 | 46 + 67 | 90 | 124.6 | 2550 | 107 | 2781 (46.4) | -21.3 |

## Pictures, one after another (`attempt.ts`: `for (const place of placed) await makePicture(place)`)

| Per picture | 46 pictures | Source |
|---|---|---|
| 0.33 s | 0.3 min | the placeholder adapter drawing here, mean of `image_adapter_s` / `image_adapter_calls`, load as in the table: measured, but it is a fake |
| 1.03 s | 0.8 min | ADR 0005 E22, `p4-04`'s placeholder method: measured, a fake |
| 120 s | 92.0 min | ADR 0005 Q5, E7: "up to 2 minutes a picture" for a complex prompt, a vendor document: `UNVERIFIED` as a time here |
| no committed measurement of a real picture | | `p4-09-image-consistency` (Q5) has not run: `UNVERIFIED` |

## Does a first-attempt 300-page Premium book fit N2's 30 minutes?

30 min = 1800 s. Per case, the measured attempts of that case (fake adapters), then the real text and judge added as above; pictures as `p max`.

| Renders | Attempts | no pictures s: min - max | no pictures min | p max s: min - max |
|---|---|---|---|---|
| 1 | 3 | 1110 - 1113 | 18.5 - 18.5 | 14.9 - 15.0 |
| 3 | 2 | 1214 - 1230 | 20.2 - 20.5 | 12.4 - 12.7 |
| 4 | 2 | 2656 - 2657 | 44.3 - 44.3 | -18.6 - -18.6 |
| 5 | 2 | 1782 - 1791 | 29.7 - 29.9 | 0.2 - 0.4 |
| 6 | 2 | 2380 - 2460 | 39.7 - 41.0 | -14.4 - -12.6 |
| 2 + one check round (bias0.627-check run 1) | 1 | 1201 | 20.0 | 13.0 |
| 2 + one check round (bias0.627-check run 2) | 1 | 1207 | 20.1 | 12.9 |
| 5 + one check round (bias1-check3 run 1) | 1 | 2804 | 46.7 | -21.8 |
| 5 + one check round (bias1-check3 run 2) | 1 | 2781 | 46.4 | -21.3 |

The judge calls of a check round are counted in `judge s`; a round that fails a chapter adds its rewrite and the renders after it (the rows marked check round).

## The arithmetic behind `p max` (English Premium Course, calls.csv per-call times)

- First writes: outline 9.2 s + 46 parts (45 chapters and the back cover) x 1.49 calls x 15.1 s = 1043 s = 17.4 min, one call after another (`attempt.ts`).
- One check round's judge: 45 calls x 1.18 s = 53 s = 0.9 min, one after another (`validator/judge.ts`).
- One rewrite (a fit change or a check failure writes the part again): 1.49 calls x 15.1 s = 22.5 s.
- The app's own time with 1 render and no rewrite (`app s`, mean of the 3 `bias0.627` attempts): 14.6 s.
- Left for 46 pictures at 1 render, no rewrite, one check round: 1800 - 1043 - 53 - 14.6 = 689 s = 11.5 min, so 15.0 s a picture.
- If the app's writer needs 1.0 call a part (not 1.49, which is the ai-cost pipeline's rate: `UNVERIFIED` for the app): first writes 9.2 + 46 x 15.1 = 704 s = 11.7 min, and 1 render, no rewrite, one check round leaves 1800 - 704 - 53 - 14.6 = 1028 s = 22.4 s a picture; a rewrite costs 15.1 s.
- Each rewrite takes 22.5 s of that, each further render 20.9 s (mean) to 41.9 s (highest): with 10 rewrites and 3 renders the picture budget is 9.2 s a picture (2 renders over the first, at the mean).
- The picture budget is 0 at 31 rewrites with 1 render (no further renders counted).
- Hindi (course-workbook-premium-hi, same calls.csv): outline 11.8 s + 46 x 1.56 x 23.1 s = 1669 s = 27.8 min of first writes, before any picture. Per call, not the app's writer: `UNVERIFIED` for the app.

## Several at a time, with the real per-call times waited (`parallel-runs.csv`, card p6-f03-10-attempt-makes-book.m3-parallel-writes)

The app writes its parts, makes its pictures and writes each run of rewrites `concurrency` at a time; the fake text AI waits
`delay_*_ms` before each answer (calls.csv's means: outline, each write call, each judge call), the picture adapter `delay_picture_ms`
on top of the placeholder's drawing. So `total` is the attempt's measured wall time with those per-call times; a wall time is a
stage's first call start to its last call end, added over the gaps between renders. Seconds.

| Case | k | Delays outline / write / judge / picture ms | Renders | Pages per render | Writes (first + later) | Text calls | Judge calls | First writes wall | Pictures wall | Rewrites wall | Judge wall | Renders s | Total s (min) | Outcome |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| bias0.627 | 6 | 9200 / 15101 / 1184 / 0 | 1 | 301 | 46 + 0 | 137 | 45 | 363.316 | 12.001 | 0.000 | 53.355 | 19.216 | 458.350 (7.6) | ok |
| bias1 | 6 | 9200 / 15101 / 1184 / 0 | 3 | 410, 275, 302 | 46 + 54 | 101 | 45 | 121.092 | 9.280 | 166.662 | 53.365 | 47.760 | 408.734 (6.8) | ok |
| bias1-check3 | 6 | 9200 / 15101 / 1184 / 0 | 5 | 410, 275, 302, 304, 302 | 46 + 56 | 103 | 90 | 121.174 | 10.130 | 197.144 | 106.760 | 174.880 | 622.680 (10.4) | ok |
| bias0.627-pic30 | 6 | 9200 / 15101 / 1184 / 30000 | 1 | 301 | 46 + 0 | 137 | 45 | 363.836 | 351.957 | 0.000 | 53.382 | 290.980 | 1073.017 (17.9) | ok |

Calls a part in these runs (text calls less the outline, over the writes): bias0.627 2.96, bias1 1.00, bias1-check3 1.00, bias0.627-pic30 2.96; calls.csv's pipeline: 1.49.

### N2 with the parts several at a time

`p max` = the seconds a picture may take, k at a time, for the attempt to end within 30 minutes: (1800 - (total - pictures wall)) / ceil(46 / k);
a run whose pictures waited `delay_picture_ms` shows what such a wave takes.

| Case | k | Total less pictures s (min) | p max s |
|---|---|---|---|
| bias0.627 | 6 | 446 (7.4) | 169.2 |
| bias1 | 6 | 399 (6.7) | 175.1 |
| bias1-check3 | 6 | 613 (10.2) | 148.4 |
| bias0.627-pic30 | 6 | 721 (12.0) | 134.9 |

The arithmetic at k = 6 (8 waves of parts), real per-call times, `UNVERIFIED` calls a part for the app's writer:

- First writes, 1.49 calls a part (calls.csv's pipeline): 9.2 + 8 x 1.49 x 15.1 = 189 s = 3.2 min (one at a time: 1043 s = 17.4 min).
- First writes, 1.0 call a part: 9.2 + 8 x 1.00 x 15.1 = 130 s = 2.2 min (one at a time: 704 s = 11.7 min).
- First writes, 3 calls a part in every wave (a bound: the writer asks at most 1 + MORE_CALLS = 3 times, `writer/index.ts`): 9.2 + 8 x 3.00 x 15.1 = 372 s = 6.2 min (one at a time: 2093 s = 34.9 min).
- The judge is still one chapter after another (`validator/judge.ts`, outside this card's modules): 45 x 1.18 = 53 s a check round.
