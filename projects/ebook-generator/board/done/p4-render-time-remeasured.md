---
id: p4-render-time-remeasured
title: "Re-measure the real render time of 100- to 300-page Course books, find why it is about 100x ADR 0003's, and say whether a Premium book fits N2"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
severity: High
modules: [projects/ebook-generator/prototypes/render-time, projects/ebook-generator/adr/known-issues-adr.md]
depends_on: []
milestone: A
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-30T19:23:01+0530
branch: 
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p4-render-time-remeasured — The real render time, re-measured

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f05-02-shared-front-pages` round 1 (PASS), Medium 2, verbatim from the reviewer. The coordinator raised it
to High on 2026-12-30: a Premium book may not fit N2's 30 minutes. ADR 0003 records a 301-page render at 1.35 s, but
the real Course template renders 300 pages in about 127-140 s. Planners need the real number and its cause.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | card §Residual risks, first bullet; `adr/0003-render-engine.md:79` | The 300-page render time is recorded only on this card, which goes to `done/`. ADR 0003 still says "301 pages: 1.35 s … Met with a wide margin", and nothing a planner reads carries the new measurement. This is not caused by this card: `render` is unchanged and the compose input is byte-identical. | In my run (load 5-7) the AC1 test took 287 s for its two renders, about 140 s each; the author measured 127 s. The fit loop is up to 6 renders (known-issues-adr §ADR 0003 r1 #5), so a 300-page Premium attempt spends about 13-14 min rendering. Up to 4 attempts would not fit N2's 30 min. Generation's planners keep building on the 1.35 s premise. |

## Acceptance criteria

- [x] AC1 — Given Course books of 100, 200 and 300 pages, each with and without pictures, when each is rendered by the
  app's `render` with the Typst 0.15.1 already in the session scratchpad (pinned sha256 checked; never downloaded), then
  the render time of each is recorded under `prototypes/render-time/`, with the Mac's load average at the time.
- [x] AC2 — Then the cause of the gap to ADR 0003's 1.35 s for 301 pages (about 100x) is found, and stated with the
  measurement that shows it (for example the contents' page references, measured layouts, or convergence passes).
- [x] AC3 — Then the finding is recorded where planners read it: an entry in `adr/known-issues-adr.md` §ADR 0003, or a
  draft ADR that supersedes ADR 0003's performance claim.
- [x] AC4 — Then the card states whether milestone A's Premium books fit N2's 30 minutes (up to 300 pages, the fit
  loop's up to 6 renders, up to 4 attempts), with the arithmetic.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/adr/0003-render-engine.md` §The numbers it must meet | the 1.35 s claim |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0003 | finding 5 (up to 6 renders) |
| `projects/ebook-generator/board/done/p6-f05-02-shared-front-pages.md` §Pre-flight (Residual risks), §Review | the 127 s and 140 s measurements |
| `projects/ebook-generator/specs/SPEC.md` N2 | the 30-minute bound |

## Out of scope

- Making the render faster → a follow-up card, once the cause is known.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (prototype items) on 2026-12-30, 4 items fixed:
  (1) a share range left out the pictures row (83-92% became 80-92%); (2) the load in ADR 0003's column was its Q4(a) re-run's,
  now said; (3) three code line references in the README were off by a few lines; (4) the known-issues entry read as
  re-deciding the engine ("the decision stands"), now only what was measured. Prototype items: the question and the numbers
  that settle it (30 min, 6 renders, 4 attempts, 100/200/300 pages) are the card's ACs, committed when it was filed (19:19).
  The scripts were committed at `bff07669` (20:03:56; `29a92077` was its id before a rebase), after the bench (19:38-19:43)
  had run and while the matrix (19:45-20:10) was running; the ablation (20:11-20:31) followed. Those times are the session's
  clock, not in the committed rows, so the matrix and the ablation may have overlapped as far as the record shows. The
  scripts that made the rows are the committed ones: only `trace.py` changed before the results commit `a25a7619`. A first
  probe kept no raw rows; round 2 drops its numbers everywhere (round 1 High 1). Every case ran twice, the ablation twice (302 pages with pictures once). The answer is stated (no, not reliably) with what
  was not tested (README §Not measured). No decision is taken: the known-issues entry records, the handoff below recommends.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `prototypes/render-time/runs.csv` (12 rows: 101, 201, 302 pages, with and without pictures, two runs each; load before and after each; compose, folder, `typst compile`, `typst eval`, read, free checks, whole port); README §Results. Typst sha256 checked by `measure.ts` and `checkEngine`: `a6fb5786…6b46`; never downloaded. Whole render: 101 p 12.4-17.4 s, 201 p 62.5-92.8 s, 302 p 83.5-130.9 s | Yes |
| AC2 | README §The cause, `ablate.csv`, `traces.jsonl`: the whole `RenderInput` passed to every function, 80-92% of the compile, PDFs byte-identical without it (`ablate.csv` `identical`: yes in 6 of 7 runs, 1 not recorded), quadratic vs linear; second Typst run per render (`eval`, 0.77-1.15x); 4 layout iterations vs 2. ADR 0003's book re-run now: 1.68-3.09 s (`bench301_runs.csv`); six differences tabled | Yes |
| AC3 | `adr/known-issues-adr.md` §ADR 0003 time per book, re-measured (INDEX row 7), the source finding verbatim plus the measurement | Yes |
| AC4 | README §Does a Premium book fit N2? (bands from `runs.csv`: mean 106.4 s, highest 130.9 s): 6 renders = 10.6-13.1 min (35-44%); 12 renders 21.3-26.2 min (71-87%); 18 renders (3 attempts) 31.9-39.3 min; 24 renders (4 attempts) 42.6-52.4 min: does not fit | Yes |

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL, 2026-12-30

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | `prototypes/render-time/README.md:40, :64, :66, :68, :86, :109, :114-116`; `adr/known-issues-adr.md:168, :173, :181` | The "probe" numbers are presented as measurements, but no committed raw row supports them. These are the 146.7 s whole render (compile 106.7 s, eval 81.9 s, load 10), the 61.50 / 9.07 s and 6.64 / 2.62 s compiles, and the 12.81 / 2.73 s slim compiles. The probe row cites `traces.jsonl`, but that file gives different values for the same probes: base 5.8 / 58.86 s, slim 1.9 / 10.28 s, slim2 1.69 / 6.08 s (302p base labelled "load 4.4", the README says 61.5 at 4.4). So the source cited does not support the claim. Everything else I recomputed matches `runs.csv`, `ablate.csv` and `bench301_runs.csv`, including the mean of 106.4 s, the 80-92% and 82-90% drops, the 11x against 4.4x growth and the 0.77-1.15x eval ratio. | AC4's upper band rests on 146.7 s: 14.7 min (49%), 29.3 min (98%) and 58.7 min. The known-issues entry tells planners "read before planning anything on render time or N2" and quotes "61.5 s to 9.1 s". None of these can be traced to a raw row, and the file cited contradicts them. The highest committed whole render is 130.9 s, which gives 13.1 min, 26.2 min (87%) and 52.4 min. The "no, not reliably" conclusion still holds on committed data alone, so this is High, not Critical. |
| 2 | Medium | `prototypes/render-time/ablate.sh:51` (header claim at :8-9); README:53-54 | The script's comment says the run stops unless the PDFs are byte-identical. It does not stop. A failing `cmp` inside an `&&` list does not trigger `set -e`: I tested it, and the script carried on. `ablate.csv` has no identity column. The only record of "byte-identical, every run" is a console line, and that line is not committed. | A variant that changed the layout would still add its (faster) times to `ablate.csv`. The only sign would be one missing echo line. The follow-up code card the handoff proposes uses "PDFs byte-identical" as its acceptance test and would inherit a check that cannot fail. (I confirmed identity myself at 101 pages, so the claim holds where I tested it.) |
| 3 | Medium | card Pre-flight `board/review/p4-render-time-remeasured.md:75`; README:144-146 | The Pre-flight says the scripts were committed at `29a92077` before the matrix, the ablation and the bench re-run. That object does not exist. The real scripts commit is `bff07669`, authored 20:03:56; the results commit `a25a7619` was authored 20:33:20. The runs in `runs.csv` add up to about 25 min and those in `ablate.csv` to about 16 min, run one after another, which is more than the 29 min between the two commits. Also, the README's recipe runs `18:nopics:2` without `keep`, so it cannot produce the work folder that the 101-page ablation rows need. | A reviewer cannot confirm that the results came after the committed scripts. The timings may also have overlapped: the matrix and the ablation sharing the Mac would inflate each other's times. Someone re-running from the README cannot reproduce `ablate.csv`'s 101-page rows. The checklist item itself is met, because the ACs were committed at 19:19, before any results. |
| 4 | Low | `plans/feature-03-generation.md:202` vs `adr/known-issues-adr.md:15-16` | The INDEX was renumbered. The plan's accounting cites "`known-issues-adr.md` §7", which meant the ADR 0002 timer-queue section. That section is now §8, and §7 is the render-time entry. The plan is outside this card's `modules:`. | A planner following the plan's §7 lands on the render-time entry instead of the timer-queue settings. |
| 5 | Low | `adr/known-issues-adr.md:170, :186-187`; README:44-45 | The entry says "renders ADR 0003's book in under 2 s", but the same entry gives 1.7-3.1 s: the system-font runs took 1.83-3.09 s. "The 1.35 s holds for that book" is also loose, since today's figure is 1.68-3.09 s. | A reader takes "under 2 s" as the bench's worst case. It is the best case with the theme fonts. |
| 6 | Low | card handoff `:109` | The proposed follow-up says to "consider one Typst run per render instead of compile + eval". ADR 0003 Decision 5 (accepted) specifies reading the marks with `typst eval 'query(<overflow>)…'`. The note does not say that changing this needs a superseding ADR. | A code card filed straight from this note could quietly depart from an accepted ADR's decision. |

Notes:
- Ablation reproduced at 101 pages on a detached worktree of 7c6cd1d: base compile 13.07 / 13.80 s, slim2 6.12 / 4.51 s (53-67% off); eval 13.68 / 12.17 s base vs 3.08 / 3.33 s slim2; all three PDFs the same sha256. Load 12.5-24.
- Fit-loop count 2(n+1)+1 checked against `attempt.ts:192`, `:249`, `fit.ts:4`, `:228`: correct, 93 at K=45.
- N2 arithmetic and conclusion correct apart from finding 1's upper band. No superseding ADR needed is reasonable.
- `known-issues-adr.md` INDEX matches its 9 headings; `known-issues-rule.sh` passes; files within 300 lines.
````

- Round 2: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | `prototypes/render-time/README.md:41` | "At the same load, 3x the pages cost about 9x the compile" is left over from the dropped probe, which gave 9.3x. No committed row gives 9x. `runs.csv` gives 6.6-8.6x (101 to 302 pages, mean no-pictures compile 7.6 s to 63.3 s = 8.3x). `traces.jsonl` gives 10.1x. `ablate.csv` gives 11x. | A reader looking for the "about 9x" row will not find one. The conclusion (faster than linear) holds with every committed source. |
| 2 | Low | `README.md:40`; `adr/known-issues-adr.md:~170` ("with or without pictures alike") | The 302-page whole renders run 122-131 s without pictures and 83-89 s with them. `ablate.csv` has the opposite direction: base compile 105.9 s with pictures against 88-90 s without. The runs were at different loads (23.5 for the first no-pictures run). The data shows only that pictures are not distinguishable from load noise, not that the times are alike. | A planner reads "alike" and takes one time for both cases. The 106.4 s mean and the 130.9 s high band already cover both. |

Notes:
- AC4 recomputed from `runs.csv`: mean 106.38 s, high 130.9 s; 6 renders 10.6-13.1 min (35-44%), 12 renders 21.3-26.2 min (71-87%), 18 renders 31.9-39.3 min, 24 renders 42.6-52.4 min. Dropped probe figures are gone.
- Every checked number traces to a committed row in `runs.csv`, `ablate.csv`, `bench301_runs.csv` or `traces.jsonl`.
- Folds done: M2 (`ablate.sh` exits 1 on a mismatch, tested with a stub engine; `identical` column present), M3 (commit ids and run overlap stated; recipe keeps the work folder), L4, L5, L6.
- Known-issues INDEX 9 for 9; `known-issues-rule.sh` passes; files within 300 lines. No renders re-run.
````

- Lows folded as the coordinator's exception to rule 6 (2026-12-30): L1 README "about 9x" replaced by the committed range
  (`runs.csv` 6.6-8.6x, `traces.jsonl` 10.1x, `ablate.csv` 11x); L2 "alike" replaced by "not distinguishable from load
  noise" in the README and the known-issues entry. Follow-up card filed: `p4-premium-attempt-time-measured` (todo).
- Closure: Passed (round 2, `VERDICT: PASS`; round 1 FAIL, High 1 fixed, M2, M3, L4-L6 folded; round 2's two Lows folded,
  coordinator exception 2026-12-30). Knowledge-repo only; no app branch. Follow-up: `p4-premium-attempt-time-measured`.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: filed from `p6-f05-02-shared-front-pages` round 1, Medium 2 (coordinator's instruction, severity High). `modules:` is the prototype folder the coordinator named. If the card writes AC3's `adr/known-issues-adr.md` or a new ADR file, that file must be added to `modules:` before the card is claimed. Not claimed.
- 2026-12-30 coordinator: `modules:` widened with `adr/known-issues-adr.md` for AC3 (owner-delegated 2026-12-30: recommended option). A superseding ADR, if needed, is filed as a draft card, not written here.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: measured on a detached worktree of app `7c6cd1d` (removed after), Typst 0.15.1
  from the scratchpad, AI keys empty. **Numbers**: one 300-page (302) Course render through the app's port 83-131 s (mean
  106.4 s) at load 3-23, 146.7 s at load 10; 200 pages 62-93 s; 100 pages 12-17 s; pictures change time little but take
  memory to 2.2 GB. **Cause**: `book.typ` passes the whole `RenderInput` to every element function; a theme dict instead
  gives byte-identical PDFs and takes 80-92% off; each render also runs Typst twice (`compile` + `eval` for overflows).
  ADR 0003's own book still renders in 1.7-3.1 s. **N2**: render alone at the fit loop's 6 renders is 10.6-14.7 min of the
  30; 4 attempts (24 renders) 42.6-58.7 min, so milestone A's 300-page Premium books do not reliably fit N2 as the render is.
  **Superseding ADR**: not needed for the engine decision (Typst stays fast on ADR 0003's book; the fix lives inside
  `render`'s adapter, port unchanged). ADR 0003's needs-table rows for time (`:79`) and memory (`:80`, `:100`) are wrong
  for the app's template; the known-issues entry carries the correction until a card supersedes ADR 0003 for another reason
  (its r1 #4 split), which should copy the new rows. **Follow-ups for the coordinator to file** (not filed here, outside
  `modules:`): (1) `render` adapter: give the element functions a theme, not the whole input (code card; acceptance: PDFs
  byte-identical on the AC1 300-page test, measured drop), and consider one Typst run per render instead of compile + eval;
  (2) a row for `prototypes/render-time/README.md` in `prototypes/INDEX.md` (outside this card's `modules:`); (3) the whole
  attempt's time for a Premium book (writing and pictures run one after another) is unmeasured and may break N2 by itself.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 1). author work complete: re-measured, cause found, N2 arithmetic; awaiting reviewer-architecture
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to in-progress/. round 1 FAIL: fixing High 1, folding M2, M3, L4-L6 (coordinator exception)
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: round 1 FAIL (1 High, 2 Medium, 3 Low); fixed without re-measuring (the
  coordinator's instruction: the Mac is busy). High 1: the probe's numbers (146.7 s, 106.7 / 81.9 s, 61.5 / 9.1 s, 6.64 /
  2.62 s, 12.81 / 2.73 s) had no committed raw rows and are dropped from the README and the known-issues entry; AC4's
  bands now run from the mean 106.4 s to the highest committed whole render, 130.9 s: 6 renders 10.6-13.1 min, 12 renders
  21.3-26.2 min, 24 renders 42.6-52.4 min; the answer is unchanged. Folded as the coordinator's exception to rule 6
  (2026-12-30): M2 `ablate.sh` now stops on a `cmp` mismatch and writes an `identical` column (tested with a stub engine:
  a differing PDF exits 1 after its `no` row); the committed `ablate.csv` gains the column, filled from the run's console
  lines (302 pages, run 2: `not recorded`). M3 the Pre-flight's commit id and run order corrected, the README recipe keeps
  the 101-page work folder. L4 one line in the known-issues entry: the plan's "§7" (`plans/feature-03-generation.md:202`,
  `:207`) now means §8. L5 "under 2 s" became 1.7-3.1 s. L6 correction to my handoff note above: dropping `typst eval`
  for a single Typst run would change ADR 0003 Decision 5 (accepted), so it needs a superseding ADR, not only a code card.
  The 14.7 min upper band in the note above is replaced by 13.1 min.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 2). round 1 fixes done: High 1 fixed; M2, M3, L4-L6 folded (coordinator exception); awaiting round 2
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: round 2 PASS; both Lows folded; filed `p4-premium-attempt-time-measured`
  (todo, depends on `p4-render-speed-theme-dict`); closing.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to done/. round 2 PASS; Lows folded
