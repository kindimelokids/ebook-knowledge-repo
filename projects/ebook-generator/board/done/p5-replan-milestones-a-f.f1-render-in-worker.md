---
id: p5-replan-milestones-a-f.f1-render-in-worker
title: Fix surviving finding — render-in-worker
phase: 5
agent: planner
status: done
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/board/HANDOFF.md, projects/ebook-generator/board/todo/p6-f03-17c-render-in-worker.md, projects/ebook-generator/board/in-progress/p6-f03-17a-worker-entry-and-dev.md, projects/ebook-generator/board/todo/p6-f03-17-one-attempt-in-the-worker.md, projects/ebook-generator/board/todo/p6-f03-05-render-screen-pdf.md, projects/ebook-generator/board/todo/p6-f03-worker-adapters.md, projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md, projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p5-replan-milestones-a-f
depth: 1
milestone: A
source: review of p5-replan-milestones-a-f round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-30T02:20:07+0530
branch: 
review_round: 2
review_lines: 1
---

# p5-replan-milestones-a-f.f1-render-in-worker — fix surviving finding: render-in-worker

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

Paste the reviewer's row and its concrete failure from `p5-replan-milestones-a-f`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f03-17a-worker-entry-and-dev.md:9 (`depends_on: []`), :40, :49 (AC2 "`render` with Typst"); p6-f03-17-one-attempt-in-the-worker.md:97 (Out of scope: "The worker entry, its adapters … → `p6-f03-17a`"); p6-f03-05-render-screen-pdf.md AC5 ("Given start-up … stops it") | 17a must wire `render` into the worker, but `render` is created by `p6-f03-05`, and 17a has no dependency on it. ebook-app master `40a7efe` has no `src/modules/render`. f03-17 gives every adapter to 17a. f03-05 holds only `render` and `render.test.ts`. So no A card both can build the Typst render into the worker and is told to, and none calls f03-05 AC5's check at start-up. | An implementer claims 17a now, as HANDOFF says they may. AC2's render part can be neither built nor tested. If 17a closes without it, f03-17's worker test still passes on fakes, and no A card adds the real Typst render. The owner's `npm run dev` worker then has no real render, so every book fails at "files" or the worker crashes. A missing Typst or font is never named at start-up, so round 1's M8 fix is never reached. `p6-f03-worker-adapters` (C) believes f03-17 did this wiring (row 3). |

Folded in by the coordinator (2026-12-30, owner-delegated): round 2's

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | board/todo/p6-f03-worker-adapters.md:69; p6-f02-11-pay-accepts-order.md:112; p6-f03-12-attempts-to-the-callers-policy.md:96 | These log lines, written before the split, still say `p6-f03-17` creates the worker entry and the `render` and `blob-store` adapters ("its AC4"). Since round 1 that is 17a (AC2); f03-17's AC4 is now the crash rule. | The C implementers of the adapters card, f02-11 and f03-12 check f03-17 for wiring it does not have. |

## Reproduction

```sh
grep -n 'depends_on\|render' projects/ebook-generator/board/in-progress/p6-f03-17a-worker-entry-and-dev.md
git -C ../ebook-app ls-tree --name-only origin/master src/modules/ | grep -c render   # 0: render does not exist yet
grep -n 'p6-f03-17' projects/ebook-generator/board/todo/{p6-f03-worker-adapters,p6-f02-11-pay-accepts-order,p6-f03-12-attempts-to-the-callers-policy}.md
```

Observed 2026-12-30: 17a (no dependencies) is told to wire `render`, which `p6-f03-05` creates later; no A card calls f03-05 AC5's start-up check in the worker; the three C log lines credit `p6-f03-17` with the worker entry and adapters.

## Acceptance criteria

- [ ] AC1 (→ `p5-replan-milestones-a-f.f1-render-in-worker.f1-hash-seam`) — Given the coordinator's decision (2026-12-30, owner-delegated), then `board/todo/p6-f03-17c-render-in-worker.md`
  exists, milestone A, every field filled: it wires the real Typst `render` into `src/worker/index.ts` (the named slot
  17a leaves) and calls `p6-f03-05` AC5's start-up check, so a missing Typst or font is named at worker start-up;
  `depends_on` `p6-f03-05` and `p6-f03-17a`; `p6-f03-17` depends on it.
- [x] AC2 — Given `p6-f03-17a` (in progress), then its AC2 says `render` is a named slot it leaves unwired, for
  `p6-f03-17c`, with a log line; nothing else in it changes.
- [x] AC3 — Given the three C log lines (Medium 3), then each names `p6-f03-17a` (the worker entry, `blob-store`) and
  `p6-f03-17c` (`render`) instead of `p6-f03-17`, and `p6-f03-17`'s present AC4 is no longer cited for wiring.
- [x] AC4 — Given `plans/milestones.md`, then A's tables include `p6-f03-17c`, the counts and chains are re-measured, and
  the `f03-04` statement says it was built whole, English and Hindi, with no `f03-04a` (round 2, Medium 4); HANDOFF
  §Next action names 17c; HANDOFF and milestones stay at most 300 lines; `plans/INDEX.md` counts exact.
- [x] AC5 — Given the collision script on the board after AC1-AC4, then 0 pairs touch an A card and no cycle exists.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/in-progress/p6-f03-17a-worker-entry-and-dev.md`, `board/todo/p6-f03-05-render-screen-pdf.md`, `board/todo/p6-f03-17-one-attempt-in-the-worker.md` | the defect |
| `projects/ebook-generator/plans/milestones.md` §A, §In-flight cards, §Decisions and accounting | AC4 |
| `projects/ebook-generator/architecture/module-map.md` §Files no module owns | 17c's test files |
| `projects/ebook-generator/board/done/p5-replan-milestones-a-f.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- English-only enforcement in A → `p5-replan-milestones-a-f.f2-english-only-in-a`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-30, 1 item fixed: 17c's AC3 cited ADR 0010 for a skip rule it does not state; reworded. Collision script: 0 pairs on A's cards; no cycle; every open card has a milestone; chains A 5, B 46, C 37, D 51, E 52; `known-issues-rule.sh` passes; milestones 282 lines, HANDOFF 300.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high`. Author: `planner`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-30 (fresh `reviewer-plan`, Opus 5.5 high; graded neither round of the parent)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f03-17c-render-in-worker.md:9 (`depends_on`), :45-47 (AC1 "`generation` receives that `render`"); plans/milestones.md §A step table (step 3: "`f03-10`, `f08-12`, `f03-17c`" claimable together) | 17c's AC1 needs `generation` to take the worker's `render`. 17c does not depend on `p6-f03-10`, which creates `generation`, and `generation` is wired into the worker by `p6-f03-17` AC4, which comes after 17c. ebook-app `origin/master` has no `src/modules/generation`. This is the same kind of defect as the parent's H1: a card told to wire something that does not exist yet at its step. | At step 3, 17c is claimed while `f03-10` is still in progress. `generation` does not exist, and the worker has no `generation` to hand `render` to. Half of AC1 can be neither built nor tested. The implementer has two choices. They can close it untested, and reviewer-code fails AC1. Or they can stub `generation` or do f03-17's wiring, which is outside 17c's `modules:` or scope. |
| 2 | High | board/todo/p6-f03-17c-render-in-worker.md:8 (`modules:`), :45-50 (AC1 "in any mode builds `render` with the Typst adapter", AC2 "stops before taking a job"); ebook-app `card/p6-f03-17a-worker-entry-and-dev:test/worker-entry.test.ts:27-34, :89, :100, :117, :135` | 17a's `worker-entry.test.ts` spawns `src/worker/index.ts` under Node with a bare environment: PATH, HOME, TMPDIR, `APP_MODE`, `DATABASE_URL` or `LOCAL_PG_*`, and no Typst path or font folder. After 17c, a worker that cannot find Typst stops at start-up. `which typst` finds nothing on this Mac. 17c's `modules:` does not include `test/worker-entry.test.ts`, which 17a and then `f03-17` hold. AC1's "no fake render is reachable outside the test runner" does not say whether a spawned child counts as inside the test runner. | When 17c merges, the four spawns in `worker-entry.test.ts` (ready, second start ready, waits for Postgres, clean stop) see the worker exit with "Typst missing", and `npm test` goes red on any host without the owner's setup. 17c cannot reach green without editing a file it has not declared. Otherwise every later card on `src/worker` inherits the red suite, and A's demo step 4 ("`npm test` is green") fails. |
| 3 | Medium | board/todo/p6-f03-17c-render-in-worker.md:51-52 (AC3) | "The started worker renders a small Course book" does not say how a test reaches the worker's `render`. Until `f03-17` the worker has no job handler that renders. No failure scenario identified beyond this ambiguity. | The implementer may expose `render` from `startWorker` (as 17a exposes its AI), or may wait for a handler. Reviewer and implementer could read it differently. |
| 4 | Low | commit 020f67a0, board/todo/p5-replan-milestones-a-f.f2-english-only-in-a.md (frontmatter `milestone: A`) | The f1 commit edited the `.f2` card, which is not in f1's `modules:` (`known-issues-plans.md` §3 f2: every edited file must be in `modules:`). | Harmless this time, because `.f2` was unclaimed and only its frontmatter changed. A second session claiming `.f2` at that moment would have collided. |

Notes: Checks 2-5 hold (17a leaves render as a named slot; f03-17 depends on 17c; 17c AC2 names a missing Typst or font; the three C log lines are fixed). No 17c collision and no cycle; 17c is ordered after 17a and before f03-17 on src/worker; its modules are disjoint from f03-05's. Size: three criteria, a day or less. milestones.md 282 = plans/INDEX 282; HANDOFF 300; known-issues-rule.sh passes.
````

Round 1 fixes (the coordinator's decisions of 2026-12-30, owner-delegated: recommended option):

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 `generation` not there at 17c's step | yes: no `src/modules/generation` on master; `f03-10` not upstream | 17c exposes `render` on the started worker (AC1); `f03-17` AC4 hands it to `generation` (log line) | read back; collision script |
| 2 spawned worker tests go red | yes: no `typst` on this Mac; 17a's spawns pass no Typst settings | 17c AC3: `test/helpers/stub-typst.mjs` through the owner's own settings; `modules:` += `test/worker-entry.test.ts`, the stub; AC2 adds a no-Typst spawn test; `f03-05` log line on its stand-in seam | collision script: 17c after 17a, before `f03-17` |
| 3 how AC3 reaches `render` | yes | AC3 renders through the exposed `render` | read back |
| 4 edit outside `modules:` | yes | recorded in `known-issues-plans.md` §13 | `known-issues-rule.sh` |

Also recorded: `.f2` round 1 Medium 1 and Low 2 in `known-issues-plans.md` §12 (this card holds the file).

- Round 2: FAIL, 2026-12-30 (fresh `reviewer-plan`, Opus 5.5 high)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f03-17c-render-in-worker.md:8 (`modules:`), :49-50 (AC1 "a spawned worker gets the same Typst adapter ... at a stub binary"), :60-61 (AC3 "passes `render`'s sha256 check only by the test seam `p6-f03-05`'s own tests use, never by a setting a running app reads"); board/todo/p6-f03-05-render-screen-pdf.md:44 (AC5 sha256 check), :87 (log line, "No criterion changed"); ebook-app `card/p6-f03-17a-worker-entry-and-dev:test/worker-entry.test.ts:34` (`spawn(process.execPath, [entry], { env: bare(env) })`) | A worker spawned from `src/worker/index.ts` gets input only through its environment, its arguments and files in its folder. Those are all settings a running app reads. `p6-f03-05`'s own tests are in-process (`test/render.test.ts`), so whatever test seam it builds, such as a hash argument or a module-level override, cannot reach a child process. The request that f03-05's seam "also work for a worker spawned by a test" is only a log line. No f03-05 criterion carries it, so f03-05's reviewer-code never grades it. And f03-05 holds only `src/modules/render`, which cannot change how a test spawns the worker. AC3's two conditions, a spawned stub passing the sha256 check and no setting able to change the hash, can only both hold through a test-only spawn entry, and that file is not in 17c's `modules:`. | f03-05 is built first (step 2). Its expected hash is an in-process argument, and it passes its own review. At step 3 the 17c implementer adds the stub, and every spawn in `worker-entry.test.ts` exits with "hash mismatch". They have three ways out. (a) A `TYPST_SHA256`-style env override. It breaks AC3's last sentence, and a running app would then accept a non-pinned binary, which undoes ADR 0003 Decision 8 / `known-issues-adr.md` §ADR 0003 finding 6. (b) A test-only spawn entry, a file outside `modules:`. (c) An edit to `src/modules/render`, f03-05's module. Each fails reviewer-code or breaks a declared boundary, so the card costs another split loop. |
| 2 | Medium | board/todo/p6-f03-17c-render-in-worker.md:55-58 (AC3 "the spawns ... (ready, second start, waits for Postgres, clean stop)"); ebook-app `card/p6-f03-17a-…:test/worker-entry.test.ts:117`, :214, :235, :245 | AC3 lists four spawns. The same file also has the spawn that expects an `IMAGE_PROVIDER`-unset refusal (:117) and three in-process `startWorker(...)` calls (:214, :235, :245). Each of those also meets the new Typst start-up check, and the Goal says that check runs "first". | Suppose the implementer gives the stub only to the four named spawns. Then :117 gets "Typst missing" where it expects the `IMAGE_PROVIDER` message, and the three in-process starts stop. The suite goes red, though 17c holds the file and can fix it there. |

Notes: H1 is verified: 17c builds and exposes render (startWorker returns {ai, jobs, stop}), and f03-17 AC4 hands it to generation. 17c depends only on f03-05 and 17a. H2 otherwise holds. 0 unordered pairs on ebook-app modules involving an A card. No cycle. Line counts hold (milestones 282, HANDOFF 300, known-issues-plans 187); known-issues-rule.sh passes. Not checked: f03-05 AC5 checks the binary against the release archive's hash, not the binary's own (f03-05's wording, outside this diff).
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: created by split.sh from p5-replan-milestones-a-f round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner): done AC1-AC5. Seeded `p6-f03-17c-render-in-worker` (A;
  after `p6-f03-05`, `p6-f03-17a`; `p6-f03-17` now depends on it); 17a's AC2 leaves `render` as a named slot (log
  line); the three C log lines name 17a and 17c; f03-05 log line; milestones §A, §In-flight, §Decisions and HANDOFF
  §Next action updated, `f03-04` stated as built whole (no `f03-04a`). A's chain stays 5. Next: `reviewer-plan`, Opus
  5.5 at `high`, fresh (graded neither round of the parent).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). f03-17c seeded; A chain 5; reviewer-plan Opus 5.5 high, fresh
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to in-progress/. round 1 FAIL: fixing H1, H2, M3; L4 recorded
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner): round 1 fixes done (table under §Review); 17c's chain place
  unchanged (after `f03-05`, `f03-17a`; before `f03-17`); A's chain 5. Next: `reviewer-plan` round 2, Opus 5.5 at `high`.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 2). round 1 fixes done; reviewer-plan Opus 5.5 high, round 2

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| hash-seam | `p5-replan-milestones-a-f.f1-render-in-worker.f1-hash-seam` |

See standards/review-loop.md#the-split.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to done/. round 2 split into 1 fix card(s)
