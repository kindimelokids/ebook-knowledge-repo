---
id: p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered
title: "Render test follow-ups: a failing test names its own line, and a killed run leaves no temporary folders"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/render.test.ts]
depends_on: [p6-f03-05-render-screen-pdf.m1-gathered, p6-f03-05b-match-the-approved-course-layout.m1-gathered]
milestone: side
repo: ebook-app
severity: Low
source: review of p6-f03-05-render-screen-pdf.m1-gathered round 1, 2026-12-30, findings 1 and 2
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T02:03:03+0530
branch: card/p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered — Render test follow-ups

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f03-05-render-screen-pdf.m1-gathered` round 1, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 medium), Lows 1
and 2, copied word for word below (`review-loop.md` §Follow-up cards). That round passed with no Critical or High. After this
card, a failing render test points at its own line, and a run killed from outside leaves no temporary folders.

## Why these dependencies

`p6-f03-05-render-screen-pdf.m1-gathered` made the bound and the stand-in cleanup these findings are about. Both it and
`p6-f03-05b-match-the-approved-course-layout.m1-gathered` hold `ebook-app/test/render.test.ts`, so this card follows both, and
the two never hold the file at once.

## Acceptance criteria

- [ ] AC1 — Low 1 of `p6-f03-05-render-screen-pdf.m1-gathered` round 1, verbatim:

  | 1 | Low | test/render.test.ts:56-60 (the `test` wrapper) | Every test is now registered from inside the wrapper, so node:test gives the wrapper's line as each failing test's location, not the test's own line. | Under mutant a2 the failure summary reads `test at test/render.test.ts:59:8` for "an engine that ignores SIGTERM is killed after a short grace". The test's name is correct, but anyone who follows the file:line ends up at the wrapper. |

- [ ] AC2 — Low 2 of `p6-f03-05-render-screen-pdf.m1-gathered` round 1, verbatim:

  | 2 | Low | test/render.test.ts:96-103 (the parent-gone check in the file's process) | When the test runner is killed from outside, the file's process kills its stand-ins and calls `process.exit(1)`. That skips `after()`, so the file's temporary folders are not removed. | I killed a run (mutant a8) from outside after 25 s. All stand-ins were gone within 2 s, but 59 `render-standin-*`, `render-fonts-*` and `render-*` folders stayed in TMPDIR. Each killed run leaves its own set. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f03-05-render-screen-pdf.m1-gathered.md` §Pre-flight, §Review | how the bound and the cleanup were checked, and the mutants |
| `ebook-app/test/render.test.ts` (the `test` wrapper, `killStandIns`, the parent-gone check, `after`) | the tests to change |

The real-engine tests need Typst 0.15.1 and the theme fonts (milestones §A, the owner's step): `RENDER_TYPST_PATH` and
`RENDER_FONT_DIR`. No agent downloads or installs them.

## Out of scope

- Any change to `render`'s code, or to `package.json`'s `npm test`.
- Keep AC3 of `p6-f03-05-render-screen-pdf.m1-gathered`: every test stays bounded, and no stand-in outlives its test or a killed run.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered at `51ecf7b` (base `a58ea91`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 1 file(s), 1 pass, 0 fail: `test/render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/render.test.ts:5` imports node's own `test`; the wrapper is gone, and the 31 stand-in tests pass `bounded` (`:56`) as options, the real-engine ones their own. A failing test's location is now its own line (checked on a probe: a wrapper gave the wrapper's line, node's own `test` gave the test's line). | yes |
  | AC2 | `test/render.test.ts:76-99` `removeMade` runs in `after`, in the parent-gone check and on SIGTERM/SIGINT. Run with the real engine and a private TMPDIR, killed with SIGKILL after 25 s: 79 folders became 1; SIGTERM: 79 became 1. The one left is the render module's own work folder (`render-*`, made by src, not by this file), mid-render. | yes |
  CI: https://github.com/kindimelokids/ebook-app/actions/runs/52836339219 Success at `51ecf7b` (tsc, npm test, build). Local: 66 tests, 64 pass, 0 fail, 2 skipped (real engine at Typst 0.15.1, AI keys emptied).

  ```
  pre-review p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-37/p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 1 test file(s) are this card's: test/render.test.ts
  PASS (t) test/render.test.ts
  REVIEW light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`. Author: `implementer`.
- Round 1: PASS, 2 Lows

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/render.test.ts:100-108 | The signal handlers end the process with `process.exit(1)`, not the conventional 128+signal code. | None found. SIGTERM and SIGINT both gave exit 1, which is non-zero, and the runner did not hang. |
| 2 | Low | the render module (not this card's file) | One `render-XXXXXX` folder is left after a kill. The author attributes it to the render module's own work folder. | After a kill, 1 folder is left. A normal run leaves 0. The card's out-of-scope list excludes changes to render's code, so I raised nothing against the card. |

Notes:
- Light tier; diff of test/render.test.ts from 2ff128b to 51ecf7b. Scratch worktree, AI key emptied, no real Typst engine; load about 16.
- AC1 met: all 66 `test(` calls are node's own `test`, each bounded; a forced failure names the test's own line (test/render.test.ts:229:1).
- Tests: 66 tests, 31 pass, 0 fail, 35 skipped (no engine configured). A normal run leaves 0 folders.
- AC2 met: SIGKILL of the runner 29 -> 1 folder, SIGTERM 27 -> 1, SIGINT 27 -> 1; no stand-ins alive; non-zero exit; no hang.
- The leftover folder is not made by `tempDir`, so `removeMade` does not cover it.
- CI run 52836339219 Success is the caller's report.
````
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: seeded from `p6-f03-05-render-screen-pdf.m1-gathered` round 1, Lows 1 and 2, by
  the coordinator's instruction (milestone side). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: pre-review at `51ecf7b`: OK, all checks passed; the card's tests 1 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
- coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52840480601
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS; 1 follow-up
