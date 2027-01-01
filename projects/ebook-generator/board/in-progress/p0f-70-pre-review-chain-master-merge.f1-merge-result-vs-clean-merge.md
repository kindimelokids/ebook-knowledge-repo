---
id: p0f-70-pre-review-chain-master-merge.f1-merge-result-vs-clean-merge
title: Fix surviving finding — f1-merge-result-vs-clean-merge
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/pre-review.sh, factory/scripts/tests/pre-review.sh]
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-70-pre-review-chain-master-merge
depth: 1
source: review of p0f-70-pre-review-chain-master-merge round 2, 2027-01-02
created: 2027-01-02
claimed_by: s-Prashants-MacBook-Pro-71328593
claimed_at: 2027-01-02T03:53:00+0530
branch: 
---

# p0f-70-pre-review-chain-master-merge.f1-merge-result-vs-clean-merge — fix surviving finding: f1-merge-result-vs-clean-merge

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

Paste the reviewer's row and its concrete failure from `p0f-70-pre-review-chain-master-merge`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | factory/scripts/pre-review.sh, the merge-commit loop under `changed=` (about lines 131-137: `git diff "$mc^2" "$mc"` grepped against `git diff "$mc^1" "$mc"`), and the header's "Known limit" | M2 fixes one thing and regresses another. A file now counts as the card's when the merge commit's result differs from both parents. On a chain card the tip holds the unmerged parent's work, which master lacks. So a file that the chain parent changed (tip vs master) and that master also changed in another hunk differs from both parents. It is pinned on the card although the card never touched it. The header's Known limit says only "a hunk master made in a file the **card** also changed". This file was changed by the chain parent, not the card. The tests pin only files the card itself wrote. None covers a file the tip and master both changed. | Reproduced in a scratch copy, on the real chain card `p6-f05-07-lay-out-picture-book.f1-worksheet-item-text`. Tip 8771a81 already changes `src/modules/languages/catalogue/f05/en.ts`. I put one master commit on top of it that appends a line to the end of that file. The branch is the tip plus a `--no-ff` merge of origin/master and has **no own commit**. The result is `FAIL (a) src/modules/languages/catalogue/f05/en.ts is not under any of the card's modules` and `FAIL pre-review ... 1 problem(s)`. With the script one commit older (bae64762^), the same branch gives `PASS (a)`. The same false pin feeds (d), the review tier and the test selection. Merging master twice (own commits between the merges) gives the same single false FAIL. A shared catalogue file like this is one master touches often. The card was filed to stop exactly this kind of false FAIL, and AC1 ("(a) lists no file that only the merge brought") is broken. Two weaker cases of the same rule: (1) an octopus merge with master not as second parent (`git merge other origin/master`) pins every master file, 26 false problems and `REVIEW full (effort xhigh)` in my run; (2) the rule compares only against `mc^2`. |

## Reproduction

```sh
# in a throwaway app repo: a chain tip T that changes en.ts; master changes en.ts in another hunk;
# the card's branch = T plus `git merge --no-ff origin/master`, no own commit
factory/scripts/pre-review.sh <chain card> <worktree>
```

Observed 2027-01-02: `FAIL (a) <en.ts> is not under any of the card's modules` and `FAIL pre-review: 1 problem(s)`; with the script one commit older (bae64762^) the same branch gives `PASS (a)`. Cause: the merge-commit rule counts a file as the card's when it differs from both parents, and a file the tip and master both changed does.

## Acceptance criteria

- [ ] AC1 — A file counts as the card's through a merge commit only when the merge's result for it differs from what a clean 3-way
      merge of the parents would give (`git merge-file -p`: ours = `mc^1` blob, base = merge-base of `mc^1` and the other parent,
      theirs = that parent's blob; a conflicting clean merge counts the file as the card's; every parent after the first is
      merged in turn, so an octopus is handled). The reproduction now gives `PASS (a)`. (Owner-delegated 2027-01-02.)
- [ ] AC2 — Round 1's case (a file added in the merge commit, with a TODO) and a hand-resolved conflict still count as the card's;
      an octopus merge with master not second pins no master file; two merges of master pin none.
- [ ] AC3 — Each case is a check in `factory/scripts/tests/pre-review.sh` that fails without the fix; the header's Known limit
      is updated; all 12 `factory/scripts/tests/*.sh` pass one at a time under /bin/bash 3.2.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/pre-review.sh` | the merge-commit loop under `changed=` |
| `factory/scripts/tests/pre-review.sh` | the p0f-70 section |
| `projects/ebook-generator/board/done/p0f-70-pre-review-chain-master-merge.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | <file:line, or the command and its result> | <yes/no> |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-70-pre-review-chain-master-merge`
- Round 2: pending — fresh

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-71328593: created by split.sh from p0f-70-pre-review-chain-master-merge round 2 (depth 1).
- 2027-01-02 s-Prashants-MacBook-Pro-71328593: claimed.
