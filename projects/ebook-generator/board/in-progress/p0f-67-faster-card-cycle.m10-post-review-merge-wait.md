---
id: p0f-67-faster-card-cycle.m10-post-review-merge-wait
title: "Cut the post-review merge wait: master merged into the branch and CI re-run on every light card"
phase: 0
agent: implementer
reviewer: reviewer-plan
status: in-progress
modules: []
depends_on: [p0f-67-faster-card-cycle.m3-measure-the-cycle]
milestone: side
repo: knowledge-repo
severity: Medium
source: measurement in p0f-67-faster-card-cycle.m3-measure-the-cycle §Measured, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-6ecbcbef
claimed_at: 2026-12-31T02:14:48+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-67-faster-card-cycle.m10-post-review-merge-wait — Cut the post-review merge wait

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Finding](#finding) — the rule that forces the second CI wait, and the four merge-ups checked
4. [Design](#design) — four options, what each keeps or drops, the one chosen
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## Goal

Three light-tier `p6-` code cards measured after p0f-67 took 43.5 min on average, against the 20-minute target. The slowest
step is release → merge, including the merge-up and the re-run CI: after release, `origin/master` was merged into the branch
on all three and a full CI run was waited on again (7.6, 13.7 in two rounds, 6.4 min). Only card A separates verdict → merge
(8.6 min). Review plus merge is 15.2 / 45.3 / 12.6 min, 56% of the total.
Find what forces the second CI wait, and cut it where the safety check stays.

## Acceptance criteria

Re-scoped 2026-12-31 by the coordinator (owner-delegated 2026-12-31: recommended option). `merge-card.sh`, its tests
and `definition-of-done.md` are held by open cards: m7 is in progress, and m4, m9, f2, p0f-64.m2, p0f-68 and p0f-55.m3
are open. So this card designs the change and files it, and edits no script. AC2's change and AC3's re-measure are
ACs of the new card.

- [x] AC1 — The card names, from `factory/scripts/merge-card.sh` and `factory/standards/definition-of-done.md`, which
  rule or check forces the merge-up and the second CI run. For each of the three measured cards it says whether the
  master change it merged in touched anything the card's tests cover, with commands and results. See [§Finding](#finding).
- [x] AC2 — A change that shortens the wait for a light-tier card without dropping a check is designed. The options are
  weighed, the checks each keeps or moves are named, and one is recommended. It is filed as one todo card with its real
  modules, `depends_on` on the open cards holding them, and a test-first AC:
  `p0f-67-faster-card-cycle.m11-disjoint-merge-no-ci-rerun`. See [§Design](#design).
- [x] AC3 — The re-measure is the new card's AC4: three light-tier `p6-` code cards after the change merges, against
  15.2 / 45.3 / 12.6 min. Nothing changes until that card merges.

## Finding

**The rule.** No single line says "merge main in and re-run CI"; three rules together force it.

1. The full suite must pass on the merge result before anything is pushed. `merge-card.sh` header, lines 36-43:
   "the full suite runs in CI on the branch head before review, and here again on the merge result". The same text is in
   `definition-of-done.md` §Merging in your own worktree, lines 50-54.
2. The full suite is not run locally. `factory/agents/implementer.md` step 4 (line 43) says to run the card's tests,
   not the full suite. The coordinator's start brief §5 says not to run the full `npm test` on this Mac when
   `.github/workflows/test.yml` is on origin/master. So closers use the narrow path, `--suite '<cmd>'`, which then needs
   a CI run (`merge-card.sh` 147-160, refused before the fetch).
3. The CI run must be of a tree that already holds main:
   - `--ci`: `merge-card.sh` 171-172 (and `release.sh` 362, until m7 removes that copy) refuses unless the head contains
     origin's main: "Merge origin/$MAIN into $BRANCH, push, wait for that head's CI run to show Success".
   - `--tested`: `merge-card.sh` 289-291 exits 5 unless the merge tree equals the tested commit's tree. That holds only
     if the commit already contains main. The same check runs again on every re-merge after a lost race.

So each time main moves after the head's CI run, the closer has to merge main in and wait for a new run. Card B did
this twice: main moved again (`751642e` 01:15:11) while the first re-run was going.

**The four merge-ups checked.** Commands, run in `ebook-app` on 2026-12-31:
- `git diff --stat <merge>^1 <merge>` gives the files main brought in.
- The reach of the closure's narrow tests was computed at `origin/master`, as a transitive closure of relative imports
  (scratch script; same idea as `lib.sh` `app_tests_reaching`, lib.sh:351).

| Card, merge-up | Files main brought in (F) | Card's tests reach F? | F's tests reach the card's change? |
|---|---|---|---|
| A `fc98a3c` (main `f9a2b3e`) | `src/instrumentation.ts`, `test/helpers/server.ts`, `test/server-helper.test.ts`, `test/start-up-database{,-app}.test.ts` | **No.** `writer-case`/`writer`/`writer-how-to` reach 31 files, none in F | **Yes.** `start-up-database.test.ts` reaches `src/modules/writer/index.ts` (A changed it). It starts embedded Postgres. |
| B `cd08ab4` (main `2282d2b`) | A's 5 files, `src/modules/writer/index.ts`, `test/writer-case.test.ts` | **No.** `schema-check`/`book-model` reach 17 files, none in F | **Yes.** `writer-case.test.ts` reaches `src/modules/book-model/schema-check.ts` (B changed it). |
| B `3fcf6c6` (main `751642e`) | `tests/PENDING` only | **No** (a data file for `pending-rule.sh`) | **No.** No test in F. |
| C `c10b968` (main `2ff128b`) | `src/modules/{languages/catalogue/f03,layout,render}/…` (7 files), `test/layout.test.ts`, `test/render.test.ts` | **No.** `writer-case.test.ts` reaches only `writer`, `book-model`, `ai-text` and helpers | **No.** `layout`/`render` tests do not reach `writer-case.test.ts`. |

In none of the four did a file change on both sides, or a file outside `src/`/`test/` change, apart from `tests/PENDING`.
The card's tests never reached F. Twice, though (A, B1), a test that main brought in reaches a file the card changed.
That test is exactly what the re-run CI was really checking, and it passed (every re-run was Success, m3 §Measured).
Of the 27.7 min of re-run waits (7.6 + 13.7 + 6.4), 12.8 (B2, C) guarded nothing the card could break. The other
14.9 (A, B1) guarded one test file each, which could have run on its own on the merge.

Limit: the reach is static imports only. It does not follow a spawned process (`book-model.test.ts` uses
`child_process`) or a file read by path. The new card's AC1(c) covers that by treating every non-`src/`,
non-`test/` file except `tests/PENDING` as global.

## Design

Data used: the wait is one full CI run (6.0-7.7 min), paid again each time main moves before the merge. Main moved
roughly every 15-30 min that night (`git log --first-parent origin/master`: 00:19, 00:34, 00:51, 01:15, 01:35, 01:46,
02:04).

| Option | What it keeps | What it drops or moves | Gain on A / B / C |
|---|---|---|---|
| **A. Closer merges main into the branch before review ends** (at release, and again when main moves), so the re-run overlaps review | all: full suite on the exact merged tree before push | nothing | About 7 / unclear / 3 min. A: `f9a2b3e` landed 00:34, before release at 00:36, so a merge-up at release would have finished by about 00:44 instead of 00:51. C: main moved 01:46, merge-up 01:54, saves only the 3-min gap. A race after the last merge-up still costs a full run (B). It doubles CI runs per card and adds a step for the author. |
| **B. GitHub merge queue** | all: CI on the exact queued merge | the closer's direct push; needs PRs, branch protection "Require merge queue" and a `merge_group` trigger in `test.yml` ([docs](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue)) | Removes the closer's merge-up, but each card still waits one queued CI run (~7 min) after the PASS. Repo is user-owned and public (API `users/kindimelokids` type User). Whether a user-owned repo can enable a merge queue is UNVERIFIED (the docs page does not say). It needs owner settings, PRs, and a rewrite of `merge-card.sh`/`release.sh`. |
| **C. Accept the branch-head CI run when main's new commits are disjoint from the card, with the narrow suite on the merge** | full suite on the branch head (pre-review); `tsc`, the card's tests **and the tests main changed** on the exact merged tree before push; exact tree pushed; a full suite on that exact commit, by master's own CI (`test.yml` runs on every push to `master`, never cancelled) | moves the full suite on the merged tree from **before** push to **after** push, only when disjoint (no file changed on both sides, no global file, main's last run not red), and then also runs on the merge every test in F and every test that reaches both sides | B2, C: 6.4 each, always. A, B1: 7.6 and 7.3, if F's reaching test runs locally (A's starts embedded Postgres). Best case 15.2 → ~7.6, 45.3 → ~31.6, 12.6 → ~6.2 |
| **D. Batch merges**: one closer merges several PASSed cards, one CI run | full suite on the exact pushed tree | per-card attribution of a failure (needs a bisect) | Small. In the measured window two PASSed cards were rarely waiting at once, so a batch adds queueing wait and still costs ~7 min per batch. |

**Recommended: C** (owner-delegated 2026-12-31: recommended option). It is the only option that removes the wait from the merge path:
always for B2 and C, and for A and B1 when F's reaching test runs locally. It keeps every check: the one it moves still runs on the exact pushed commit, by master's CI.
A non-disjoint merge keeps today's path unchanged. Residual risk: a coupling that no file or import shows (database
state, environment, a spawned script) breaks the merged commit. It is then caught by master's CI after push, not
before, and fixed through a Critical bug card. Two guards limit this: global files force the old path, and a red
master run blocks the disjoint path (new card AC1(c), (d)). A test that reaches both sides is run, not trusted. A could be layered on later. It is not filed, because C
removes the wait that A only overlaps.

Filed: `p0f-67-faster-card-cycle.m11-disjoint-merge-no-ci-rerun` (todo). Modules: `merge-card.sh`, its tests,
`definition-of-done.md`. `depends_on`: m7, m4, m9, f2, p0f-64.m2, p0f-68, p0f-55.m3, the open cards holding those modules.
`release.sh` is not a module because m7 makes it pass `--ci` through. It reads `lib.sh` `app_tests_reaching`, which m6
may change, but does not edit it.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/*/p0f-67-faster-card-cycle.m3-measure-the-cycle.md` §Measured | the numbers and commit ids |
| `factory/scripts/merge-card.sh` | the merge-up and suite steps |
| `factory/standards/definition-of-done.md` §Closing order | the rule it enforces |

## Out of scope

- Review time itself (not separable on two of the three cards; no verdict commit before the merge) → none yet.
- Branch CI speed (6.0-7.7 min a run) → none yet.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-31, 1 item fixed: the first draft said
  F's tests never reach the card's change, but A and B1 do. The table, the gains and m11's AC1(e) were corrected.
  The filed card has id, agent, modules, depends_on, 4 observable ACs and exact Files to load. Its modules
  (`merge-card.sh`, `tests/merge-card.sh`, `definition-of-done.md`) are held only by the cards in its `depends_on`, so
  `claim.sh` cannot run it alongside them. No script was edited; the card has no app branch and no CI run.
- AC1: §Finding, rule in `merge-card.sh` 36-43, 147-160, 171-172, 289-291, `release.sh` 362, DoD 50-54, `implementer.md` 43. Four merge-ups checked with `git diff --stat` and the import reach. Met.
- AC2: §Design, options A-D, C recommended; m11 filed in `todo/`. Met.
- AC3: m11 AC4. Met (moved).

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: FAIL, 2026-12-31

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/review/p0f-67-faster-card-cycle.m10-post-review-merge-wait.md §Design "Recommended: C" ("It keeps every check"); AC2 ticked | Option C does not keep every check. It turns a check that blocks the push into one that only reports after it. `merge-card.sh:36-38` states why the check exists: "so a test the merge breaks is caught before anything is pushed (p0f-67)". The p0f-67 constraint is the owner's ("every check kept", HANDOFF.md:53; done/p0f-67-faster-card-cycle.md:3, and :97 "owner chose not to trade quality for speed"). review-loop.md §Review depth also lists "The merge tests again" among what both tiers keep. So AC2's "without dropping a check" is not met as ticked, and the choice reverses an owner decision. It is not an open choice the coordinator can take as "recommended option". **The owner has to answer:** "p0f-67's rule is that a test the merge breaks is caught before anything reaches app master. Option C lets a merge whose files don't overlap land after only the card's tests, main's changed tests and the tests reaching both sides. The full suite, `tsc` and `next build` on the merged tree then run on master's CI after the push. A hidden coupling can turn master red, and every app merge stops until a fix lands. It saves about 6.4 min per merge-up (1-2 per card). Accept checking after the push (yes/no)? If no, do we keep the full suite before the push and take option A, which runs the re-check during review, instead?" | m11 gets built and live on the owner's "delegated" approval, which rests on a false "keeps every check". At the bulk review the owner sees a delegated option that silently reversed their own p0f-67 constraint. |
| 2 | High | board/todo/p0f-67-faster-card-cycle.m11-disjoint-merge-no-ci-rerun.md AC1(e), AC2, depends_on | m11's main safeguard, "every test reaching both sides is run", is built on `lib.sh` `app_tests_reaching` (lib.sh:351). That function follows imports only through files under `test/`/`tests/`, never through `src/`, so it does not find the coupling that m10 §Finding itself relies on. I ran it at `fc98a3c`: `start-up-database.test.ts` is not among the tests reaching `src/modules/writer/index.ts`. Its link to card A's change runs `src/instrumentation.ts` → writer, which the scratch script followed and the function does not. At `cd08ab4`, `app_tests_reaching … src/modules/book-model/schema-check.ts` returns **0** tests, not even `schema-check.test.ts`, because every test imports the module through `index.ts`. So for a single changed file, (e) finds next to nothing. `p0f-67-faster-card-cycle.m6-reach-through-source` (todo) is the card that makes the reach go through source, but it is not in m11's depends_on. | Main changes `src/x.ts` and has no test change. The card changes `src/y.ts`. An unchanged test reaches both through `src/` imports. The `app_tests_reaching` called for by the ACs selects nothing, the disjoint path pushes, and master goes red. The fixture tests in AC1(e) still pass, because they only use reach that the function already handles. |
| 3 | High | m11 Goal, AC3 ("the closure line names master's run of the merge commit"), Out of scope; m10 §Design "Residual risk" | The argument that breakage is "caught by master's CI after push … fixed through a Critical bug card" has nothing behind it. No AC makes the closer wait for or read master's run of the pushed commit. The closer releases to `done/` while that run is still going (about 6-8 min). Nothing in `factory/` watches master CI: I grepped and found none. With master red, AC1(d) refuses the disjoint path, and the "full path" it names (merge main into the branch, CI again) also fails because main itself is red. | A disjoint merge breaks master at t0. Its closer has already released and cleaned up. The next closer is refused by (d), merges the red main into its branch, and gets a red CI run. Every closer after that hits the same wall. Nobody owns the bug card, so all app merges stall until a person notices. |
| 4 | High | m11 AC1(d) | "The newest completed CI run of main's head" does not say what happens when main's head has no completed run yet. From `git log --first-parent origin/master`, main moved every 10-20 min (00:19 … 02:04) and a run takes 6-7.7 min, so a third to a half of merge moments find the head's run still going. One reading refuses: then the "6.4, always" gain is wrong, because the closer waits for master's run instead. The other reading takes the newest completed run on `master`: then merges stack on a head nobody has checked. The test case only fixes the "not Success" branch. | Read the second way: X pushes M1 (red) at t0, and Y merges a disjoint card at t0+3 because the previous head's run was Success. Now two cards sit on a red master, and Y's closure line names a run that will fail. That is exactly the pile-up (d) was meant to prevent. |
| 5 | Medium | m11 AC2 vs m10 §Design row C ("`tsc`, the card's tests and the tests main changed") | The design keeps `tsc` on the merged tree before the push, but no m11 AC requires it. `--suite` is whatever command the caller passes, and test.yml also runs `next build`. | A type change in main's module that the card's code uses through `index.ts` passes the tests, which run on type-stripped Node. `tsc` then fails only on master's run. |
| 6 | Medium | m11 AC4 | The re-measure is an AC of the card that makes the change. It needs three later p6 cards to merge first. Either m11 stays in-progress and holds `merge-card.sh`, its tests and DoD for hours, or the escape clause ("or the card says why they cannot be") empties the AC. m3 was a separate measuring card, which is the precedent. | Cards that need `merge-card.sh` wait behind a card that is only waiting on time, or the re-measure never happens. |
| 7 | Low | m10 §Finding rule 2 ("coordinator's start brief §5") | The citation points to a non-file, so it cannot be checked. implementer.md:43 supports the rule anyway. | A later reader cannot find the source. |

Notes:
- AC1 diagnosis correct: all cited lines checked; the four merge-up diffs match the table, with no file changed on both sides.
- Option C: see findings 1-4; the owner must decide (finding 1 has the question).
- m11 form: modules real; depends_on covers every open holder of merge-card.sh, its tests and DoD; missing m6 (finding 2); AC4 placement (finding 6).
````


## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef (implementer of `p0f-67-faster-card-cycle.m3-measure-the-cycle`): filed from AC3 of m3. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef (implementer, for the coordinator): §Finding and §Design written. Option C
  recommended (owner-delegated 2026-12-31: recommended option). `p0f-67-faster-card-cycle.m11-disjoint-merge-no-ci-rerun`
  filed in todo/. No script edited. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: released to in-progress/. round 1 FAIL
