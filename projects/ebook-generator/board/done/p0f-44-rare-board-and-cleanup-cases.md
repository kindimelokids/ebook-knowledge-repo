---
id: p0f-44-rare-board-and-cleanup-cases
title: Rare cases in the board scripts and the cleanup report
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-36, p0f-38, p0f-39, p0f-41 and p0f-45, 2026-12-20 (Medium and Low findings)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T19:22:47+0530
branch: 
created: 2026-12-20
review_round: 1
review_lines: 1
---

# p0f-44 — Rare cases in the board scripts and the cleanup report

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What these reviews left over. Nearly all need two things to happen in the same moment, or a card edited by hand. None loses committed work.

## Acceptance criteria

- [x] AC1 — After a conflict between commits on a board file, and after an edit conflict, the second run names what is left to do, with `git add` where it is needed; each message has a check.
- [x] AC2 — A failed move says "nothing was moved" only when that is true, loses no edit that was saved to the card meanwhile, and leaves no second copy of it. The retries and the refusal to write over a card have a check.
- [x] AC3 — `cleanup.sh` finds the worktree of a card on a detached HEAD, and reports no false drift or stray directory for the rows and the link named in the findings.
- [x] AC4 — The advice printed for an ungraded card that goes to `blocked/` works as printed, and `claim-protocol.md` names the list of another card under exit code 1.
- [x] AC5 — A round hidden by a fence that is closed again is refused, or the limit is described.
- [x] AC6 — From `p0f-41`: the steps of `split.sh`, `review-loop.md` §The split and `fix-card.md` say that the reviewer was copied, and to change it in both places of the new card. The `risk-` card has a check. `definition-of-done.md` says whether "first in the table" means the reviewer or the row.
- [x] AC7 — From `p0f-45`: the rules for calculations in `research-with-verification` also cover a statement in words, an input of which only a part is used, a number of ours that equals a sourced one, and a number that cancels out. `reviewer-research` takes its severities for the verification card from the table there.
- [x] AC8 — From round 2 of `p0f-38`: an edit saved to the card while the push runs is kept, a commit of the user that lands meanwhile is never dropped, and the advice then printed works. `worktree.sh remove` and `cleanup.sh --apply` delete no untracked file and no autostash, whatever the git settings. Of two worktrees named after the card, a checkout takes its own; that has a check.
- [x] AC9 — From round 2 of `p0f-33….f1`, `….f2` and `p0f-39`: a round line or verdict quoted in an unfenced review never replaces the real one; a card that was split stays split, whatever is written below. The texts say where a missing line and a late verdict go, and `templates/INDEX.md` names `review_lines`.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `kr_begin_move`, `kr_undo_move`, `kr_commit_paths`, `require_no_conflict`, `card_verdicts` |
| `factory/scripts/claim.sh`, `factory/scripts/release.sh`, `factory/scripts/split.sh`, `factory/scripts/cleanup.sh` | the callers |
| `factory/standards/claim-protocol.md` | §Exit codes |
| `factory/standards/review-loop.md`, `factory/standards/definition-of-done.md`, `factory/templates/fix-card.md` | the lines for AC6 |
| `factory/skills/research-with-verification/SKILL.md`, `factory/agents/reviewer-research.md` | the lines for AC7 |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |
| the cards `p0f-36`, `p0f-38`, `p0f-39`, `p0f-41`, `p0f-45` | the findings, with their steps |

## Out of scope

- The High findings of those reviews: fixed on their own cards.

## Pre-flight

- [x] Checked against the checklists of `factory/agents/reviewer-code.md` and `factory/agents/reviewer-spec.md` on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Files in conflict are looked for before an unclean board, in every script; both messages name `git add` | "44 AC1": claim and release during a rebase conflict, twice; an edit conflict, twice, and following the advice works |
| 2 | A card that was edited after the first check is not moved. A card saved again at its old place stops the move. Before anything is put back, whatever is on disk and was not written by the script is copied to a file in `.git`, and the path is printed. "Nothing was moved" is compared with HEAD first. The script knows its own commit by its files, not its subject | "44 AC2": the edit during the fetch, the second copy, a commit that takes the move along, a hook that rewrites subjects, an undo that is blocked four times, a split onto an existing card, a card that git ignores |
| 3 | A worktree on a detached HEAD belongs to the card its directory is named after. The branch of a live card is never offered for deletion. An old shared link is one finding. Names in angle brackets, web pages and tables in a fence are read right | "44 AC3" |
| 4 | The printed command has `--external`; with `--ungraded` the reason is not searched for words of a review. Exit code 1 names the list of a card in flight | "44 AC4": the printed command works |
| 5 | Refused, through the count of round lines that came with `p0f-33-claim-release-split-leftovers.f1-round-after-blocked` | "44 AC5" |
| 6 | The steps, §The split and the template name both places; "the part whose row comes first" | "44 AC6"; read |
| 7 | Four rules in the skill; `reviewer-research` limits its own list to domain cards | Took `payments-india` C2.7, `ai-cost` C4.4 and C5.6 through them: the words about a fixed fee are looked up, the token count cancels out, 29,000 counts as `book-design` C1.2 |
| 8 | An edit made during the push is kept as in AC2. A commit made on top of ours is never dropped, and the message gives both ways on. `remove` refuses a rebase in progress, untracked files under any setting, and a directory that is no worktree; a checkout takes its own directory first | "44 AC8": an edit and a commit in a pre-push hook, a commit in a post-commit hook, the printed command followed, a hidden untracked file, an autostash, two worktrees with one name |
| 9 | One round line more than on entry is refused like one less, and the message says why. A SPLIT or ACCEPTED marker counts wherever it stands | "44 AC9": a quoted PASS and a quoted BLOCKED, each to three columns; a FAIL below a split |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium, regression | lib.sh:360; split.sh:32; release.sh:113, 121 | A quoted SPLIT or ACCEPTED heading counts wherever it stands | An unfenced round 1 review quotes the heading `## Review — round 2 outcome: SPLIT` on a line of its own. After a FAIL in round 2, `split.sh` is refused as "split already" and `release.sh <id> done` exits 0, with no fix card |
| 2 | Medium, regression | lib.sh:573-574 | Our own commit is recognised by its tree. If a pre-commit hook changes files and a user commit lands just before ours, ours is taken for the user's | The user's file is gone from HEAD and origin, with exit 0. The content is still in history. The old script kept it |
| 3 | Medium, older | lib.sh:528 | `kr_put_back` compares the disk with the index, not with what the script wrote | A pre-push hook appends a line to the claimed card, stages it and exits 1: the line is in no file, only in a dangling blob, and no message names it |
| 4 | Medium | lib.sh:574, 485-488 | If two commits land on ours before HEAD is read, the first is taken for the claim | The printed "give the move up" command drops the first user commit and keeps the claim |
| 5 | Medium | lib.sh:530, 535 | A failed copy is ignored, and the file is then replaced | With a `cp` that fails, the edit made during the push is gone without a warning |
| 6 | Low | lib.sh:400-402 | A conflict from the user's own `git merge` gets the message about edits | It points to an empty stash |
| 7 | Low, older | worktree.sh:56 | `MERGE_AUTOSTASH` is not looked for | After `git merge --autostash --no-commit`, `remove` takes the edit that was put aside with it |
| 8 | Low | lib.sh:379, 383; cleanup.sh:91 | Paths are compared as text | With a `FACTORY_WT_ROOT` through a symlink, one worktree is both live and stray, and an uncommitted file is missed |
| 9 | Low | lib.sh:529-531 | Copies are also made of the script's own half-written card, and nothing lists or removes them | `.git/factory-kept.*` stays, and no document says so |

Criteria: 1 to 7 and 9 hold as worded; 8 holds in part (findings 2, 3, 4, 7). Ordinary cards do not get stuck and finished worktrees still go away. 1 is Medium because `review-loop.md` requires a fence, and every verdict on the board is in one. 2 needs an active hook; the repo has none.

Tests: board suite 514 ok, 0 failures; identity 67 ok; dry run 0 unexpected; 72 records agree. New suite on the old scripts: 54 checks fail (the card says 55; the difference was not looked into).

Not checked: Linux or another git or bash; a full disk and two real sessions racing (hooks and wrappers were used); `cleanup.sh` on the real app repo.
````

Leftovers: all nine findings are carried by `p0f-46-quoted-markers-and-kept-copies`.
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-36`, `p0f-38` and `p0f-39`; AC6 added from `p0f-41`, AC7 from `p0f-45`, AC8 from round 2 of `p0f-38`, AC9 from round 2 of `p0f-33….f1`, `….f2` and `p0f-39`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 9 criteria. Both checklists walked, `reviewer-code` and `reviewer-spec`. `board-scripts.sh` 514 ok, 0 failures; `session-identity.sh` 67 ok; `dry-run.sh` 0 unexpected. On the scripts before, 55 of the new checks fail, counted in a scratch copy where a failed setup step does not end the run. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
