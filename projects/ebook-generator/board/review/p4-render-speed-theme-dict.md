---
id: p4-render-speed-theme-dict
title: "Render a 300-page book in well under a minute: pass Typst's element functions a small theme dict, not the whole book"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
severity: High
modules: [ebook-app/src/modules/render, ebook-app/test/render.test.ts]
depends_on: []
milestone: A
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-30T21:19:07+0530
branch: card/p4-render-speed-theme-dict
review_round: 1
review_lines: 1
---

# p4-render-speed-theme-dict — Render a 300-page book in well under a minute

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p4-render-time-remeasured` (in review), its cause 1 and 2; the owner asked on 2026-12-30 to apply the fix.
A 302-page Course book takes 83-147 s to render on this Mac (ADR 0003 measured 1.35 s on its own bench book). Over 99%
is Typst. The app's `book.typ` passes the whole `RenderInput` (697 KB at 302 pages) to every element function; all but
the contents need only a few theme values. The prototype's ablation passed a small theme dict instead: every PDF
byte-identical, compile time down 80-92%, growth about linear in pages instead of quadratic. Each render also runs Typst
twice (`typst compile`, then `typst eval` for the overflow marks). Until this lands, a Premium book whose fit loop needs
several renders can miss N2's 30 minutes.

## Acceptance criteria

- [x] AC1 — Given every book `test/render.test.ts` renders today, then each PDF is byte-identical before and after
  (compare sha256; at least the sample, the Hindi sample, the 24-page every-extra book and the 302-page `longCourse`).
- [x] AC2 — Given the 302-page `longCourse` book on this Mac, then the whole render (both Typst runs) is at most 30% of
  its time at the parent commit, measured back to back with `uptime` recorded for each run, and recorded on this card.
- [x] AC3 — Given a test, then no element function in `book.typ` other than the contents takes the whole input: a
  source-reading test in `test/render.test.ts` fails if one does (so CI, which has no Typst, guards it).
- [x] AC4 — Given the second Typst run (`typst eval` for overflow marks), then either it is removed with the marks read
  another way and AC1 still holds, or the card records why it stays and its measured share after the fix.
- [x] AC5 — Given `render`'s port, then it is unchanged: `src/modules/render/index.ts` exports the same names and types.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `projects/ebook-generator/prototypes/render-time/README.md` | the measurement, the cause and the ablation |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0003 time per book, re-measured | the numbers this card corrects |
| `ebook-app/src/modules/render/adapters/typst/book.typ` | the template to change |

## Out of scope

The fit loop's render count (`generation`), the per-step limit (ADR 0002), layout's `compose`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card; not a chain card).

App branch `card/p4-render-speed-theme-dict`, head `452312a` (code `606fee9`, then a merge of origin/master `da558da`, which
changed no file of `render` nor the lockfile). Parent commit: `cbb7091`. Commits: `27724b6` tests first (AC3 test, AC1
baselines), `6308575` AC3 test reads `book`'s body only, `606fee9` the template. Diff: `book.typ`, `test/render.test.ts`.
Local runs: Typst 0.15.1 from the session scratchpad (sha256 checked by `checkEngine`, never downloaded), the four theme fonts
linked into a scratch folder, AI keys empty, Node 24.14.0. This Mac was shared: the load is recorded per run.

| AC | Evidence | Met |
|---|---|---|
| AC1 | New real-engine test `real engine, p4-render-speed-theme-dict AC1` renders the English sample, the Hindi sample, the 24-page every-extra order (`withDisclaimer('en', ['medical'])`) and `longCourse(56)` (302 pages) and asserts each PDF's sha256 equals the one recorded at `cbb7091`: `2247cf63…`, `d780b553…`, `f27c6add…`, `fca16f9a…`. It passed at `cbb7091` (211 s) and at `606fee9`; skipped, saying why, with no engine or with font files other than the recorded ones (their sha256 are in the test). **It fails on a deliberate layout change**: with the cover's `v(step(theme, 4))` set to `step(theme, 3)`, `the English sample's PDF is the one recorded` failed (`de1e5426…` against `2247cf63…`), then reverted. **Every book the file renders**: the whole `test/render.test.ts` run on the real engine at `cbb7091` (56 tests, 56 pass, 0 skipped) and at `606fee9` (58, 58 pass, 0 skipped), each Typst run captured by a scratch spawn wrapper (sha256 of `input.json` and of `book.pdf`): **16 distinct books, 16 byte-identical PDFs, 0 differing** | yes |
| AC2 | `longCourse(56)`, 302 pages, whole render through the port (`createRender(...)(content, 'screen', ...)`, both Typst runs), parent and change alternating back to back; same PDF sha256 `fca16f9a…` every run. Load (1, 5, 15 min) before / after each: parent r1 **201.66 s** (17.58 85.45 64.16 / 14.47 49.59 53.21); change r1 **23.96 s** (14.47 49.59 53.21 / 18.21 47.56 52.36) = **11.9%**; parent r2 **155.86 s** (17.23 46.87 52.09 / 11.75 32.54 45.33); change r2 **12.77 s** (11.75 32.54 45.33 / 11.37 31.43 44.70) = **8.2%**. Both at most 30% | yes |
| AC3 | New test `p4-render-speed-theme-dict AC3` reads `book.typ` (comment lines left out) as its `#let` definitions: none but `book` and `title-of` may name `input`; in `book`'s body `input` appears only as `input.page/styles/colours/spacingMm/language/parts`, and `input.parts` only looped over or `.filter(`ed. Runs in CI (no Typst). Failed first on `cbb7091`'s template (every element function listed); mutation-checked on `606fee9`: passing `input` to the draw functions, `input.parts` to the contents, or `input` inside the theme dict each fail it. The contents now takes `(theme, part, chapters)`, `chapters` each chapter's id and extras headings only | yes |
| AC4 | Second branch taken: `typst eval` stays (owner-delegated 2026-12-30: recommended option, the coordinator's correction from the render-time review). Why: accepted ADR 0003 Decision 5 reads the overflow marks with `typst eval 'query(<overflow>)…'`; changing that needs a superseding ADR. Typst 0.15.1's only one-run alternative, `--format bundle`, sits behind `--features bundle` ("in-development features that may be changed or removed", `typst compile --help`), and marks embedded in the PDF would break AC1. **Its share after the fix**, 302 pages: r1 eval 13.91 s of the 23.96 s render (compile 9.97 s) = 58%; r2 5.93 s of 12.77 s (compile 6.78 s) = 46%. At the parent: 101.75 s and 72.26 s of 201.66 and 155.86 s (50%, 46%). Typst's two runs are 99.5-99.7% of the render after the fix (23.88 of 23.96 s, 12.71 of 12.77 s) | yes |
| AC5 | `git diff --quiet cbb7091 HEAD -- src/modules/render/index.ts src/modules/render/types.ts src/modules/render/render.ts src/modules/render/adapters/typst/index.ts` exits 0: the port, its types and the adapter's code are unchanged; only `book.typ` changed in `src/` | yes |

- `npx tsc --noEmit`: exit 0 (at `606fee9` and `452312a`).
- `test/render.test.ts`, real engine, `606fee9`: tests 58, pass 58, fail 0, skipped 0 (283 s; the load rose to 328 during its last test). Without the engine at `452312a`: 58, pass 31, skipped 27 (the real-engine ones), fail 0.
- Full suite on GitHub Actions: run 69 on `452312a`, **Success**: tests 1027, pass 915, fail 0, skipped 112 (the `tests/PENDING` suites and the real-engine tests), https://github.com/kindimelokids/ebook-app/actions/runs/52792706979 (read from the HTML page). The earlier run 63 on `606fee9` failed one test outside this card, `test/pg-shared.test.ts:354` `Medium 2: a start that fails removes the run folder and its data, and says why` (`said.error` did not match `/could not start/`), 1012 tests, 899 pass, https://github.com/kindimelokids/ebook-app/actions/runs/52790418582; it passed in run 69 with no change to it: a flaky test, not touched (not this card's module; `p6-f02-shared-test-postgres.m2-gathered`, in progress, owns it), reported to the coordinator.
- `pre-review.sh p4-render-speed-theme-dict <worktree>` at `452312a`:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p4-render-speed-theme-dict: all checks passed
```

Residual risks: the AC1 test pins four PDFs to this Mac's font files (skipped, saying so, with others) and to the template as
it draws today, so a card that changes what is drawn records new sha256 there (owner-delegated 2026-12-30: recommended
option, the coordinator asked for the baselines as tests). `typst eval` is now about half of a render; removing it is an ADR
0003 Decision 5 question, not this card's. Times are this Mac under load 11-18 (1-min); a 2-vCPU host is not measured.

## Review

- Round 1: pending

## Handoff log

- 2026-12-30 coordinator: filed from `p4-render-time-remeasured` on the owner's instruction ("yes, apply the fix"). Milestone A, High.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-30 implementer (s-Prashants-MacBook-Pro-f3ccb5d7): done to review at app `452312a`. Element functions take a five-key
  `theme`; the contents takes `(theme, part, chapters)`; `book` and `title-of` alone read the input. 16 of 16 books
  byte-identical; 302 pages 201.66 -> 23.96 s and 155.86 -> 12.77 s back to back (8-12%). `typst eval` kept (AC4, ADR 0003
  Decision 5; owner-delegated 2026-12-30: recommended option), now about half of a render. AC1's four sha256 are a test
  pinned to this Mac's fonts (owner-delegated 2026-12-30: recommended option). Next: review; after a PASS, merge with
  `merge-card.sh`. Not done here (other modules or documents): `known-issues-adr.md` §ADR 0003 time per book still says the
  faster render is a follow-up; the flaky `test/pg-shared.test.ts` Medium 2 (CI run 63): no new card, as `p6-f02-shared-test-postgres.m2-gathered` (in progress) owns that file; reported to the coordinator.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). app 452312a; CI run 69 Success; 16/16 PDFs byte-identical; 302 pages 8-12% of parent
