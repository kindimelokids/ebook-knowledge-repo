---
id: p0f-64-closers-merge-in-own-worktree.m1-gathered
title: "merge-card.sh: keep failure reasons, treat lost races as retries, pick main right, cleanup sees merge worktrees, declare the indexes"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh, factory/scripts/cleanup.sh, factory/INDEX.md, factory/standards/INDEX.md, factory/standards/definition-of-done.md]
depends_on: [p0f-64-closers-merge-in-own-worktree.f1-suite-leaves-tree-clean]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-5f62ec3d
claimed_at: 2026-12-29T19:38:44+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-64-closers-merge-in-own-worktree.m1-gathered — merge-card.sh Medium and Low findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p0f-64-closers-merge-in-own-worktree` round 2 (FAIL; its High is the f1 card), findings 2-8, verbatim on the parent's card.
Implementer: Sonnet, high effort. Reviewer: `reviewer-code`, Opus, high effort. Runs after the f1 card, which edits
the same script and test. Finding 6 is declared here: both INDEX files are in `modules`.

## Acceptance criteria

- [x] AC1 — Finding 2 (Medium), verbatim. `merge-card.sh:90,114,84`: The reason for a failure is thrown away, and the "resume" advice blames the card. Push stderr goes to `2>/dev/null` and merge output to `>/dev/null 2>&1`. Any failed merge is reported as "merge conflict". Every kept worktree says "fix card/<id>".
  Concrete failure: A pre-receive hook printing `protected branch: master requires review`: exit 6, the message is never shown, and the suite ran 3 times although origin never moved. With `commit.gpgsign=true` and signing failing: exit 4 "merge conflict" with no conflict (`git status` shows `A c1.txt`), and the advice is "fix card/c1".
- [x] AC2 — Finding 3 (Medium), verbatim. `merge-card.sh:117,119`: Normal contention between closers, the race this card exists for, ends as a failure. After 3 lost races it exits 6, and the header attributes exit 6 to "a hook, or protection on main". Concurrent fetches in the shared app repo collide on a ref lock, and the run exits 1 with the worktree kept. The DoD says exit 1 is "nothing done".
  Concrete failure: 6 closers at once on 6 cards, 4 rounds: 9 of 24 runs exited 6 and 1 exited 1. That one printed `error: cannot lock ref 'refs/remotes/origin/master'` and `WARN cannot fetch origin`. Each says "fix card/<id>". Nothing wrong was pushed, and the shared checkout was unchanged.
- [x] AC3 — Finding 4 (Medium), verbatim. `merge-card.sh:56-65`: How it picks the main branch is untested, and it prefers `main` over `master`.
  Concrete failure: With no `refs/remotes/origin/HEAD` (an app repo made with `git init` plus `remote add`) and origin holding both `main` (stale) and `master`: "merged card/c1 into main ... and pushed", exit 0, and master does not have the card. Mutants that ignore `FACTORY_APP_MAIN` (m10) and `origin/HEAD` (m11) each pass all 51 checks. I did not check whether `../ebook-app` has an `origin/HEAD`.
- [x] AC4 — Finding 5 (Medium), verbatim. `merge-card.sh:10-11 (with cleanup.sh:85-96)`: `cleanup.sh` sees the leftovers, but what it says about them is wrong. While any merge worktree exists, the parent `WT_ROOT/merge` is reported as `stray` and counted as a finding. So another closer's live merge blocks this closer's DoD step 5 "stop only when findings: 0". The handoff log says the parent "never shows as stray"; that holds only while `merge/` is empty. For a card in `done/`, the advice `worktree.sh remove <id>` cannot remove it.
  Concrete failure: Card in done/, kept merge worktree: `cleanup.sh --card c1 --apply` prints `WARN no worktree at .../wt/c1` and `branch card/c1 left in place: .../wt/merge/c1 is still there`. Report mode still shows `orphan ... -> worktree.sh remove c1` and `stray: .../wt/merge`: `findings: 2`, and they never clear.
- [x] AC5 — Finding 6 (Medium), verbatim. `factory/INDEX.md, factory/standards/INDEX.md`: Both indexes are edited, but the card's `modules` list neither. Critical by default; graded Medium because the rows only add lines, `board-scripts.sh` check 16 requires them, and no session that declares either file is working now.
  Concrete failure: `p0f-50-any-tool-doc-leftovers` (todo/) declares `factory/INDEX.md`. `claim.sh` would not hold it while this card is still open.
- [x] AC6 — Finding 7 (Low), verbatim. `merge-card.sh:123,90`: Two behaviours have no check. If origin moved and the re-merge finds the card already merged, the script exits 0; and the merge is made with `--no-ff`.
  Concrete failure: Mutant m13 (drop `done_merged` after the re-merge) passes all 51 checks. With it, a rival landing the same card turns exit 0 into exit 4 "merge conflict". Mutant m14 (fast-forward instead of `--no-ff`) passes too.
- [x] AC7 — Finding 8 (Low), verbatim. `merge-card.sh:123,90; definition-of-done.md:56`: Exit 1 is described as "nothing done ... left alone". But the fetch failure in the retry loop (`keep 1`) and any `set -e` failure after the worktree is made keep a worktree. The header says only fetch, worktree add and prune run against the app repo, but `worktree remove --force` (line 97) does too.
  Concrete failure: A closer reads exit 1 as nothing to clean up. The rerun then refuses with "already exists", which does say how to recover.
- [x] AC8 — `tests/merge-card.sh` and `board-scripts.sh` pass; each survivor mutant the reviewer named (m10, m11, m13, m14) now fails a test.
- [x] AC9 — From `.f1-suite-leaves-tree-clean` round 1, finding 2 (Medium), verbatim. `factory/scripts/merge-card.sh:107`: `git status --porcelain` obeys the `status.showUntrackedFiles` setting. When it is `no`, the untracked-file check is silently off, though the header says "the tree must be clean".
  Concrete failure: Set `status.showUntrackedFiles=no` in the app repo (or in `~/.gitconfig`; it is not set on this machine) and use the suite `touch new.txt`. The run exits 0, says "merged and pushed", and origin moves. A suite that writes a generated, non-ignored file and then reads it passes, but the pushed tree does not contain that file.
- [x] AC10 — From `.f1-suite-leaves-tree-clean` round 1, finding 3 (Medium), verbatim. `factory/scripts/merge-card.sh:100`: `clean -fdx` with a single `-f` skips nested git repos, even inside ignored directories. So "each suite run starts from a clean checkout of the merge commit" is not always true.
  Concrete failure: The first push is declined and origin has not moved. On run 1 the suite runs `git -C dist/fx init` (dist/ is ignored), touches `dist/fx/marker` and exits 0. On run 2 it passes only if the marker exists. Result: exit 0, pushed. Run 2 passed only because of what run 1 left behind.
- [x] AC11 — From `.f1-suite-leaves-tree-clean` round 1, finding 4 (Low), verbatim. `factory/scripts/merge-card.sh:100,107`: A file the suite marks skip-worktree is hidden from the status check and survives `reset --hard`.
  Concrete failure: Run 1: `git update-index --skip-worktree c1.txt; echo good > c1.txt`, exit 0. After a declined push, run 2 sees `good`; exit 0, and origin gets `c1.txt=bad`. This needs a deliberately hostile suite. (With assume-unchanged instead, `reset --hard` does restore the file; I checked.)
- [x] AC12 — From the f1 reviewer's notes: the real app's `npm ci && npm test` leaves no non-ignored file, so the
  tree-clean check does not make every real merge exit 5. Checked 2026-12-29 by the f1 author, read-only against the
  app (`ebook-app` cloned to scratch, no write to it; `.env.local` untouched): at `origin/master` 7e3901b `npm ci`
  and `npm test` both exit 0 and `git status --porcelain` is empty; the ignored files are `.next/`, `next-env.d.ts`,
  `node_modules/`. Recheck at the time of the first real merge, and name any file that appears there (a coverage
  directory, `*.tsbuildinfo`) and who ignores it. Do not ask for the app to be edited: if one appears, the fix is
  the app's `.gitignore` as its own card.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/merge-card.sh`, `factory/scripts/tests/merge-card.sh` | the script and its checks |
| `factory/scripts/cleanup.sh` | finding 5 |
| `projects/ebook-generator/board/done/p0f-64-closers-merge-in-own-worktree.md` | §Review: the findings |

## Out of scope

- The High (f1 card) and `lib.sh`. Relative `FACTORY_WT_ROOT` (a note in the verdict, from `lib.sh`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script kind, and the document items for
  the DoD and INDEX edits) on 2026-12-29, 4 items fixed: the DoD was 301 lines (limit 300); the exit trap kept git's
  own exit 128 instead of 7; a test generator named race files with `wc -l`'s padding; a test took its cleanup baseline
  with the card still live.
  - Test-first: `tests/merge-card.sh` was committed alone first (commit cf83c7ac; 45 checks failed against the old script, as the reviewer measured),
    then the fix (5df216d1).
  - All 9 `factory/scripts/tests/*.sh` run once at the end: exit 0 each; `board-scripts.sh` in full (752 ok, 0 FAIL at my run before the rebase; 817 on the final tree, with other sessions' additions, as the reviewer counted),
    `merge-card.sh` 154 ok, 0 FAIL. `cleanup.sh` in report mode: 2 findings, both other sessions' (a worktree of a card
    that is in no column, and a card in review/ whose branch is gone); none from this card; the local board was 19 commits behind.
  - Decisions to look at: new exit **7** (stopped, not the card's fault) beside 6 (origin declined while it had not
    moved); a failure of the merge that is no conflict stays exit 4 but says so, with git's words; with both `main`
    and `master` on origin and no `origin/HEAD` it now stops, exit 1, asking for `FACTORY_APP_MAIN` (a guess is
    what finding 4 was); skip-worktree and assume-unchanged are both refused (exit 5), though only the first
    survives `reset --hard`; a declined push with origin unmoved still re-runs the suite (the f1 card's AC10 relies
    on it); two settings, `FACTORY_MERGE_RACES` (8) and `FACTORY_MERGE_JITTER` (3), listed in `factory/INDEX.md`.
  - Not tested: that the jitter is random (the checks hold its bounds, 0.1 s to 0.1 s + JITTER, and that it runs).
  - `../ebook-app` was never written. The scratch clone (below) is in the session scratchpad.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `tests/merge-card.sh` "AC1" blocks: hook message shown (exit 6), signing failure exit 4 shown as no conflict with git's words and no "fix card/c1", a real conflict still says both. Mutants m01, m02, m03 | yes |
| AC2 | "AC2" blocks: 4 lost races -> exit 0 and 5 suite runs; cap `FACTORY_MERGE_RACES=2` -> exit 7, no "hook"; ref-lock on the fetch in the loop (retried; never clears -> exit 7, 5 tries) and on the first fetch (retried; never clears -> exit 1, nothing made); sleeps bounded. Mutants m04-m07 | yes |
| AC3 | "AC3" blocks: both branches and no hint -> exit 1 asking for `FACTORY_APP_MAIN`; `FACTORY_APP_MAIN` master and main; `origin/HEAD` master and main; only main. Mutants m09 (ignore `FACTORY_APP_MAIN`), m10 (ignore `origin/HEAD`), m11 (prefer main). Did not read `../ebook-app`'s remote; its `origin/HEAD` is `origin/master` (read-only) | yes |
| AC4 | "AC4" blocks: live kept worktree shows live, `merge/` not stray, no finding; done card shows orphan with a `worktree remove --force` line and no `worktree.sh` advice; `--card c1 --apply` removes it and `merge/` with no "no worktree at" warning; dirty one refused; unknown card still an orphan; an unknown directory in `merge/` is stray; empty `merge/` no finding. Mutants c01-c06 | yes |
| AC5 | `modules:` of this card lists both INDEX files (set at the gather). One-off check, not a committed test: every file changed since the claim commit (`git diff --name-only f2b884a8`) is in `modules`; with the INDEX files removed from `modules` it names `factory/INDEX.md`. `factory/standards/INDEX.md` needed no edit (DoD is 300 lines, its row says ~300) | yes, no committed test |
| AC6 | "AC6": a rival merges the same card while the suite runs -> exit 0, "already merged", one suite run, origin is the rival's commit; a fast-forwardable card is merged with two parents. Mutants m12 (done_merged dropped after the re-merge), m13 (no `--no-ff`) | yes |
| AC7 | Header and DoD list exit 7 and the `worktree remove` run on the app repo (checked by text: m17, m18, m19); fetch failure in the loop and a git failure after the worktree is made (`chmod a-w` suite) end 7 with the worktree kept (m07, m08); the first-fetch failure is exit 1 with nothing made | yes |
| AC8 | `tests/merge-card.sh` 154 ok, `board-scripts.sh` 752 ok at my run (817 on the final tree), all 9 scripts exit 0. The reviewer's four survivors: m10 -> my m09, m11 -> m10, m13 -> m12, m14 -> m13, each fails 3-4 checks | yes |
| AC9 | "AC9": `status.showUntrackedFiles=no` and a suite that touches `new.txt` -> exit 5, nothing pushed. Mutant m14 (flag removed) fails 2 | yes |
| AC10 | "AC10": first push declined, suite makes `dist/fx` a nested repo; the re-run must not see its marker. Mutant m15 (`-fdx`) fails 1 | yes |
| AC11 | "AC11": skip-worktree edit and assume-unchanged edit -> exit 5, nothing pushed, message names skip-worktree. Mutant m16 (check dropped) fails 5 | yes |
| AC12 | Scratch clone of `../ebook-app` at `7e3901b` (read-only clone of its `.git`; no `.env.local`; the real app's `git status` is empty and HEAD unchanged). `merge-card.sh` run end to end against it, with its own scratch bare origin and a card branch `card/ac12-probe`: `npm ci`, `npm test` (246 pass, 0 fail), tree-clean check passed, exit 0, "merged and pushed", 2 m 39 s. No file appeared that the app does not ignore. Note for the first real merge: an earlier run under machine load of about 60 failed 6 `AC15` app tests (a 30 s timeout in one), so a real merge can truthfully end in exit 5 on a busy machine; that is the app's suite, not this card | yes, at 7e3901b |

Mutation results (copies of the factory directory with one edit each, the committed tests run on each; 25 mutants, 25 killed):
m01 push stderr dropped (1 check fails), m02 any merge failure called a conflict (3), m03 advice always says fix the card (3),
m04 lost races exit 6 (1), m05 no jitter (7), m06 fetch not retried (6), m07 loop fetch failure exit 1 (1), m08 no exit trap (2),
m09 `FACTORY_APP_MAIN` ignored (4), m10 `origin/HEAD` ignored (4), m11 main preferred over master (3), m12 no `done_merged` after the re-merge (3),
m13 fast-forward (4), m14 status obeys `showUntrackedFiles` (2), m15 `clean -fdx` (1), m16 no hidden-file check (5),
m17-m19 header and DoD text (1 each); cleanup.sh c01 merge/ stray again (7), c02 worktree.sh advice (6), c03 no stray child (1),
c04 no dirty guard (1), c05 unknown card unseen (1), c06 merge/ left behind (1).

## Review

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-29 (reviewer-code, fresh)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/cleanup.sh:65,75-93 | AC4 is fixed only for merge worktrees under this checkout's own `WT_ROOT/merge/`. A merge worktree made from another knowledge-repo checkout is at `ebook-app-wt/<other>/merge/<id>`, and it still gets the old wrong treatment. Each parallel session has its own checkout, and about 45 exist. | Checkout B runs merge-card.sh and it exits 5, keeping `wt/b/merge/c1`. The card later goes to done/ and checkout A runs cleanup. Report mode says `orphan: .../b/merge/c1` with `-> worktree.sh remove c1`. `--card c1 --apply` prints `WARN no worktree at .../wt/a/c1` and `branch card/c1 left in place: .../b/merge/c1 is still there`. The result is `findings: 1` in both modes, and it never clears. This is finding 5's failure, reached from a second checkout. |
| 2 | Low | factory/scripts/merge-card.sh:180,186 | The tree-clean check passes when git itself fails. An error from `git status` or `ls-files` gives empty output, and empty output passes the check. | The suite is `echo good > c1.txt && grep -q good c1.txt && printf garbage > "$(git rev-parse --git-dir)/index"`. Git prints `fatal: ... index file smaller than expected` twice, then the script says "merged ... and pushed" and exits 0. Origin gets `c1.txt=c1`, but the suite passed on `good`. It needs a hostile suite, the same class as AC11. |
| 3 | Low | merge-card.sh:117, header lines 39-41, definition-of-done.md:55 | Exit 1 promises "nothing done and nothing left behind". That is false when `worktree add` makes the worktree and then fails. | A `post-checkout` hook in the app repo exits 1 (for example git-lfs's hook with no git-lfs on PATH). The script prints `FAIL cannot make the merge worktree` and exits 1, but `git worktree list` shows `merge/c1` detached. A rerun refuses with "already exists", though it does print the remove command. |
| 4 | Low | factory/scripts/tests/merge-card.sh | Some behaviours have no check. Of my 7 mutants, 5 pass all 154 checks; 2 of the 5 are unimportant (below). | X10: the jitter is always exactly 0.1 s with no random part. Closers that collide would retry in step, which is the reason AC2 asked for jitter. X11: no wait between declined pushes. X32: a failed `reset --hard` or `clean -ffdx` before a suite run is ignored, so the run can start from a tree that was not cleaned (AC10's concern). The other 2 matter little: X8 (a signal's exit status becomes 7) and X41 (`-e /node_modules`, close to equivalent). |
| 5 | Low | merge-card.sh:47-49 vs definition-of-done.md:58 | The script header and the DoD do not describe exit 7 the same way. The header includes "git failed unexpectedly after the worktree was made"; the DoD leaves it out. | A closer reading only the DoD gets exit 7 from the `chmod a-w` case and finds none of the DoD's listed reasons (origin moved, fetch failed) in the output. |
| 6 | Low | merge-card.sh:174; card Pre-flight | (a) A suite that catches Ctrl-C and exits 130, as test runners do, is reported as a failure of the card. (b) The card's record is out of date. | (a) The run ends with exit 5 "install or suite failed" and the advice "fix card/c1". (b) The Pre-flight cites commits 7821a5df and 0a92507c, which do not exist after the rebase; the real ones are cf83c7ac and 5df216d1. It says 48 checks failed at the test-first commit; I measured 45 at cf83c7ac. It says board-scripts 752 ok; on the final tree it is 817. |

Notes: Tests on 8a83764d+, bash 3.2.57, git 2.31.1: all 9 tests exit 0 (board-scripts 817, merge-card 154, chain 151, session-identity 67, any-tool 122, known-issues-rule 18). Test-first holds (cf83c7ac fails 45). Invariants held: only fetch, worktree add/prune/remove touch the app repo; loops bounded; exits 0/1/4/5/6/7 reproduced; 6 concurrent closers x 4 rounds 24/24 exit 0, 37 races retried, nothing left. Prior scenarios hold (hook declines exit 6, trunk, no origin/HEAD exit 1, missing branch exit 1, odd ids exit 1, Ctrl-C 130, SIGTERM 143). cleanup.sh shows another card's live merge as live with findings 0. Not verified: AC12 against the real app.
````
- Round 2: not needed (round 1 PASS)

Closure: Passed. Findings 1-6(a) to `.m2-gathered`; 6(b) fixed at closure

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: gathered at the split of `p0f-64-closers-merge-in-own-worktree`.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: added AC9-AC12 from the f1 card round 1 (findings 2-4 verbatim, and the real-app check with its result).
- 2026-12-29 s-Prashants-MacBook-Pro-5f62ec3d: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-5f62ec3d: the checkout `knowledge-repo-p4-04` did not exist; cloned it from origin (same remote and ssh option as `knowledge-repo`). Tests committed first (cf83c7ac), fix 5df216d1 (ids after the rebase; the hashes first written here, 7821a5df and 0a92507c, no longer exist). All AC met; see Pre-flight.
- 2026-12-29 s-Prashants-MacBook-Pro-5f62ec3d: released to review/ (round 1). merge-card.sh + cleanup.sh fixes, AC1-AC12; see Pre-flight
- 2026-12-29 s-Prashants-MacBook-Pro-5f62ec3d: released to done/. Passed: round 1 VERDICT: PASS
