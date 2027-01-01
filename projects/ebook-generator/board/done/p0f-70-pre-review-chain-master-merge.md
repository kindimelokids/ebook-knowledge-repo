---
id: p0f-70-pre-review-chain-master-merge
title: "pre-review: on a chain card that merged origin/master, leave out the files and commits the merge brought"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/pre-review.sh, factory/scripts/tests/pre-review.sh]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-71328593
claimed_at: 2027-01-02T00:38:32+0530
branch: 
created: 2027-01-02
review_round: 2
review_lines: 1
---

# p0f-70-pre-review-chain-master-merge — pre-review: on a chain card that merged origin/master, leave out the files and commits the merge brought

## INDEX
1. [Goal](#goal)
2. [Finding](#finding)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

On a split-code chain card, `pre-review.sh` reads the card's diff from the chain's tip (`chain.sh --tip`). When the card's
branch has merged origin/master (the start brief's way to bring a branch up to date, as force-pushing is never allowed), the
files and commits that merge brought are read as the card's. Make checks (a) modules and (c) tests-first, and the test
selection and AC evidence that read the same range, leave out what a merge of origin/master brought, so a chain card that
merged master gets a true verdict.

## Finding

Round 1 of `p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts` (PASS), the reviewer's Notes, the point on pre-review
(the coordinator's "point 3"), verbatim:

> - Pre-review (a) confirmed: the 16 files are exactly the master merge 71645df; (t) all 8 files pass at load ≤30.

and its Low 4, verbatim:

> | 4 | Low | card §Pre-flight, the note on pre-review's FAILs | It cites split-code-cards.md §Starting a chain card for "a FAIL not from the card's own work is noted, not fixed". That section says nothing of the kind. | A reader who follows the citation finds no such rule. |

Observed 2026-12-31 on that card (ebook-app `card/p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts` at `5422b12`, base
the chain tip `d478953`, master merged in `71645df`):
- (a): 16 `FAIL (a) <file> is not under any of the card's modules`, exactly `git diff --name-only 71645df^1 71645df`
  (`src/modules/layout/*`, `src/modules/render/*`, `src/modules/languages/catalogue/f05/*`, three master tests and two helpers).
- (c): `PASS (c) a test-only commit (1acb486) precedes the first commit that touches src/ (178c20e)`: both are master's commits
  (`--no-merges "$base..HEAD"` walks into the merged side), so a card whose own first commit touched `src/` could pass.
- the AC table's evidence named master's tests for AC2 (`test/layout-how-to.test.ts:156`, `test/render-how-to.test.ts:67`).
The card's verdict was FAIL with 24 problems, none of them the card's; the verdict could only be explained by hand in Pre-flight.

## Acceptance criteria

- [ ] AC1 (not met for M2, the merge-commit rule: a file the chain tip and master both changed is pinned on the card; fixed in `p0f-70-pre-review-chain-master-merge.f1-merge-result-vs-clean-merge`) — Given a chain card whose branch merged origin/master after its tip, when `pre-review.sh` runs, then (a) lists no file
      that only the merge brought, and still flags a file outside the card's modules that the card's own commits changed.
- [x] AC2 — Given the same branch, then (c) reads only the card's own commits (not the merged side's), and still fails a card
      whose own first commit touches `src/` with no test commit before it.
- [x] AC3 — The `--tests` selection and the `--write` AC evidence read the same range as (a) and (c), so a test that only master's
      merge changed is neither "the card's test" nor named as its evidence.
- [x] AC4 — A card not in a chain, and a chain card that never merged master, get the same output as before (regression).
- [x] AC5 — `factory/scripts/tests/pre-review.sh` covers AC1-AC4 with a throwaway repo, and every `factory/scripts/tests/*.sh`
      passes under /bin/bash 3.2, run one at a time.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/pre-review.sh` | the checks, the base (`chain.sh --tip`), `changed`, (c)'s `--no-merges "$base..HEAD"` walk, `mine` |
| `factory/scripts/tests/pre-review.sh` | the tests to extend |
| `factory/standards/split-code-cards.md` §Starting a chain card, §The base check | what the base is and why (read only) |

## Out of scope

- Changing how a chain card's base is chosen (`chain.sh --tip`), or the start brief's merge-not-rebase rule.
- The (t) failures under machine load (a test-run matter, not the range).

## Pre-flight

- [x] Checked against the checklist on 2027-01-02, 1 item fixed (the (d) and review-tier cases were untested: added, with their mutants).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `factory/scripts/tests/pre-review.sh` p0f-70 AC1 (a) names no file the master merge brought; ... a file the card's own commit put outside the modules is flagged; (d) and REVIEW light ignore master's TODO and 250 lines | yes |
| AC2 | same file, p0f-70 AC2 (c) passes on the card's own test commit; (c) fails when the own first commit touches src/ and master's test-only commit is merged | yes |
| AC3 | same file, p0f-70 AC3 the AC table names the card's own test, not master's `mast-ac.test.ts`; the far test master changed is not run | yes |
| AC4 | same file, p0f-70 AC4 a chain card that never merged master, and a non-chain card that merged master, read as before; the 600+ older checks still pass | yes |
| AC5 | all 12 `factory/scripts/tests/*.sh` run one at a time under /bin/bash 3.2: 0 failures (any-tool 158 ok, board-scripts 1035, chain 230, dry-run 0 checks exit 0, fold-scope 69, gate-records 1, known-issues-rule 24, merge-card 447, pending-rule 35, pre-review 635, session-identity 67, worktree-base 26) | yes |

Red first: with the old script the 14 new checks gave 9 FAIL (commit 939749ee); green at 88f61e9f.
Approach: git 2.31 has no `merge-tree --write-tree`, so the card's files are the files its own commits (`HEAD ^tip ^M`, M = `merge-base HEAD main`) touched, intersected with the tip-to-HEAD diff.
Known limit: a hunk master made in a file the card also changed is still read as the card's.
- Mutant: pre-review.sh `OWN=(HEAD "^$base" "^$M")` -> `("$base..HEAD")`, killed by tests/pre-review.sh p0f-70 AC2 (c) fails / AC1 (a) (11 checks).
- Mutant: pre-review.sh own-file filter of `changed` removed, killed by p0f-70 AC1 (a) names no file the master merge brought (8 checks).
- Mutant: `mine` read from `$base..HEAD`, killed by p0f-70 AC3 ... and not master's test.
- Mutant: (d) path list left as `src test tests` in merged mode, killed by p0f-70 AC1 (d) reads no TODO that master's side added.
- Mutant: numstat left unrestricted, killed by p0f-70 AC1 the review tier counts no source line master's side added.
- Mutant: `! g merge-base --is-ancestor` negation dropped (detects a merge when none), killed by p0f-70 AC4 a chain card that never merged master (and 11 others).
- Round 2 (fixes of round 1: H1, M2, L3), red first at 19b938b9 (13 FAIL), fixed at the next commit. H1: the `[ n -gt 0 ] && g diff` lists inside `$( )` on the (d) and `srclines` lines are now `if` blocks; no other `&&` list sits inside a `$( )` (grep). M2: a merge commit's files that differ from both its first parent and its master side (second parent) are the card's; the header's Known limit says so. L3: a NOTE check.
- Mutant: pre-review.sh merge-commit filter `grep -Fxf vs2` dropped (master's files counted), killed by tests/pre-review.sh p0f-70 r1 M2 "a master file is still not named" (and 18 more).
- Mutant: pre-review.sh merge-commit loop emptied, killed by p0f-70 r1 M2 "a file added in the merge commit is the card's" (3).
- Mutant: pre-review.sh NOTE line removed, killed by p0f-70 r1 L3.
- Mutant: pre-review.sh (d) guard `if true`, killed by p0f-70 r1 H1 "own files all outside src/test/tests" and "no own commit" (10).
- Round 2 test run, all 12 `factory/scripts/tests/*.sh` one at a time under /bin/bash 3.2, 0 failures: any-tool 158, board-scripts 1046, chain 230, dry-run exit 0, fold-scope 69, gate-records 1, known-issues-rule 24, merge-card 467, pending-rule 35, pre-review 656, session-identity 67, worktree-base 26.
- Equivalent mutant: `DIFFR=("$base" HEAD)` -> `("$base...HEAD")`: the tip is an ancestor of HEAD, so both name the same diff.

## Review

- Round 1:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/pre-review.sh, (d) `hits="$([ "${#dpaths[@]}" -gt 0 ] && g diff ...)"`, and the `srclines="$([ -z "$M" ] \|\| [ "${#spaths[@]}" -gt 0 ] && g diff ...)"` line | In merged mode (`M` set), `dpaths` holds only the card's own files under src/, test/ or tests/. When there are none, the `[ 0 -gt 0 ] && ...` list returns 1. lib.sh sets `set -euo pipefail`, so the assignment aborts the script. The same pattern is on the `srclines` line. Nothing is printed and there is no `OK` or `FAIL` summary line. The exit code is 1. The abort is silent, with no error text. The new tests never cover a merged card with no own src/test/tests file. | Scratch run, app clone, chain card `p6-f05-07-lay-out-picture-book.f1-worksheet-item-text`. The card's own commit adds `demo/readme.txt`, and I added `demo` to the card's modules. The branch then merges origin/master (cb63c4d). Output stops after `PASS (c)`. There is no (d), (e), (t) or REVIEW line and no verdict, and rc=1. `bash -x` ends at `[ 0 -gt 0 ]` then `hits=`. The same silent abort happens for a fresh chain card that merged master and has no own commit yet. I reproduced it on p6-f03-15's f1 card with origin/master at 5422b12. The same branch without a master merge runs all checks. A card with a clean (a) gets a false "failed" exit and no REVIEW tier line. |
| 2 | Medium | factory/scripts/pre-review.sh, own-file filter (`git log --no-merges --name-only`) and header "Known limit" | A merge commit's own changes are read as nobody's. `--no-merges` skips the merge commit, and `HEAD ^tip ^M` also excludes master's side. Anything added only in the merge commit is dropped by the intersect filter. The header names only "hunks master made in a file the card also changed". | Scratch run: the card's own commit is a test edit. I then ran `git merge --no-commit origin/master`, added `src/modules/payments/evil.ts` with a TODO, and committed. Every check passed: (a), (c), (d) and `REVIEW light (effort medium): 0 changed source lines`. That is a payment-named path outside the modules with a TODO, at the light tier. Contrived, and a conflict resolution in a file the card touched is still read. But a hand-resolved conflict in a file only the parent's commits touched is hidden. |
| 3 | Low | factory/scripts/tests/pre-review.sh, p0f-70 block (lines ~958-1014) | The `NOTE origin/master was merged ...` line has no check. The header and card promise "a NOTE line says it". | Delete the `[ -z "$M" ] \|\| emit "NOTE ..."` line. All 633 checks still pass. |

Lessons: 1 → class 1; 1 → class 9

Notes:
- Real chain cases: the worksheet card's own test-only commit now passes (a), (c), (d), (e) with no master files; the rebuilt p6-f03-15 f1 chain passes (a), (c), (d), exit 0.
- A card editing a file master also touched is still flagged; the one real hide is finding 2.
- Non-chain and no-merge cards read as before.
- pre-review.sh self-test 633 ok, 0 failures under /bin/bash 3.2.
- The fix needs a test for an empty own-file set, and the same guard on the srclines line.
````

- Round 2:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/pre-review.sh, the merge-commit loop under `changed=` (about lines 131-137: `git diff "$mc^2" "$mc"` grepped against `git diff "$mc^1" "$mc"`), and the header's "Known limit" | M2 fixes one thing and regresses another. A file now counts as the card's when the merge commit's result differs from both parents. On a chain card the tip holds the unmerged parent's work, which master lacks. So a file that the chain parent changed (tip vs master) and that master also changed in another hunk differs from both parents. It is pinned on the card although the card never touched it. The header's Known limit says only "a hunk master made in a file the **card** also changed". This file was changed by the chain parent, not the card. The tests pin only files the card itself wrote. None covers a file the tip and master both changed. | Reproduced in a scratch copy, on the real chain card `p6-f05-07-lay-out-picture-book.f1-worksheet-item-text`. Tip 8771a81 already changes `src/modules/languages/catalogue/f05/en.ts`. I put one master commit on top of it that appends a line to the end of that file. The branch is the tip plus a `--no-ff` merge of origin/master and has **no own commit**. The result is `FAIL (a) src/modules/languages/catalogue/f05/en.ts is not under any of the card's modules` and `FAIL pre-review ... 1 problem(s)`. With the script one commit older (bae64762^), the same branch gives `PASS (a)`. The same false pin feeds (d), the review tier and the test selection. Merging master twice (own commits between the merges) gives the same single false FAIL. A shared catalogue file like this is one master touches often. The card was filed to stop exactly this kind of false FAIL, and AC1 ("(a) lists no file that only the merge brought") is broken. Two weaker cases of the same rule: (1) an octopus merge with master not as second parent (`git merge other origin/master`) pins every master file, 26 false problems and `REVIEW full (effort xhigh)` in my run; (2) the rule compares only against `mc^2`. |

Lessons: 1 → class 9

Notes:
- H1 is fixed: both round 1 abort shapes now print (a) to (e), REVIEW light, OK, exit 0.
- No `set -e` trap is left in any `$( )`, list, function end or piped group.
- M2 against the asked cases: own commit plus clean merge and two merges of master pin no master files; a conflict resolution or file added in the merge commit is counted as the card's; `--no-ff` fine; octopus wrong only when master is not the second parent.
- Real chain card at fa94882: NOTE line, PASS (a) to (e), REVIEW light, OK, exit 0, 31 test files.
- pre-review.sh self-test 656 ok, 0 failures.
````

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: filed from round 1 of `p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts`
  (the reviewer's Notes on pre-review, and Low 4), on the coordinator's instruction.
- 2027-01-02 s-Prashants-MacBook-Pro-71328593: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-71328593: released to review/ (round 1). 
- 2027-01-02 s-Prashants-MacBook-Pro-71328593: released to in-progress/. 
- 2027-01-02 s-Prashants-MacBook-Pro-71328593: released to review/ (round 2). 

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| f1-merge-result-vs-clean-merge | `p0f-70-pre-review-chain-master-merge.f1-merge-result-vs-clean-merge` |

See standards/review-loop.md#the-split.
- 2027-01-02 s-Prashants-MacBook-Pro-71328593: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2027-01-02 s-Prashants-MacBook-Pro-71328593: released to done/. round 2 split into 1 fix card(s)
