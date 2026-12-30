---
id: p4-render-time-remeasured
title: "Re-measure the real render time of 100- to 300-page Course books, find why it is about 100x ADR 0003's, and say whether a Premium book fits N2"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
severity: High
modules: [projects/ebook-generator/prototypes/render-time, projects/ebook-generator/adr/known-issues-adr.md]
depends_on: []
milestone: A
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-30T19:23:01+0530
branch: 
created: 2026-12-30
review_round: 1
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
  that settle it (30 min, 6 renders, 4 attempts, 100/200/300 pages) are the card's ACs, committed when it was filed; the
  scripts were committed at `29a92077` before the matrix, the ablation and the bench re-run. One probe ran before that
  commit (302 and 101 pages, the first hand-made `slim` variants): the README reports its numbers apart, labelled "probe".
  Every case ran twice, the ablation twice (302 pages with pictures once). The answer is stated (no, not reliably) with what
  was not tested (README §Not measured). No decision is taken: the known-issues entry records, the handoff below recommends.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `prototypes/render-time/runs.csv` (12 rows: 101, 201, 302 pages, with and without pictures, two runs each; load before and after each; compose, folder, `typst compile`, `typst eval`, read, free checks, whole port); README §Results. Typst sha256 checked by `measure.ts` and `checkEngine`: `a6fb5786…6b46`; never downloaded. Whole render: 101 p 12.4-17.4 s, 201 p 62.5-92.8 s, 302 p 83.5-130.9 s | Yes |
| AC2 | README §The cause, `ablate.csv`, `traces.jsonl`: the whole `RenderInput` passed to every function, 80-92% of the compile, PDFs byte-identical without it, quadratic vs linear; second Typst run per render (`eval`, 0.77-1.15x); 4 layout iterations vs 2. ADR 0003's book re-run now: 1.68-3.09 s (`bench301_runs.csv`); six differences tabled | Yes |
| AC3 | `adr/known-issues-adr.md` §ADR 0003 time per book, re-measured (INDEX row 7), the source finding verbatim plus the measurement | Yes |
| AC4 | README §Does a Premium book fit N2? and the handoff below: 6 renders × 106.4-146.7 s = 10.6-14.7 min (35-49%); 12 renders 21.3-29.3 min; 24 renders (4 attempts) 42.6-58.7 min: does not fit | Yes |

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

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
