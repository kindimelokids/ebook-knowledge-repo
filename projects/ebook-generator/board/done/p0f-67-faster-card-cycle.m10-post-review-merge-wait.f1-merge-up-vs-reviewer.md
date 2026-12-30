---
id: p0f-67-faster-card-cycle.m10-post-review-merge-wait.f1-merge-up-vs-reviewer
title: Fix surviving finding — merge-up-vs-reviewer
phase: 0
agent: implementer
reviewer: reviewer-plan
status: done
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
review_round: 1
review_lines: 1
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

- [x] AC1 — m11's design no longer lets a merge-up change the head or worktree a reviewer is grading. Recommended option
  (owner-delegated 2026-12-31: recommended option): the reviewer grades a pinned head (the head sent to review, named in
  Pre-flight) in its own checkout, not in `WT_ROOT/<id>`; `merge-up.sh` pushes only between rounds (card not in
  `review/`, or the round's verdict recorded), or m11 names the head whose CI run the reviewer reads. m11's ACs say which,
  with a test case for it, and it states the gain that remains.
- [x] AC2 — The class: every place that tells a reviewer which head and CI run to read (`reviewer-code.md` 107-111,
  `review-loop.md` 116-117, `pre-review.sh`'s app-worktree argument) is listed in m11, and m11's modules and `depends_on`
  cover each one it must change, or m11 says why it need not.
- [x] AC3 — Re-running the reproduction's three steps on the updated m11 shows no case in which a merge-up during a round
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

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-31, 2 items fixed: m11's `Files to load`
  had a `board/*/` glob, now the exact `done/` path; the `release.sh` line range was off, now 355-370 (re-read with grep).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | m11 §Design "Chosen": during review `merge-up.sh` pushes only `ci-scratch/<id>`, made in a scratch worktree; `card/<id>` moves only in `--land`, which exits 1 unless lib.sh `this_round` reads PASS (m11 AC1 (g)). Every AC1 case checks `card/<id>` and `WT_ROOT/<id>` unchanged (m11 AC1 intro, (a), (c), (f)). Why this, not "push only between rounds": §Design (one-round cards would gain about 0). Gain stated: §Design "Gain, restated" | Met |
| AC2 | m11 §Design table: `reviewer-code.md:107-111`, `review-loop.md:116-117` (edited, m11 AC4, both added to `modules:`), `pre-review.sh`'s `<app-worktree>` and the `release.sh:367`/`merge-card.sh:176` hints (no change, with the reason). Open holders, from `grep -H "^modules:" board/{todo,in-progress,review}/*`: `review-loop.md` by p0f-54.m1, p0f-55.m3, f2-round2-merge-path and p0f-68; `reviewer-code.md` by p0f-68 and p0f-54.m1 (`factory/agents`). All are in m11's `depends_on` | Met |
| AC3 | Reproduction re-run 2026-12-31. Step 1: `test.yml:10-13`, concurrency `test-${{ github.ref }}`, so it is per ref, and `ci-scratch/<id>` is a different ref from `card/<id>`. Step 2: the reviewer reads `card/<id>`'s run of the head sent to review (m11 AC4 pins it). Step 3: in m11 the only write to `card/<id>`/`WT_ROOT/<id>` is `--land`, after a PASS (AC1 (g), AC2 "writes `card/<id>` only in `--land`"). So no merge-up during a round cancels the graded head's run, or changes its files | Met |

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: PASS, 2026-12-31

````
VERDICT: PASS

Round 1 finds no Critical or High. Finding 1 is gone: during a round, nothing writes `card/<id>` or `WT_ROOT/<id>`, so nothing cancels the CI run of the head under review.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | todo/p0f-67-faster-card-cycle.m11-merge-up-during-review.md:104-110 (AC1 (g)), :121 (AC3 "normally the coordinator"); factory/scripts/lib.sh:15 | `--land` fast-forwards `card/<id>` "in `WT_ROOT/<id>`", and its fallback merges there too. But `WT_ROOT` is set per knowledge-repo checkout (`ebook-app-wt/<basename KR_ROOT>`). When the closer is the coordinator, its `WT_ROOT/<id>` is not the author's worktree, and git will not check out `card/<id>` in a second worktree. (g) says what happens when the worktree is dirty, not when it is missing or belongs to another checkout. | The coordinator runs `merge-up.sh <id> --land` from `knowledge-repo`. `ebook-app-wt/knowledge-repo/<id>` does not exist, so both the fast-forward and the fallback fail. The closer then merges by hand as today, and the gain is zero on the path AC3 calls normal. The AC1 test uses one `WT_ROOT` and still passes. No check is lost. |
| 2 | Medium | todo/...m11-merge-up-during-review.md:91-95 (AC1 (a), (b)) | In round 2, after a round-1 FAIL, `card/<id>` has a new head H2 but main may not have moved. (a) fires only when main has a commit that `ci-scratch/<id>` lacks. (b) is "current" only when the branch already contains both H2 and main. So this case is in neither, and no test covers it. | Round 1 FAILs, the author pushes H2, and master stays still during round 2. The merge-up does nothing or does something the card does not define, `ci-scratch/<id>` still holds U1 (H1 plus main), and `--land` falls back to a direct merge after the PASS. The gain is zero for every two-round card. That is safe, thanks to the tree-equality check, but untested. |
| 3 | Medium | todo/...m11-merge-up-during-review.md:101-103 (AC1 (f)) | `--watch` stops "when the card leaves `review/`", but the card does not say that it refreshes the board on each poll. `card_column` reads the local checkout. | The verdict and release are pushed from another checkout. The watcher's checkout still shows the card in `review/`, so the loop never ends and keeps merging into `ci-scratch/<id>`. After `--clean`, it can create `ci-scratch/<id>` again, against README-ci.md:37 ("deleted after"). It also leaves a background process behind (rule 7). |
| 4 | Low | todo/...m11-merge-up-during-review.md:117 (AC2 grep for `--force`) | The grep that rules out force pushes also catches `git worktree remove --force`. merge-card.sh uses that command to clean up, and a scratch worktree killed mid-merge needs it. | The implementer either drops cleanup on that path or rewrites around the grep. This is a wording problem, not a defect. |
| 5 | Low | factory/agents/implementer.md:63-66 | The implementer's short summary of closing ("after a PASS, `release.sh <id> done --merge` ...") does not mention `--land`. It points to DoD, which m11 edits, so the rule itself is fine. | An author who closes from this summary skips `--land`. `release.sh --ci` refuses, because the card lacks main, and the author merges by hand. Only the gain is lost. |

Notes:
- Finding 1 gone: scratch-worktree merge; `ci-scratch/<id>` and `card/<id>` are in separate concurrency groups (test.yml:8, :11-13); AC4 tells the reviewer to read `card/<id>`'s run.
- No check before the push lost: release.sh:355-370 and merge-card.sh:168-178 match by commit; merge-card.sh unchanged.
- No force push possible: fast-forward pushes only; `--clean` deletes only once `card/<id>` is in main.
- Gain stated honestly; findings 1 and 2 name two more zero-gain cases.
- `this_round` (lib.sh:476) is release.sh's reader; returns "0 ?" for an unreadable verdict.
- Card form fine: 6 real modules, 4 ACs, AC1 test-first, depends_on complete, no cycle.
````

- Closure: Passed (round 1 `VERDICT: PASS`, 3 Medium and 2 Low, all folded into m11), 2026-12-31. Coordinator exception to rule 6 (2026-12-31): cheap text edits to a todo card not yet built. Knowledge-repo card: no app merge.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: created by split.sh from p0f-67-faster-card-cycle.m10-post-review-merge-wait round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: filled in (finding verbatim, reproduction, ACs); reviewer-plan in all three places. m11 depends on this card. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: m11 redesigned. This is the cleaner variant the coordinator allowed in place of
  "push only between rounds", and §Design says why. The merge-up goes to `ci-scratch/<id>` during review, and `--land`
  fast-forwards `card/<id>` after a PASS. AC4 is added, with its two modules. The gain stays as m10 option A, with its
  limits stated. The chain-card finding is left to `.f2`. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: released to review/ (round 1). m11 redesigned: merge-up on ci-scratch/<id> during review, --land after PASS; AC4 pins the reviewer's head and run
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: round 1 PASS pasted; its 3 Medium and 2 Low folded into m11 (coordinator exception to rule 6,
  2026-12-31). Closure line written; released to done/.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: released to done/. round 1 PASS; findings folded into m11
