# prototypes/render-time — a whole Premium attempt, writing and drawing several at a time

## INDEX
1. [Answer](#answer) — does a 300-page Premium attempt now fit N2's 30 minutes
2. [What ran](#what-ran) — the card's branch, the fakes and their per-call waits
3. [Results](#results) — four attempts, each stage's wall time
4. [Does N2 hold now?](#does-n2-hold-now) — the picture budget, and each figure measured or `UNVERIFIED`
5. [Not covered](#not-covered) — the judge, the worker's setting, a real picture, a provider at 6 calls at once
6. [How to run](#how-to-run)

Card `p6-f03-10-attempt-makes-book.m3-parallel-writes` (2026-12-31), its AC5: `attempt-time.ts` again (README §A whole Premium
attempt, after the speed fix), now with `generation` writing its parts, making its pictures and writing each run of rewrites
6 at a time. Rows: `parallel-runs.csv`, `parallel-events.csv`; the sums: `attempt-summary.md` §Several at a time
(`attempt-summary.py`). Each choice here owner-delegated 2026-12-30: recommended option.

## Answer

**Yes, by this model, if a real picture takes about 2 minutes or less.** With 6 at a time and the fakes waiting the real text AI's
per-call times, a whole 300-page Premium attempt took **6.8 to 10.4 minutes without picture time** (3 attempts, measured
wall time), against 18.5 to 46.7 minutes computed for the same cases one call after another (`attempt-summary.md`, the table
"Does a first-attempt 300-page Premium book fit N2's 30 minutes?"). That leaves **148 to 175 s a picture**, the pictures also 6 at a
time (8 waves for 46). A real picture's time has no committed measurement (`p4-09`): ADR 0005 says "up to 2 minutes", 120 s,
a vendor document, `UNVERIFIED` as a time here. So the attempt fits N2 when a real picture takes 120-148 s or less and the
providers answer 6 calls at once as fast as one (`UNVERIFIED`, below).

## What ran

- **The app:** a `git archive` of `card/p6-f03-10-attempt-makes-book.m3-parallel-writes` at `3cfee74` (origin/master `fb9681f`
  and the card's two commits; not merged: the card is not reviewed yet), `node_modules` cloned from the card's worktree (same
  `package-lock.json`). AC5 asks for the card's merge: origin/master has since moved to `2282d2b`, which changes no file of
  `generation`, `validator` or `render`, and in `writer` adds the how-to guide (its plan, prompts, schema and checks) beside the
  Course book's path (the Course back cover's prompt names the book as before): the merge runs this attempt's code for a Course book.
- **Typst 0.15.1** (`a6fb5786…6b46`, checked by the script and by `checkEngine`) and its two fonts, Charter and Avenir Next, from
  the session scratchpad's `typst-verify`; nothing installed or downloaded. Node 24.14.0, AI keys empty, this Mac (x86_64, 16 GB),
  shared with other agents.
- **The script:** `attempt-time.ts` as committed with this card: each CASE may now name the concurrency (`generation`'s
  `concurrency`, here 6, the default), and four settings make the fake adapters wait before they answer:
  `FAKE_OUTLINE_MS=9200`, `FAKE_WRITE_MS=15101`, `FAKE_JUDGE_MS=1184` (each the mean of `../ai-cost/calls.csv`,
  `course-workbook-premium-en`, DeepSeek flash, thinking off, **measured** 2026-12-28), and `FAKE_PICTURE_MS` (0, and 30,000 in one
  run: a stand-in, not a measurement). Everything else is as before: the real `writer`, `ai-text`, `images` with its placeholder,
  `render`, the free checks, the judge call, `library.addVersion`, a real Postgres.
- **Order of work:** the script's changes were made first and committed with the rows, not before them; then two smoke attempts of
  8 chapters (not kept, not cited), then the four committed attempts, one after another, 18:48-19:31 UTC (`started_utc`).
- **Calls a part are the fake writer's**, not the real writer's: 2.96 in `bias0.627` (its text misses the writer's 20% tolerance,
  so the writer asks again), 1.00 in `bias1` (`attempt-summary.md`). The real rate is `UNVERIFIED` (calls.csv's pipeline: 1.49).

## Results

Seconds; `wall` a stage's first call start to its last call end, added over the gaps between renders (`parallel-runs.csv`).

| Case | Renders (pages) | Writes, first + later | First writes wall | Pictures wall | Rewrites wall | Judge wall | Renders | Total | Load 1-min before / after |
|---|---|---|---|---|---|---|---|---|---|
| `bias0.627` | 1 (301) | 46 + 0 | 363.3 | 12.0 | 0 | 53.4 | 19.2 | **458.4 = 7.6 min** | 9.8 / 10.2 |
| `bias1` | 3 (410, 275, 302) | 46 + 54 | 121.1 | 9.3 | 166.7 | 53.4 | 47.8 | **408.7 = 6.8 min** | 10.2 / 7.3 |
| `bias1-check3` (one check round) | 5 (410, 275, 302, 304, 302) | 46 + 56 | 121.2 | 10.1 | 197.1 | 106.8 | 174.9 | **622.7 = 10.4 min** | 7.3 / 23.7 |
| `bias0.627-pic30` (pictures wait 30 s) | 1 (301) | 46 + 0 | 363.8 | 352.0 | 0 | 53.4 | 291.0 | **1,073.0 = 17.9 min** | 22.8 / 158.5 |

- **The first writes are 8 waves.** At 1 call a part (`bias1`): 121 s = 8 x 15.1 s, against 46 x 15.1 = 695 s one after another.
  At 2.96 calls a part (`bias0.627`): 363 s = 8 x 3 x 15.1 s, each wave as long as its slowest part.
- **The pictures are 8 waves.** `bias0.627-pic30`: the waves begin 40-47 s apart (30 s waited, the rest the placeholder drawing
  under a load that rose to 390), 352 s for 46; one after another they would take at least 46 x 30 = 1,380 s.
- **A fit change is 1 + ceil((r - 1) / 6) waves.** Its first chapter is written alone, so the writer's bias is learnt before the
  others are asked (`attempt.ts` `writeAgain`); `bias1`'s 54 rewrites took 166.7 s, about 11 waves of 15.1 s. The fit also took 3
  renders here where it took 4 one at a time (`attempt-runs.csv`): the runs of rewrites are asked from fewer earlier answers, so
  their targets differ; the book still landed on 302 pages.
- **The judge is still one chapter after another:** 45 x 1.18 s = 53.4 s a check round (`validator/judge.ts`; [Not covered](#not-covered)).
- **`bias0.627-pic30` ran on a Mac overloaded by other work** (load 22.8 rising to 158.5, 5-minute average 393 at the end): its
  render took 291 s against 19 s in `bias0.627`. Its waves are the finding, not its total.

## Does N2 hold now?

N2: 30 minutes from the paid order to files, for a 300-page book that passes on its first attempt (`SPEC.md` N2).
`p max` = (1,800 - (total - pictures wall)) / 8 waves, the seconds each picture may take, 6 at a time.

| Case | Total less pictures | p max | Tag |
|---|---|---|---|
| `bias0.627` (1 render, 2.96 calls a part) | 446 s = 7.4 min | 169.2 s | wall measured with the real per-call times waited |
| `bias1` (3 renders, 54 rewrites) | 399 s = 6.7 min | 175.1 s | same |
| `bias1-check3` (5 renders, one check round) | 613 s = 10.2 min | 148.4 s | same |
| `bias0.627-pic30` (the overloaded Mac) | 721 s = 12.0 min | 134.9 s | same, its render 291 s |

| Figure | Value | Tag |
|---|---|---|
| A text call's time | outline 9.2 s, write 15.1 s, judge 1.18 s | measured (calls.csv), at that pipeline's 12 calls at once |
| The same times with the app's calls 6 at a time | as above | `UNVERIFIED`: no real call made here |
| Calls a part of the app's writer | 1.00-2.96 in these runs (fake text) | `UNVERIFIED` for the real writer (1.49 in calls.csv's pipeline) |
| First writes at 1.49 calls a part, 6 at a time | 9.2 + 8 x 1.49 x 15.1 = 189 s = 3.2 min (17.4 min one at a time) | arithmetic, `attempt-summary.md` |
| A real picture | none measured; ADR 0005: up to 120 s | `UNVERIFIED` (`p4-09`) |
| 6 pictures at once at one picture's time | assumed | `UNVERIFIED`: the provider's limits are not known |
| Renders, the database, the save | in the totals | measured, on fakes, under the load shown |

**Answer: yes, a 300-page Premium attempt fits N2 by this model**, with 148-175 s a picture left on a Mac at load 7-24 (135 s on the
overloaded one); it does not fit if a real picture takes over about 2.5 minutes, or if the providers slow down at 6 calls at once.
Before this card the same cases left 15.0 s a picture at best (1 render), 0.2-0.4 s at 5 renders and none at 4 or 6.

## Not covered

- **The judge several at a time.** The card's AC1 names three stages; the judge is the third. Its chapters are asked one after another
  inside `validator` (`src/modules/validator/judge.ts`, `judge()`: `for (const part of wanted) … await ask(…)`), and `generation`
  calls `validator.judge` once a check round; `test/generation-rewrite.test.ts` and `test/generation-one-attempt.test.ts` count one
  judge call a round. Neither module nor test is this card's: recorded in the card's handoff log for the planner. Cost now: 53 s a round.
- **The worker does not read the setting yet.** `generation.settingsFromEnv(env)` reads and checks `GENERATION_CONCURRENCY`, and
  `createGeneration` refuses a bad `concurrency`, but `src/worker/index.ts` (not this card's) passes none, so the worker runs at the
  default, 6.
- A real text or picture call; a second attempt; two attempts at once (ADR 0002 runs 2 jobs: 12 calls at once); Hindi.

## How to run

```sh
# card p6-f03-10-attempt-makes-book.m3-parallel-writes: the card's branch head, Typst 0.15.1 and its two fonts as README §Files
S=<scratch>; mkdir "$S/app" && git -C ebook-app archive 3cfee74 | tar -x -C "$S/app" && cp -c -R <a worktree with the same package-lock>/node_modules "$S/app/"
P=projects/ebook-generator/prototypes/render-time; T=<typst 0.15.1>; F=<folder with Charter.ttc and Avenir Next.ttc>
export DEEPSEEK_API_KEY= AI_API_KEY= AI_LIVE= ANTHROPIC_API_KEY= OPENAI_API_KEY= FAKE_OUTLINE_MS=9200 FAKE_WRITE_MS=15101 FAKE_JUDGE_MS=1184
node $P/attempt-time.ts "$S/app" $T $F "$S/out" bias0.627:0.627:-:300:45:1:6 bias1:1:-:300:45:1:6 bias1-check3:1:3:300:45:1:6
FAKE_PICTURE_MS=30000 node $P/attempt-time.ts "$S/app" $T $F "$S/out" bias0.627-pic30:0.627:-:300:45:1:6
python3 $P/attempt-summary.py "$S/out"    # with attempt-runs.csv and attempt-events.csv beside parallel-*.csv
```
