# prototypes/render-time — the Course render's real time at 100-300 pages, and why it is about 100x ADR 0003's

## INDEX
1. [Results](#results) — the whole render step and its parts, 100, 200 and 300 pages, with and without pictures, with the load
2. [The cause](#the-cause) — the measurement that shows it, and what differs from ADR 0003's 1.35 s method
3. [Renders per attempt](#renders-per-attempt) — counted in the app's fit loop
4. [Does a Premium book fit N2?](#does-a-premium-book-fit-n2) — the arithmetic
5. [Files and how to run them](#files-and-how-to-run-them)
6. [Not measured](#not-measured)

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

## Files and how to run them

| File | What |
|---|---|
| `measure.ts` | The matrix: per run, compose, the work folder, `typst compile`, `typst eval`, read, free checks, then the whole port; `runs.csv` |
| `bench-images.ts`, `bench301.sh` | ADR 0003's 301-page bench run again (pictures by sharp, not Chrome); `bench301_runs.csv` |
| `ablate.sh`, `trace.py` | The cause experiment, byte-identical check, layout iterations from `--timings`; `ablate.csv` |
| `traces.jsonl` | `trace.py`'s reading of the 101-, 302-page and bench `--timings` traces (the hand-made variants before `ablate.sh`; their loads are those `uptime` printed then) |

```sh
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

## Not measured

A server or a 2-vCPU limit (`p4-07`); two renders at once (ADR 0002 runs 2 jobs); a 300-page book of 45 chapters
(Premium's cap; the test book has 56); Hindi or Urdu books; the print interior; the whole attempt's time with writing and
pictures; which of difference 3's constructs costs what; whether a Typst setting other than the template changes it.
