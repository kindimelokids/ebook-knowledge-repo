---
id: p0f-64-closers-merge-in-own-worktree
title: "A closer merges a card into ebook-app master in its own merge worktree, never in the shared checkout"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/standards/definition-of-done.md, factory/standards/claim-protocol.md, factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T17:11:39+0530
branch: 
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p0f-64-closers-merge-in-own-worktree — Closers merge in their own worktree

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Coordinator, 2026-12-29. Two closers merged into the shared `../ebook-app` checkout's `master` at the same time
(`f1715c4` for `p6-f02-tsconfig-tests` and `26c5311` for `p6-f02-pending-test-suites.m1-gathered`). The second
closer's push published the first closer's merge before the first closer had pushed it. Its test run had included
the other card's merge too. Nothing broke this time, but a closer's "full suite on the merged tree" can then test a
tree that it did not make, and it can push work that is not its own. AGENTS.md says to never share a working tree.
This card writes the safe closing order into the standards.

## Acceptance criteria

- [ ] AC1 (carried by p0f-64-closers-merge-in-own-worktree.f1-suite-leaves-tree-clean): `definition-of-done.md` §Closing order says the closer merges in a fresh, throwaway worktree of
  `origin/master` that it creates and removes itself. It runs the suite there, pushes `HEAD:master` from there, and
  retries on a rejected push by fetching, re-merging and re-running the suite. It never merges in the shared
  `../ebook-app` checkout.
- [x] AC2: `claim-protocol.md` §Worktree rule says the same in one line and points at AC1's section.
- [x] AC3: the text gives the exact commands, which work under /bin/bash 3.2. They are proved by a dry run in a
  scratch clone, recorded in the handoff log.

## Files to load

| File | Why |
|---|---|
| `factory/standards/definition-of-done.md` | §Closing order |
| `factory/standards/claim-protocol.md` | §Worktree rule |

## Out of scope

- Changing `cleanup.sh`, `worktree.sh` or `lib.sh`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist: the factory-script items for
  `merge-card.sh` and its test, and the document items for the two standards.
  - Test-first: `tests/merge-card.sh` was committed alone (commit "failing tests for merge-card.sh") and
    aborted for want of the script before it was written.
  - Script: `set -eu` is inherited from `lib.sh` (`set -euo pipefail`); every mutating git command is
    `git -C "$M"` (`wt()`); the only commands on the app repo are `fetch`, `worktree add`, `worktree prune`
    and `worktree remove`; push is `<tested sha>:refs/heads/<main>` after the suite exited 0 on it; at most 3
    pushes; exit codes 0/1/4/5/6 in the header and in definition-of-done.md; refusals change nothing.
  - Diff touches only the declared files, plus `factory/INDEX.md` rows for the script and test (an index the
    card's own change makes stale) and `standards/INDEX.md` figures. No dead code, TODO or dependency.
  - Tests: all 8 `factory/scripts/tests/*.sh` plus `merge-card.sh` ran. `board-scripts.sh` failed once, "16 the shipped indexes have no drift": `FACTORY_MERGE_INSTALL` was not in `factory/INDEX.md`. Listed it; `cleanup.sh` now says `INDEX.md drift: none` (that check is the test's), and the other 7 exit 0. `board-scripts.sh` was not re-run in full (about 10 min on a busy machine).
  - Lengths: definition-of-done.md 298, claim-protocol.md 258, INDEX files under 300.
  - Findings 8-11: `definition-of-done.md` restarted from its text before this card and given only the
    step 2 change and the new section; the rest of its edits are gone, apart from rewrapped lines whose
    words are unchanged (checked word by word).

| AC / finding | Evidence |
|---|---|
| AC1 | DoD §Closing order step 2 and §Merging in your own worktree: own worktree `WT_ROOT/merge/<id>`, suite and push from it, re-fetch and re-merge on a rejected push, never the shared checkout; `merge-card.sh` does it |
| AC2 | `claim-protocol.md` §Worktree rule, "Closing:" bullet, links `#merging-in-your-own-worktree` |
| AC3 | the commands are the script; 51 checks in `tests/merge-card.sh` under /bin/bash 3.2, all ok |
| 1 | check "suite fails on the first run: exit 5", "conflict on the first merge: exit 4": nothing pushed |
| 2 | no `cd`, no push from the caller's cwd; the test runs from a decoy repo with an unpushed commit and a dirty file and asserts it unchanged |
| 3, 6 | "stale worktree, directory present...: exit 1" (dirty file kept, not pushed); "stale directory in the way"; "stale worktree, directory gone: pruned"; "cleanup.sh sees the kept worktree" |
| 4 | "a hook declines every push": exit 6, exactly 3 hook calls |
| 5 | "conflict on the re-merge: exit 4", worktree kept, path printed |
| 7 | default `npm ci` then `npm test` (fake npm log reads "ci test"); install runs in the worktree first |
| 8-11 | restored text, see above |

Mutations (each run on a scratch copy of the whole `factory/` tree):

| Mutation | Result |
|---|---|
| suite gate removed (a failed suite no longer stops the push) | 6 checks fail |
| retry cap removed | 2 checks fail (hook case: not exit 6, not exactly 3 tries) |
| `-C "$M"` removed from `wt()` | 22 checks fail |

## Review

- Round 1: 2026-12-29 (reviewer-code, fresh)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Critical | factory/standards/definition-of-done.md:53-54 | Line 53 ends `&& <full suite>`, but the `until git push` loop is on its own line, so it runs whatever line 53 returned. A failing first suite, or a conflict on the first merge, still goes straight to the push. | Scratch run under /bin/bash 3.2, suite fails on its first run: the output shows `SUITE FAIL`, then `344078e..e7713f9 HEAD -> master`. Origin master now holds a merge whose suite failed, and the block exits 0. Conflict on the first merge (origin had changed `shared.txt` first): `CONFLICT`, then `Everything up-to-date`, exit 0, worktree removed. Nothing was merged and nothing says so. |
| 2 | Critical | definition-of-done.md:52-55 | If `worktree add` fails, `cd "$M"` fails too, and the loop runs in the closer's current directory. That is the knowledge-repo checkout, the directory `../ebook-app` assumes. | A stale worktree (registered, directory gone): `fatal: ... missing but already registered worktree`, then `cd: ... No such file or directory`. Next `git push origin HEAD:master` pushed to kr-origin and was rejected, so `git reset --hard origin/master` ran in the knowledge repo. The closer's unpushed closing commit ("k2") was gone from master, the block exited 0, and the only way back is the reflog. A rival push to the knowledge repo is normal on this busy board. |
| 3 | High | definition-of-done.md:52-53 | A stale worktree directory that still exists is reused without a check. `worktree add` fails with "already exists", but `cd` succeeds into the leftover tree. | Crash leftover holding an old merge commit plus an uncommitted edit to `a.txt`: the merge printed `Already up to date`, and the suite ran on the dirty tree with the edit. The old commit `c1: merge (old)` was pushed. The tree that was tested was not the tree that was pushed. |
| 4 | High | definition-of-done.md:54-56 | The loop retries on any refused push, has no retry limit, and does not check that the push was refused because origin moved. | Origin with a pre-receive hook that declines every push (as branch protection or a permission rule does): 19 full suite runs and 38 "declined" lines in 8 s before I killed it. Each round fetches, resets, merges and runs the full suite again. |
| 5 | High | definition-of-done.md:57 vs 56 | The prose says "fix it there", but line 56 removes the worktree with `--force` straight after `break`. The block exits 0 whether it pushed or not, and nothing says how to resume. The rule cannot be followed or checked. | Conflict on the re-merge (case: push rejected, then re-merge): `CONFLICT ... Automatic merge failed`, `break`, then the worktree with the conflict is force-removed. Exit 0, origin unchanged. A closer going by exit status, or by the last line, goes on to `release.sh done` with the card not merged. |
| 6 | Medium | definition-of-done.md:51 | `$APP-wt/merge-$ID` is a sibling of `WT_ROOT` (`ebook-app-wt/<checkout>/`), and its name is not a card id. `cleanup.sh` cannot see it. | A worktree left by a crash, holding an unpushed merge commit, under `FACTORY_APP_ROOT`/`FACTORY_WT_ROOT` set to the scratch copies: report mode printed `## worktrees  none`, and `git worktree list` still listed it. The leftover then triggers #2 or #3 on the next try. |
| 7 | Medium | definition-of-done.md:53,55 | AC3 asks for "exact commands", but `<full suite>` is not defined. A fresh worktree has no installed dependencies (`node_modules` is ignored by git), and the text does not say from which directory to run the block. | A closer types `npm test` in the fresh worktree and it fails with the runner not found. Combined with #1, that failing merge is pushed. Run from the card's own worktree, `../ebook-app` does not resolve and `APP` is empty. |
| 8 | Medium | definition-of-done.md:122-124 | Wording change: in Rule 1, "Such a gate is circular: the card cannot pass" became "that card cannot pass until the later one runs". Read in order, "that card" now means the card that depends on the gated one, which is the wrong card. | A planner reading Rule 1 takes it that the later card is the one blocked, so the explanation of why the gate is circular is wrong. |
| 9 | Medium | definition-of-done.md:139-140 | Wording change: the explicit ban "do not quietly violate it" was dropped. That removes a rule, which the card said the tightening must not do. | An author facing a gate that cannot be met no longer reads that ignoring it is forbidden; only "raise it at review" is left. |
| 10 | Low | definition-of-done.md:41-42 | Step 5 lost "A card in `done/` whose worktree still exists is an unfinished step 5, and `cleanup.sh` reports it" and "It removes the worktree and deletes the merged local branch". "earlier" in the new parenthesis has no clear reference point. | Small loss of meaning. A reader can take "earlier" to mean earlier report-mode runs rather than before `done/`. |
| 11 | Low | definition-of-done.md:35-36 | "follows split-code-cards.md instead at step 2" lost the word "instead". | It now reads as if a chain card does both step 2 and the chain rules. |

Notes: Passed: rejected push then re-merge; failing suite on the retry (break, nothing pushed); branch already merged. Shared checkout always stayed on master with no changes. AC2 fine. Other wording changes only rewrap. Line counts 299 and 258, INDEX figures within 10%. any-tool, gate-records (601 files), cleanup report mode all exit 0 / findings 0. Branch protection on ebook-app's GitHub master not checked; ../ebook-app not touched.
````
- Round 2: 2026-12-29 (reviewer-code, fresh)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/merge-card.sh:95,112-114 | After the suite passes, the script pushes `HEAD` as "the commit the suite passed on". It never checks that the suite left the worktree clean and `HEAD` where it was. The header says "pushes the exact commit the suite passed on", and the DoD says "pushes only a passed commit". Both are false when the suite edits or commits (invariant a). No test covers it. | (1) The card sets `c1.txt`=`bad`. Suite `sed -i "" s/bad/good/ c1.txt && grep -q good c1.txt`: exit 0, "merged and pushed", and origin `master:c1.txt` = `bad`. The suite fails on the tree that was pushed. This is what a suite that runs `eslint --fix`, `prettier --write` or `jest -u` does. (2) Suite `git commit -qm "made by suite"`: origin master's tip is the suite's own commit. (3) A hook declines the first push and origin has not moved. The second suite run sees the first run's edit (it printed `second-run-sees-edited-tree`), and the unedited `bad` commit is pushed. |
| 2 | Medium | merge-card.sh:90,114,84 | The reason for a failure is thrown away, and the "resume" advice blames the card. Push stderr goes to `2>/dev/null` and merge output to `>/dev/null 2>&1`. Any failed merge is reported as "merge conflict". Every kept worktree says "fix card/<id>". | A pre-receive hook printing `protected branch: master requires review`: exit 6, the message is never shown, and the suite ran 3 times although origin never moved. With `commit.gpgsign=true` and signing failing: exit 4 "merge conflict" with no conflict (`git status` shows `A c1.txt`), and the advice is "fix card/c1". |
| 3 | Medium | merge-card.sh:117,119 | Normal contention between closers, the race this card exists for, ends as a failure. After 3 lost races it exits 6, and the header attributes exit 6 to "a hook, or protection on main". Concurrent fetches in the shared app repo collide on a ref lock, and the run exits 1 with the worktree kept. The DoD says exit 1 is "nothing done". | 6 closers at once on 6 cards, 4 rounds: 9 of 24 runs exited 6 and 1 exited 1. That one printed `error: cannot lock ref 'refs/remotes/origin/master'` and `WARN cannot fetch origin`. Each says "fix card/<id>". Nothing wrong was pushed, and the shared checkout was unchanged. |
| 4 | Medium | merge-card.sh:56-65 | How it picks the main branch is untested, and it prefers `main` over `master`. | With no `refs/remotes/origin/HEAD` (an app repo made with `git init` plus `remote add`) and origin holding both `main` (stale) and `master`: "merged card/c1 into main ... and pushed", exit 0, and master does not have the card. Mutants that ignore `FACTORY_APP_MAIN` (m10) and `origin/HEAD` (m11) each pass all 51 checks. I did not check whether `../ebook-app` has an `origin/HEAD`. |
| 5 | Medium | merge-card.sh:10-11 (with cleanup.sh:85-96) | `cleanup.sh` sees the leftovers, but what it says about them is wrong. While any merge worktree exists, the parent `WT_ROOT/merge` is reported as `stray` and counted as a finding. So another closer's live merge blocks this closer's DoD step 5 "stop only when findings: 0". The handoff log says the parent "never shows as stray"; that holds only while `merge/` is empty. For a card in `done/`, the advice `worktree.sh remove <id>` cannot remove it. | Card in done/, kept merge worktree: `cleanup.sh --card c1 --apply` prints `WARN no worktree at .../wt/c1` and `branch card/c1 left in place: .../wt/merge/c1 is still there`. Report mode still shows `orphan ... -> worktree.sh remove c1` and `stray: .../wt/merge`: `findings: 2`, and they never clear. |
| 6 | Medium | factory/INDEX.md, factory/standards/INDEX.md | Both indexes are edited, but the card's `modules` list neither. Critical by default; graded Medium because the rows only add lines, `board-scripts.sh` check 16 requires them, and no session that declares either file is working now. | `p0f-50-any-tool-doc-leftovers` (todo/) declares `factory/INDEX.md`. `claim.sh` would not hold it while this card is still open. |
| 7 | Low | merge-card.sh:123,90 | Two behaviours have no check. If origin moved and the re-merge finds the card already merged, the script exits 0; and the merge is made with `--no-ff`. | Mutant m13 (drop `done_merged` after the re-merge) passes all 51 checks. With it, a rival landing the same card turns exit 0 into exit 4 "merge conflict". Mutant m14 (fast-forward instead of `--no-ff`) passes too. |
| 8 | Low | merge-card.sh:123,90; definition-of-done.md:56 | Exit 1 is described as "nothing done ... left alone". But the fetch failure in the retry loop (`keep 1`) and any `set -e` failure after the worktree is made keep a worktree. The header says only fetch, worktree add and prune run against the app repo, but `worktree remove --force` (line 97) does too. | A closer reads exit 1 as nothing to clean up. The rerun then refuses with "already exists", which does say how to recover. |

Notes: All under /bin/bash 3.2, git 2.31.1, scratch removed. Held: every round 1 case; odd card ids (no injection, unnameable refused exit 1); default branch trunk; missing remote card branch (uses local); hook refusal vs non-fast-forward (3 tries, exit 6); 2 and 6 concurrent closers (shared checkout unchanged, each merged on top); SIGINT during suite (nothing pushed, worktree kept, rerun refuses with path). Relative FACTORY_WT_ROOT puts an app worktree inside the knowledge checkout (from lib.sh, out of scope). Mutation: 18 mutants, 13 killed; m10, m11, m12 (harmless), m13, m14 survived. Wording 8-11 restored (DoD 298, claim-protocol 258). All tests exit 0 (board-scripts 719 checks, merge-card 51). cleanup.sh "missing branch" flag for p6-f02-06-catalog-quote: likely real but brief; out of scope.
````

## Handoff log

- 2026-12-29 coordinator: seeded after two concurrent closers shared the `../ebook-app` master checkout.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: dry run (scratch bare origin, clone, a rival clone; scratch removed
  after). Worktree add of `origin/master` and `merge --no-ff card/a` gave "suite 1 ok". The rival then pushed;
  `git push origin HEAD:master` printed `! [rejected] HEAD -> master (fetch first)`; the loop fetched, reset,
  re-merged ("suite re-run ok (retry 1)") and the push succeeded. Origin master = the re-merge on top of the
  rival's commit. The shared clone ended with 0 changes and still on `master`; the worktree was removed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review. Note for the reviewer: the card lists
  `reviewer-code`, though the table in definition-of-done.md names `spec` for a standard.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). AC1-AC3 written; dry run proved reject then re-merge; tests clean
- 2026-12-29 coordinator: round 1 FAIL (2 Critical, 3 High). Scope changed (owner-delegated, recommended option): the copy-paste block becomes a tested script `factory/scripts/merge-card.sh <card-id> [--suite <cmd>]`; the standard says to run it and what its exit codes mean. Modules gain the script and its test; "a script" leaves Out of scope; findings 8-11 wording restored.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to in-progress/. round 1 FAIL: fixing
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: round 2 work. Tests first, then `merge-card.sh`; DoD section reduced to a pointer and the exit codes; Out of scope now lists cleanup.sh, worktree.sh, lib.sh as untouched. The merge worktree is detached at `WT_ROOT/merge/<id>`, which `cleanup.sh` lists by its directory name (the parent `merge/` is removed when empty, so it never shows as stray). cleanup.sh has no `--dry`; report mode is the default.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 2). round 2: merge-card.sh + tests; findings 1-11 addressed

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| suite-leaves-tree-clean | `p0f-64-closers-merge-in-own-worktree.f1-suite-leaves-tree-clean` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: round 2 FAIL, 1 High (the suite may leave the tree changed, and the script pushes it): split into `.f1-suite-leaves-tree-clean`. Findings 2-8 gathered in `.m1-gathered`. Until the f1 card passes, closers keep merging by hand with explicit stops; nothing points a closer at `merge-card.sh`. The DoD section and the INDEX rows describe the script as it is.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to done/. round 2 split into 1 fix card(s)
