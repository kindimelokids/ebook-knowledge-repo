---
id: p0f-26-merge-policy-for-split-code-cards
title: Decide whether a code card that closes by splitting merges its branch
phase: 0
agent: spec-writer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: found while working p0f-19-universal-gate-vs-split, 2026-12-19
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T10:04:50+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-26-merge-policy-for-split-code-cards — Decide whether a code card that closes by splitting merges its branch

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Decisions](#decisions) — the owner's rule, one delegated gap, and two choices of this card
4. [Paper walk-through](#paper-walk-through) — AC3, for a Critical finding
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight) — AC-to-evidence table
8. [Review](#review)
9. [Handoff log](#handoff-log)

## Goal

The universal gate requires "branch merged and deleted" for every card, and a split
closes the parent to `done/`. For a code card that means merging a branch with a known
Critical or High defect into the app's main branch. No document says whether that is
intended, or where the fix card should branch from if it is not. No code card exists
yet, so nothing is wrong today. Settle it before Phase 6.

## Acceptance criteria

- [x] AC1 — The owner's decision is recorded with its date: merge, hold the branch
      for the fix card, or depend on severity.
- [x] AC2 — `definition-of-done.md`, `review-loop.md#the-split`, `implementer.md`
      and `skills/cleanup/SKILL.md` state the same rule.
- [x] AC3 — Following the rule literally, the parent can close and the fix card can
      start; walked through on paper for a Critical finding.

## Decisions

- **AC1, the owner's own (2026-12-23, HANDOFF §Decisions, closing Q1):** hold the branch. A split
  code card's branch never merges with its known defect; the fix card branches from it, and both
  merge together once the fix passes. Main never holds a known Critical/High. Not re-asked.
- **Depth guard — owner-delegated 2026-12-29: recommended option.** The owner's row names only the
  split. Options weighed: (1, chosen) still never merge: the branch stays pushed, the `risk-` card
  starts from it and merges the chain when it passes; keeps the owner's rule literally true, at the
  cost of a branch that may drift from main while the `risk-` card waits. (2) Merge at acceptance,
  the defect in Known gaps: breaks the owner's rule. (3) Discard the branch: loses the scope that
  passed. Recorded as a HANDOFF §Decisions row for the owner's bulk review.
- **Several children of one parent — owner-delegated 2026-12-29: recommended option.** `split.sh`
  gives every fix and `risk-` card the parent's modules, so module exclusivity already runs a chain
  one card at a time. Options weighed: (1, chosen) each child starts from the chain card that closed
  last, so history is one line and the last card to pass merges everything; (2) each child starts
  from the parent and the last merges all sibling branches at once: an unreviewed merge resolution
  lands on main; (3) only one fix card per parent: contradicts `split.sh`, which files one per finding.
- **Point 1, `implementer.md` has no merge step.** It points at §Closing order (Method step 6), and
  its step 1, `worktree.sh create`, is exactly the step a fix card does differently. So it is kept
  in AC2's list: step 1 now says a fix or `risk-` card makes its branch from the chain first, and
  step 6 says a split card, or one passing while its chain is open, only pushes.
- **Point 2, `worktree.sh create` and the base.** Read on 2026-12-29: it reuses `card/<id>` if that
  branch exists, else branches from the app checkout's current branch. So no `--from` option is
  needed: the standard tells the author to make the branch first with `git branch --no-track
  card/<child> origin/card/<last>`. `--no-track` matters: without it git sets the parent's branch as
  upstream (seen in the run below). Run in a scratch pair of repos (not committed; see the walk).

## Paper walk-through

Card `c1` (code) on `card/c1`; round 2 FAILs with Critical X. `split.sh c1 x` files `c1.f1-x` in
`todo/` (same modules, `parent: c1`).

1. `c1` closes: Closing order step 2 says only push (§Split code cards rule 1); the gate's merge
   item stays unticked, `-> c1.f1-x` beside it; the fix card is filled in; `release.sh c1 done`
   finds the SPLIT marker. `cleanup.sh --card c1 --apply` removes the worktree; `worktree.sh
   remove` keeps `card/c1` ("not merged; left in place"), and an unmerged branch is not a finding,
   so the re-run says `findings: 0`. The parent has closed.
2. `c1.f1-x` is claimed (c1's modules are free: c1 is in `done/`). Rule 2:
   `git fetch origin; git branch --no-track card/c1.f1-x origin/card/c1`, then `worktree.sh create
   c1.f1-x` reuses that branch. Run in scratch on 2026-12-29: `OK worktree … on branch card/c1.f1-x`,
   log shows c1's commit. The child has started, holding X.
3. The fix card's reviewer checks `git merge-base --is-ancestor origin/card/c1 HEAD` (succeeds) and
   the same against main (fails): main never held X.
4. `c1.f1-x` passes and is the chain's last open card: rule 3, step 2 merges `card/c1.f1-x` alone.
   In scratch, after the merge `git branch --merged master` listed both `card/c1` and
   `card/c1.f1-x`. The author deletes both on origin, runs `cleanup.sh --card c1.f1-x --apply` and
   `cleanup.sh --card c1 --apply`, which now deletes the merged `card/c1`.
5. Had f1 split again (`c1.f1-x.f1-y`), step 1 repeats one level down; at depth 2 `split.sh
   --accept` files a `risk-` card, which starts from `card/c1.f1-x` the same way and merges the
   chain when it passes.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the cleanup item and the three closures |
| `factory/standards/review-loop.md` | §The split, §Depth guard |
| `factory/agents/implementer.md` | the merge step |
| `factory/skills/cleanup/SKILL.md` | §After every card |

## Out of scope

- When cleanup runs relative to `done/` → `p0f-03`.
- A `worktree.sh create --from <branch>` option: not needed (the standard's two git commands work
  with the script as it is). A factory script card may add it as a convenience; none filed.
- A script check that a chain card's branch is not merged early (e.g. in `cleanup.sh`): today the
  child's code reviewer checks the base (`review-loop.md` §The split). Coordinator's call.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (Factory document card, and the
      definition-of-done "Factory — a document card" gate) on 2026-12-29, 3 items fixed: the rule
      had no checker (added the reviewer's `merge-base` check), `implementer.md` had no step for the
      fix card's branch, and the auto-set upstream (`--no-track`).

| AC | Evidence |
|---|---|
| AC1 | §Decisions above; HANDOFF §Decisions rows 2026-12-23 (owner) and 2026-12-29 (delegated depth-guard case); `definition-of-done.md` §Split code cards, first paragraph, dates both |
| AC2 | Same rule in: `definition-of-done.md` gate item "Ready to clean up", Closing order step 2, §Split code cards rules 1-3; `review-loop.md` §The split (parent not merged, fix starts from it, reviewer check) and §Depth guard (`risk-` card starts from it); `implementer.md` Method steps 1 and 6; `cleanup/SKILL.md` §After every card and §The script. Search used: `grep -rniE "branch (is )?merged\|merged and deleted\|merge \`?card/\|into (the app's )?main" factory AGENTS.md README.md` and `grep -rni merge factory --include=*.md`; `janitor.md` and `claim-protocol.md` agree unchanged |
| AC3 | §Paper walk-through; steps 2 and 4 run against `worktree.sh` in throwaway repos |

Line counts: `definition-of-done.md` 300, `review-loop.md` 297, `cleanup/SKILL.md` 87,
`implementer.md` 73, HANDOFF 286; each keeps its INDEX (DoD gained entry 4); `standards/INDEX.md` counts updated to ~300 and ~297.
Tests 2026-12-29: `any-tool.sh`, `gate-records.sh`, `known-issues-rule.sh` all ok (`board-scripts.sh`
not run: it fails on master already, `p0f-57`).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: FAIL — fresh `reviewer-spec`, Opus 5.5 high, 2026-12-29. Verdict word for word:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/standards/review-loop.md:185-186, :215; vs definition-of-done.md:80-83 | The edited files disagree on where a child branches from. review-loop says "the fix cards start from it" (the parent's branch), and §Depth guard says "the `risk-` card starts from it". DoD rule 2 says `origin/card/<last>`, "the chain card that closed last". The card's walk-through, step 5 (card:97-99), also gets it wrong: it starts the `risk-` card from `card/c1.f1-x`, but at the depth guard the accepted card is `c1.f1-x.f1-y` (split.sh:36-38,79), so f1-y's passed scope is left out. | `c1` splits into `c1.f1-a` and `c1.f2-b` (same modules). `f1-a` passes while `f2-b` is in todo/, so it is pushed and not merged. `f2-b`'s implementer follows review-loop and runs `branch --no-track card/c1.f2-b origin/card/c1`. `f2-b` passes last, and rule 3 merges `card/c1.f2-b` alone. Main now has c1's code with finding `a` unfixed: a known Critical on main, against the owner's rule. `card/c1.f1-a` stays unmerged, and cleanup reports nothing. |
| 2 | High | factory/standards/review-loop.md:188-189 | The rule's only checker tests ancestry against `<parent>`, not against `<last>`. Nothing checks that the merging card's branch contains every chain branch. | In the scenario of #1, `git merge-base --is-ancestor origin/card/c1 HEAD` succeeds on the wrongly based `card/c1.f2-b`, and the main-branch check fails as expected. The reviewer passes it, so the gate's "says who checks it" check misses the exact error that the several-children decision exists to prevent. |
| 3 | High | factory/standards/review-loop.md:187; definition-of-done.md:80 | The held scope is invisible to `claim.sh`. `depends_on` is satisfied by any card in done/ (claim.sh:28-31), and a chain card in done/ frees its modules (lib.sh:236). Chain cards reach done/ unmerged, by split or by passing while the chain is open. | (a) Card `d` has `depends_on: [c1.f1-x]`. `c1.f1-x` splits and goes to done/, so `d` is claimable, and `worktree.sh create d` branches from main, which lacks the scope. `d` builds on a false premise. (b) Between `f1` closing and `f2` being claimed, an unrelated card claims module A from main. When the chain later merges, its module-A changes conflict with that card's, and the conflict is resolved on main without review. That is the outcome option (2) was rejected for. |
| 4 | High | factory/standards/review-loop.md:208-211, :215; factory/scripts/split.sh:147, :174; severity-rubric.md:21; AGENTS.md rule 6 | At the depth guard, the held merge contradicts text this card did not update. The `risk-` card says "claimable by anyone, at any time. It gates nothing"; the parent marker says "Nothing waits on this"; the rubric says the finding is "accepted and recorded rather than left waiting". Under the new rule, the scope that passed waits on the `risk-` card, and dependents "depend on the chain's open card". HANDOFF:237 does not tell the owner this cost. | A planner reads "It gates nothing" and schedules a card that needs the scope without depending on it, so the card builds from main without the scope. If the planner follows §The split instead, three loops' worth of passed scope waits indefinitely on the one card the factory failed to fix. That is the parking §Why failure splits forbids, and the owner's bulk review cannot weigh it from row 237. |
| 5 | Medium | factory/standards/definition-of-done.md:13-15, :27-28, :67-70 vs :77-79 | Ticking rules conflict. The gate item reads "merged … ([or only pushed])", which can be ticked once the branch is pushed, but rule 1 says leave it unticked. A child that closes with PASS while its chain is open keeps an unticked universal-gate item. The intro and "Items a surviving finding breaks" allow that only on split or accepted closures. | The author ticks "only pushed", so no id points to the card that will merge it. Or a reviewer or janitor flags the PASS child in done/ for an unticked gate item. |
| 6 | Medium | factory/standards/definition-of-done.md:80, :84; lib.sh:233-248 | "One at a time (it holds its parent's modules)" and rule 3's "its branch holds every earlier card's commits" both assume modules are not empty. `module_holder` matches nothing for `modules: []`, and split.sh:44 copies the empty list. | A bug card with `modules: []` splits into two. Both are claimed in parallel from the same tip. The one that passes last merges alone, and the other's fix never reaches main. |
| 7 | Medium | factory/agents/reviewer-code.md (no line); review-loop.md:188 | The named checker's own agent file has no item for the `merge-base` check. The check exists only in the prose of §The split. | A code reviewer of a fix card walks its checklist and never runs the check, so a wrong base is never caught. |
| 8 | Medium | projects/ebook-generator/board/HANDOFF.md:237; card:61-66 | The card marks the several-children choice as owner-delegated, but HANDOFF §Decisions records only the depth-guard choice. | The owner's bulk review of delegated rows never sees the linear-chain choice or its alternatives. |
| 9 | Low | factory/standards/definition-of-done.md:78; card:84-86; worktree.sh:77 | "Which `cleanup.sh` keeps" and walk step 1 hold only if the branch has no upstream. `git branch -d` deletes a branch fully merged into its upstream. | The parent is pushed with `git push -u`, and `cleanup.sh --card c1 --apply` deletes the local `card/c1`. Nothing is lost: rule 2 reads `origin/card/<last>`, and cleanup never touches remotes. The text is still inaccurate. |
| 10 | Low | card:125-129 | The Pre-flight AC table has no `Met?` column (review-loop.md:77). | A reviewer has to infer whether each AC is met. |

Notes: HEAD 9b543ee1. Read all edited files, worktree.sh, split.sh, cleanup.sh, claim.sh, module_holder. No shell, so any-tool.sh and known-issues-rule.sh not run; by inspection CLAUDE.md untouched and §Finding every list heading and find command intact (review-loop.md:266, :273). Line counts 300 / 297 / 73 / 87, INDEX kept, standards/INDEX.md ~300 and ~297 match. AC3 holds for a single-child Critical (steps 1-4, caveat #9). Walk's scratch runs not committed, so not repeatable. Depth guard: the risk- card's AC1 ("fixed or shown not to be real") means a passing risk- card does not merge the known defect; main can get one only through #1 and #2. cleanup.sh never deletes an unmerged chain branch on origin; local branches see #9.
````

- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed while working p0f-19.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the owner answered (AskUserQuestion), recorded in HANDOFF §Decisions made since KICKOFF.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed. Applied a shell-less session's draft after
  re-checking every anchor on current master; added the several-children rule, the `--no-track`
  detail, the reviewer's `merge-base` check, and `implementer.md` step 1. `worktree.sh` needs no
  card. Released to review for `reviewer-spec` round 1. Next: review; on PASS, nothing to clean
  in `../ebook-app` (this card wrote nothing there).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to in-progress/. round 1 FAIL: fix Highs 1-4
