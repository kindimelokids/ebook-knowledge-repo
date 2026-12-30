---
id: p0f-67-faster-card-cycle.m10-post-review-merge-wait.f1-merge-up-vs-reviewer
title: Fix surviving finding — merge-up-vs-reviewer
phase: 0
agent: implementer
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/board/todo/p0f-67-faster-card-cycle.m11-merge-up-during-review.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-67-faster-card-cycle.m10-post-review-merge-wait
depth: 1
source: review of p0f-67-faster-card-cycle.m10-post-review-merge-wait round 2, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-6ecbcbef
claimed_at: 2026-12-31T02:35:10+0530
branch: 
---

# p0f-67-faster-card-cycle.m10-post-review-merge-wait.f1-merge-up-vs-reviewer — fix surviving finding: merge-up-vs-reviewer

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

Paste the reviewer's row and its concrete failure from `p0f-67-faster-card-cycle.m10-post-review-merge-wait`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

````
| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p0f-67-faster-card-cycle.m11-merge-up-during-review.md:8 (modules), :41-51 (AC1), :57-63 (AC3); factory/agents/reviewer-code.md:107-111; factory/standards/review-loop.md:116-117; ebook-app/.github/workflows/test.yml:10-13 | m11 merges into and pushes the branch, and the worktree, that the reviewer is grading at that moment. It does not settle this with the review side. AC1(a) merges in `WT_ROOT/<id>`, the "card's app worktree" in which the reviewer runs `pre-review.sh <id> <app-worktree> --tests`. reviewer-code.md:109-111 needs CI "Success on the head under review", and says "a missing or failed run is a High". review-loop.md:116-117 says "Success on the head sent to review". A merge-up push moves that head. test.yml:10-13 cancels any branch run still in progress. `release.sh` does not need CI Success before review (its CI check is only for `--merge`, release.sh:351-369), so the author's run may still be going when the push lands. AC3 puts one line, "the reviewer grades `main...card/<id>`", into DoD. The reviewer does not load DoD, and reviewer-code.md and review-loop.md are not m11 modules. So nobody tells the reviewer which head's run to read, or to grade in its own checkout. This is question 6: `--watch` and the reviewer fight over the same worktree and head. | Master moves at minute 3 of a review. `merge-up --watch` merges master into `WT_ROOT/<id>` and pushes H2. Possible results: (a) the reviewer's `--tests` run, already going, reads files from a half-merged tree; (b) the author's run on H1 gets cancelled, the head sent to review has no Success, and the reviewer records the checklist's High, so a FAIL wastes one of the card's two rounds; (c) the reviewer waits about 7 min for H2's run, which uses up the gain the card promised. No check is lost, because `merge-card.sh` still gates the push, but review rounds and the stated gain are. |
````

## Reproduction

```sh
# In ebook-app/.github/workflows/test.yml:10-13: a newer push to card/** cancels the run in progress.
sed -n 10,13p ../ebook-app/.github/workflows/test.yml
# reviewer-code.md:107-111 and review-loop.md:116-117 need CI Success on "the head under review" / "sent to review".
sed -n 107,111p factory/agents/reviewer-code.md; sed -n 116,117p factory/standards/review-loop.md
# m11 AC1(a) merges into WT_ROOT/<id> and pushes card/<id> while the card is in review/; AC3 tells only DoD.
grep -n "AC1\|(a)\|AC3\|grades" projects/ebook-generator/board/todo/p0f-67-faster-card-cycle.m11-merge-up-during-review.md
```

Observed 2026-12-31: m11, as filed, moves the reviewed head and the reviewer's worktree mid-review, and nothing on the review side says which head to grade or whose CI run to read.

## Acceptance criteria

- [ ] AC1 — m11's design no longer lets a merge-up change the head or worktree a reviewer is grading. Recommended option
  (owner-delegated 2026-12-31: recommended option): the reviewer grades a pinned head (the head sent to review, named in
  Pre-flight) in its own checkout, not in `WT_ROOT/<id>`; `merge-up.sh` pushes only between rounds (card not in
  `review/`, or the round's verdict recorded), or m11 names the head whose CI run the reviewer reads. m11's ACs say which,
  with a test case for it, and it states the gain that remains.
- [ ] AC2 — The class: every place that tells a reviewer which head and CI run to read (`reviewer-code.md` 107-111,
  `review-loop.md` 116-117, `pre-review.sh`'s app-worktree argument) is listed in m11, and m11's modules and `depends_on`
  cover each one it must change, or m11 says why it need not.
- [ ] AC3 — Re-running the reproduction's three steps on the updated m11 shows no case in which a merge-up during a round
  cancels the CI run of, or changes the files under, the head being graded.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p0f-67-faster-card-cycle.m11-merge-up-during-review.md` | the design to fix |
| `factory/agents/reviewer-code.md` lines 100-115 | what the reviewer reads |
| `factory/standards/review-loop.md` lines 110-120 | the CI rule for review |
| `projects/ebook-generator/board/done/p0f-67-faster-card-cycle.m10-post-review-merge-wait.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-67-faster-card-cycle.m10-post-review-merge-wait`
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: created by split.sh from p0f-67-faster-card-cycle.m10-post-review-merge-wait round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: filled in (finding verbatim, reproduction, ACs); reviewer-plan in all three places. m11 depends on this card. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
