---
id: p5-replan-milestones-a-f.f1-render-in-worker.f1-hash-seam
title: Fix surviving finding — hash-seam
phase: 5
agent: planner
status: done
modules: [projects/ebook-generator/board/todo/p6-f03-05-render-screen-pdf.md, projects/ebook-generator/board/todo/p6-f03-17c-render-in-worker.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p5-replan-milestones-a-f.f1-render-in-worker
depth: 2
milestone: A
source: review of p5-replan-milestones-a-f.f1-render-in-worker round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-30T02:33:57+0530
branch: 
review_round: 1
review_lines: 1
---

# p5-replan-milestones-a-f.f1-render-in-worker.f1-hash-seam — fix surviving finding: hash-seam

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

Paste the reviewer's row and its concrete failure from `p5-replan-milestones-a-f.f1-render-in-worker`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f03-17c-render-in-worker.md:8 (`modules:`), :49-50 (AC1 "a spawned worker gets the same Typst adapter ... at a stub binary"), :60-61 (AC3 "passes `render`'s sha256 check only by the test seam `p6-f03-05`'s own tests use, never by a setting a running app reads"); board/todo/p6-f03-05-render-screen-pdf.md:44 (AC5 sha256 check), :87 (log line, "No criterion changed"); ebook-app `card/p6-f03-17a-worker-entry-and-dev:test/worker-entry.test.ts:34` (`spawn(process.execPath, [entry], { env: bare(env) })`) | A worker spawned from `src/worker/index.ts` gets input only through its environment, its arguments and files in its folder. Those are all settings a running app reads. `p6-f03-05`'s own tests are in-process (`test/render.test.ts`), so whatever test seam it builds, such as a hash argument or a module-level override, cannot reach a child process. The request that f03-05's seam "also work for a worker spawned by a test" is only a log line. No f03-05 criterion carries it, so f03-05's reviewer-code never grades it. And f03-05 holds only `src/modules/render`, which cannot change how a test spawns the worker. AC3's two conditions, a spawned stub passing the sha256 check and no setting able to change the hash, can only both hold through a test-only spawn entry, and that file is not in 17c's `modules:`. | f03-05 is built first (step 2). Its expected hash is an in-process argument, and it passes its own review. At step 3 the 17c implementer adds the stub, and every spawn in `worker-entry.test.ts` exits with "hash mismatch". They have three ways out. (a) A `TYPST_SHA256`-style env override. It breaks AC3's last sentence, and a running app would then accept a non-pinned binary, which undoes ADR 0003 Decision 8 / `known-issues-adr.md` §ADR 0003 finding 6. (b) A test-only spawn entry, a file outside `modules:`. (c) An edit to `src/modules/render`, f03-05's module. Each fails reviewer-code or breaks a declared boundary, so the card costs another split loop. |

Folded in by the coordinator (2026-12-30, owner-delegated: recommended option): round 2's

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | board/todo/p6-f03-17c-render-in-worker.md:55-58 (AC3 "the spawns ... (ready, second start, waits for Postgres, clean stop)"); ebook-app `card/p6-f03-17a-…:test/worker-entry.test.ts:117`, :214, :235, :245 | AC3 lists four spawns. The same file also has the spawn that expects an `IMAGE_PROVIDER`-unset refusal (:117) and three in-process `startWorker(...)` calls (:214, :235, :245). Each of those also meets the new Typst start-up check, and the Goal says that check runs "first". | Suppose the implementer gives the stub only to the four named spawns. Then :117 gets "Typst missing" where it expects the `IMAGE_PROVIDER` message, and the three in-process starts stop. The suite goes red, though 17c holds the file and can fix it there. |

## Reproduction

```sh
grep -n 'AC5' projects/ebook-generator/board/todo/p6-f03-05-render-screen-pdf.md
grep -n 'modules:\|AC3' projects/ebook-generator/board/todo/p6-f03-17c-render-in-worker.md
git -C ../ebook-app show card/p6-f03-17a-worker-entry-and-dev:test/worker-entry.test.ts | grep -n 'spawn\|startWorker('
```

Observed 2026-12-30: f03-05 has no criterion on how a test gives its check another hash; 17c relies on a log line and holds no test-only entry, so a spawned worker on the stub can pass the hash check only through a setting; AC3 names four of the file's worker starts.

## Acceptance criteria

- [x] AC1 — `p6-f03-05` AC5 ends with, word for word: "The start-up check is an export of `render` that takes the
  expected sha256 as an argument, defaulting to the one pinned for this platform; `test/render.test.ts` passes a
  stand-in's hash through that argument; no setting, file or command-line argument changes it." Its earlier log line
  on the spawned-worker seam is replaced by a log line recording this change.
- [x] AC2 — `p6-f03-17c` `modules:` includes `ebook-app/test/helpers/worker-stub-entry.ts`.
- [x] AC3 — `p6-f03-17c` AC3's last sentence is, word for word: "The stub passes the hash check only through a
  `startWorker` option, passed as `fetch` is today, that `src/worker/index.ts` hands to `render`'s check argument. The
  spawns run `test/helpers/worker-stub-entry.ts`, which starts the worker through `src/worker/index.ts`'s own exported
  start with the stub's hash as that option. AC2's no-Typst spawn runs `src/worker/index.ts` itself. No setting, file
  or argument the real entry reads can change the expected hash, and every other worker start in that file (spawned or
  in-process) is given the stub." (This folds in Medium 2.) A log line on 17c records it.
- [x] AC4 — The collision script shows 0 unordered pairs on A's cards and no cycle.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p6-f03-05-render-screen-pdf.md`, `p6-f03-17c-render-in-worker.md` | the defect |
| `projects/ebook-generator/board/done/p5-replan-milestones-a-f.f1-render-in-worker.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-30, 0 items fixed. Both sentences pasted word for word; collision script: 0 unordered pairs on A's cards, no cycle; the edits are only in the two cards in `modules:`.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high`. Author: `planner`, Opus 5.5 at `high`.
- Round 1: PASS, 2026-12-30 (fresh `reviewer-plan`, Opus 5.5 high)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/todo/p6-f03-17c-render-in-worker.md:60-64 (AC3 "The spawns run `test/helpers/worker-stub-entry.ts`, which starts the worker through `src/worker/index.ts`'s own exported start"); ebook-app `card/p6-f03-17a-worker-entry-and-dev:src/worker/index.ts:75-99` (`main()`: `loadEnvFiles`, the "The worker did not start: …" line with exit 1, SIGTERM/SIGINT → `stop()`, "worker ready"; it is not exported and calls `startWorker(process.env)` with no options) | If the stub entry calls the exported `startWorker` (the obvious reading), it has to re-create `main`'s ready line, error line, exit code and signal handling. After that, the ready, second-start, waits-for-Postgres, clean-stop and `IMAGE_PROVIDER`-refusal spawns test that copy, not the real entry. Only AC2's no-Typst spawn still runs the real `main`, and only on its error path. The wording also allows a version that keeps the real `main` in the test, such as exporting `main` with a `startWorker` options parameter that the real entry never fills. So the card can be built and graded as written, and the gap is in test fidelity only. | Later, `p6-f03-17` (same file and module) changes `main`'s signal handling, for example by awaiting `generation` before `stop`. A clean stop of the real `npm run dev` worker then hangs or exits with code 1. Every spawn test stays green because the tests run `worker-stub-entry.ts`'s own handler. |

Notes: The diff 997f89d6 matches the AC1 and AC3 wording word for word; Medium 2 is folded in. Both cards are buildable and testable within their modules. The hash can change only through an in-code argument. `worker-stub-entry.ts` is in no other card. The src/worker order is 17a, then 17c, then f03-17. No cycle. Exclusivity was checked by hand, with no full pair sweep.
````

Closure: Passed. Medium 1 folded into `p6-f03-17c` AC3 (coordinator decision, owner-delegated: recorded exception to rule 6).

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: created by split.sh from p5-replan-milestones-a-f.f1-render-in-worker round 2 (depth 2).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner): done AC1-AC4: `p6-f03-05` AC5 appended and its seam log line
  replaced; `p6-f03-17c` `modules:` += `test/helpers/worker-stub-entry.ts`, AC3's last sentence replaced (Medium 2
  folded). Next: `reviewer-plan`, Opus 5.5 at `high`, fresh.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). reviewer's wording applied; reviewer-plan Opus 5.5 high, fresh
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner): round 1 PASS; Medium 1 folded into `p6-f03-17c` AC3 by the coordinator's decision (recorded exception to rule 6). The re-plan chain is complete.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to done/. Passed: round 1 VERDICT: PASS
