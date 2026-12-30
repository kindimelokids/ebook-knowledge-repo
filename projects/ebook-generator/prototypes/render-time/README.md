# prototypes/render-time — the Course render's real time at 100-300 pages, and why it is about 100x ADR 0003's

## INDEX
1. [Results](#results) — the whole render step and its parts, 100, 200 and 300 pages, with and without pictures, with the load
2. [The cause](#the-cause) — the measurement that shows it, and what differs from ADR 0003's 1.35 s method
3. [Renders per attempt](#renders-per-attempt) — counted in the app's fit loop
4. [Does a Premium book fit N2?](#does-a-premium-book-fit-n2) — the arithmetic, render only, before the speed fix
5. [A whole Premium attempt, after the speed fix](#a-whole-premium-attempt-after-the-speed-fix) — card `p4-premium-attempt-time-measured`: every stage, the answer on N2
   Several at a time (card `p6-f03-10-attempt-makes-book.m3-parallel-writes`, 2026-12-31): [parallel.md](parallel.md) — the attempt again, 6 at a time; N2 now holds if a real picture takes about 2 min or less
6. [Files and how to run them](#files-and-how-to-run-them)
7. [Not measured](#not-measured)

Card `p4-render-time-remeasured` (2026-12-30). Read-only copy of ebook-app master `7c6cd1d` (a detached worktree in the
session scratchpad, node_modules cloned), Node 24.14.0, Typst 0.15.1 from the session scratchpad (sha256 of the binary
`a6fb5786…6b46`, checked by `measure.ts` and by the app's `checkEngine`; never downloaded), the course theme's four macOS
font files linked into a scratch folder, AI keys empty. This Mac (x86_64, 16 GB) was shared with other agents: the load
average (1, 5, 15 min) is recorded before and after every run; it ranged from 3.2 to 23.5. Raw rows: `runs.csv`,
`bench301_runs.csv`, `ablate.csv`, `traces.jsonl`. Order, by the session's clock (not in the rows, which carry no time):
the bench 19:38-19:43, the matrix 19:45-20:10, the ablation 20:11-20:31, each started when the one before had ended; the
scripts were committed at 20:03 (`bff07669`), after the bench and the matrix had started, and the rows' scripts are those
committed (between `bff07669` and the results commit `a25a7619` only `trace.py` changed, gaining `eval_s`). The committed rows cannot show that the runs did not overlap.

## Results

The book is `test/render.test.ts:1283` `longCourse(n)`: the schema's English Course sample, its four chapters in turn, every
extra in each (the book of the 127 s and 140 s measurements). "Pictures": every place (cover, each opener, two section
figures a chapter) holds a JPEG of its own at the frame's 300 ppi size; "none": empty frames, as the test. Each case ran
twice (`measure.ts`). **Whole** = the app's port, `render.createRender(...)(content, 'screen', ...)`, timed on its own after
the parts.

| Pages (chapters) | Pictures | Whole render s, run 1 / 2 | `typst compile` s | `typst eval` (overflow query) s | Load before, 1-min | PDF MB | Compile max RSS MB, higher run |
|---|---|---|---|---|---|---|---|
| 101 (18) | none | 15.0 / 12.4 | 8.0 / 7.3 | 7.7 / 7.6 | 3.6 / 6.0 | 0.9 | 426 |
| 101 (18) | yes | 13.1 / 17.4 | 6.7 / 6.7 | 6.7 / 6.4 | 5.2 / 4.7 | 31.8 | 721 |
| 201 (37) | none | 62.5 / 63.8 | 28.4 / 35.9 | 30.0 / 34.6 | 4.6 / 5.4 | 1.9 | 771 |
| 201 (37) | yes | 63.7 / 92.8 | 20.8 / 36.2 | 21.2 / 38.9 | 5.3 / 7.4 (23.5 after) | 64.3 | 1,459 |
| 302 (56) | none | 130.9 / 122.0 | 69.1 / 57.6 | 79.2 / 52.3 | 23.5 / 6.4 | 2.8 | 1,133 |
| 302 (56) | yes | 83.5 / 89.2 | 54.6 / 44.5 | 42.0 / 46.8 | 5.8 / 3.2 | 96.8 | 2,184 |

- **Typst is the render step.** Compose took ≤ 0.02 s, writing the work folder ≤ 0.07 s, reading the page count and marks
  ≤ 0.19 s, the free checks ≤ 0.04 s (`runs.csv`): Typst's two runs are over 99% of the step at every size.
- **Pictures' effect on time is not distinguishable from load noise** (302 pages: whole render 83-89 s with them, 122-131 s
  without, at different loads; `ablate.csv`'s base compile the other way, 105.9 s against 88-90 s). They add memory (2.2 GB at
  302 pages, against ADR 0003's 1.2 GB) and file size.
- **The time grows faster than the pages.** 3x the pages cost 6.6-8.6x the compile in `runs.csv`, 10.1x in `traces.jsonl` and 11x in
  `ablate.csv` (§The cause).
- Earlier measurements of the same book: 127 s at load 10 (`p6-f05-02` author), about 140 s at load 5-7 (its reviewer).
- Every number in this README traces to a committed row of `runs.csv`, `ablate.csv`, `bench301_runs.csv` or
  `traces.jsonl`, or to a cited file. A first probe, run before the scripts were committed, kept no raw rows and is not used.
- Free checks failed `page-count` on every row: the sample's ordered pages are not these lengths. It does not change their time.

**ADR 0003's book, run again now** (`bench301.sh`, the render-engine prototype's `q4_300.sh` method; 3 runs, load 5.0-5.8):
301 pages in **1.83-3.09 s** with system fonts, **1.68-1.94 s** with the app's `--ignore-system-fonts --font-path`. So that
book still renders in 1.7-3.1 s on this Mac, the same order as ADR 0003's 1.35 s (at a higher load, with larger pictures:
94.6 MB against 72.9 MB); the font flags cost nothing measurable.

## The cause

**Measured: the element library hands the whole book to every function it calls.** Every function in the app's
`book.typ` takes `input`, the whole `RenderInput` (all parts: 697 KB of JSON at 302 pages), as its first argument, though
all but the contents read only its theme values (`page`, `styles`, `colours`, `spacingMm`, `language`). `ablate.sh`
changes only that: `slim` draws every part but the contents with a five-key theme dict; `slim2` also gives the contents only
each chapter's id and extras headings. Nothing drawn changes: each variant's PDF was byte-identical to the original's (`cmp`) in every run
whose console line was seen; `ablate.csv`'s `identical` column records which (one run's line was not seen: `not recorded`).
The script now writes that column itself and stops on a mismatch; the committed rows were made before that change.

Wall seconds per Typst run, `ablate.csv` (each row its runs in order; load 1-min before the first and after the last):

| Book | Load | Compile: base | slim | slim2 | `typst eval`: base | slim2 |
|---|---|---|---|---|---|---|
| 101 pages | 4.8-6.1 | 7.06 / 8.67 | 2.69 / 2.94 | 2.72 / 2.43 | 6.75 / 5.64 | 1.84 / 1.43 |
| 201 pages | 4.2-7.2 | 22.78 / 29.14 | 7.51 / 7.17 | 5.59 / 6.43 | 25.01 / 43.74 | 3.25 / 4.36 |
| 302 pages | 5.8-12.6 | 88.22 / 89.76 | 10.81 / 26.75 | 7.31 / 15.64 | 67.39 / 95.14 | 12.10 / 9.87 |
| 302 pages, pictures | 7.0-10.7 | 105.91 | 31.15 | 21.20 | 119.44 | 15.91 |

- At 302 pages `slim2` takes **80-92%** off the compile (88.2 s to 7.3 s in run 1; 80% is the pictures row) and
  **82-90%** off `typst eval`.
- **The base grows with the square of the pages; slim2 about linearly.** In `ablate.csv`, 3x the pages cost the base 11x
  and `slim2` 4.4x, at a rising load. In `traces.jsonl` (Typst's own compile span, which leaves out the process's start and
  exit, so it is below the wall time), 10.1x (5.80 to 58.86 s) against 3.6x (1.69 to 6.08 s).
- `--timings` (`traces.jsonl`, 302 pages): the base spends 16.8 s evaluating the script before any layout and 27.3 s in
  layout iteration 1; `slim2` 0.5 s and 3.2 s. The iterations stay 4 in every variant.

Why it costs that much is inferred, not measured: Typst memoizes every closure call, `eval_closure` being
`#[comemo::memoize]` with the call's `args` among its inputs
(https://github.com/typst/typst/blob/v0.15.1/crates/typst-eval/src/call.rs, fetched 2026-12-30), so each of the tens of
thousands of calls hashes or compares an argument as large as the book. Calls grow with the pages and so does the argument:
the cost grows with their product, as the compile times above do.

**What differs from ADR 0003's 1.35 s (E15) method**, each with its share where measured:

| # | ADR 0003, E15 (`q4_300.sh` on `p4-04`'s bench `book.typ`) | The app's render (`7c6cd1d`) | Share of the gap at 302 pages |
|---|---|---|---|
| 1 | Functions read the book from a module-level `#let book = json(...)`; none is passed the book; theme values are module constants | Every function is passed the whole `input` | 80-92% of the compile (`slim2` vs base) |
| 2 | One `typst compile` | `typst compile`, then `typst eval 'query(<overflow>)…'` (ADR 0003 Decision 5): a second full layout. ADR 0003 left its time `UNVERIFIED` | Doubles the step: `typst eval` took 0.77-1.15x the compile (`runs.csv`, 302 pages) |
| 3 | 2 layout iterations, 0 `layout()` callbacks, 711 `context` blocks (`--timings`) | 4 layout iterations (iteration 1 dominant), 1,960 `layout()` callbacks and 2,479 `context` blocks in iteration 1: `together`, `headed-table`, `beside` and `extra` measure each group before laying it out; contents page references, `here().page()` in heads, folios and side notes | With 1 removed, still 7.3-21.2 s against the bench's 1.7-3.1 s; not separated further |
| 4 | 38 chapters, 152 section pictures, no extras' worksheets, MCQs or tables | 56 chapters, every extra (tips, worksheets with tables, MCQs, Q&A, checklists), an answer key, a 225-entry contents | Part of the 7-21 s left in 3 |
| 5 | Load 3.2-5.3 (its Q4(a) re-run; Q4(b)'s load is not recorded) | Load 3.2-23.5; 127 s and 140 s were measured at 10 and 5-7 | Same 302-page book, compile alone: 44.5-105.9 s at load 3.2-23.5 (`runs.csv`, `ablate.csv`): up to about 2x |
| 6 | System fonts | `--ignore-system-fonts --font-path` | None measurable (bench: 1.68-1.94 s with these flags, 1.83-3.09 s without) |

## Renders per attempt

Counted in `src/modules/generation/attempt.ts` and `fit.ts` at `7c6cd1d`:

- **Each render runs Typst twice**: `makePdf` runs `typst compile` and then `typst eval` for the overflow marks
  (`adapters/typst/index.ts:159-160`), both inside one 300 s limit. There is no separate contents render: the contents
  is laid out in the same document, its page numbers by `locate` (ADR 0003 r1 #5 counted p4-03's extra contents render).
- **A fit cycle is at most 6 renders** (`MAX_RENDERS = 6`): the 6th that misses N to N+2 ends the attempt. So 12 Typst runs.
- **A check failure starts a new fit cycle.** When the free checks or the judge fail a part, it is written again and
  `fitting` restarts at 1 (`attempt.ts:200`, `:225-229`), so one attempt can render more than 6 times, a book that passes on
  its first attempt included.
- **Bound per attempt**: every render but the last spends at least one regeneration (a fit miss rewrites at least one
  chapter, a check failure at least one part), and each part has 2 (`REGENERATIONS`). So an attempt renders at most
  2 (n + 1) + 1 times: 93 for Premium's cap of 45 chapters.
- **Attempts**: up to 4 per order (feature-04 A1: one, then up to 3 more), each with its own regenerations.

## Does a Premium book fit N2?

*(Render only, on `7c6cd1d`, before `p4-render-speed-theme-dict`. The render is 5x faster since, and the whole attempt is measured in
[the next section](#a-whole-premium-attempt-after-the-speed-fix): read that for the answer now.)*

N2: 30 minutes from the paid order to files, "for every book up to 300 pages that passes on its first attempt"
(`specs/SPEC.md` N2). Render time per 300-page render on this Mac: **106.4 s** (mean of the four 302-page whole renders
in `runs.csv`) and **130.9 s** (the highest of them, load 23.5). Render only, nothing else in the attempt counted:

| Case | Renders | At 106.4 s | At 130.9 s | Share of N2's 30 min |
|---|---|---|---|---|
| First attempt, fits at once, checks pass | 1 | 1.8 min | 2.2 min | 6-7% |
| First attempt, the fit loop's worst, checks pass | 6 | 6 × 106.4 = 638 s = **10.6 min** | 6 × 130.9 = 785 s = **13.1 min** | 35-44% |
| First attempt, one check round, both fit cycles at worst | 12 | 21.3 min | 26.2 min | 71-87% |
| 3 attempts, each at the fit loop's worst | 18 | 31.9 min | 39.3 min | 106-131% |
| 4 attempts, each at the fit loop's worst (the card's case) | 24 | 42.6 min | 52.4 min | 142-175%: **does not fit** |

**Answer: no, not reliably.** Rendering alone fits a first-attempt book at the fit loop's worst (10.6-13.1 min), but it
leaves 17-19 min for everything else, and the attempt writes its chapters and pictures one after another
(`attempt.ts:121-125`, `:168-171`). `p4-08`'s calls for a Premium Course book sum to 17.9 min (English) and 29.4 min
(Hindi) of text calls (`prototypes/ai-cost/calls.csv`, `seconds`; that prototype ran them in parallel, 2.0 and 3.8 min
end to end), and ADR 0005 allows up to 2 minutes a picture (its Q5, E7) for 46 pictures. Neither is this card's
measurement, and the app's writer is not that prototype: the whole attempt's time is `UNVERIFIED`. One check round puts
the render alone at 71-87% of N2; three attempts put it past 30 min. Every figure here is this Mac; a 2-vCPU host
(`p4-07`, deferred) is `UNVERIFIED`. Each render stays inside ADR 0002's 300 s step limit (83.5-130.9 s: 28-44%).

**With the cause removed** (`ablate.csv`, not the app's code: a follow-up card): `slim2` compile 7.3-21.2 s and eval
9.9-15.9 s at 302 pages and load 6-12, so a render is about 19-37 s and 6 renders 1.9-3.7 min, against 10.6-13.1 min now.

## A whole Premium attempt, after the speed fix

Card `p4-premium-attempt-time-measured` (2026-12-30; each choice below owner-delegated 2026-12-30: recommended option).
**Answer first: the render is no longer the limiter, but a whole Premium attempt does not fit N2's 30 minutes as it is built.**
Writing the 46 parts one after another takes 17.4 min of it at the real text AI's measured per-call times and the ai-cost pipeline's 1.49
calls a part (`UNVERIFIED` for the app's writer: at 1.0 call a part it is 11.7 min), before one picture, one rewrite or one render. The 46 pictures, also made one after another, then have 15 s each at best (1 render, no rewrite), and a real
picture's time has no committed measurement (ADR 0005 allows up to 2 min: 92 min for 46).

**What ran.** ebook-app master `c036cb06` (`p4-render-speed-theme-dict` merged; a `git archive` copy, `node_modules` cloned from a
worktree with the same `package-lock.json`), Node 24.14.0, Typst 0.15.1 (the same binary, sha256 `a6fb5786…6b46`, from the session
scratchpad's `typst-verify`, with its two font files, Charter and Avenir Next: `checkEngine` passed; nothing downloaded), AI keys
empty, this Mac (x86_64, 16 GB), shared with other agents. `attempt-time.ts` runs `generation`'s own queue handler (`run`, the one
the worker's `generation.attempts` queue runs) on a real Postgres (the app's test helper), with the real `writer`, `ai-text`,
`images`, `render` (two Typst runs a render), the free checks, the judge call and `library.addVersion`. Fake, so no paid call: the
text-AI adapter (`attempt-time.ts` answers each prompt with a chapter of the schema's English sample, its sections repeated to the
words asked, times a bias, and a spread of -15% to +15% between chapters; `fakeJudge` for the judge) and the image adapter (`images`'
placeholder, which draws a photo-sized JPEG, with its own database, blob and metering work around it). The order is a 300-page
Premium Course book: 45 chapters (the tier's cap K), 46 pictures (`pictureCount` = max(T, 1 + n); the seed's T = 10 gives 46 at
n = 45), all five extras. Each stage is timed by wrapping what `generation` is given, as `src/worker/index.ts` passes it
(`attempt-events.csv`: every call, its start, its length and the 1-minute load); the app's code is untouched.

**Order of work.** The script was committed at `297a0726` (2026-12-30 17:41 UTC); every committed row was run after it, from 17:42
UTC (`started_utc`, `uptime_before` and `uptime_after` in `attempt-runs.csv`); after the runs only a comment line of the script changed. Before it, 14 trial attempts in the scratchpad (not
kept, not cited) found the fake writer's bias for a book that fits at the first render; the script changed after the first 8 of them
(the chapter builder's spread and trimming) and once more for two columns, before the committed runs.

**The fake writer decides the rewrites.** The fit's first plan (`fit.ts` START: 580 words a page, 3.5 pages of fixed room a chapter)
was measured on the approved theme. Against this fake text its first render, at 1,772 words a chapter, makes 410 pages for 300
ordered (`bias1`), so the loop takes 4 renders and rewrites 66 chapters. Whether the real writer's text lands as this does is
`UNVERIFIED`. So the cases below are chosen by bias to give each count of renders (1 to 6), and their rewrites are what the loop
did with that text. A bias far from 1 makes the fake text miss the writer's 20% tolerance, so the writer asks again (137 fake calls
in `bias0.627`); the real-text arithmetic below counts each part's calls from `calls.csv`, not the fake's.

### Results with fake adapters (`attempt-runs.csv`, 17 attempts; `attempt-summary.md` has every row)

| Case (bias) | Attempts | Renders | Pages per render | Attempt total s | Render s, mean | Load 1-min |
|---|---|---|---|---|---|---|
| `bias0.627` | 3 | 1 | 301 | 23.0 - 30.3 | 12.3 | 5.8 - 7.3 |
| `bias0.627-check` (one check round) | 2 | 2 | 301, 301 | 38.2 - 49.2 | 14.0 | 6.1 - 8.8 |
| `bias0.62` | 2 | 3 | 297, 303, 301 | 64.3 - 84.4 | 18.4 | 8.8 - 14.2 |
| `bias1` | 2 | 4 | 410, 245, 297, 302 | 92.4 - 93.2 | 18.1 | 11.8 - 14.2 |
| `bias0.57` | 2 | 5 | 269, 331, 304, 303, 302 | 94.5 - 100.5 | 16.1 | 11.3 - 12.9 |
| `bias0.5` | 2 | 6 | 249, 346, 320, 305, 303, 302 | 127.1 - 208.8 | 25.0 | 12.9 - 24.7 |
| `bias1-check3` (one check round) | 2 | 5 | 410, 245, 297, 302, 302 | 142.9 - 166.6 | 26.1 | 16.0 - 22.9 |
| `bias1-check` (one check round) | 2 | 4 | 410, 245, 297, 302 | 98.1 - 154.2 | 25.6 | 16.7 - 25.3 |

- **With fake adapters the renders are the time.** The 1-render attempt (`bias0.627` run 3, load 5.8-6.3): 23.0 s, of which the
  render 11.6 s, the pictures 9.4 s (9.2 s the placeholder's drawing), the save and database steps 1.5 s, the checks 0.08 s, all 46
  writes 0.4 s. The 6-render attempts took 127-209 s, of which 110-190 s the renders. A whole attempt on fakes: 0.4-3.5 min.
- **A render of the 300-page book now takes 11.3-41.9 s** (mean 20.9 s over 61 renders), against 106.4 s mean and 130.9 s highest
  before (`runs.csv`): 5x at the mean, 3x at the highest. It follows the load: mean 13.7 s at load 0-8, 17.5 s at 8-14, 22.4 s at 14-20,
  27.9 s at 20 and over. Render alone, 6 renders: 125 s at the mean, 252 s at the highest (4.2 min, 14% of N2); 12: 4.2-8.4 min; 24 (four
  attempts at the fit's worst): 8.4-16.8 min, 28-56%. Each render stays far inside ADR 0002's 300 s step limit (highest 41.9 s).
- **The fit loop's rewrites are one call after another.** `bias1`: 66 rewrites in 4 renders; `bias0.5`: 52 in 6; `bias0.57`: 27 in
  5; `bias0.627`: 0 in 1.
- **A check cannot repair a part the fit used up.** `bias1-check` fails chapter 0 at the judge, which the fit had already written
  twice: the attempt ends (`chapter 1 has no regeneration left`, `rewrite()` in `attempt.ts`). It is a finding, not a timing;
  `bias1-check3` fails chapter 3, which had one left, and passes on its 5th render.

### Adding the real adapters (AC2)

The fake adapters' own time is apart in the csv (`*_adapter_s`): the text answers 0.05-0.17 s in total over 113-293 calls, the judge
0.000-0.005 s over 45 or 90 calls, the placeholder 0.2-0.55 s a picture (9-25 s for the 46). A real adapter's time is the fake run's
call count times a per-call time of a committed source, with the app's own time kept (`app` = total less the fake adapters' time:
renders, database steps, checks and save stay). Text: `prototypes/ai-cost/calls.csv`, `course-workbook-premium-en`, DeepSeek
flash, thinking off, **measured** 2026-12-28 under that prototype's own concurrency, so a call made alone may differ: outline 9.2 s
(1 call), write 15.1 s mean (67 calls, 23.7 s highest), judge 1.18 s. The **1.49 calls a chapter** (67 calls for 45 chapters, the retries for length
and format) is that pipeline's rate (its 70-150% length check, 3 tries, 12 calls at a time), not the app's `writer`'s, which has a 20% tolerance:
`UNVERIFIED` for the app, so the 1.0-call case is given beside it
(43 calls). The back cover is counted as one more write (`UNVERIFIED`: calls.csv has none). Pictures: **no committed measurement of a
real picture**. ADR 0005 Q5 and E7 say "up to 2 minutes", a vendor document; E22's 1.03 s is the placeholder. Both are `UNVERIFIED`
as a real picture's time, so pictures appear as a break-even.

### Does N2 hold? (AC3)

N2: 30 minutes from the paid order to files, for a 300-page book that passes on its first attempt (`SPEC.md` N2). The arithmetic is
in `attempt-summary.md` (its last section), in seconds:

| Item | Arithmetic | Time |
|---|---|---|
| First writes, 1.49 calls a part (`UNVERIFIED` for the app) | 9.2 + 46 x 1.49 x 15.1 | 1,043 s = 17.4 min |
| First writes, 1.0 call a part | 9.2 + 46 x 15.1 | 704 s = 11.7 min; picture budget 1,800 - 704 - 53 - 14.6 = 1,028 s = 22.4 s each; a rewrite 15.1 s |
| One check round's judge | 45 x 1.18 | 53 s = 0.9 min |
| The app, 1 render, no rewrite (renders, database, checks, save; mean of 3, measured) | `bias0.627` | 14.6 s |
| **Left for 46 pictures** | 1,800 - 1,043 - 53 - 14.6 | **689 s = 11.5 min = 15.0 s a picture** |
| Each rewrite | 1.49 x 15.1 | 22.5 s: the budget is 0 at 31 rewrites |
| Each further render | measured | 20.9 s mean, 41.9 s highest |

| Case (counts measured on the fake text) | Text, judge and app, no pictures | Picture budget, 46 |
|---|---|---|
| 1 render, 0 rewrites, 1 check round | 18.5 min | 15.0 s each |
| 2 renders, 1 rewrite, 2 check rounds | 20.0-20.1 min | 12.9-13.0 s |
| 3 renders, 3 rewrites | 20.2-20.5 min | 12.4-12.7 s |
| 5 renders, 27 rewrites | 29.7-29.9 min | 0.2-0.4 s |
| 6 renders, 52 rewrites | 39.7-41.0 min | none: the text alone is over 30 min |
| 4 renders, 66 rewrites | 44.3 min | none |
| 5 renders, 67 rewrites, 2 check rounds | 46.4-46.7 min | none |

**Answer: no, not as the attempt is built.** The render fits (6 renders: at most 4.2 min) and so does the app's own work, but the
attempt writes and then draws one after another (`attempt.ts`: the chapters' `for`, then `for (const place of placed) await
makePicture(place)`), and at the real text's measured per-call times (and 1.49 calls a part, `UNVERIFIED` for the app) the writing alone is 17.4 min and 18.5 min with the judge and
one render. N2 holds only if all of these do: each real picture takes 15 s or less on average (about 22 s if the app's writer needs 1.0 call a part; `UNVERIFIED`; ADR 0005 says up to 2
min), the fit needs few rewrites (22.5 s each; the first plan against the real writer's text is `UNVERIFIED`), and the book is
English (Hindi: 11.8 + 46 x 1.56 x 23.1 s = 27.8 min of first writes alone, `calls.csv` `course-workbook-premium-hi`, per call and
not the app's writer: `UNVERIFIED`). A second attempt adds at least another 17 min of writing (N2 does not promise it). A busier
Mac adds render time (27.9 s a render at load 20 and over), but that is the small term.

**What would change the answer** (a follow-up card, as this card's Out of scope says; not decided here): writing the chapters, and
making the pictures, several at a time (the ai-cost prototype's parallel run took 2.0 min English and 3.8 min Hindi end to end, in
the section above), and a measured real picture time (`p4-09`).

## Files and how to run them

| File | What |
|---|---|
| `measure.ts` | The matrix: per run, compose, the work folder, `typst compile`, `typst eval`, read, free checks, then the whole port; `runs.csv` |
| `bench-images.ts`, `bench301.sh` | ADR 0003's 301-page bench run again (pictures by sharp, not Chrome); `bench301_runs.csv` |
| `ablate.sh`, `trace.py` | The cause experiment, byte-identical check, layout iterations from `--timings`; `ablate.csv` |
| `attempt-time.ts` | The whole Premium attempt through `generation`'s handler on fake adapters, each stage timed; `attempt-runs.csv`, `attempt-events.csv` |
| `attempt-summary.py` | Adds up those two csv files and `../ai-cost/calls.csv` into `attempt-summary.md` (no measurement) |
| `parallel-runs.csv`, `parallel-events.csv` | `attempt-time.ts` with a CASE's concurrency and the fakes' per-call waits (`FAKE_*_MS`): [parallel.md](parallel.md) |
| `traces.jsonl` | `trace.py`'s reading of the 101-, 302-page and bench `--timings` traces (the hand-made variants before `ablate.sh`; their loads are those `uptime` printed then) |

```sh
# the render's parts (card p4-render-time-remeasured, app 7c6cd1d)
S=<scratch>; git -C ebook-app worktree add --detach "$S/app" 7c6cd1d    # then clone node_modules from a worktree with pg-boss
mkdir "$S/fonts" && ln -s /System/Library/Fonts/Supplemental/Charter.ttc "/System/Library/Fonts/Avenir Next.ttc" \
  "/System/Library/Fonts/Supplemental/Devanagari Sangam MN.ttc" /System/Library/Fonts/Kohinoor.ttc "$S/fonts/"
P=projects/ebook-generator/prototypes/render-time; T=<typst 0.15.1>
DEEPSEEK_API_KEY= AI_API_KEY= AI_LIVE= ANTHROPIC_API_KEY= OPENAI_API_KEY= node $P/measure.ts "$S/app" $T "$S/fonts" "$S/out" \
  18:nopics:2:keep 18:pics:2 37:nopics:2:keep 37:pics:2 56:nopics:2:keep 56:pics:2:keep
for b in 18-nopics:101p-nopics:2 37-nopics:201p-nopics:2 56-nopics:302p-nopics:2 56-pics:302p-pics:1; do IFS=: read w l n <<< "$b"
  TYPST=$T FONTS="$S/fonts" $P/ablate.sh "$S/out/work-$w" "$S/out" $l $n; done
mkdir "$S/b" && git -C ebook-app archive ab859de prototypes/renderer-bench | tar -x -C "$S/b"
KR=. APP="$S/app" TYPST=$T FONTS=<the four + NotoNastaliq.ttc> $P/bench301.sh "$S/b/prototypes/renderer-bench" "$S/bw" "$S/out" 3
```

```sh
# a whole attempt (card p4-premium-attempt-time-measured): a copy of app master c036cb06 with node_modules, Typst 0.15.1, its fonts
S=<scratch>; mkdir "$S/app" && git -C ebook-app archive c036cb06 | tar -x -C "$S/app" && cp -c -R <a worktree with the same package-lock>/node_modules "$S/app/"
P=projects/ebook-generator/prototypes/render-time; T=<typst 0.15.1>; F=<folder with Charter.ttc and Avenir Next.ttc>
DEEPSEEK_API_KEY= AI_API_KEY= AI_LIVE= ANTHROPIC_API_KEY= OPENAI_API_KEY= node $P/attempt-time.ts "$S/app" $T $F "$S/out" \
  bias0.627:0.627:-:300:45:3 bias0.627-check:0.627:0:300:45:2 bias0.62:0.62:-:300:45:2 bias1:1:-:300:45:2 bias0.57:0.57:-:300:45:2 \
  bias0.5:0.5:-:300:45:2 bias1-check:1:0:300:45:2 bias1-check3:1:3:300:45:2    # NAME:BIAS:FAILCHAPTER:PAGES:CHAPTERS:RUNS
python3 $P/attempt-summary.py "$S/out"    # the committed rows: python3 $P/attempt-summary.py $P > $P/attempt-summary.md
```

## Not measured

A server or a 2-vCPU limit (`p4-07`); two renders at once (ADR 0002 runs 2 jobs); Hindi or Urdu books; the print interior; a real text-AI or picture call (the attempt's writing and pictures are timed on fakes; the real per-call times
are calls.csv's); the fit's first plan against the real writer's text; the attempt on a quiet Mac (load 5.8-25 here); a 2-vCPU host; two
attempts at once (ADR 0002 runs 2 jobs); which of difference 3's constructs costs what; whether a Typst setting other than the template changes it.
