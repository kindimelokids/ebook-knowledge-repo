---
id: p0f-64-closers-merge-in-own-worktree.m1-gathered
title: "merge-card.sh: keep failure reasons, treat lost races as retries, pick main right, cleanup sees merge worktrees, declare the indexes"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh, factory/scripts/cleanup.sh, factory/INDEX.md, factory/standards/INDEX.md, factory/standards/definition-of-done.md]
depends_on: [p0f-64-closers-merge-in-own-worktree.f1-suite-leaves-tree-clean]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-5f62ec3d
claimed_at: 2026-12-29T19:38:44+0530
branch: 
created: 2026-12-29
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

- [ ] AC1 — Finding 2 (Medium), verbatim. `merge-card.sh:90,114,84`: The reason for a failure is thrown away, and the "resume" advice blames the card. Push stderr goes to `2>/dev/null` and merge output to `>/dev/null 2>&1`. Any failed merge is reported as "merge conflict". Every kept worktree says "fix card/<id>".
  Concrete failure: A pre-receive hook printing `protected branch: master requires review`: exit 6, the message is never shown, and the suite ran 3 times although origin never moved. With `commit.gpgsign=true` and signing failing: exit 4 "merge conflict" with no conflict (`git status` shows `A c1.txt`), and the advice is "fix card/c1".
- [ ] AC2 — Finding 3 (Medium), verbatim. `merge-card.sh:117,119`: Normal contention between closers, the race this card exists for, ends as a failure. After 3 lost races it exits 6, and the header attributes exit 6 to "a hook, or protection on main". Concurrent fetches in the shared app repo collide on a ref lock, and the run exits 1 with the worktree kept. The DoD says exit 1 is "nothing done".
  Concrete failure: 6 closers at once on 6 cards, 4 rounds: 9 of 24 runs exited 6 and 1 exited 1. That one printed `error: cannot lock ref 'refs/remotes/origin/master'` and `WARN cannot fetch origin`. Each says "fix card/<id>". Nothing wrong was pushed, and the shared checkout was unchanged.
- [ ] AC3 — Finding 4 (Medium), verbatim. `merge-card.sh:56-65`: How it picks the main branch is untested, and it prefers `main` over `master`.
  Concrete failure: With no `refs/remotes/origin/HEAD` (an app repo made with `git init` plus `remote add`) and origin holding both `main` (stale) and `master`: "merged card/c1 into main ... and pushed", exit 0, and master does not have the card. Mutants that ignore `FACTORY_APP_MAIN` (m10) and `origin/HEAD` (m11) each pass all 51 checks. I did not check whether `../ebook-app` has an `origin/HEAD`.
- [ ] AC4 — Finding 5 (Medium), verbatim. `merge-card.sh:10-11 (with cleanup.sh:85-96)`: `cleanup.sh` sees the leftovers, but what it says about them is wrong. While any merge worktree exists, the parent `WT_ROOT/merge` is reported as `stray` and counted as a finding. So another closer's live merge blocks this closer's DoD step 5 "stop only when findings: 0". The handoff log says the parent "never shows as stray"; that holds only while `merge/` is empty. For a card in `done/`, the advice `worktree.sh remove <id>` cannot remove it.
  Concrete failure: Card in done/, kept merge worktree: `cleanup.sh --card c1 --apply` prints `WARN no worktree at .../wt/c1` and `branch card/c1 left in place: .../wt/merge/c1 is still there`. Report mode still shows `orphan ... -> worktree.sh remove c1` and `stray: .../wt/merge`: `findings: 2`, and they never clear.
- [ ] AC5 — Finding 6 (Medium), verbatim. `factory/INDEX.md, factory/standards/INDEX.md`: Both indexes are edited, but the card's `modules` list neither. Critical by default; graded Medium because the rows only add lines, `board-scripts.sh` check 16 requires them, and no session that declares either file is working now.
  Concrete failure: `p0f-50-any-tool-doc-leftovers` (todo/) declares `factory/INDEX.md`. `claim.sh` would not hold it while this card is still open.
- [ ] AC6 — Finding 7 (Low), verbatim. `merge-card.sh:123,90`: Two behaviours have no check. If origin moved and the re-merge finds the card already merged, the script exits 0; and the merge is made with `--no-ff`.
  Concrete failure: Mutant m13 (drop `done_merged` after the re-merge) passes all 51 checks. With it, a rival landing the same card turns exit 0 into exit 4 "merge conflict". Mutant m14 (fast-forward instead of `--no-ff`) passes too.
- [ ] AC7 — Finding 8 (Low), verbatim. `merge-card.sh:123,90; definition-of-done.md:56`: Exit 1 is described as "nothing done ... left alone". But the fetch failure in the retry loop (`keep 1`) and any `set -e` failure after the worktree is made keep a worktree. The header says only fetch, worktree add and prune run against the app repo, but `worktree remove --force` (line 97) does too.
  Concrete failure: A closer reads exit 1 as nothing to clean up. The rerun then refuses with "already exists", which does say how to recover.
- [ ] AC8 — `tests/merge-card.sh` and `board-scripts.sh` pass; each survivor mutant the reviewer named (m10, m11, m13, m14) now fails a test.
- [ ] AC9 — From `.f1-suite-leaves-tree-clean` round 1, finding 2 (Medium), verbatim. `factory/scripts/merge-card.sh:107`: `git status --porcelain` obeys the `status.showUntrackedFiles` setting. When it is `no`, the untracked-file check is silently off, though the header says "the tree must be clean".
  Concrete failure: Set `status.showUntrackedFiles=no` in the app repo (or in `~/.gitconfig`; it is not set on this machine) and use the suite `touch new.txt`. The run exits 0, says "merged and pushed", and origin moves. A suite that writes a generated, non-ignored file and then reads it passes, but the pushed tree does not contain that file.
- [ ] AC10 — From `.f1-suite-leaves-tree-clean` round 1, finding 3 (Medium), verbatim. `factory/scripts/merge-card.sh:100`: `clean -fdx` with a single `-f` skips nested git repos, even inside ignored directories. So "each suite run starts from a clean checkout of the merge commit" is not always true.
  Concrete failure: The first push is declined and origin has not moved. On run 1 the suite runs `git -C dist/fx init` (dist/ is ignored), touches `dist/fx/marker` and exits 0. On run 2 it passes only if the marker exists. Result: exit 0, pushed. Run 2 passed only because of what run 1 left behind.
- [ ] AC11 — From `.f1-suite-leaves-tree-clean` round 1, finding 4 (Low), verbatim. `factory/scripts/merge-card.sh:100,107`: A file the suite marks skip-worktree is hidden from the status check and survives `reset --hard`.
  Concrete failure: Run 1: `git update-index --skip-worktree c1.txt; echo good > c1.txt`, exit 0. After a declined push, run 2 sees `good`; exit 0, and origin gets `c1.txt=bad`. This needs a deliberately hostile suite. (With assume-unchanged instead, `reset --hard` does restore the file; I checked.)
- [ ] AC12 — From the f1 reviewer's notes: the real app's `npm ci && npm test` leaves no non-ignored file, so the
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: gathered at the split of `p0f-64-closers-merge-in-own-worktree`.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: added AC9-AC12 from the f1 card round 1 (findings 2-4 verbatim, and the real-app check with its result).
- 2026-12-29 s-Prashants-MacBook-Pro-5f62ec3d: claimed.
