---
id: p0f-67-faster-card-cycle.m10-post-review-merge-wait
title: "Cut the post-review merge wait: master merged into the branch and CI re-run on every light card"
phase: 0
agent: implementer
reviewer: reviewer-plan
status: done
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
review_round: 2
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
are open. So this card designs the change and files it, and edits no script. AC2's change is the new card m11; AC3's re-measure is
its own card m12.

- [x] AC1 — The card names, from `factory/scripts/merge-card.sh` and `factory/standards/definition-of-done.md`, which
  rule or check forces the merge-up and the second CI run. For each of the three measured cards it says whether the
  master change it merged in touched anything the card's tests cover, with commands and results. See [§Finding](#finding).
- [ ] AC2 (split: `.f1-merge-up-vs-reviewer`, `.f2-chain-cards-merge-up`; the filed m11 design has round 2 Highs 1-2) — A change that shortens the wait for a light-tier card without dropping a check is designed. The options are
  weighed, the checks each keeps or moves are named, and one is recommended. It is filed as one todo card with its real
  modules, `depends_on` on the open cards holding them, and a test-first AC:
  `p0f-67-faster-card-cycle.m11-merge-up-during-review`. See [§Design](#design).
- [x] AC3 — The re-measure is its own card, `p0f-67-faster-card-cycle.m12-remeasure-after-m11` (depends on m11): three
  light-tier `p6-` code cards after m11 merges, against 15.2 / 45.3 / 12.6 min. Nothing changes until m11 merges.

## Finding

**The rule.** No single line says "merge main in and re-run CI"; three rules together force it.

1. The full suite must pass on the merge result before anything is pushed. `merge-card.sh` header, lines 36-43:
   "the full suite runs in CI on the branch head before review, and here again on the merge result". The same text is in
   `definition-of-done.md` §Merging in your own worktree, lines 50-54.
2. The full suite is not run locally. `factory/agents/implementer.md`:43 has the implementer run the card's tests, not
   the full suite; the full suite runs in CI. So closers use the narrow path, `--suite '<cmd>'`, which then needs a CI
   run (`merge-card.sh` 147-160, refused before the fetch).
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
`child_process`) or a file read by path, so "no overlap" here is evidence about these four merge-ups, not a guard
a script could rely on (round 1 finding 2: `lib.sh` `app_tests_reaching` does not even follow `src/` imports).

## Design

Data used: the wait is one full CI run (6.0-7.7 min), paid again each time main moves before the merge. Main moved
roughly every 15-30 min that night (`git log --first-parent origin/master`: 00:19, 00:34, 00:51, 01:15, 01:35, 01:46,
02:04).

| Option | What it keeps | What it drops or moves | Gain on A / B / C |
|---|---|---|---|
| **A. The closer keeps the branch current during review**: it merges origin/master into `card/<id>` as soon as master moves, so the CI re-run overlaps review, and re-checks once more just before the merge | all: the full CI run (`tsc`, `npm test`, `next build`) on a head that contains main, before anything is pushed to app master; `merge-card.sh`'s `--ci`/`--tested` refusals unchanged | nothing | A: about 7 min (`f9a2b3e` landed 00:34, before release at 00:36; a merge-up then finishes CI by about 00:44, merge at 00:44 instead of 00:51). B: its last master move was 01:15:11; a merge-up then finishes CI by about 01:22 instead of 01:29, so about 7 min if the verdict was in by then (not readable, m3). C: about 3 min (main moved 01:46, merge-up was 01:54). A move after the last merge-up still costs one full run. More branch CI runs (a newer push cancels the older run, `test.yml` concurrency). |
| **B. GitHub merge queue** | all: CI on the exact queued merge | the closer's direct push; needs PRs, branch protection "Require merge queue" and a `merge_group` trigger in `test.yml` ([docs](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue)) | Each card still waits one queued CI run (~7 min) after the PASS. Repo is user-owned and public (API `users/kindimelokids` type User); whether it can enable a merge queue is UNVERIFIED (the docs page does not say). Needs owner settings, PRs, and a rewrite of `merge-card.sh`/`release.sh`. |
| **C. Accept the branch-head CI run when main's new commits are disjoint, with a narrow suite on the merge** | the full suite on the branch head; a narrow suite on the merged tree | **moves** the full suite, `tsc` and `next build` on the merged tree from before the push to after it (master's CI) | 6.4-7.6 per merge-up, if its guards held |
| **D. Batch merges**: one closer merges several PASSed cards, one CI run | full suite on the exact pushed tree | per-card attribution of a failure (needs a bisect) | Small: two PASSed cards were rarely waiting at once; a batch adds queueing and still costs ~7 min. |

**Recommended: A** (coordinator 2026-12-31: owner's p0f-67 rule applied (every check before push)). It is the only
option that shortens the wait and keeps every check where it is: the full CI run on a head containing main still gates
the push to app master, and `merge-card.sh` is unchanged. The closer runs the merge-up, not the author, so nothing is
added to the implementer's steps; a conflict stops the merge-up and goes back to the author as today.

**Rejected:**
- **C**, for round 1's findings 1-4:
  1. It does not keep every check. It turns the pre-push full suite (`merge-card.sh` 36-38, "caught before anything is
     pushed (p0f-67)") into a check that only reports after the push. That reverses the owner's p0f-67 rule (HANDOFF.md:53,
     done/p0f-67-faster-card-cycle.md:97), which a delegated "recommended option" cannot do.
  2. Its safeguard, "every test reaching both sides", rests on `lib.sh` `app_tests_reaching` (lib.sh:351). That follows
     imports only through `test/`, not `src/`. At `fc98a3c` it does not find `start-up-database.test.ts` → `writer`, and
     at `cd08ab4` it finds 0 tests for `schema-check.ts`.
  3. Nothing would watch master's run of the pushed commit. A red master would stall every later merge, and no one owns it.
  4. "Main's head's last completed run" is undefined while that run is still going, a third to a half of the time. Read
     one way it waits anyway; read the other it stacks merges on an unchecked head.
- **B**: an owner-settings and PR-flow change, its availability is UNVERIFIED, and it still costs one run per card.
- **D**: little gain at this merge rate.

Filed (todo):
- `p0f-67-faster-card-cycle.m11-merge-up-during-review`. Modules: `factory/scripts/merge-up.sh` (new), its test
  `factory/scripts/tests/merge-up.sh` (new), `factory/standards/definition-of-done.md` §Closing order, and
  `factory/INDEX.md`. `depends_on`: every open card holding them (p0f-54.m1, p0f-55.m3, p0f-64.m2,
  p0f-67.f2, m9, p0f-68). `merge-card.sh` is not a module: its pre-push checks stay as they are (m11 AC2).
- `p0f-67-faster-card-cycle.m12-remeasure-after-m11` (reviewer-plan, `modules: []`, depends on m11): the AC3 re-measure.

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

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-31 (round 2), 7 items fixed: round 1's
  findings 1-4 (option C rejected, A recommended, coordinator 2026-12-31: owner's p0f-67 rule applied (every check before
  push)), 5 (m11 AC2 keeps `tsc`, `npm test` and `next build` before the push), 6 (re-measure split to m12), 7 (citation
  now `implementer.md`:43). m11 and m12 each have id, agent, modules, depends_on, ≤5 observable ACs, exact Files to load.
  m11's modules are held only by cards in its `depends_on`. No script was edited; no app branch, no CI run.
- AC1: §Finding: `merge-card.sh` 36-43, 147-160, 171-172, 289-291, `release.sh` 362, DoD 50-54, `implementer.md`:43.
  Four merge-ups checked with `git diff --stat` and the import reach. Met.
- AC2: §Design, options A-D, A recommended, C/B/D rejected with reasons; `m11-merge-up-during-review` filed in `todo/`. Met.
- AC3: `m12-remeasure-after-m11` filed in `todo/`. Met (moved).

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


- Round 2: FAIL, 2026-12-31

````
VERDICT: FAIL

Two new Highs, both in m11's design. Round 1's four Highs are all resolved.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p0f-67-faster-card-cycle.m11-merge-up-during-review.md:8 (modules), :41-51 (AC1), :57-63 (AC3); factory/agents/reviewer-code.md:107-111; factory/standards/review-loop.md:116-117; ebook-app/.github/workflows/test.yml:10-13 | m11 merges into and pushes the branch, and the worktree, that the reviewer is grading at that moment. It does not settle this with the review side. AC1(a) merges in `WT_ROOT/<id>`, the "card's app worktree" in which the reviewer runs `pre-review.sh <id> <app-worktree> --tests`. reviewer-code.md:109-111 needs CI "Success on the head under review", and says "a missing or failed run is a High". review-loop.md:116-117 says "Success on the head sent to review". A merge-up push moves that head. test.yml:10-13 cancels any branch run still in progress. `release.sh` does not need CI Success before review (its CI check is only for `--merge`, release.sh:351-369), so the author's run may still be going when the push lands. AC3 puts one line, "the reviewer grades `main...card/<id>`", into DoD. The reviewer does not load DoD, and reviewer-code.md and review-loop.md are not m11 modules. So nobody tells the reviewer which head's run to read, or to grade in its own checkout. This is question 6: `--watch` and the reviewer fight over the same worktree and head. | Master moves at minute 3 of a review. `merge-up --watch` merges master into `WT_ROOT/<id>` and pushes H2. Possible results: (a) the reviewer's `--tests` run, already going, reads files from a half-merged tree; (b) the author's run on H1 gets cancelled, the head sent to review has no Success, and the reviewer records the checklist's High, so a FAIL wastes one of the card's two rounds; (c) the reviewer waits about 7 min for H2's run, which uses up the gain the card promised. No check is lost, because `merge-card.sh` still gates the push, but review rounds and the stated gain are. |
| 2 | High | m11:41-51 (AC1 has no chain-card case), :61 (AC3 "grades `main...card/<id>`"); factory/scripts/pre-review.sh:92-95, :106 | m11 never mentions split-code chain cards. On a chain card, `pre-review.sh` diffs `<chain tip>...HEAD`, not main. If master is merged into a chain card's branch, the merge base with the tip stays at the tip, so every master change since the tip shows up in the card's diff. Chain cards close by "only push it" and never take master in today, so this situation is new. AC3's `main...card/<id>` is also wrong for them. | A `.f1` chain fix card is in review and master moves. `merge-up.sh` merges master in. The reviewer's `pre-review.sh` now counts master's files: it reports "changed file outside its modules", and the tier flips to full or `xhigh` if master touched `orders`. The reviewer has to raise a High. The round FAILs, and after round 2 the card splits, all for code that is not the card's. |
| 3 | Medium | m11:65-73 (Files to load) | AC3 has the implementer edit `factory/INDEX.md`, but that file is not in Files to load. | The implementer either loads a file the card doesn't list, which breaks rule 3, or misses the INDEX row and fails AC3 in review. |
| 4 | Medium | m11:57-60 (AC3) | Nothing says which session runs `merge-up.sh --watch` while the card is in review. The card's own session may be gone (rule 1: any session can die), and `--watch` is a blocking loop. No failure scenario identified for safety: if nobody runs it, the card falls back to today's single merge-up. | The gain silently comes to zero on cards whose session isn't watching. m12 AC2 would show it only as "0 merge-ups". |
| 5 | Low | m10:136-137; m11:9 | `p0f-66-pre-review-check.m2-docs-say-fetch-and-exit2` is listed as an open holder, but it is in `done/`. Harmless, since a dependency on a done card is already met. | A reader goes looking for an open collision that doesn't exist. |

Notes:
- Q1: round 1's Highs all resolved; C rejected with findings restated; A keeps every check, so a delegated choice is valid.
- Q2: checks before the push are kept (merge-card.sh and release.sh --ci unchanged; m11 AC2 names tsc --noEmit, npm test, next build).
- Q3: the gain matches m3's timestamps; not stated is that the reviewer may wait for the merged head's run (finding 1).
- Q4/Q5: m11 modules real, depends_on complete, AC1 test-first; m12 well formed.
- Fixing 1-2 most likely means adding reviewer-code.md and review-loop.md to m11's modules (both held by p0f-68, already in depends_on), or excluding chain cards.
````


## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef (implementer of `p0f-67-faster-card-cycle.m3-measure-the-cycle`): filed from AC3 of m3. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef (implementer, for the coordinator): §Finding and §Design written. Option C
  recommended (owner-delegated 2026-12-31: recommended option). `p0f-67-faster-card-cycle.m11-disjoint-merge-no-ci-rerun`
  filed in todo/. No script edited. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: released to in-progress/. round 1 FAIL
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: round 1 FAIL (4 High, 2 Medium, 1 Low). Coordinator decision applied: option A
  recommended, C rejected for findings 1-4; m11 rewritten as `m11-merge-up-during-review` (file renamed), m12 filed for the
  re-measure, citation fixed. Released to review for round 2.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: released to review/ (round 2). 

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| merge-up-vs-reviewer | `p0f-67-faster-card-cycle.m10-post-review-merge-wait.f1-merge-up-vs-reviewer` |
| chain-cards-merge-up | `p0f-67-faster-card-cycle.m10-post-review-merge-wait.f2-chain-cards-merge-up` |

See standards/review-loop.md#the-split.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: round 2 FAIL; split into 2 fix card(s). Remaining scope closed, not parked.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: round 2 FAIL (2 High in m11's design, 2 Medium, 1 Low). Split into
  `p0f-67-faster-card-cycle.m10-post-review-merge-wait.f1-merge-up-vs-reviewer` and `.f2-chain-cards-merge-up` (reviewer-plan,
  module: the m11 card file). M3, M4, L5 folded into m11 (coordinator exception to rule 6, 2026-12-31). AC1 and AC3 stand.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: released to done/. round 2 FAIL; split into 2 fix cards
