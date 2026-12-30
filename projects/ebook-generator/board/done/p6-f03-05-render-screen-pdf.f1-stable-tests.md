---
id: p6-f03-05-render-screen-pdf.f1-stable-tests
title: "Render's tests are deterministic: no timing race in the work-folder and whole-render tests; relative settings resolved once"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/render, ebook-app/test/render.test.ts]
depends_on: []
milestone: A
repo: ebook-app
severity: High
parent: p6-f03-05-render-screen-pdf
depth: 1
source: review of p6-f03-05-render-screen-pdf round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-30T04:28:32+0530
branch: card/p6-f03-05-render-screen-pdf.f1-stable-tests
review_round: 1
review_lines: 1
---

# p6-f03-05-render-screen-pdf.f1-stable-tests — Stable render tests

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

From `p6-f03-05-render-screen-pdf`'s round 2 verdict (2026-12-30, fresh `reviewer-code`, Opus 5.5 high), unedited. Highs 1
and 2 survived round 2 and are this card's (one fix card for both: the same test file, serial anyway; coordinator decision
2026-12-30). Mediums 3, 6 and 7 are folded in by the coordinator's decision of 2026-12-30 (owner-delegated), a recorded
exception to rule 6: Medium 6 breaks the owner's one-time setup, and 3 and 7 are in the same file and the same loop. Mediums 4
and 5 are `p6-f03-05b-match-the-approved-course-layout`'s.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/render.test.ts:386-397 (with :91-94) | The test "the work folder is removed after every render" is racy. In its stopped case it sends SIGTERM to the stand-in at 300 ms. When that lands after the stand-in has made `calls/NNN` but before it writes `call.json` (while it copies the folder), `calls()` throws. On unchanged code, 5 of 12 isolated runs of this one test failed with `ENOENT …/render-standin-*/calls/000/call.json`. It also failed once during an unrelated mutant run. | Merged, `npm test` on master fails in about 2 runs out of 5, whatever the change, for every later card's pre-flight and review gate. |
| 2 | High | test/render.test.ts:372-377 | The test "the time limit is for the whole render" needs compile alone to finish within 1,300 ms: the stand-in's Node start-up plus a 500 ms wait, against a 1,300 ms limit. When the machine is loaded, compile alone passes the limit and the calls are `['compile']` or `[]`, not `['compile','eval']`. It failed in 2 of about 13 sequential runs where the mutation could not affect it (the m08b and m30 runs), and in 4 of 6 when 6 copies ran at once. | The factory runs parallel sessions on one machine, so the full suite goes red intermittently on master. That is the same gate damage as #1. |
| 3 | Medium | test/render.test.ts:379-384 | The test named "… and its late exit 0 is no success" never sees a late exit 0. Its stand-in is SIGKILLed (code null). Mutant m34 (`if (stopped && code !== 0)`) survives 32/32. The code is right: a stand-in that exits 0 on SIGTERM makes the render fail with "time limit", and nothing is recorded. Graded Medium rather than the default Critical because no failure exists on the real binary (Typst dies on SIGTERM), as round 1 graded M7. | A regression that lets a stopped engine's exit 0 count as success, so a book.pdf the engine may not have finished is returned. The suite stays green. |
| 6 | Medium | src/modules/render/adapters/typst/index.ts:61, :153 (with :43 and render.ts:18) | A relative `RENDER_TYPST_PATH` or `RENDER_FONT_DIR` passes the start-up check, which resolves it against the worker's folder. The child then runs in the work folder, where the same path means something else. Verified for the binary: `checkEngine` passed, then every render failed with `Typst compile could not start: spawn ../late/engine ENOENT`. The font folder goes the same way by reading: `--font-path` resolves in the work folder, no fonts are found, and the render fails on "unknown font family". | The owner's one-time setup (milestones §A) with `RENDER_TYPST_PATH=vendor/typst/typst` in `.env.local` starts cleanly, and then every book fails to render. |
| 7 | Medium | test/render.test.ts:549-578 | The M4 table rules are tested only through the sample, whose tables all fit on a page. Mutants m31 (`repeat: false`) and m32 (`breakable: true` always) each survive alone; they are killed only together. m40 (headings no longer sticky) also survives. The 80-row check in the pre-flight was done by hand and is not in the suite. | A regression in `fits` alone, or in the repeated header alone, gives headerless table rows or split tables on a long worksheet table, and nothing fails. |

The code is right for Highs 1 and 2 (round 2 notes); the defect is in the tests. Line numbers are those of the parent's app
commit `8beb441`.

## Reproduction

In the parent's worktree, on `8beb441` (the chain's tip), with no Typst:

```sh
for i in $(seq 1 12); do node --import ./test/helpers/tsx-register.ts --test --test-name-pattern="work folder is removed" test/render.test.ts; done
for i in 1 2 3 4 5 6; do node --import ./test/helpers/tsx-register.ts --test --test-name-pattern="whole render" test/render.test.ts & done; wait
```

Observed 2026-12-30 (s-Prashants-MacBook-Pro-29c28627): High 1, 7 of 12 isolated runs failed, each with `ENOENT: no such file
or directory, open …/render-standin-*/calls/000/call.json`; High 2, 4 of 6 failed when 6 copies ran at once. Medium 6, as the
reviewer verified: `checkEngine` passes with a relative `RENDER_TYPST_PATH`, then every render fails with `Typst compile could not
start: spawn ../late/engine ENOENT`.

## Acceptance criteria

Coordinator decisions (owner-delegated, 2026-12-30), written in as criteria:

- [x] AC1 — Highs 1 and 2: both tests are deterministic, with no timing race. The stand-in signals that it is ready (through a
  file or a pipe) before any signal is sent to it, and the time-limit tests use a stand-in that waits on a signal, not on wall
  time. Each of the two tests passes 30 of 30 isolated runs, and 6 of 6 with 6 copies running at once; the counts are recorded
  in Pre-flight.
- [x] AC2 — The class: every other test in `test/render.test.ts` that depends on the stand-in's timing (the time-limit tests,
  the SIGTERM test) is made deterministic the same way, and Pre-flight names each one found.
- [x] AC3 — Medium 6: `RENDER_TYPST_PATH` and `RENDER_FONT_DIR` are resolved to absolute paths once, in `settingsFromEnv`,
  before the start-up check, and the child gets the absolute paths. A test fails without it: with relative settings, the check
  passes and a render still runs the engine with the font folder the check looked at.
- [x] AC4 — Medium 3: one test where the stopped engine exits 0 after its SIGTERM, and the render fails on the time limit
  with nothing recorded; it kills mutant m34 (`if (stopped && code !== 0)`).
- [x] AC5 — Medium 7: the table rules have tests that kill mutants m31 (`repeat: false`), m32 (`breakable: true` always) and m40
  (headings no longer sticky), each alone: a table longer than a page repeats its header on every page it runs onto, a table that
  fits on a page is not split, and an extras heading is never the last thing on its page. They may be real-engine tests.
- [x] AC6 — A regression check fails without each fix, and the full `npm test` passes.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md`; `factory/standards/split-code-cards.md` §Starting a chain card, §The base check | role; the chain |
| `ebook-app/test/render.test.ts` | the tests (stand-in at :46-100 on `8beb441`) |
| `ebook-app/src/modules/render/adapters/typst/settings.ts`, `index.ts`, `book.typ`; `ebook-app/src/modules/render/render.ts` | Medium 6's paths; the table and heading rules |
| `projects/ebook-generator/board/done/p6-f03-05-render-screen-pdf.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Mediums 4 and 5 (`fits` against the room left; a kept-together group taller than a page): `p6-f03-05b-match-the-approved-course-layout`.

The real-engine tests need Typst 0.15.1 and the theme fonts (milestones §A, the owner's step): `RENDER_TYPST_PATH` and
`RENDER_FONT_DIR`. No agent downloads or installs them.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card, chain card) on 2026-12-30, 2 items fixed (a stand-in left hanging by a test killed mid-run: the hand-passed limit makes every hang end; the first draft of the sweep test counted footers as followers, so 9 pt runs are skipped).
- App branch `card/p6-f03-05-render-screen-pdf.f1-stable-tests`, head `508d973`, from the tip `origin/card/p6-f03-05-render-screen-pdf` (`8beb441`); tests first (`81bf659`, failing on `8beb441`: 7 timing/settings tests failed or hung), then the fix. `chain.sh --check-base` exit 0 (`ok: HEAD holds every closed card of chain 'p6-f03-05-render-screen-pdf'`).
- **How the tests are now deterministic (AC1, AC2):** the stand-in builds its call record aside and renames it into place, then writes `ready-<command>`; a command it is told to `hang` waits for a signal, never on wall time. The render's one time limit is an injectable `AbortSignal` (`createRender({timeLimit})`, default `AbortSignal.timeout(timeoutMs)`), so a test passes the limit itself, only after the stand-in is ready. Every timing-dependent test found was converted: the work-folder test (stopped case), the whole-render test, the SIGTERM-ignoring test, the late-exit-0 test; the default-limit test keeps the real clock but its outcome does not depend on when the limit passes (a hanging engine is stopped either way), with no elapsed-time assertion left anywhere.
- **Run counts (AC1):** "the work folder is removed after every render": 30 of 30 isolated; 6 of 6 with 6 copies at once, and 12 of 12 in two more batches of 6. "the time limit is for the whole render": 30 of 30 isolated; 6 of 6 at once, and 12 of 12 in two more batches. The whole `test/render.test.ts` (stand-in tests) as 6 copies at once: 6 of 6, 30 of 30 tests each.
- **Mutants, each alone, each killed:** m34 (`if (stopped && code !== 0)`), m31 (`table.header(repeat: false, …)`), m32 (`breakable: true`), m40 (extras heading `sticky: false`; fails on "the heading \"How much did you learn?\" on page 40 is followed on its page").
- AC3 (Medium 6): `settingsFromEnv` resolves both settings with `path.resolve`; the test runs relative settings through the check and a render, which gets the absolute `--font-path`.
- `npm test` 610 tests: 602 pass, 0 fail, 8 skipped (the real-engine tests, with no Typst); then `tsc --noEmit` exit 0; then `npm run build` exit 0. With the scratchpad Typst 0.15.1 and the font copies: `test/render.test.ts` 38 of 38.
- pre-review.sh output:
```
pre-review p6-f03-05-render-screen-pdf.f1-stable-tests: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-07/p6-f03-05-render-screen-pdf.f1-stable-tests
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f03-05-render-screen-pdf.f1-stable-tests: all checks passed
```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Opus 5.5 at `high`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/render.test.ts:407-418 (with src/modules/render/adapters/typst/index.ts:160) | The test "the time limit is for the whole render, not for each engine run" no longer catches the regression it is named for. My mutant a5 gives eval its own new limit instead of the render's one: `run(engine, [...eval], dir, { signal: AbortSignal.timeout(limit.ms), ms: limit.ms })`. The test still passes in normal time, because eval's own timer fires at the same 1,234 ms the test chose, with the same message, calls `['compile','eval']` and `asked [1234]`. In the whole file, the only effect is that the "exits 0 after SIGTERM" test waits about 300 s and then passes. The parent's old sleep-based test (compile and eval each about 850 ms against a 1,300 ms limit) caught this mutant. I graded it Medium to match round 1, which graded the defect itself (round 1 M7) Medium. | A later refactor gives each engine run its own limit. One render can then run compile plus eval for up to about 600 s, against ADR 0002's "no step over 300 s", and `npm test` stays green. |
| 2 | Medium | test/render.test.ts:88-92 (the stand-in's `hang`: `setInterval(() => {}, 1 << 30)`), :374-379 (`handLimit`) | A regression in the stop path now makes the suite hang instead of fail. A hung stand-in only ends if the code under test stops it, and neither the test file nor `npm test` (whose `spawnSync` has no timeout) limits how long a test may take. I ran four mutants under a 60-150 s alarm. Three hung until the alarm killed them, with no failing test named: a2 (no SIGKILL after the grace), a3 (the default `timeLimit` never aborts) and a8 (the abort listener is never added). The fourth, a6 (`timeLimit(300_000)` whatever `timeoutMs` is), holds the run for 300 s. The test commit 81bf659, run against the parent's code, also hung rather than going red. On 8beb441 the same regressions failed within seconds, because the stand-in slept 5-20 s. The pre-flight says "the hand-passed limit makes every hang end", which is true only when the code is correct. A killed run also leaves its stand-in running; the SIGTERM-ignoring one survives SIGTERM. | A later card that breaks the time-limit or kill path gets a `npm test` that never finishes. Its pre-flight and review gate stall with no failing test named, and orphaned stand-ins are left on the shared machine. |

Notes: Fix diff 8beb441..508d973, tests first; only declared modules touched; no new dependency. `timeLimit` is reachable only through createRender, never through a setting; the default is AbortSignal.timeout(300_000). Stability: each of the two tests passed 30/30 alone and 18/18 in parallel batches; the whole file passed with 6+6 and with 12 copies at once. m34, m31, m32 and m40 are each killed alone; a1, a4, a4b and a7 are killed; a5 survives (#1); a2, a3, a6 and a8 hang (#2). M6 is verified with real Typst using relative paths. chain.sh --check-base and --may-merge both exit 0. Trial merge onto 09f1005: 640 tests, 631 pass, 0 fail, 9 skip; tsc 0; build 0; real Typst 38/38.
````

- Round 2: not needed (round 1 PASS)

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: created by split.sh from p6-f03-05-render-screen-pdf round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: filled in by the coordinator's decisions of 2026-12-30 (owner-delegated):
  Highs 1-2 in one card; Mediums 3, 6, 7 folded in (rule 6 exception, recorded); 4 and 5 to `p6-f03-05b`. Reproduced on `8beb441`.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627 (implementer): built at app `508d973`; released to review. Interface change: `createRender` takes `timeLimit?` (noted on `.m1-gathered` AC1). When this card passes it is the chain's last: its reviewer runs `chain.sh --may-merge`, and the closer merges the chain (split-code-cards.md §Closing a chain card, rule 3).
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). built; 30/30 isolated and 6/6 parallel for both tests; mutants m31 m32 m34 m40 killed
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: round 1 PASS; its Mediums 2 and 1 verbatim to `p6-f03-05-render-screen-pdf.m1-gathered` AC3, AC4. `chain.sh --may-merge` exit 0 (re-run by the closer); the chain merged by `merge-card.sh` (install `npm ci --offline`; suite 631 pass, 0 fail): `card/p6-f03-05-render-screen-pdf.f1-stable-tests`, holding the root, as `2088475` on the app's master. Chain branches deleted on origin; HANDOFF chain line removed.
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Merged by `merge-card.sh` as `2088475` on the app's master, with the chain root `p6-f03-05-render-screen-pdf` (split-code-cards.md §Closing a chain card, rule 3).
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to done/. Passed: round 1 VERDICT: PASS
